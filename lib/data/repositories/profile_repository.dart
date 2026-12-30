import 'package:drift/drift.dart';

import '../../domain/diet/diet.dart';
import '../app_database.dart';
import '../data_context.dart';
import '../seed.dart';

/// Profil mit Ernährungsangaben.
class ProfileWithDiet {
  const ProfileWithDiet(this.profile, this.diet);

  final Profile profile;
  final DietProfile diet;

  String get id => profile.id;
}

/// Familienprofile und ihre Ernährung (Unverträglichkeiten, Allergien,
/// Ernährungsform, Abneigungen).
class ProfileRepository {
  ProfileRepository(this.ctx);

  final DataContext ctx;
  AppDatabase get db => ctx.db;

  SimpleSelectStatement<$ProfilesTable, Profile> _all() =>
      db.select(db.profiles)
        ..where((t) => t.deleted.equals(false))
        ..orderBy([
          (t) => OrderingTerm(expression: t.sortOrder),
          (t) => OrderingTerm(expression: t.name.lower()),
        ]);

  Stream<List<Profile>> watchProfiles() => _all().watch();

  Future<List<Profile>> profiles() => _all().get();

  Stream<Profile?> watchMe() => (db.select(
    db.profiles,
  )..where((t) => t.id.equals(ctx.profileId))).watchSingleOrNull();

  /// Alle Profile mit Ernährung (fehlende Angaben = keine Einschränkung).
  Stream<List<ProfileWithDiet>> watchFamily() {
    final q = db.select(db.profiles).join([
      leftOuterJoin(db.diets, db.diets.id.equalsExp(db.profiles.id)),
    ])
      ..where(db.profiles.deleted.equals(false))
      ..orderBy([
        OrderingTerm(expression: db.profiles.sortOrder),
        OrderingTerm(expression: db.profiles.name.lower()),
      ]);
    return q.watch().map(
      (rows) => [
        for (final r in rows)
          ProfileWithDiet(
            r.readTable(db.profiles),
            dietOf(r.readTableOrNull(db.diets)),
          ),
      ],
    );
  }

  Future<List<ProfileWithDiet>> family() => watchFamily().first;

  static DietProfile dietOf(Diet? d) => d == null || d.deleted
      ? const DietProfile()
      : DietProfile(
          intolerances: IdList.parse(d.intolerances).toSet(),
          allergies: IdList.parse(d.allergies).toSet(),
          diet: DietKind.fromCode(d.diet),
          dislikes: d.dislikes
              .split('\n')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList(),
          notes: d.notes,
        );

  /// Legt das Profil dieses Geräts an oder benennt es um.
  Future<void> setMyName(String name) async {
    final existing = await (db.select(
      db.profiles,
    )..where((t) => t.id.equals(ctx.profileId))).getSingleOrNull();
    if (existing == null) {
      await add(name, id: ctx.profileId);
    } else {
      await update(ctx.profileId, name: name);
    }
  }

  Future<String> add(String name, {String? id, String kind = 'adult'}) async {
    final pid = id ?? DataContext.newId();
    final count = (await profiles()).length;
    final s = ctx.stamp();
    await db
        .into(db.profiles)
        .insert(
          ProfilesCompanion.insert(
            id: pid,
            updatedAt: s.updatedAt,
            seq: s.seq,
            name: name.trim(),
            short: Value(shortOf(name)),
            color: profileColors[count % profileColors.length],
            kind: Value(kind),
            sortOrder: Value(count),
          ),
        );
    ctx.notifyChanged();
    return pid;
  }

  /// Kürzel aus dem Namen („Alex Beispiel“ → „AB“, „Sam“ → „SA“).
  static String shortOf(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      final p = parts.first;
      return p.substring(0, p.length < 2 ? p.length : 2).toUpperCase();
    }
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  Future<void> update(
    String id, {
    String? name,
    int? color,
    String? kind,
    bool? eatsWithFamily,
    bool? deleted,
  }) async {
    final s = ctx.stamp();
    await (db.update(db.profiles)..where((t) => t.id.equals(id))).write(
      ProfilesCompanion(
        name: name == null ? const Value.absent() : Value(name.trim()),
        short: name == null ? const Value.absent() : Value(shortOf(name)),
        color: color == null ? const Value.absent() : Value(color),
        kind: kind == null ? const Value.absent() : Value(kind),
        eatsWithFamily: eatsWithFamily == null
            ? const Value.absent()
            : Value(eatsWithFamily),
        deleted: deleted == null ? const Value.absent() : Value(deleted),
        updatedAt: Value(s.updatedAt),
        seq: Value(s.seq),
      ),
    );
    ctx.notifyChanged();
  }

  Future<void> saveDiet(String profileId, DietProfile d) async {
    final s = ctx.stamp();
    await db
        .into(db.diets)
        .insertOnConflictUpdate(
          DietsCompanion.insert(
            id: profileId,
            updatedAt: s.updatedAt,
            seq: s.seq,
            deleted: const Value(false),
            intolerances: Value(IdList.join(d.intolerances.toList()..sort())),
            allergies: Value(IdList.join(d.allergies.toList()..sort())),
            diet: Value(d.diet.code),
            dislikes: Value(d.dislikes.join('\n')),
            notes: Value(d.notes),
          ),
        );
    ctx.notifyChanged();
  }
}
