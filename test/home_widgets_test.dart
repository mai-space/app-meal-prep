import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mai_meal_prep/data/repositories/profile_repository.dart';
import 'package:mai_meal_prep/data/repositories/recipe_repository.dart';
import 'package:mai_meal_prep/data/repositories/shopping_repository.dart';
import 'package:mai_meal_prep/domain/diet/diet.dart';
import 'package:mai_meal_prep/domain/shopping/store_order.dart';
import 'package:mai_meal_prep/domain/shopping/voice_parser.dart';
import 'package:mai_meal_prep/home_widgets/home_widgets.dart';
import 'package:mai_meal_prep/home_widgets/widget_actions.dart';
import 'package:mai_meal_prep/home_widgets/widget_snapshot.dart';
import 'package:mai_meal_prep/l10n/l10n.dart';

import 'helpers.dart';

void main() {
  setUpAll(() => initializeDateFormatting());
  final de = lookupAppLocalizations(AppLocale.german);

  test('Stand enthält Einkauf, Essen und Konflikte als JSON', () async {
    final ctx = await testContext();
    final now = DateTime(2026, 10, 12, 9); // Montag
    await ShoppingRepository(ctx).addItems([
      const ParsedItem(name: 'Milch', amount: 2, unit: 'l'),
      const ParsedItem(name: 'Brot'),
    ]);
    final recipes = RecipeRepository(ctx);
    final lasagne = await recipes.save(
      title: 'Lasagne',
      servings: 4,
      ingredients: '500 g Hackfleisch\n200 ml Sahne\nLasagneplatten',
      steps: 'Schichten.',
    );
    await recipes.planMeal(
      DateTime(2026, 10, 13),
      recipeId: lasagne,
      title: 'Lasagne',
    );
    // Sam verträgt keine Laktose → ein Konflikt im Plan.
    final profiles = ProfileRepository(ctx);
    final sam = await profiles.add('Sam');
    await profiles.saveDiet(sam, const DietProfile(intolerances: {'lactose'}));

    final snapshot = await WidgetSnapshot.build(ctx, de, now: now);
    // Muss sich als JSON übergeben lassen.
    final json = jsonDecode(jsonEncode(snapshot)) as Map<String, dynamic>;

    expect(json['v'], 1);
    final labels = json['labels'] as Map<String, dynamic>;
    expect(labels['tomorrow'], 'Morgen');
    expect(labels['weekdays'], hasLength(7));
    expect((labels['weekdays'] as List).first, startsWith('Mo'));
    expect(json.containsKey('chores'), isFalse);

    final shopping = json['shopping'] as List;
    expect(shopping.map((i) => i['name']), containsAll(['Milch', 'Brot']));
    final milk = shopping.firstWhere((i) => i['name'] == 'Milch');
    expect(milk['detail'], '2 l');
    expect(json['shoppingCount'], 2);

    expect((json['meals'] as List).single['day'], '2026-10-13');
    expect(json['profiles'], 2);
    expect(json['conflicts'], 1);
  });

  test('auf dem Homescreen Abgehaktes wird eingetragen', () async {
    final ctx = await testContext();
    final shopping = ShoppingRepository(ctx);
    await shopping.addItems([const ParsedItem(name: 'Eier')]);
    final item = (await shopping.openItems()).single;
    final at = DateTime(2026, 10, 12, 8, 30);
    final seqBefore = ctx.currentSeq;

    final raw = jsonEncode([
      {'kind': 'shop', 'id': item.id, 'at': at.millisecondsSinceEpoch},
      {'kind': 'chore', 'id': 'alt', 'at': at.millisecondsSinceEpoch},
      {'kind': 'unbekannt', 'id': 'x', 'at': 1},
      {'kind': 'shop', 'id': 'gibt-es-nicht', 'at': 1},
      'Unsinn',
    ]);
    final applied = await applyWidgetActions(ctx, WidgetAction.parseAll(raw));
    expect(applied, 1);
    // Wie eine Änderung in der App: neue seq, damit es geteilt wird.
    expect(ctx.currentSeq, greaterThan(seqBefore));

    expect(await shopping.openItems(), isEmpty);
    final done = await (ctx.db.select(ctx.db.shoppingItems)).getSingle();
    expect(done.status, ItemStatus.done.index);
    expect(done.doneAt, at.millisecondsSinceEpoch);
    // Noch hochzuladen.
    expect(done.updatedAt, greaterThan(done.hubPushed));

    // Zweimal übernehmen zählt nicht doppelt.
    expect(await applyWidgetActions(ctx, WidgetAction.parseAll(raw)), 0);
  });

  test('kaputte Daten der nativen Seite werden ignoriert', () {
    expect(WidgetAction.parseAll(null), isEmpty);
    expect(WidgetAction.parseAll(''), isEmpty);
    expect(WidgetAction.parseAll('{'), isEmpty);
    expect(WidgetAction.parseAll('{"kind":"shop"}'), isEmpty);
  });

  test('Widget-Links öffnen den passenden Bereich', () {
    expect(WidgetLink.parse('maimeal-widget://open/meals')?.tab, 0);
    final add = WidgetLink.parse('maimeal-widget://open/shopping/add')!;
    expect((add.tab, add.action), (1, 'add'));
    final recipe = WidgetLink.parse(
      'maimeal-widget://open/recipe/abc-1?servings=2',
    )!;
    expect((recipe.tab, recipe.recipeId, recipe.servings), (2, 'abc-1', 2));
    expect(WidgetLink.parse('https://example.org/open/meals'), isNull);
    expect(WidgetLink.parse('maimeal-widget://open/unbekannt'), isNull);
    expect(WidgetLink.parse(null), isNull);
  });
}
