import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:mai_meal_prep/data/app_database.dart';
import 'package:mai_meal_prep/data/data_context.dart';
import 'package:mai_meal_prep/data/seed.dart';

/// Frische In-Memory-Datenbank mit eingebauten Einträgen und Profil.
Future<DataContext> testContext({String name = 'Lena'}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final db = AppDatabase(NativeDatabase.memory());
  final ctx = DataContext(db);
  await ctx.load();
  await seedBuiltins(ctx);
  final s = ctx.stamp();
  await db
      .into(db.profiles)
      .insert(
        ProfilesCompanion.insert(
          id: ctx.profileId,
          updatedAt: s.updatedAt,
          seq: s.seq,
          name: name,
          color: profileColors.first,
        ),
      );
  return ctx;
}
