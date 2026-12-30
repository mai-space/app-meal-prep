import '../text/normalize.dart';
import 'diet.dart';
import 'ingredient_analysis.dart';

/// Art eines Konflikts zwischen Rezept und Person.
enum ConflictKind {
  /// Allergie — darf nie auf den Teller.
  allergy,

  /// Unverträglichkeit.
  intolerance,

  /// Passt nicht zur Ernährungsform (z. B. Fleisch für Vegetarier).
  diet,

  /// Mag die Person nicht — weicher Konflikt.
  dislike;

  bool get isHard => this != dislike;
}

class Conflict {
  const Conflict(this.profileId, this.kind, {this.allergen, this.detail});

  final String profileId;
  final ConflictKind kind;
  final Allergen? allergen;

  /// Zutat/Abneigung bzw. Ernährungsform als Text.
  final String? detail;

  @override
  String toString() => 'Conflict($profileId, $kind, $allergen, $detail)';
}

/// Person für die Prüfung: ID + Ernährung.
class Eater {
  const Eater(this.id, this.diet);
  final String id;
  final DietProfile diet;
}

abstract final class DietCompat {
  /// Alle Konflikte eines Rezepts mit den Essenden.
  static List<Conflict> conflicts(
    RecipeAnalysis a,
    Iterable<Eater> eaters, {
    String ingredients = '',
    String title = '',
  }) {
    final out = <Conflict>[];
    final text = TextNorm.foldUmlauts(TextNorm.basic('$title\n$ingredients'));
    for (final e in eaters) {
      final d = e.diet;
      for (final code in d.allergies) {
        final al = Allergen.fromCode(code);
        if (al != null && a.allergens.contains(al)) {
          out.add(Conflict(e.id, ConflictKind.allergy, allergen: al));
        }
      }
      for (final code in d.intolerances) {
        final al = Allergen.fromCode(code);
        if (al != null &&
            a.allergens.contains(al) &&
            !d.allergies.contains(code)) {
          out.add(Conflict(e.id, ConflictKind.intolerance, allergen: al));
        }
      }
      if (!a.fits(d.diet)) {
        out.add(Conflict(e.id, ConflictKind.diet, detail: d.diet.code));
      }
      for (final dislike in d.dislikes) {
        final k = TextNorm.foldUmlauts(TextNorm.basic(dislike));
        if (k.length >= 3 && text.contains(k)) {
          out.add(Conflict(e.id, ConflictKind.dislike, detail: dislike));
        }
      }
    }
    return out;
  }

  static bool hasHard(List<Conflict> c) => c.any((x) => x.kind.isHard);
}

/// Ersatz-Ideen, damit ein Rezept doch für alle passt (ohne KI).
abstract final class Substitutes {
  static const de = <Allergen, List<(String, String)>>{
    Allergen.lactose: [
      ('Milch', 'laktosefreie Milch oder Haferdrink'),
      ('Sahne', 'laktosefreie Sahne oder Hafercuisine'),
      ('Butter', 'Margarine oder laktosefreie Butter'),
      ('Käse', 'laktosefreier Käse (Hartkäse ist oft von Natur aus laktosefrei)'),
      ('Joghurt', 'laktosefreier Joghurt oder Sojajoghurt'),
    ],
    Allergen.gluten: [
      ('Mehl', 'glutenfreie Mehlmischung'),
      ('Nudeln', 'glutenfreie Nudeln (Reis, Mais, Linsen)'),
      ('Brot', 'glutenfreies Brot'),
      ('Paniermehl', 'Maisgrieß oder glutenfreies Paniermehl'),
      ('Sojasauce', 'Tamari (glutenfrei)'),
    ],
    Allergen.egg: [
      ('Ei', '1 EL Leinsamen + 3 EL Wasser je Ei (zum Binden)'),
      ('Mayonnaise', 'vegane Mayonnaise'),
    ],
    Allergen.treeNut: [
      ('Nüsse', 'Sonnenblumen- oder Kürbiskerne'),
    ],
    Allergen.peanut: [
      ('Erdnüsse', 'Sonnenblumenkerne, Erdnussbutter → Sonnenblumenmus'),
    ],
    Allergen.soy: [
      ('Sojasauce', 'Kokos-Aminos'),
      ('Tofu', 'Kichererbsen oder Paneer'),
    ],
    Allergen.fructose: [
      ('Honig', 'Reissirup oder Traubenzucker'),
      ('Apfel', 'Banane oder Beeren in kleinen Mengen'),
    ],
  };

  static const en = <Allergen, List<(String, String)>>{
    Allergen.lactose: [
      ('milk', 'lactose-free milk or oat drink'),
      ('cream', 'lactose-free cream or oat cream'),
      ('butter', 'margarine or lactose-free butter'),
      ('cheese', 'lactose-free cheese (aged hard cheese is often naturally lactose-free)'),
      ('yogurt', 'lactose-free or soy yogurt'),
    ],
    Allergen.gluten: [
      ('flour', 'gluten-free flour blend'),
      ('pasta', 'gluten-free pasta (rice, corn, lentil)'),
      ('bread', 'gluten-free bread'),
      ('breadcrumbs', 'polenta or gluten-free breadcrumbs'),
      ('soy sauce', 'tamari (gluten-free)'),
    ],
    Allergen.egg: [
      ('egg', '1 tbsp flaxseed + 3 tbsp water per egg (for binding)'),
      ('mayonnaise', 'vegan mayonnaise'),
    ],
    Allergen.treeNut: [
      ('nuts', 'sunflower or pumpkin seeds'),
    ],
    Allergen.peanut: [
      ('peanuts', 'sunflower seeds; peanut butter → sunflower seed butter'),
    ],
    Allergen.soy: [
      ('soy sauce', 'coconut aminos'),
      ('tofu', 'chickpeas or paneer'),
    ],
    Allergen.fructose: [
      ('honey', 'rice syrup or glucose'),
      ('apple', 'banana or berries in small amounts'),
    ],
  };

  static List<(String, String)> forAllergen(Allergen a, {bool german = true}) =>
      (german ? de : en)[a] ?? const [];
}
