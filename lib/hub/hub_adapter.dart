import 'package:drift/drift.dart';
import 'package:mai_hub_client/mai_hub_client.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import 'hub_mapping.dart';

/// Brücke zwischen [HubSync] und der lokalen Datenbank (CLIENT-GUIDE § 5).
///
/// * Welche Tabellen in welchen Bereich gehören: Profile/Ernährung in den
///   `hub`-Bereich, alles andere in `mealprep` — jeweils in den
///   Familienbereich, sobald es einen gibt, sonst in den persönlichen
///   ([HubSpaces.kind]).
/// * Noch hochzuladen: `updated_at > hub_pushed` (die Repositories müssen
///   davon nichts wissen).
class DriftHubAdapter implements HubSyncAdapter {
  DriftHubAdapter(this.ctx, {required this.deviceId});

  final DataContext ctx;

  /// Geräte-ID beim Server (`dev_…`) — `node` eigener Änderungen.
  final String deviceId;

  AppDatabase get db => ctx.db;

  static const _meta = {
    'id',
    'updated_at',
    'seq',
    'deleted',
    'hub_pushed',
    'hub_rev',
    'hub_node',
  };

  Future<HubSpace?> _space(String spaceId) => (db.select(
    db.hubSpaces,
  )..where((t) => t.spaceId.equals(spaceId))).getSingleOrNull();

  /// Der Bereich, in den die App ihre Tabellen von [app] schreibt.
  Future<HubSpace?> targetFor(String app) async {
    final all = await (db.select(
      db.hubSpaces,
    )..where((t) => t.app.equals(app))).get();
    return all.where((s) => s.kind == 'family').firstOrNull ??
        all.where((s) => s.kind == 'personal').firstOrNull;
  }

  Future<List<String>> _writableTables(String spaceId) async {
    final space = await _space(spaceId);
    if (space == null) return const [];
    final target = await targetFor(space.app);
    if (target?.spaceId != spaceId) return const [];
    return space.app == HubMapping.hubApp
        ? AppDatabase.hubTableNames
        : AppDatabase.appTableNames;
  }

  List<String> _columns(String table) => db.allTables
      .firstWhere((t) => t.actualTableName == table)
      .$columns
      .map((c) => c.name)
      .toList();

  @override
  Future<int> cursor(String spaceId) async => (await _space(spaceId))?.cursor ?? 0;

  @override
  Future<void> saveCursor(String spaceId, int cursor) async {
    await (db.update(db.hubSpaces)..where((t) => t.spaceId.equals(spaceId)))
        .write(HubSpacesCompanion(cursor: Value(cursor)));
  }

  @override
  Future<List<LocalRecord>> pending(String spaceId) async {
    final out = <LocalRecord>[];
    for (final table in await _writableTables(spaceId)) {
      final rows = await db
          .customSelect('SELECT * FROM $table WHERE updated_at > hub_pushed')
          .get();
      for (final row in rows) {
        final m = row.data;
        final deleted = (m['deleted'] as int? ?? 0) != 0;
        final data = {
          for (final e in m.entries)
            if (!_meta.contains(e.key)) e.key: e.value,
        };
        out.add(
          LocalRecord(
            collection: HubMapping.collectionOf(table),
            key: m['id'] as String,
            hlc: m['updated_at'] as int,
            baseRev: m['hub_rev'] as int? ?? 0,
            deleted: deleted,
            data: deleted ? const {} : HubMapping.toRemote(table, data),
          ),
        );
      }
    }
    return out;
  }

  @override
  Future<LocalVersion?> localVersion(
    String spaceId,
    String collection,
    String key,
  ) async {
    final table = await _tableFor(spaceId, collection);
    if (table == null) return null;
    final row = await db
        .customSelect(
          'SELECT updated_at, hub_pushed, hub_node FROM $table WHERE id = ?',
          variables: [Variable.withString(key)],
        )
        .getSingleOrNull();
    if (row == null) return null;
    final hlc = row.read<int>('updated_at');
    final dirty = hlc > row.read<int>('hub_pushed');
    return LocalVersion(hlc, dirty ? deviceId : row.read<String>('hub_node'));
  }

  Future<String?> _tableFor(String spaceId, String collection) async {
    final space = await _space(spaceId);
    if (space == null) return null;
    return HubMapping.tableOf(space.app, collection);
  }

  @override
  Future<void> applyRemote(
    String spaceId,
    RemoteRecord r, {
    required bool apply,
  }) async {
    ctx.clock.observe(r.hlc);
    final space = await _space(spaceId);
    if (space == null) return;
    if (space.app == HubMapping.hubApp && r.collection == 'family') {
      // Familienname (nur zur Anzeige).
      final name = r.data['name'];
      if (apply && !r.deleted && name is String) {
        await ctx.setSetting(HubMapping.familyNameKey, name);
      }
      return;
    }
    final table = HubMapping.tableOf(space.app, r.collection);
    if (table == null) return; // Unbekannte Sammlung (neuere App) — ignorieren.
    if (!apply) {
      await db.customUpdate(
        'UPDATE $table SET hub_rev = ? WHERE id = ?',
        variables: [Variable.withInt(r.rev), Variable.withString(r.key)],
        updates: {_tableInfo(table)},
      );
      return;
    }
    final meta = <String, Object?>{
      'updated_at': r.hlc,
      'seq': ctx.nextSeq(),
      'deleted': r.deleted ? 1 : 0,
      'hub_pushed': r.hlc,
      'hub_rev': r.rev,
      'hub_node': r.node,
    };
    if (r.deleted) {
      final sets = meta.keys.map((k) => '$k = ?').join(', ');
      await db.customUpdate(
        'UPDATE $table SET $sets WHERE id = ?',
        variables: [
          for (final v in meta.values) _variable(v),
          Variable.withString(r.key),
        ],
        updates: {_tableInfo(table)},
      );
      return;
    }
    final known = _columns(table).toSet();
    final local = HubMapping.fromRemote(table, r.data);
    final values = <String, Object?>{
      'id': r.key,
      for (final e in local.entries)
        if (known.contains(e.key) && !_meta.contains(e.key)) e.key: e.value,
      ...meta,
    };
    final cols = values.keys.toList();
    final placeholders = List.filled(cols.length, '?').join(', ');
    final updates = cols
        .where((c) => c != 'id')
        .map((c) => '$c = excluded.$c')
        .join(', ');
    try {
      await db.customInsert(
        'INSERT INTO $table (${cols.join(', ')}) VALUES ($placeholders) '
        'ON CONFLICT(id) DO UPDATE SET $updates',
        variables: [for (final c in cols) _variable(values[c])],
        updates: {_tableInfo(table)},
      );
    } on Exception {
      // Pflichtfeld fehlt (ältere/fremde App-Version): Zeile überspringen.
    }
  }

  @override
  Future<void> markPushed(
    String spaceId,
    String collection,
    String key,
    int rev,
    int hlc,
  ) async {
    final table = await _tableFor(spaceId, collection);
    if (table == null) return;
    await db.customUpdate(
      'UPDATE $table SET hub_rev = ?, '
      'hub_pushed = MAX(hub_pushed, ?), '
      'hub_node = CASE WHEN updated_at = ? THEN ? ELSE hub_node END '
      'WHERE id = ?',
      variables: [
        Variable.withInt(rev),
        Variable.withInt(hlc),
        Variable.withInt(hlc),
        Variable.withString(deviceId),
        Variable.withString(key),
      ],
      updates: {_tableInfo(table)},
    );
  }

  /// Nach einem Wechsel des Zielbereichs (z. B. Familie beigetreten) alles
  /// erneut hochladen.
  Future<void> resetPushed(List<String> tables) async {
    for (final t in tables) {
      await db.customUpdate(
        'UPDATE $t SET hub_pushed = 0, hub_rev = 0',
        updates: {_tableInfo(t)},
      );
    }
  }

  TableInfo<Table, dynamic> _tableInfo(String name) =>
      db.allTables.firstWhere((t) => t.actualTableName == name);

  static Variable<Object> _variable(Object? v) => switch (v) {
    null => const Variable(null),
    final bool b => Variable.withInt(b ? 1 : 0),
    final int i => Variable.withInt(i),
    final double d => Variable.withReal(d),
    final String s => Variable.withString(s),
    _ => Variable.withString(v.toString()),
  };
}
