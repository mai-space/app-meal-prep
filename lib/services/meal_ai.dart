import '../data/data_context.dart';
import '../domain/ai/ai_plan.dart';
import '../domain/diet/compat.dart';
import '../hub/hub_service.dart';
import '../l10n/l10n.dart';
import 'planner_service.dart';

/// Ob und wie KI gerade nutzbar ist.
enum AiAvailability {
  /// In den Einstellungen aus (Standard).
  off,

  /// Kein Familienserver verbunden.
  noServer,

  /// Server hat KI aus oder Meal Prep ist nicht freigegeben.
  notAllowed,
  ready,
}

/// KI über das Gateway des Familienservers (Standard: Gemma 4). Optional —
/// jede Funktion hat einen Weg ohne KI (Familien-Planer).
class MealAi {
  MealAi(this.ctx, this.hub, this.planner);

  final DataContext ctx;
  final HubService hub;
  final PlannerService planner;

  Future<bool> enabled() async =>
      await ctx.setting(SettingKeys.aiEnabled) == '1';

  Future<void> setEnabled(bool on) =>
      ctx.setSetting(SettingKeys.aiEnabled, on ? '1' : '0');

  Future<bool> consented() async =>
      await ctx.setting(SettingKeys.aiConsent) == '1';

  Future<void> setConsented() => ctx.setSetting(SettingKeys.aiConsent, '1');

  Future<AiAvailability> availability() async {
    if (!await enabled()) return AiAvailability.off;
    if (!hub.connected) return AiAvailability.noServer;
    try {
      final info = await hub.aiInfo();
      if (info == null) return AiAvailability.noServer;
      return info.enabled && info.allowed
          ? AiAvailability.ready
          : AiAvailability.notAllowed;
    } catch (_) {
      return AiAvailability.notAllowed;
    }
  }

  /// Wochenplan-Vorschlag. Nur auf ausdrückliche Aktion des Nutzers.
  Future<List<AiMeal>> suggestWeek({
    int days = 7,
    List<String> eaterIds = const [],
    String wish = '',
  }) async {
    final family = await planner.profiles.family();
    final eaters = eaterIds.isEmpty
        ? [
            for (final p in PlannerService.defaultEaters(family))
              Eater(p.id, p.diet),
          ]
        : [
            for (final p in family)
              if (eaterIds.contains(p.id)) Eater(p.id, p.diet),
          ];
    final all = await planner.recipes.recipes();
    final analyses = {for (final r in all) r.id: PlannerService.analysisOf(r)};
    final content = await hub.aiChat(
      AiPlan.messages(
        eaters: eaters,
        recipes: [
          for (final r in all)
            (id: r.id, title: r.title, allergens: analyses[r.id]!.allergens),
        ],
        days: days,
        german: AppLocale.current.languageCode == 'de',
        wish: wish,
      ),
      format: AiPlan.schema,
    );
    return AiPlan.parse(
      content,
      eaters: eaters,
      known: {
        for (final r in all)
          r.id: (
            title: r.title,
            ingredients: r.ingredients,
            analysis: analyses[r.id]!,
          ),
      },
      days: days,
    );
  }

  /// Vorschlag übernehmen: neue Idee wird ein Rezept (Quelle „KI“).
  Future<void> accept(
    AiMeal meal,
    DateTime day, {
    List<String> eaterIds = const [],
    required String sourceLabel,
  }) async {
    var recipeId = meal.recipeId;
    if (recipeId == null && meal.ingredients.isNotEmpty) {
      recipeId = await planner.recipes.save(
        title: meal.title,
        servings: meal.servings,
        ingredients: meal.ingredients.join('\n'),
        steps: meal.steps.join('\n\n'),
        source: sourceLabel,
        tips: meal.reason.isEmpty ? null : meal.reason,
      );
    }
    await planner.recipes.planMeal(
      day,
      recipeId: recipeId,
      title: meal.title,
      servings: meal.servings,
      eaterIds: eaterIds,
      origin: MealOrigin.ai,
    );
  }
}
