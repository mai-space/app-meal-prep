import 'dart:async';
import 'dart:io' show Platform;

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import 'hub_adapter.dart';
import 'hub_mapping.dart';

/// Zustand der Verbindung zum Familienserver (für die Oberfläche).
@immutable
class HubStatus {
  const HubStatus({
    this.connected = false,
    this.server,
    this.handle,
    this.familyId,
    this.familyName,
    this.syncing = false,
    this.lastSync,
    this.error,
    this.waitingForKeys = false,
  });

  final bool connected;
  final String? server;
  final String? handle;
  final String? familyId;
  final String? familyName;
  final bool syncing;
  final DateTime? lastSync;

  /// Letzter Fehler (Text für die Anzeige) oder null.
  final String? error;

  /// Gerade beigetreten: ein Familienmitglied muss die Schlüssel noch
  /// freigeben (passiert automatisch bei dessen nächstem Abgleich).
  final bool waitingForKeys;

  HubStatus copyWith({
    bool? syncing,
    DateTime? lastSync,
    String? error,
    bool clearError = false,
    String? familyId,
    String? familyName,
    bool? waitingForKeys,
  }) => HubStatus(
    connected: connected,
    server: server,
    handle: handle,
    familyId: familyId ?? this.familyId,
    familyName: familyName ?? this.familyName,
    syncing: syncing ?? this.syncing,
    lastSync: lastSync ?? this.lastSync,
    error: clearError ? null : (error ?? this.error),
    waitingForKeys: waitingForKeys ?? this.waitingForKeys,
  );
}

/// Optionaler Abgleich über den selbst gehosteten Mai Hub (Ende-zu-Ende
/// verschlüsselt). Ohne eingetragenen Server: keinerlei Netzverkehr.
class HubService {
  HubService(this.ctx, {this.clientFactory});

  final DataContext ctx;

  /// Für Tests (eigener HTTP-Client); sonst Standard.
  final HubApi Function(HubAccount account)? clientFactory;

  final status = ValueNotifier(const HubStatus());

  HubAccount? _account;
  HubApi? _api;
  HubSync? _sync;
  DriftHubAdapter? _adapter;
  StreamSubscription<void>? _changes;
  Timer? _debounce;
  Timer? _periodic;
  Future<void>? _running;

  bool get connected => _account != null;
  HubApi? get api => _api;
  HubAccount? get account => _account;

  static String get deviceName {
    try {
      return Platform.isAndroid ? 'Android' : Platform.operatingSystem;
    } catch (_) {
      return 'Mai';
    }
  }

  /// Gespeicherten Anmeldestand laden (beim Start).
  Future<void> load() async {
    final raw = await ctx.setting(SettingKeys.hubAccount);
    if (raw == null) return;
    try {
      await _use(await HubAccount.decode(raw));
    } catch (_) {
      // Unlesbar: nicht verwerfen, nur nicht verbinden.
    }
  }

  Future<void> _use(HubAccount acc) async {
    _account = acc;
    _api = clientFactory?.call(acc) ?? HubApi(acc);
    _adapter = DriftHubAdapter(ctx, deviceId: acc.deviceId);
    _sync = HubSync(_api!, _adapter!, clock: Hlc(ctx.clock.last));
    status.value = HubStatus(
      connected: true,
      server: acc.server,
      handle: acc.handle,
      familyId: await ctx.setting(SettingKeys.hubFamily),
      familyName: await ctx.setting(HubMapping.familyNameKey),
      lastSync: switch (await ctx.setting(SettingKeys.hubLastSync)) {
        final String s => DateTime.fromMillisecondsSinceEpoch(int.parse(s)),
        null => null,
      },
    );
  }

  Future<void> _save() async {
    final acc = _account;
    if (acc != null) await ctx.setSetting(SettingKeys.hubAccount, acc.encode());
  }

  /// Server prüfen: erreichbar, Protokoll 1, Kryptosuite `mai-hub-1`.
  static Future<Map<String, dynamic>> check(String server) async {
    final info = await HubApi.info(normalizeServer(server));
    if (info['protocol'] != 1 ||
        !((info['crypto'] as List?)?.contains(HubCrypto.suite) ?? false)) {
      throw const FormatException('unsupported_server');
    }
    return info;
  }

  static String normalizeServer(String s) {
    var t = s.trim().replaceAll(RegExp(r'/+$'), '');
    if (!t.contains('://')) t = 'https://$t';
    return t;
  }

  /// Erstes Konto auf einem neuen Server (Einrichtungscode aus dem Log)
  /// oder neues Konto mit Einladungscode.
  Future<void> register({
    required String server,
    required String handle,
    String? setupCode,
    InviteLink? invite,
  }) async {
    final acc = await HubAccount.create(
      server: normalizeServer(server),
      app: HubMapping.app,
      handle: handle.trim().toLowerCase(),
      identity: await Identity.generate(),
    );
    final out = await HubApi.register(
      acc,
      setupCode: setupCode,
      inviteCode: invite?.code,
      deviceName: deviceName,
    );
    if (invite != null) await _pinInviter(acc, out, invite);
    await _use(acc);
    await _save();
    await _claimOwnProfile();
  }

  /// Bestehendes Konto (anderes Mai-Gerät oder andere Mai-App) per
  /// Kopplungs-Link.
  Future<void> link(DeviceLink link) async {
    final secret = await HubApi.fetchLink(link);
    await _enroll(link.server, secret);
  }

  /// Alle Geräte verloren: mit dem Wiederherstellungsschlüssel.
  Future<void> recover({
    required String server,
    required String handle,
    required String recoveryKey,
  }) async {
    final s = normalizeServer(server);
    final secret = await HubApi.recover(s, handle.trim().toLowerCase(), recoveryKey);
    await _enroll(s, secret);
  }

  Future<void> _enroll(String server, Map<String, dynamic> secret) async {
    final acc = await HubAccount.create(
      server: server,
      app: HubMapping.app,
      handle: secret['handle'] as String,
      identity: await Identity.fromSecret(secret),
    );
    acc.userId = secret['user_id'] as String;
    await HubApi.enroll(acc, deviceName: deviceName);
    await _use(acc);
    await _save();
    await _claimOwnProfile();
  }

  /// Bereits angemeldet: Einladung in eine (weitere) Familie annehmen.
  Future<void> acceptInvite(InviteLink invite) async {
    final api = _api!;
    final fam = await api.acceptInvite(invite.code);
    await _pinInviter(_account!, {'families': [fam]}, invite);
    await _save();
    await sync();
  }

  /// Sicherheitscode des Einladenden prüfen und Identität merken (TOFU).
  Future<void> _pinInviter(
    HubAccount acc,
    Map<String, dynamic> out,
    InviteLink invite,
  ) async {
    for (final f in (out['families'] as List? ?? const []).cast<Map>()) {
      for (final m in (f['members'] as List? ?? const []).cast<Map>()) {
        final uid = m['user_id'] as String;
        if (uid == acc.userId || m['identity'] is! Map) continue;
        final id = PublicIdentity.fromJson(
          (m['identity'] as Map).cast<String, dynamic>(),
        );
        final fp = (await id.fingerprint()).replaceAll(' ', '');
        acc.pin(uid, id, verified: invite.fingerprint == fp);
      }
      await ctx.setSetting(SettingKeys.hubFamily, f['family_id'] as String);
    }
    if (invite.familyName.isNotEmpty) {
      await ctx.setSetting(HubMapping.familyNameKey, invite.familyName);
    }
  }

  /// Eigenes Profil mit dem Konto verknüpfen (`user_id`), damit andere Apps
  /// es als „ich“ erkennen.
  Future<void> _claimOwnProfile() async {
    final uid = _account?.userId;
    if (uid == null || uid.isEmpty) return;
    final db = ctx.db;
    final s = ctx.stamp();
    await (db.update(db.profiles)..where((t) => t.id.equals(ctx.profileId)))
        .write(
          ProfilesCompanion(
            userId: Value(uid),
            updatedAt: Value(s.updatedAt),
            seq: Value(s.seq),
          ),
        );
  }

  /// Eigene Familie anlegen (Admin) — mit Familienname im verschlüsselten
  /// `hub`-Bereich.
  Future<String> createFamily(String name) async {
    final api = _api!;
    final fam = await api.createFamily();
    final id = fam['family_id'] as String;
    await ctx.setSetting(SettingKeys.hubFamily, id);
    await ctx.setSetting(HubMapping.familyNameKey, name.trim());
    status.value = status.value.copyWith(familyId: id, familyName: name.trim());
    await _sync!.ensureSpace(kind: 'family', familyId: id, app: HubMapping.hubApp);
    await sync();
    // KI für Meal Prep in der eigenen Familie freigeben (Schalter in der App
    // bleibt trotzdem aus, bis man ihn einschaltet).
    try {
      await api.setFamilySettings(id, aiApps: [HubMapping.app]);
    } catch (_) {}
    return id;
  }

  /// Einladungs-Link (QR) für ein neues Familienmitglied.
  Future<InviteLink> invite() async {
    final id = status.value.familyId!;
    return _api!.createInvite(id, familyName: status.value.familyName ?? '');
  }

  /// Kopplungs-Link, um eine andere Mai-App oder ein weiteres Gerät mit
  /// demselben Konto zu verbinden.
  Future<DeviceLink> deviceLink() => _api!.createDeviceLink();

  Future<String> setupRecovery() => _api!.setupRecovery();

  /// Verbindung auf diesem Gerät lösen. Daten bleiben lokal erhalten.
  Future<void> disconnect() async {
    stop();
    _account = null;
    _api = null;
    _sync = null;
    _adapter = null;
    await ctx.db.delete(ctx.db.hubSpaces).go();
    for (final k in [
      SettingKeys.hubAccount,
      SettingKeys.hubFamily,
      SettingKeys.hubLastSync,
    ]) {
      await (ctx.db.delete(ctx.db.localSettings)..where((t) => t.key.equals(k)))
          .go();
    }
    // Beim nächsten Verbinden alles neu hochladen.
    await DriftHubAdapter(ctx, deviceId: '').resetPushed(
      AppDatabase.syncTableNames,
    );
    status.value = const HubStatus();
  }

  // ---------------------------------------------------------------------
  // Abgleich
  // ---------------------------------------------------------------------

  /// Im Vordergrund: nach lokalen Änderungen (entprellt) und alle 5 min.
  void start() {
    if (!connected) return;
    _changes ??= ctx.localChanges.listen((_) {
      _debounce?.cancel();
      _debounce = Timer(const Duration(seconds: 2), () => sync());
    });
    _periodic ??= Timer.periodic(const Duration(minutes: 5), (_) => sync());
    unawaited(sync());
  }

  void stop() {
    _debounce?.cancel();
    _periodic?.cancel();
    _periodic = null;
    _changes?.cancel();
    _changes = null;
  }

  /// Einmal abgleichen. Fehler landen in [status], nicht als Ausnahme.
  Future<void> sync() {
    if (!connected) return Future.value();
    return _running ??= _syncOnce().whenComplete(() => _running = null);
  }

  Future<void> _syncOnce() async {
    final sync = _sync!;
    final api = _api!;
    status.value = status.value.copyWith(syncing: true);
    try {
      await _refreshSpaces(sync, api);
      final results = await sync.syncAll();
      final known = await ctx.db.select(ctx.db.hubSpaces).get();
      final waiting = known
          .where((s) => s.kind == 'family')
          .any((s) => !results.containsKey(s.spaceId));
      await _mergeOwnProfile();
      ctx.clock.observe(sync.clock.last);
      await _save(); // gemerkte Identitäten (TOFU)
      final now = DateTime.now();
      await ctx.setSetting(
        SettingKeys.hubLastSync,
        '${now.millisecondsSinceEpoch}',
      );
      status.value = status.value.copyWith(
        syncing: false,
        lastSync: now,
        clearError: true,
        waitingForKeys: waiting,
        familyName: await ctx.setting(HubMapping.familyNameKey),
      );
    } on IdentityChangedException catch (e) {
      status.value = status.value.copyWith(
        syncing: false,
        error: 'identity_changed:${e.userId}',
      );
    } catch (e) {
      status.value = status.value.copyWith(syncing: false, error: '$e');
    }
  }

  /// Bereiche anlegen/merken: persönlich + Familie, je für `mealprep` und
  /// `hub`. Wechselt der Zielbereich (Familie beigetreten), wird alles
  /// erneut hochgeladen.
  Future<void> _refreshSpaces(HubSync sync, HubApi api) async {
    final adapter = _adapter!;
    final before = {
      for (final app in [HubMapping.app, HubMapping.hubApp])
        app: (await adapter.targetFor(app))?.spaceId,
    };
    await sync.ensureSpace(kind: 'personal');
    await sync.ensureSpace(kind: 'personal', app: HubMapping.hubApp);
    final families = await api.families();
    if (families.isNotEmpty) {
      final stored = await ctx.setting(SettingKeys.hubFamily);
      final fam =
          families.where((f) => f['family_id'] == stored).firstOrNull ??
          families.first;
      final fid = fam['family_id'] as String;
      await ctx.setSetting(SettingKeys.hubFamily, fid);
      status.value = status.value.copyWith(familyId: fid);
      await sync.ensureSpace(kind: 'family', familyId: fid);
      await sync.ensureSpace(
        kind: 'family',
        familyId: fid,
        app: HubMapping.hubApp,
      );
      // Familienname in den gemeinsamen Bereich (nur wer ihn kennt).
      final name = await ctx.setting(HubMapping.familyNameKey);
      if (name != null && fam['role'] == 'admin') {
        await _writeFamilyName(sync, fid, name);
      }
    }
    final db = ctx.db;
    for (final s in await api.spaces()) {
      final app = s['app'] as String;
      if (app != HubMapping.app && app != HubMapping.hubApp) continue;
      await db
          .into(db.hubSpaces)
          .insert(
            HubSpacesCompanion.insert(
              spaceId: s['space_id'] as String,
              app: app,
              kind: s['kind'] as String,
              familyId: Value(s['family_id'] as String?),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
    for (final app in before.keys) {
      final after = (await adapter.targetFor(app))?.spaceId;
      if (before[app] != null && after != before[app]) {
        await adapter.resetPushed(
          app == HubMapping.hubApp
              ? AppDatabase.hubTableNames
              : AppDatabase.appTableNames,
        );
      }
    }
  }

  Future<void> _writeFamilyName(HubSync sync, String fid, String name) async {
    // Der Familienname liegt als `family/main` im hub-Familienbereich. Er
    // wird bei Bedarf mit dem nächsten Abgleich geschrieben; hier nur einmal
    // je Name.
    final key = 'hub_family_name_written';
    if (await ctx.setting(key) == '$fid|$name') return;
    final spaces = await sync.api.spaces(app: HubMapping.hubApp);
    final space = spaces
        .where((s) => s['kind'] == 'family' && s['family_id'] == fid)
        .firstOrNull;
    if (space == null) return;
    final once = _OneRecordAdapter(
      LocalRecord(
        collection: 'family',
        key: 'main',
        hlc: sync.stamp(),
        baseRev: 0,
        data: {'name': name},
      ),
    );
    final single = HubSync(sync.api, once, clock: sync.clock);
    try {
      await single.syncSpace(space['space_id'] as String);
      await ctx.setSetting(key, '$fid|$name');
    } catch (_) {}
  }

  /// Mehrere Profile mit derselben Konto-ID (z. B. aus einer anderen
  /// Mai-App): gleiche Regel wie in allen Mai-Apps — es bleibt das Profil mit
  /// der kleinsten ID (String-Vergleich), die anderen werden Grabsteine und
  /// Verweise umgehängt. Sonst „springen“ Profile zwischen den Apps.
  Future<void> _mergeOwnProfile() async {
    final db = ctx.db;
    final all = await (db.select(db.profiles)
          // Das eigene Profil zählt auch, wenn ein anderes Gerät es schon
          // zusammengeführt (gelöscht) hat — dann wechseln wir hierher mit.
          ..where(
            (t) =>
                t.userId.isNotNull() &
                (t.deleted.equals(false) | t.id.equals(ctx.profileId)),
          ))
        .get();
    final byUser = <String, List<Profile>>{};
    for (final p in all) {
      byUser.putIfAbsent(p.userId!, () => []).add(p);
    }
    for (final group in byUser.values) {
      if (group.length < 2) continue;
      final live = group.where((p) => !p.deleted).toList()
        ..sort((a, b) => a.id.compareTo(b.id));
      if (live.isEmpty) continue;
      final keep = live.first.id;
      for (final dup in group) {
        if (dup.id != keep) await _mergeProfile(dup.id, keep);
      }
    }
  }

  /// Profil [old] in [keepId] aufgehen lassen.
  Future<void> _mergeProfile(String old, String keepId) async {
    final db = ctx.db;
    final gone = await (db.select(db.profiles)
          ..where((t) => t.id.equals(old) & t.deleted.equals(true)))
        .getSingleOrNull();
    await db.transaction(() async {
      if (gone == null) {
        final s = ctx.stamp();
        await (db.update(db.profiles)..where((t) => t.id.equals(old))).write(
          ProfilesCompanion(
            deleted: const Value(true),
            updatedAt: Value(s.updatedAt),
            seq: Value(s.seq),
          ),
        );
      }
      // Ernährung übernehmen, wenn das vorhandene Profil noch keine hat.
      final oldDiet = await (db.select(
        db.diets,
      )..where((t) => t.id.equals(old))).getSingleOrNull();
      final keepDiet = await (db.select(
        db.diets,
      )..where((t) => t.id.equals(keepId))).getSingleOrNull();
      if (oldDiet != null && keepDiet == null) {
        final s2 = ctx.stamp();
        await db
            .into(db.diets)
            .insert(
              oldDiet.copyWith(
                id: keepId,
                updatedAt: s2.updatedAt,
                seq: s2.seq,
                hubPushed: 0,
                hubRev: 0,
              ),
            );
      }
      for (final (table, column) in [
        ('meal_plan_entries', 'cook_id'),
        ('shopping_items', 'added_by'),
        ('recipes', 'created_by'),
      ]) {
        final s3 = ctx.stamp();
        await db.customUpdate(
          'UPDATE $table SET $column = ?, updated_at = ?, seq = ? '
          'WHERE $column = ?',
          variables: [
            Variable.withString(keepId),
            Variable.withInt(s3.updatedAt),
            Variable.withInt(s3.seq),
            Variable.withString(old),
          ],
        );
      }
      final plans = await db.select(db.mealPlanEntries).get();
      for (final p in plans) {
        final ids = IdList.parse(p.eaterIds);
        if (!ids.contains(old)) continue;
        final s4 = ctx.stamp();
        await (db.update(db.mealPlanEntries)..where((t) => t.id.equals(p.id)))
            .write(
              MealPlanEntriesCompanion(
                eaterIds: Value(
                  IdList.join(ids.map((e) => e == old ? keepId : e)),
                ),
                updatedAt: Value(s4.updatedAt),
                seq: Value(s4.seq),
              ),
            );
      }
      if (ctx.profileId == old) {
        await ctx.setSetting(SettingKeys.profileId, keepId);
      }
    });
    if (ctx.profileId == old) ctx.profileId = keepId;
    ctx.notifyChanged();
  }

  // ---------------------------------------------------------------------
  // KI über das Gateway (Protokoll § 11)
  // ---------------------------------------------------------------------

  /// `null` = kein Server; sonst `enabled`/`allowed` laut Server.
  Future<({bool enabled, bool allowed, String model})?> aiInfo() async {
    final api = _api;
    if (api == null) return null;
    final info = await api.aiInfo();
    return (
      enabled: info['enabled'] == true,
      allowed: info['allowed'] == true,
      model: info['default_model'] as String? ?? 'gemma4',
    );
  }

  Future<String> aiChat(
    List<Map<String, dynamic>> messages, {
    Map<String, dynamic>? format,
    double temperature = 0.4,
  }) => _api!.aiChat(
    messages,
    format: format,
    familyId: status.value.familyId,
    temperature: temperature,
  );

  Future<void> dispose() async {
    stop();
    status.dispose();
  }
}

/// Lädt genau einen Datensatz hoch (Familienname).
class _OneRecordAdapter implements HubSyncAdapter {
  _OneRecordAdapter(this.record);

  final LocalRecord record;
  bool _done = false;
  int _cursor = 1 << 62;

  @override
  Future<int> cursor(String spaceId) async => _cursor;

  @override
  Future<void> saveCursor(String spaceId, int cursor) async => _cursor = cursor;

  @override
  Future<List<LocalRecord>> pending(String spaceId) async =>
      _done ? const [] : [record];

  @override
  Future<LocalVersion?> localVersion(String s, String c, String k) async =>
      LocalVersion(record.hlc, '');

  @override
  Future<void> applyRemote(String s, RemoteRecord r, {required bool apply}) async {
    _done = true; // Schon vorhanden: nicht überschreiben, wenn jemand neuer war.
  }

  @override
  Future<void> markPushed(String s, String c, String k, int rev, int hlc) async =>
      _done = true;
}
