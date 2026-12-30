import 'dart:async';

import 'package:flutter/material.dart';

import '../app/services.dart';
import '../features/family/family_page.dart';
import '../features/kitchen/kitchen_page.dart';
import '../features/kitchen/recipe_detail_page.dart';
import '../features/shopping/shopping_page.dart';
import '../home_widgets/home_widgets.dart';
import '../l10n/l10n.dart';

/// Vier Bereiche: Plan · Einkauf · Rezepte · Familie.
///
/// Abgleich mit dem Familienserver läuft, solange die App im Vordergrund ist.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  int _index = 0;
  StreamSubscription<WidgetLink>? _links;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final s = context.services;
      _links = s.widgets.links.stream.listen(_openLink);
      // Erst auf dem Homescreen Abgehaktes eintragen, dann teilen.
      await s.widgets.start().catchError((_) {});
      s.hub.start();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _links?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final s = context.services;
    if (state == AppLifecycleState.resumed) {
      s.widgets.sync().catchError((_) {}).whenComplete(s.hub.start);
    } else if (state == AppLifecycleState.paused) {
      s.hub.stop();
      s.hub.sync();
      s.widgets.publish().catchError((_) {});
    }
  }

  /// Tipp auf ein Homescreen-Widget: passenden Bereich öffnen. Aktionen im
  /// Einkauf (Eingabe, Sprache) übernimmt die Einkaufsseite selbst.
  void _openLink(WidgetLink link) {
    if (!mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
    _open(link.tab);
    final recipeId = link.recipeId;
    if (recipeId != null) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              RecipeDetailPage(recipeId: recipeId, servings: link.servings),
        ),
      );
    }
  }

  void _open(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          const PlanPage(),
          const ShoppingPage(),
          const KitchenPage(),
          const FamilyPage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _open,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month),
            label: l10n.tabPlan,
          ),
          NavigationDestination(
            icon: const Icon(Icons.shopping_basket_outlined),
            selectedIcon: const Icon(Icons.shopping_basket),
            label: l10n.tabShopping,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: l10n.tabRecipes,
          ),
          NavigationDestination(
            icon: const Icon(Icons.family_restroom_outlined),
            selectedIcon: const Icon(Icons.family_restroom),
            label: l10n.tabFamily,
          ),
        ],
      ),
    );
  }
}
