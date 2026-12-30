import '../data/app_database.dart';
import '../data/data_context.dart';
import '../data/repositories/profile_repository.dart';
import '../data/repositories/recipe_repository.dart';
import '../domain/diet/compat.dart';
import '../domain/diet/ingredient_analysis.dart';
import '../domain/planner/family_planner.dart';
import '../domain/time/day_key.dart';

/// Herkunft eines Eintrags im Wochenplan (`MealPlanEntries.origin`).
abstract final class MealOrigin {
  static const manual = 0;
  static const planner = 1;
  static const ai = 2;
}

/// Verbindet den Familien-Planer (reine Logik) mit der Datenbank.
class PlannerService {
  PlannerService(this.ctx, this.profiles, this.recipes);

  final DataContext ctx;
  final ProfileRepository profiles;
  final RecipeRepository recipes;

  static RecipeAnalysis analysisOf(Recipe r) => IngredientAnalysis.analyze(
    r.ingredients,
    title: r.title,
    extraCodes: IdList.parse(r.allergens).toSet(),
    freeOf: IdList.parse(r.freeOf).toSet(),
  );

  static PlannerRecipe toPlanner(Recipe r) => PlannerRecipe(
    id: r.id,
    title: r.title,
    ingredients: r.ingredients,
    analysis: analysisOf(r),
    servings: r.servings,
    minutes: r.prepMinutes == null && r.cookMinutes == null
        ? null
        : (r.prepMinutes ?? 0) + (r.cookMinutes ?? 0),
    favorite: r.favorite,
    lastCookedAt: r.lastCookedAt == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(r.lastCookedAt!),
  );

  /// Standard-Essende: alle Personen, die normalerweise mitessen (keine
  /// Haustiere).
  static List<ProfileWithDiet> defaultEaters(List<ProfileWithDiet> family) =>
      family
          .where((p) => p.profile.eatsWithFamily && p.profile.kind != 'pet')
          .toList();

  /// Essende eines Plan-Eintrags (leer = Standard).
  static List<Eater> eatersOf(
    MealPlanEntry? entry,
    List<ProfileWithDiet> family,
  ) {
    final ids = entry == null ? const <String>[] : IdList.parse(entry.eaterIds);
    final chosen = ids.isEmpty
        ? defaultEaters(family)
        : family.where((p) => ids.contains(p.id)).toList();
    return [for (final p in chosen) Eater(p.id, p.diet)];
  }

  /// Konflikte eines Rezepts mit den Essenden.
  static List<Conflict> conflictsOf(Recipe r, List<Eater> eaters) =>
      DietCompat.conflicts(
        analysisOf(r),
        eaters,
        ingredients: r.ingredients,
        title: r.title,
      );

  /// Vorschlag für [days] Tage ab [start]. Bereits geplante Tage bleiben.
  Future<PlanResult> propose({
    required DateTime start,
    int days = 7,
    List<String> eaterIds = const [],
    int seed = 0,
    DateTime? today,
  }) async {
    final family = await profiles.family();
    final eaters = eaterIds.isEmpty
        ? [for (final p in defaultEaters(family)) Eater(p.id, p.diet)]
        : [
            for (final p in family)
              if (eaterIds.contains(p.id)) Eater(p.id, p.diet),
          ];
    final from = DateTime(start.year, start.month, start.day);
    final to = from.add(Duration(days: days - 1));
    final planned = await recipes.planBetween(from, to);
    final plannedDays = planned.map((e) => e.day).toSet();
    final freeDays = [
      for (var i = 0; i < days; i++)
        if (!plannedDays.contains(DayKey.of(from.add(Duration(days: i)))))
          from.add(Duration(days: i)),
    ];
    // Was in den letzten Tagen schon dran war, nicht gleich wiederholen.
    final recent = await recipes.planBetween(
      from.subtract(const Duration(days: FamilyPlanner.recentDays)),
      to,
    );
    final all = await recipes.recipes();
    return FamilyPlanner.plan(
      recipes: [for (final r in all) toPlanner(r)],
      eaters: eaters,
      days: freeDays,
      today: today ?? DateTime.now(),
      alreadyPlanned: {
        for (final e in recent)
          if (e.recipeId != null) e.recipeId!,
      },
      seed: seed,
    );
  }

  /// Vorschlag übernehmen.
  Future<int> apply(PlanResult plan, {List<String> eaterIds = const []}) async {
    for (final m in plan.meals) {
      await recipes.planMeal(
        m.day,
        recipeId: m.recipeId,
        title: m.title,
        servings: m.servings,
        eaterIds: eaterIds,
        origin: MealOrigin.planner,
      );
    }
    return plan.meals.length;
  }
}
