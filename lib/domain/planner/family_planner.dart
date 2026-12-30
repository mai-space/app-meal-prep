import 'dart:math' as math;

import '../diet/compat.dart';
import '../diet/ingredient_analysis.dart';

/// Rezept, wie der Planer es sieht.
class PlannerRecipe {
  const PlannerRecipe({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.analysis,
    this.servings = 4,
    this.minutes,
    this.favorite = false,
    this.lastCookedAt,
  });

  final String id;
  final String title;
  final String ingredients;
  final RecipeAnalysis analysis;
  final int servings;

  /// Vorbereitung + Kochen, wenn bekannt.
  final int? minutes;
  final bool favorite;
  final DateTime? lastCookedAt;
}

/// Ein geplanter Tag.
class PlannedMeal {
  const PlannedMeal({
    required this.day,
    required this.recipeId,
    required this.title,
    required this.servings,
    this.softConflicts = const [],
  });

  final DateTime day;
  final String recipeId;
  final String title;
  final int servings;

  /// Abneigungen, die der Planer in Kauf genommen hat.
  final List<Conflict> softConflicts;
}

class PlanResult {
  const PlanResult(this.meals, this.unfilled, this.excluded);

  final List<PlannedMeal> meals;

  /// Tage ohne passendes Rezept.
  final List<DateTime> unfilled;

  /// Rezepte, die wegen Allergien/Unverträglichkeiten/Ernährung nicht in
  /// Frage kamen (ID → Konflikte) — für „Warum nicht?“.
  final Map<String, List<Conflict>> excluded;
}

/// Familien-Planer ohne KI: wählt für jeden Tag ein Rezept, das für alle
/// Essenden passt (keine Allergie, Unverträglichkeit oder Ernährungsform
/// verletzt), mit Abwechslung, Lieblingsrezepten und kurzen Rezepten unter
/// der Woche. Gleicher [seed] → gleicher Plan (testbar, „Neu würfeln“ =
/// anderer Seed).
abstract final class FamilyPlanner {
  /// Rezepte, die so kürzlich gekocht wurden, kommen selten dran.
  static const recentDays = 10;

  static PlanResult plan({
    required List<PlannerRecipe> recipes,
    required List<Eater> eaters,
    required List<DateTime> days,
    required DateTime today,
    Set<String> alreadyPlanned = const {},
    int seed = 0,
  }) {
    final rnd = math.Random(seed);
    final excluded = <String, List<Conflict>>{};
    final candidates = <PlannerRecipe, List<Conflict>>{};
    for (final r in recipes) {
      final c = DietCompat.conflicts(
        r.analysis,
        eaters,
        ingredients: r.ingredients,
        title: r.title,
      );
      if (DietCompat.hasHard(c)) {
        excluded[r.id] = c;
      } else {
        candidates[r] = c;
      }
    }

    final servings = math.max(1, eaters.length);
    final used = <String>{...alreadyPlanned};
    final meals = <PlannedMeal>[];
    final unfilled = <DateTime>[];
    for (final day in days) {
      final pool = candidates.entries
          .where((e) => !used.contains(e.key.id))
          .toList();
      // Alle schon verplant: Wiederholungen erlauben (nur nicht zweimal
      // hintereinander), statt Tage leer zu lassen.
      var choices = pool;
      if (choices.isEmpty) {
        final last = meals.isEmpty ? null : meals.last.recipeId;
        choices = candidates.entries.where((e) => e.key.id != last).toList();
        if (choices.isEmpty) choices = candidates.entries.toList();
      }
      if (choices.isEmpty) {
        unfilled.add(day);
        continue;
      }
      final weights = [
        for (final e in choices) weight(e.key, e.value, day, today),
      ];
      final pick = choices[_weighted(rnd, weights)];
      used.add(pick.key.id);
      meals.add(
        PlannedMeal(
          day: day,
          recipeId: pick.key.id,
          title: pick.key.title,
          servings: servings,
          softConflicts: pick.value,
        ),
      );
    }
    return PlanResult(meals, unfilled, excluded);
  }

  /// Gewicht eines Rezepts für einen Tag (> 0).
  static double weight(
    PlannerRecipe r,
    List<Conflict> soft,
    DateTime day,
    DateTime today,
  ) {
    var w = 1.0;
    if (r.favorite) w *= 2;
    final last = r.lastCookedAt;
    if (last == null) {
      w *= 1.3;
    } else {
      final days = today.difference(last).inDays;
      if (days < recentDays) {
        w *= 0.15;
      } else {
        w *= 1 + math.min(days / 60, 1.0);
      }
    }
    // Unter der Woche: schnelle Rezepte bevorzugen.
    final weekday = day.weekday <= DateTime.friday;
    final minutes = r.minutes;
    if (weekday && minutes != null) {
      if (minutes <= 30) w *= 1.4;
      if (minutes > 60) w *= 0.5;
    }
    for (final _ in soft) {
      w *= 0.3;
    }
    return w;
  }

  static int _weighted(math.Random rnd, List<double> weights) {
    final total = weights.fold<double>(0, (a, b) => a + b);
    var x = rnd.nextDouble() * total;
    for (var i = 0; i < weights.length; i++) {
      x -= weights[i];
      if (x <= 0) return i;
    }
    return weights.length - 1;
  }
}
