import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mai_meal_prep/domain/ai/ai_plan.dart';
import 'package:mai_meal_prep/domain/diet/compat.dart';
import 'package:mai_meal_prep/domain/diet/diet.dart';
import 'package:mai_meal_prep/domain/diet/ingredient_analysis.dart';
import 'package:mai_meal_prep/domain/planner/family_planner.dart';

PlannerRecipe _r(
  String id,
  String ingredients, {
  bool favorite = false,
  DateTime? last,
  int? minutes,
}) => PlannerRecipe(
  id: id,
  title: id,
  ingredients: ingredients,
  analysis: IngredientAnalysis.analyze(ingredients),
  favorite: favorite,
  lastCookedAt: last,
  minutes: minutes,
);

void main() {
  final monday = DateTime(2026, 10, 12);
  final week = [for (var i = 0; i < 7; i++) monday.add(Duration(days: i))];
  final recipes = [
    _r('Pfannkuchen', '250 g Mehl\n3 Eier\n500 ml Milch'),
    _r('Linsencurry', 'Linsen\nKokosmilch\nReis'),
    _r('Gemüsepfanne', 'Brokkoli\nKarotten\nReis\nSojasauce'),
    _r('Kartoffelsuppe', 'Kartoffeln\nLauch\nGemüsebrühe'),
    _r('Lachs mit Reis', 'Lachsfilet\nReis\nZitrone'),
    _r('Bolognese', 'Hackfleisch\nTomaten\nNudeln'),
    _r('Ofengemüse', 'Kartoffeln\nPaprika\nZucchini\nOlivenöl'),
    _r('Risotto', 'Risottoreis\nParmesan\nButter\nWeißwein'),
  ];

  test('nur Rezepte, die für alle passen', () {
    final eaters = [
      const Eater('alex', DietProfile(diet: DietKind.vegetarian)),
      const Eater('sam', DietProfile(intolerances: {'lactose'})),
    ];
    final plan = FamilyPlanner.plan(
      recipes: recipes,
      eaters: eaters,
      days: week,
      today: monday,
      seed: 1,
    );
    final ids = plan.meals.map((m) => m.recipeId).toSet();
    expect(
      ids.difference({'Linsencurry', 'Gemüsepfanne', 'Kartoffelsuppe', 'Ofengemüse'}),
      isEmpty,
    );
    expect(plan.excluded.keys, containsAll(['Pfannkuchen', 'Bolognese', 'Lachs mit Reis', 'Risotto']));
    // Vier passende Rezepte für sieben Tage: wiederholt, aber nie zweimal
    // hintereinander, kein Tag leer.
    expect(plan.meals, hasLength(7));
    expect(plan.unfilled, isEmpty);
    for (var i = 1; i < plan.meals.length; i++) {
      expect(plan.meals[i].recipeId, isNot(plan.meals[i - 1].recipeId));
    }
    // Erste vier Tage ohne Wiederholung.
    expect(plan.meals.take(4).map((m) => m.recipeId).toSet(), hasLength(4));
    expect(plan.meals.first.servings, 2);
  });

  test('gleicher Seed → gleicher Plan, anderer Seed → meist anders', () {
    List<String> run(int seed) => FamilyPlanner.plan(
      recipes: recipes,
      eaters: const [Eater('a', DietProfile())],
      days: week,
      today: monday,
      seed: seed,
    ).meals.map((m) => m.recipeId).toList();
    expect(run(7), run(7));
    final variants = {for (var s = 0; s < 10; s++) run(s).join()};
    expect(variants.length, greaterThan(1));
  });

  test('ohne passendes Rezept bleiben Tage frei', () {
    final plan = FamilyPlanner.plan(
      recipes: [recipes.first],
      eaters: const [Eater('a', DietProfile(allergies: {'egg'}))],
      days: week.take(2).toList(),
      today: monday,
    );
    expect(plan.meals, isEmpty);
    expect(plan.unfilled, hasLength(2));
    expect(plan.excluded['Pfannkuchen']!.single.allergen, Allergen.egg);
  });

  test('Gewichte: Favoriten, lange nicht gekocht, schnell unter der Woche', () {
    final fav = _r('a', 'Reis', favorite: true);
    final plain = _r('b', 'Reis');
    final recent = _r('c', 'Reis', last: monday.subtract(const Duration(days: 2)));
    final quick = _r('d', 'Reis', minutes: 20);
    final slow = _r('e', 'Reis', minutes: 90);
    double w(PlannerRecipe r, DateTime day) =>
        FamilyPlanner.weight(r, const [], day, monday);
    expect(w(fav, monday), greaterThan(w(plain, monday)));
    expect(w(recent, monday), lessThan(w(plain, monday)));
    expect(w(quick, monday), greaterThan(w(slow, monday)));
    final sunday = monday.add(const Duration(days: 6));
    expect(w(slow, sunday), greaterThan(w(slow, monday)));
    final disliked = FamilyPlanner.weight(
      plain,
      const [Conflict('x', ConflictKind.dislike, detail: 'Reis')],
      monday,
      monday,
    );
    expect(disliked, lessThan(w(plain, monday)));
  });

  test('bereits geplante Rezepte kommen zuletzt dran', () {
    final plan = FamilyPlanner.plan(
      recipes: recipes.take(2).toList(),
      eaters: const [Eater('a', DietProfile())],
      days: [monday],
      today: monday,
      alreadyPlanned: {'Pfannkuchen'},
    );
    expect(plan.meals.single.recipeId, 'Linsencurry');
  });

  group('KI-Antwort', () {
    final eaters = [
      const Eater('sam', DietProfile(intolerances: {'lactose'})),
    ];
    final known = {
      'r1': (
        title: 'Linsencurry',
        ingredients: 'Linsen\nKokosmilch',
        analysis: IngredientAnalysis.analyze('Linsen\nKokosmilch'),
      ),
    };

    test('Anfrage enthält keine Namen, nur Kürzel und Codes', () {
      final m = AiPlan.messages(
        eaters: eaters,
        recipes: [(id: 'r1', title: 'Linsencurry', allergens: <Allergen>{})],
        days: 3,
        german: true,
      );
      final user = jsonDecode(m.last['content'] as String) as Map;
      expect((user['people'] as Map).keys, ['P1']);
      expect(m.last['content'], isNot(contains('sam')));
      expect(((user['people'] as Map)['P1'] as Map)['avoid'], ['lactose']);
    });

    test('Vorschläge werden geprüft, Unsinn verworfen', () {
      final content = '```json\n${jsonEncode({
        'days': [
          {'day': 0, 'recipe_id': 'r1', 'title': 'egal'},
          {
            'day': 1,
            'title': 'Käsespätzle',
            'ingredients': ['400 g Spätzle', '200 g Bergkäse'],
            'steps': ['Kochen', 'Überbacken'],
          },
          {
            'day': 2,
            'title': 'Ofenkartoffeln',
            'ingredients': ['1 kg Kartoffeln', 'Rosmarin'],
          },
          {'day': 2, 'title': 'doppelt'},
          {'day': 9, 'title': 'außerhalb'},
          'Unsinn',
        ],
      })}\n```';
      final meals = AiPlan.parse(content, eaters: eaters, known: known, days: 3);
      expect(meals.map((m) => m.title), [
        'Linsencurry',
        'Käsespätzle',
        'Ofenkartoffeln',
      ]);
      expect(meals[0].recipeId, 'r1');
      expect(meals[0].safe, isTrue);
      expect(meals[1].safe, isFalse); // Käse → Laktose
      expect(meals[2].isNew && meals[2].safe, isTrue);
    });

    test('kaputtes JSON → keine Vorschläge', () {
      expect(AiPlan.parse('Hallo!', eaters: eaters, known: known, days: 3), isEmpty);
      expect(AiPlan.parse('{"x":1}', eaters: eaters, known: known, days: 3), isEmpty);
    });
  });
}
