// Abgleich über einen echten Mai Hub (zwei Familienmitglieder):
//   HUB_E2E_URL=http://127.0.0.1:8099 HUB_E2E_SETUP=dev flutter test test/hub_sync_test.dart
// Ohne HUB_E2E_URL wird der Test übersprungen (CI ohne Server).
@TestOn('vm')
library;

import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_hub_client/mai_hub_client.dart';
import 'package:mai_meal_prep/app/services.dart';
import 'package:mai_meal_prep/data/app_database.dart';
import 'package:mai_meal_prep/data/data_context.dart';
import 'package:mai_meal_prep/data/seed.dart';
import 'package:mai_meal_prep/domain/diet/diet.dart';
import 'package:mai_meal_prep/domain/shopping/voice_parser.dart';
import 'package:mai_meal_prep/hub/hub_mapping.dart';
import 'package:mai_meal_prep/services/meal_ai.dart';

Future<AppServices> _device(String name) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final ctx = DataContext(AppDatabase(NativeDatabase.memory()));
  await ctx.load();
  await seedBuiltins(ctx);
  final s = AppServices(ctx);
  await s.profiles.setMyName(name);
  return s;
}

void main() {
  final url = Platform.environment['HUB_E2E_URL'];
  final setup = Platform.environment['HUB_E2E_SETUP'];

  test(
    'Familie teilt Profile, Ernährung, Rezepte und Einkaufsliste verschlüsselt',
    () async {
      final suffix = DateTime.now().microsecondsSinceEpoch.toRadixString(36);
      final info = await HubApi.info(url!);

      // Alex richtet den Server ein und legt die Familie an.
      final alex = await _device('Alex');
      final sam0 = await alex.profiles.add('Kim', kind: 'child');
      await alex.profiles.saveDiet(
        sam0,
        const DietProfile(allergies: {'peanut'}),
      );
      await alex.recipes.save(
        title: 'Linsencurry',
        servings: 4,
        ingredients: '200 g Linsen\n400 ml Kokosmilch',
        steps: 'Kochen.',
      );
      await alex.shopping.addItems([const ParsedItem(name: 'Reis')]);
      await alex.hub.register(
        server: url,
        handle: 'alex$suffix',
        setupCode: info['needs_setup'] == true ? setup : null,
      );
      if (alex.hub.account!.userId.isEmpty) fail('Registrierung fehlgeschlagen');
      final fid = await alex.hub.createFamily('Familie Beispiel');
      expect(alex.hub.status.value.error, isNull);
      final invite = await alex.hub.invite();

      // Sam tritt per Einladung bei (prüft den Sicherheitscode).
      final sam = await _device('Sam');
      await sam.hub.register(
        server: invite.server,
        handle: 'sam$suffix',
        invite: HubLink.tryParse(invite.encode()) as InviteLink,
      );
      final alexPin = sam.hub.account!.pinned[alex.hub.account!.userId]!;
      expect(alexPin.verified, isTrue);
      await sam.hub.sync();
      // Noch keine Schlüssel: Alex muss sie erst verpacken.
      expect(sam.hub.status.value.waitingForKeys, isTrue);
      await alex.hub.sync();
      await sam.hub.sync();
      expect(sam.hub.status.value.error, isNull);
      expect(sam.hub.status.value.waitingForKeys, isFalse);
      expect(sam.hub.status.value.familyId, fid);
      expect(
        await sam.ctx.setting(HubMapping.familyNameKey),
        'Familie Beispiel',
      );

      // Sam sieht Alex' Profile mit Ernährung, Rezepte und Liste.
      final family = await sam.profiles.family();
      expect(
        family.map((p) => p.profile.name).toSet(),
        {'Alex', 'Kim', 'Sam'},
      );
      final kim = family.singleWhere((p) => p.profile.name == 'Kim');
      expect(kim.diet.allergies, {'peanut'});
      expect(kim.profile.kind, 'child');
      expect(
        (await sam.recipes.recipes()).map((r) => r.title),
        ['Linsencurry'],
      );
      final names = (await sam.shopping.openItems()).map((i) => i.name);
      expect(names, contains('Reis'));

      // Sam ändert, Alex bekommt es; Löschen kommt als Grabstein an.
      await sam.shopping.addItems([const ParsedItem(name: 'Hafermilch')]);
      final reis = (await sam.shopping.openItems()).firstWhere(
        (i) => i.name == 'Reis',
      );
      await sam.shopping.delete(reis);
      await sam.hub.sync();
      await alex.hub.sync();
      final alexNames = (await alex.shopping.openItems()).map((i) => i.name);
      expect(alexNames, contains('Hafermilch'));
      expect(alexNames, isNot(contains('Reis')));

      // Gleichzeitige Änderung desselben Profils: die spätere gewinnt überall.
      await alex.profiles.update(kim.id, name: 'Kim (Alex)');
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sam.profiles.update(kim.id, name: 'Kim (Sam)');
      await alex.hub.sync();
      await sam.hub.sync();
      await alex.hub.sync();
      String kimName(List<dynamic> f) =>
          f.singleWhere((p) => p.id == kim.id).profile.name as String;
      expect(kimName(await alex.profiles.family()), 'Kim (Sam)');
      expect(kimName(await sam.profiles.family()), 'Kim (Sam)');

      // Zweite Mai-App desselben Kontos (Kopplungs-Link): das eigene Profil
      // wird zusammengeführt statt verdoppelt. Wie in allen Mai-Apps bleibt
      // das Profil mit der kleinsten ID.
      final ids = [alex.ctx.profileId];
      final link = await alex.hub.deviceLink();
      final alex2 = await _device('Alex');
      ids.add(alex2.ctx.profileId);
      await alex2.hub.link(HubLink.tryParse(link.encode()) as DeviceLink);
      await alex2.hub.sync();
      await alex2.hub.sync();
      final mine = (await alex2.profiles.family())
          .where((p) => p.profile.userId == alex.hub.account!.userId)
          .toList();
      expect(mine, hasLength(1));
      await alex.hub.sync();
      await alex2.hub.sync();
      ids.sort();
      expect(alex.ctx.profileId, ids.first);
      expect(alex2.ctx.profileId, ids.first);

      // KI über das Gateway: Vorschläge werden gegen die Profile geprüft.
      await alex.ai.setEnabled(true);
      expect(await alex.ai.availability(), AiAvailability.ready);
      final meals = await alex.ai.suggestWeek(days: 2);
      expect(meals, isNotEmpty);
      for (final m in meals) {
        // Testserver antwortet mit Ofenkartoffeln (passt) und Käsespätzle
        // (passt nur, wenn niemand Laktose meidet).
        expect(m.title, isNotEmpty);
      }

      for (final s in [alex, sam, alex2]) {
        await s.dispose();
      }
    },
    skip: url == null ? 'HUB_E2E_URL nicht gesetzt' : false,
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
