import 'package:flutter_test/flutter_test.dart';
import 'package:mai_meal_prep/domain/diet/compat.dart';
import 'package:mai_meal_prep/domain/diet/diet.dart';
import 'package:mai_meal_prep/domain/diet/ingredient_analysis.dart';

Set<Allergen> _of(String ingredients, {String title = ''}) =>
    IngredientAnalysis.analyze(ingredients, title: title).allergens;

void main() {
  group('Allergen-Erkennung', () {
    test('typische Zutaten', () {
      expect(_of('250 g Weizenmehl'), contains(Allergen.gluten));
      expect(_of('500 ml Milch'), contains(Allergen.lactose));
      expect(_of('3 Eier'), contains(Allergen.egg));
      expect(_of('1 Ei'), contains(Allergen.egg));
      expect(_of('2 EL Erdnussbutter'), {Allergen.peanut});
      expect(_of('100 g gemahlene Haselnüsse'), contains(Allergen.treeNut));
      expect(_of('1 TL Senf'), contains(Allergen.mustard));
      expect(_of('200 g Lachsfilet'), contains(Allergen.fish));
      expect(_of('Garnelen'), contains(Allergen.shellfish));
      expect(_of('2 EL Sojasauce'), containsAll([Allergen.soy, Allergen.gluten]));
      expect(_of('Tahini'), contains(Allergen.sesame));
      expect(_of('1 Stange Staudensellerie'), contains(Allergen.celery));
      expect(_of('2 Äpfel'), containsAll([Allergen.fructose, Allergen.sorbitol]));
      expect(_of('3 Tomaten'), contains(Allergen.histamine));
      expect(_of('100 ml Weißwein'), containsAll([Allergen.sulphite, Allergen.histamine]));
    });

    test('Ausnahmen: pflanzlich, glutenfrei, laktosefrei, Wortteile', () {
      expect(_of('500 ml Hafermilch'), isNot(contains(Allergen.lactose)));
      expect(_of('400 ml Kokosmilch'), isEmpty);
      expect(_of('200 ml laktosefreie Milch'), isNot(contains(Allergen.lactose)));
      expect(_of('250 g Reismehl'), isEmpty);
      expect(_of('glutenfreie Nudeln'), isNot(contains(Allergen.gluten)));
      expect(_of('1 Prise Muskatnuss'), isEmpty);
      expect(_of('Kokosnuss'), isEmpty);
      expect(_of('1 Aubergine'), isNot(contains(Allergen.egg)));
      expect(_of('Veggie-Burger'), isNot(contains(Allergen.egg)));
      expect(_of('Weintrauben'), isEmpty);
      expect(_of('Zwiebeln'), isEmpty);
      // „Schwein“ enthält „wein“ — kein Sulfit.
      expect(_of('Schweinefilet'), isNot(contains(Allergen.sulphite)));
    });

    test('Englische Zutaten', () {
      expect(_of('2 cups flour'), contains(Allergen.gluten));
      expect(_of('1 cup milk'), contains(Allergen.lactose));
      expect(_of('2 eggs'), contains(Allergen.egg));
      expect(_of('1 eggplant'), isNot(contains(Allergen.egg)));
      expect(_of('peanut butter'), {Allergen.peanut});
      expect(_of('pinch of nutmeg'), isEmpty);
    });

    test('Zwischenüberschriften zählen nicht', () {
      expect(_of('Für die Milchsoße:\n1 Zwiebel'), isEmpty);
    });

    test('Korrekturen im Rezept', () {
      final a = IngredientAnalysis.analyze(
        '200 ml Milch\n1 Zwiebel',
        extraCodes: {'celery'},
        freeOf: {'lactose'},
      );
      expect(a.allergens, {Allergen.celery});
    });

    test('Ernährungsform', () {
      final vegan = IngredientAnalysis.analyze('Linsen\nKarotten\nKokosmilch');
      expect(vegan.strictestDiet, DietKind.vegan);
      final veggie = IngredientAnalysis.analyze('Nudeln\nSahne\nParmesan');
      expect(veggie.strictestDiet, DietKind.vegetarian);
      final fish = IngredientAnalysis.analyze('Lachsfilet\nReis');
      expect(fish.strictestDiet, DietKind.pescatarian);
      expect(fish.containsMeat, isFalse);
      final meat = IngredientAnalysis.analyze('500 g Hackfleisch\nTomaten');
      expect(meat.strictestDiet, DietKind.omnivore);
      final ham = IngredientAnalysis.analyze('Champignons\nKräuterseitlinge');
      expect(ham.containsMeat, isFalse);
      expect(
        IngredientAnalysis.analyze('vegane Bratwurst').containsMeat,
        isFalse,
      );
      expect(IngredientAnalysis.analyze('1 EL Honig').fits(DietKind.vegan), isFalse);
    });
  });

  group('Konflikte', () {
    final pancakes = IngredientAnalysis.analyze('250 g Mehl\n3 Eier\n500 ml Milch');

    test('Allergie, Unverträglichkeit, Ernährung, Abneigung', () {
      final eaters = [
        const Eater('alex', DietProfile()),
        const Eater('sam', DietProfile(intolerances: {'lactose'})),
        const Eater('kim', DietProfile(allergies: {'egg'})),
        const Eater('lou', DietProfile(diet: DietKind.vegan)),
        const Eater('mo', DietProfile(dislikes: ['Milch'])),
      ];
      final c = DietCompat.conflicts(
        pancakes,
        eaters,
        ingredients: '250 g Mehl\n3 Eier\n500 ml Milch',
      );
      expect(c.where((x) => x.profileId == 'alex'), isEmpty);
      expect(
        c.singleWhere((x) => x.profileId == 'sam').kind,
        ConflictKind.intolerance,
      );
      expect(c.singleWhere((x) => x.profileId == 'kim').allergen, Allergen.egg);
      expect(c.singleWhere((x) => x.profileId == 'lou').kind, ConflictKind.diet);
      final mo = c.singleWhere((x) => x.profileId == 'mo');
      expect((mo.kind, mo.kind.isHard), (ConflictKind.dislike, false));
      expect(DietCompat.hasHard(c), isTrue);
    });

    test('unbekannte Codes aus neueren Apps werden ignoriert', () {
      final c = DietCompat.conflicts(pancakes, [
        const Eater('x', DietProfile(allergies: {'kiwi_neu'})),
      ]);
      expect(c, isEmpty);
    });

    test('Familie zusammenfassen: strengste Form, alle Allergene', () {
      final all = DietProfile.combine(const [
        DietProfile(diet: DietKind.pescatarian, allergies: {'peanut'}),
        DietProfile(diet: DietKind.vegetarian, intolerances: {'lactose'}),
      ]);
      expect(all.diet, DietKind.vegetarian);
      expect(all.avoid, {Allergen.peanut, Allergen.lactose});
    });

    test('Hub-Format hin und zurück, tolerant', () {
      const d = DietProfile(
        intolerances: {'lactose'},
        allergies: {'peanut', 'tree_nut'},
        diet: DietKind.vegan,
        dislikes: ['Koriander'],
      );
      final back = DietProfile.fromHub(d.toHub());
      expect(back.avoid, {Allergen.lactose, Allergen.peanut, Allergen.treeNut});
      expect(back.diet, DietKind.vegan);
      expect(back.dislikes, ['Koriander']);
      final odd = DietProfile.fromHub({'diet': 'fruitarian', 'allergies': 'x'});
      expect(odd.diet, DietKind.omnivore);
      expect(odd.allergies, isEmpty);
    });

    test('Ersatz-Ideen gibt es für die häufigsten Fälle', () {
      expect(Substitutes.forAllergen(Allergen.lactose), isNotEmpty);
      expect(Substitutes.forAllergen(Allergen.gluten, german: false), isNotEmpty);
    });
  });
}
