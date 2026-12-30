import 'package:drift/drift.dart';
import 'package:intl/intl.dart';

import '../data/data_context.dart';
import '../data/repositories/profile_repository.dart';
import '../domain/time/day_key.dart';
import '../services/planner_service.dart';
import '../domain/shopping/store_order.dart';
import '../features/shopping/item_sheet.dart' show itemSubtitle;
import '../l10n/l10n.dart';
import '../widgets/labels.dart';

/// Stand für die Homescreen-Widgets — ein JSON-Dokument, das die native
/// Seite ohne Flutter anzeigt.
///
/// Datumsabhängiges (was ist „heute“?) entscheidet die native Seite anhand
/// von `due`/`day` selbst, damit die Widgets auch nach Mitternacht stimmen,
/// ohne dass die App läuft. Darum enthält der Stand ein paar Tage im Voraus.
///
/// Format nur erweitern (`v` bleibt 1); die native Seite ignoriert
/// unbekannte Felder.
abstract final class WidgetSnapshot {
  static const version = 1;

  /// Tage im Voraus (Essensplan).
  static const daysAhead = 7;

  static const maxShopping = 100;

  static Future<Map<String, Object?>> build(
    DataContext ctx,
    AppLocalizations l10n, {
    DateTime? now,
  }) async {
    final t = now ?? DateTime.now();
    final today = DateTime(t.year, t.month, t.day);
    final until = DateTime(today.year, today.month, today.day + daysAhead);
    final db = ctx.db;

    final departments = await (db.select(
      db.departments,
    )..where((d) => d.deleted.equals(false))).get();
    final depById = {for (final d in departments) d.id: d};

    // Einkauf: offene Artikel in Standard-Abteilungsreihenfolge.
    final open = await (db.select(db.shoppingItems)..where(
          (i) =>
              i.deleted.equals(false) &
              i.status.isNotValue(ItemStatus.done.index),
        ))
        .get();
    int depPos(String id) => depById[id]?.sortOrder ?? 999;
    open.sort((a, b) {
      final d = depPos(a.departmentId).compareTo(depPos(b.departmentId));
      return d != 0 ? d : a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    final meals = await (db.select(db.mealPlanEntries)
          ..where(
            (m) =>
                m.deleted.equals(false) &
                m.day.isBetweenValues(
                  DayKey.of(today),
                  DayKey.of(until),
                ),
          )
          ..orderBy([(m) => OrderingTerm(expression: m.day)]))
        .get();

    // Planeinträge, die für jemanden nicht passen (für Widget/Launcher).
    final family = await ProfileRepository(ctx).family();
    final recipes = {
      for (final r in await (db.select(
        db.recipes,
      )..where((r) => r.deleted.equals(false))).get())
        r.id: r,
    };
    var conflicts = 0;
    for (final m in meals) {
      final r = recipes[m.recipeId];
      if (r == null) continue;
      final c = PlannerService.conflictsOf(
        r,
        PlannerService.eatersOf(m, family),
      );
      if (c.any((x) => x.kind.isHard)) conflicts++;
    }

    // Wochentage Mo … So in der App-Sprache (für den Essensplan).
    final weekday = DateFormat.E(l10n.localeName);
    final monday = today.subtract(Duration(days: today.weekday - 1));

    return {
      'v': version,
      'generatedAt': t.millisecondsSinceEpoch,
      'labels': {
        'shopping': l10n.tabShopping,
        'shoppingEmpty': l10n.todayShoppingEmpty,
        'notFound': l10n.storeModeNotFound,
        'meals': l10n.widgetMealsTitle,
        'mealsEmpty': l10n.widgetMealsEmpty,
        'today': l10n.tabToday,
        'tomorrow': l10n.widgetTomorrow,
        'weekdays': [
          for (var i = 0; i < 7; i++)
            weekday.format(monday.add(Duration(days: i))),
        ],
      },
      'shopping': [
        for (final i in open.take(maxShopping))
          {
            'id': i.id,
            'name': i.name,
            'detail': itemSubtitle(i, l10n),
            'department': depById[i.departmentId] == null
                ? null
                : l10n.departmentName(depById[i.departmentId]!),
            'notFound': i.status == ItemStatus.notFound.index,
          },
      ],
      'shoppingCount': open.length,
      'meals': [
        for (final m in meals)
          {
            'day': m.day,
            'title': m.title,
            'recipeId': m.recipeId,
            'servings': m.servings,
          },
      ],
      'profiles': family.length,
      'conflicts': conflicts,
    };
  }
}
