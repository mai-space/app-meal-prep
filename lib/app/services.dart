import 'package:flutter/widgets.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import '../data/repositories/profile_repository.dart';
import '../data/repositories/recipe_repository.dart';
import '../data/repositories/shopping_repository.dart';
import '../home_widgets/home_widgets.dart';
import '../hub/hub_service.dart';
import '../services/meal_ai.dart';
import '../services/planner_service.dart';

/// Alle Dienste der App an einem Ort (ohne zusätzliches State-Paket).
class AppServices {
  AppServices(this.ctx, {HubService? hub})
    : profiles = ProfileRepository(ctx),
      shopping = ShoppingRepository(ctx),
      recipes = RecipeRepository(ctx),
      hub = hub ?? HubService(ctx),
      widgets = HomeWidgets(ctx) {
    planner = PlannerService(ctx, profiles, recipes);
    ai = MealAi(ctx, this.hub, planner);
  }

  final DataContext ctx;
  final ProfileRepository profiles;
  final ShoppingRepository shopping;
  final RecipeRepository recipes;
  final HubService hub;
  final HomeWidgets widgets;
  late final PlannerService planner;
  late final MealAi ai;

  AppDatabase get db => ctx.db;

  Future<void> dispose() async {
    await widgets.dispose();
    await hub.dispose();
    await ctx.dispose();
    await ctx.db.close();
  }
}

class AppScope extends InheritedWidget {
  const AppScope({super.key, required this.services, required super.child});

  final AppServices services;

  /// Dienste ändern sich nie — daher ohne Abhängigkeit (auch in
  /// `initState` nutzbar).
  static AppServices of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.services;

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      services != oldWidget.services;
}

extension AppScopeContext on BuildContext {
  AppServices get services => AppScope.of(this);
}
