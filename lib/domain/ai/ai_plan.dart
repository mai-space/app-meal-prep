import 'dart:convert';

import '../diet/compat.dart';
import '../diet/diet.dart';
import '../diet/ingredient_analysis.dart';

/// Vorschlag der KI für einen Tag: bestehendes Rezept oder neue Idee.
class AiMeal {
  const AiMeal({
    required this.dayIndex,
    required this.title,
    this.recipeId,
    this.servings = 4,
    this.ingredients = const [],
    this.steps = const [],
    this.reason = '',
    this.conflicts = const [],
  });

  final int dayIndex;
  final String title;

  /// Gesetzt, wenn ein vorhandenes Rezept gemeint ist.
  final String? recipeId;
  final int servings;
  final List<String> ingredients;
  final List<String> steps;
  final String reason;

  /// Konflikte, die unsere eigene Prüfung trotz KI gefunden hat.
  final List<Conflict> conflicts;

  bool get isNew => recipeId == null;
  bool get safe => !DietCompat.hasHard(conflicts);
}

/// Anfrage und Auswertung für „Wochenplan mit KI“ (Gateway des
/// Familienservers, Modell standardmäßig Gemma 4).
///
/// Datensparsam: Es gehen nur Kürzel (P1, P2 …), Codes der
/// Unverträglichkeiten/Allergien, Ernährungsform, Abneigungen und die
/// Rezepttitel raus — keine Namen. Jede Antwort wird gegen die Profile
/// geprüft; die KI schlägt nur vor.
abstract final class AiPlan {
  static const schema = <String, dynamic>{
    'type': 'object',
    'properties': {
      'days': {
        'type': 'array',
        'items': {
          'type': 'object',
          'properties': {
            'day': {'type': 'integer'},
            'recipe_id': {'type': 'string'},
            'title': {'type': 'string'},
            'servings': {'type': 'integer'},
            'ingredients': {
              'type': 'array',
              'items': {'type': 'string'},
            },
            'steps': {
              'type': 'array',
              'items': {'type': 'string'},
            },
            'reason': {'type': 'string'},
          },
          'required': ['day', 'title'],
        },
      },
    },
    'required': ['days'],
  };

  static List<Map<String, dynamic>> messages({
    required List<Eater> eaters,
    required List<({String id, String title, Set<Allergen> allergens})> recipes,
    required int days,
    required bool german,
    String wish = '',
  }) {
    final people = {
      for (final (i, e) in eaters.indexed)
        'P${i + 1}': {
          'avoid': e.diet.avoid.map((a) => a.code).toList()..sort(),
          'diet': e.diet.diet.code,
          if (e.diet.dislikes.isNotEmpty) 'dislikes': e.diet.dislikes,
        },
    };
    final system = german
        ? 'Du planst Mahlzeiten für eine Familie. Jede Mahlzeit muss für ALLE '
              'Personen passen: keine Zutat aus "avoid" (Allergien und '
              'Unverträglichkeiten, Codes wie lactose, gluten, peanut, '
              'tree_nut, egg), Ernährungsform beachten (vegetarian: kein Fleisch '
              'und Fisch, vegan: keine tierischen Produkte, pescatarian: kein '
              'Fleisch). Abneigungen möglichst meiden. Bevorzuge vorhandene '
              'Rezepte (recipe_id angeben); neue Ideen mit Zutatenliste '
              '(Menge + Zutat je Eintrag, deutsch) und kurzen Schritten. '
              'Abwechslungsreich, alltagstauglich. Antworte nur mit JSON.'
        : 'You plan meals for a family. Every meal must suit ALL people: no '
              'ingredient from "avoid" (allergies and intolerances, codes like '
              'lactose, gluten, peanut, tree_nut, egg), respect the diet '
              '(vegetarian: no meat or fish, vegan: no animal products, '
              'pescatarian: no meat). Avoid dislikes where possible. Prefer '
              'existing recipes (give recipe_id); new ideas with an ingredient '
              'list (amount + ingredient per entry) and short steps. Varied and '
              'practical. Reply with JSON only.';
    final user = {
      'people': people,
      'days': days,
      'servings': eaters.length,
      'recipes': [
        for (final r in recipes.take(80))
          {
            'id': r.id,
            'title': r.title,
            if (r.allergens.isNotEmpty)
              'contains': r.allergens.map((a) => a.code).toList(),
          },
      ],
      if (wish.trim().isNotEmpty) 'wish': wish.trim(),
      'answer': 'days[] with day (0-based), recipe_id or title+ingredients+steps, reason',
    };
    return [
      {'role': 'system', 'content': system},
      {'role': 'user', 'content': jsonEncode(user)},
    ];
  }

  /// Antwort lesen und prüfen. Unlesbares wird übersprungen, nie geraten.
  static List<AiMeal> parse(
    String content, {
    required List<Eater> eaters,
    required Map<String, ({String title, String ingredients, RecipeAnalysis analysis})>
    known,
    required int days,
  }) {
    Object? json;
    try {
      json = jsonDecode(_stripFence(content));
    } on FormatException {
      return const [];
    }
    if (json is! Map || json['days'] is! List) return const [];
    final out = <AiMeal>[];
    final seenDays = <int>{};
    for (final d in json['days'] as List) {
      if (d is! Map) continue;
      final day = d['day'];
      if (day is! int || day < 0 || day >= days || !seenDays.add(day)) {
        continue;
      }
      final rid = d['recipe_id'];
      final reason = d['reason'] is String ? d['reason'] as String : '';
      if (rid is String && known.containsKey(rid)) {
        final k = known[rid]!;
        out.add(
          AiMeal(
            dayIndex: day,
            title: k.title,
            recipeId: rid,
            servings: eaters.length,
            reason: reason,
            conflicts: DietCompat.conflicts(
              k.analysis,
              eaters,
              ingredients: k.ingredients,
              title: k.title,
            ),
          ),
        );
        continue;
      }
      final title = d['title'];
      if (title is! String || title.trim().isEmpty) continue;
      List<String> strings(Object? v) => v is List
          ? [for (final e in v) if (e is String && e.trim().isNotEmpty) e.trim()]
          : const [];
      final ingredients = strings(d['ingredients']);
      final analysis = IngredientAnalysis.analyze(
        ingredients.join('\n'),
        title: title,
      );
      out.add(
        AiMeal(
          dayIndex: day,
          title: title.trim(),
          servings: d['servings'] is int ? d['servings'] as int : eaters.length,
          ingredients: ingredients,
          steps: strings(d['steps']),
          reason: reason,
          conflicts: DietCompat.conflicts(
            analysis,
            eaters,
            ingredients: ingredients.join('\n'),
            title: title,
          ),
        ),
      );
    }
    out.sort((a, b) => a.dayIndex.compareTo(b.dayIndex));
    return out;
  }

  static String _stripFence(String s) {
    final t = s.trim();
    final m = RegExp(r'^```(?:json)?\s*([\s\S]*?)\s*```$').firstMatch(t);
    return m?.group(1) ?? t;
  }
}
