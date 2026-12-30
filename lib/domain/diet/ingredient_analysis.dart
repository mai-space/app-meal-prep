import 'diet.dart';

/// Was steckt in einem Rezept? Erkennung über Schlüsselwörter in den
/// Zutaten (Deutsch und Englisch). Bewusst vorsichtig: lieber einmal zu
/// viel warnen — falsche Treffer lassen sich im Rezept abwählen
/// („enthält nicht“), fehlende ergänzen.
class RecipeAnalysis {
  const RecipeAnalysis({
    required this.allergens,
    required this.containsMeat,
    required this.containsFish,
    required this.containsAnimalProducts,
    this.evidence = const {},
  });

  final Set<Allergen> allergens;
  final bool containsMeat;

  /// Fisch oder Meeresfrüchte.
  final bool containsFish;

  /// Milch, Ei, Honig, Gelatine … (nicht vegan).
  final bool containsAnimalProducts;

  /// Zutatenzeile je Fund (für „Warum?“ in der Oberfläche).
  final Map<Allergen, String> evidence;

  DietKind get strictestDiet {
    if (containsMeat) return DietKind.omnivore;
    if (containsFish) return DietKind.pescatarian;
    if (containsAnimalProducts) return DietKind.vegetarian;
    return DietKind.vegan;
  }

  bool fits(DietKind d) => d.index <= strictestDiet.index;
}

class _Rule {
  const _Rule(this.keywords, {this.unless = const [], this.words = const []});

  /// Teilwörter (auch in Zusammensetzungen: „Weizenmehl“).
  final List<String> keywords;

  /// Treffer zählt nicht, wenn eines davon in der Zeile steht.
  final List<String> unless;

  /// Nur als ganzes Wort (zu kurz für Teilwörter, z. B. „Ei“).
  final List<String> words;
}

abstract final class IngredientAnalysis {
  static String _norm(String s) => s
      .toLowerCase()
      .replaceAll('ß', 'ss')
      .replaceAll('ä', 'ae')
      .replaceAll('ö', 'oe')
      .replaceAll('ü', 'ue');

  static const _plantMilk = [
    'hafermilch',
    'mandelmilch',
    'sojamilch',
    'reismilch',
    'kokosmilch',
    'kokosnussmilch',
    'cashewmilch',
    'erbsenmilch',
    'oat milk',
    'almond milk',
    'soy milk',
    'rice milk',
    'coconut milk',
    'vegan',
    'pflanzlich',
    'plant-based',
  ];

  static const _dairy = _Rule(
    [
      'milch',
      'sahne',
      'butter',
      'kaese',
      'joghurt',
      'jogurt',
      'quark',
      'schmand',
      'creme fraiche',
      'crème fraîche',
      'mascarpone',
      'mozzarella',
      'parmesan',
      'ricotta',
      'feta',
      'gouda',
      'emmentaler',
      'frischkaese',
      'buttermilch',
      'molke',
      'ghee',
      'milk',
      'cream',
      'cheese',
      'yogurt',
      'yoghurt',
    ],
    unless: [
      ..._plantMilk,
      'laktosefrei',
      'lactose-free',
      'lactose free',
      'erdnussbutter',
      'kakaobutter',
      'peanut butter',
      'cocoa butter',
      'sojasahne',
      'hafersahne',
      'kokosmilch',
      'kokoscreme',
      'coconut cream',
    ],
  );

  static const _rules = <Allergen, _Rule>{
    Allergen.gluten: _Rule(
      [
        'weizen',
        'mehl',
        'dinkel',
        'roggen',
        'gerste',
        'gruenkern',
        'bulgur',
        'couscous',
        'seitan',
        'nudel',
        'pasta',
        'spaghetti',
        'penne',
        'fusilli',
        'tagliatelle',
        'lasagne',
        'tortellini',
        'ravioli',
        'brot',
        'broetchen',
        'toast',
        'paniermehl',
        'semmelbroesel',
        'croutons',
        'blaetterteig',
        'pizzateig',
        'muerbeteig',
        'hefeteig',
        'tortilla',
        'wrap',
        'pita',
        'baguette',
        'keks',
        'zwieback',
        'malz',
        'bier',
        'hafer',
        'sojasauce',
        'sojasosse',
        'flour',
        'wheat',
        'spelt',
        'rye',
        'barley',
        'bread',
        'noodle',
        'breadcrumb',
        'oats',
        'soy sauce',
      ],
      unless: [
        'glutenfrei',
        'gluten-free',
        'gluten free',
        'reismehl',
        'maismehl',
        'kichererbsenmehl',
        'mandelmehl',
        'kokosmehl',
        'buchweizenmehl',
        'kartoffelmehl',
        'reisnudel',
        'glasnudel',
        'maisnudel',
        'linsennudel',
        'zucchininudel',
        'rice flour',
        'rice noodle',
        'corn flour',
        'almond flour',
        'tamari',
        'maistortilla',
        'corn tortilla',
      ],
    ),
    Allergen.lactose: _dairy,
    Allergen.fructose: _Rule([
      'apfel',
      'aepfel',
      'birne',
      'mango',
      'honig',
      'agave',
      'dattel',
      'rosine',
      'feige',
      'trockenobst',
      'fruchtsaft',
      'apfelsaft',
      'wassermelone',
      'fruktose',
      'apple',
      'pear',
      'honey',
      'date',
      'raisin',
      'fig',
      'fructose',
      'juice',
    ], unless: ['apfelessig', 'cider vinegar']),
    Allergen.histamine: _Rule([
      'tomat',
      'spinat',
      'aubergine',
      'avocado',
      'sauerkraut',
      'wein',
      'balsamico',
      'essig',
      'sojasauce',
      'sojasosse',
      'parmesan',
      'salami',
      'thunfisch',
      'sardelle',
      'makrele',
      'hering',
      'kakao',
      'schokolade',
      'erdbeer',
      'tomato',
      'spinach',
      'eggplant',
      'vinegar',
      'wine',
      'tuna',
      'anchov',
      'chocolate',
      'strawberr',
    ], unless: ['weinstein', 'schwein', 'weintraube', 'weinbeere']),
    Allergen.sorbitol: _Rule([
      'pflaume',
      'zwetschge',
      'birne',
      'apfel',
      'aepfel',
      'kirsche',
      'aprikose',
      'pfirsich',
      'trockenobst',
      'sorbit',
      'plum',
      'pear',
      'apple',
      'cherr',
      'apricot',
      'peach',
    ], unless: ['apfelessig', 'cider vinegar']),
    Allergen.peanut: _Rule(['erdnuss', 'peanut']),
    Allergen.treeNut: _Rule(
      [
        'mandel',
        'haselnuss',
        'walnuss',
        'cashew',
        'pistazie',
        'pekan',
        'macadamia',
        'paranuss',
        'nuesse',
        'nuss',
        'nougat',
        'marzipan',
        'almond',
        'hazelnut',
        'walnut',
        'pistachio',
        'pecan',
        'nut',
      ],
      unless: [
        'muskatnuss',
        'muskat',
        'kokosnuss',
        'erdnuss',
        'nutmeg',
        'coconut',
        'peanut',
        'butternut',
        'nutrition',
      ],
    ),
    Allergen.egg: _Rule(
      [
        'eigelb',
        'eiweiss',
        'eiklar',
        'eier',
        'huehnerei',
        'mayonnaise',
        'mayo',
        'eiernudel',
        'egg',
        'yolk',
        'meringue',
        'baiser',
      ],
      unless: [
        'eierschwamm',
        'eggplant',
        'veggie',
        'eifrei',
        'egg-free',
        'egg free',
        'vegan',
      ],
      words: ['ei'],
    ),
    Allergen.fish: _Rule([
      'fisch',
      'lachs',
      'thunfisch',
      'kabeljau',
      'forelle',
      'hering',
      'sardelle',
      'sardine',
      'makrele',
      'seelachs',
      'dorade',
      'zander',
      'scholle',
      'fischsauce',
      'fish',
      'salmon',
      'tuna',
      'cod',
      'trout',
      'anchov',
      'mackerel',
    ]),
    Allergen.shellfish: _Rule([
      'garnele',
      'krabbe',
      'shrimp',
      'scampi',
      'hummer',
      'languste',
      'krebs',
      'prawn',
      'lobster',
      'crab',
    ]),
    Allergen.mollusc: _Rule([
      'muschel',
      'tintenfisch',
      'oktopus',
      'kalmar',
      'calamar',
      'schnecke',
      'auster',
      'squid',
      'octopus',
      'mussel',
      'clam',
      'oyster',
      'scallop',
    ]),
    Allergen.soy: _Rule([
      'soja',
      'tofu',
      'tempeh',
      'edamame',
      'miso',
      'tamari',
      'soy',
      'shoyu',
    ]),
    Allergen.sesame: _Rule(['sesam', 'tahin', 'sesame']),
    Allergen.celery: _Rule([
      'sellerie',
      'celery',
      'celeriac',
      'gemuesebruehe',
      'bruehwuerfel',
      'stock cube',
    ]),
    Allergen.mustard: _Rule(['senf', 'mustard', 'dijon']),
    Allergen.lupin: _Rule(['lupine', 'lupin']),
    Allergen.sulphite: _Rule([
      'wein',
      'sekt',
      'sulfit',
      'geschwefelt',
      'trockenobst',
      'wine',
      'sulphite',
      'sulfite',
    ], unless: ['weinstein', 'schwein', 'weintraube', 'weinbeere']),
  };

  static const _meat = _Rule(
    [
      'fleisch',
      'hack',
      'rind',
      'schwein',
      'huhn',
      'haehnchen',
      'huehnchen',
      'huehner',
      'pute',
      'truthahn',
      'speck',
      'schinken',
      'salami',
      'wurst',
      'wuerstchen',
      'chorizo',
      'lamm',
      'kalb',
      'ente',
      'gans',
      'hirsch',
      'rehruecken',
      'rehkeule',
      'wild',
      'gelatine',
      'bacon',
      'chicken',
      'beef',
      'pork',
      'sausage',
      'turkey',
      'lamb',
      'veal',
      'duck',
      'mince',
      'gelatin',
      'prosciutto',
      'pancetta',
      'steak',
      'filet',
      'schnitzel',
      'gulasch',
      'leber',
    ],
    unless: [
      'veggie',
      'vegan',
      'vegetarisch',
      'vegetarian',
      'pflanzlich',
      'plant-based',
      'gemuesebruehe',
      'wildreis',
      'wildkraeuter',
      'wild rice',
      'lachsfilet',
      'fischfilet',
      'kabeljaufilet',
      'seelachsfilet',
      'thunfischsteak',
      "lamb's lettuce",
      'lambs lettuce',
    ],
    words: ['ham', 'reh'],
  );

  static const _honeyEtc = _Rule([
    'honig',
    'honey',
    'gelatine',
    'gelatin',
    'eier',
    'eigelb',
    'eiweiss',
    'egg',
    'mayonnaise',
  ], unless: ['vegan', 'eggplant', 'veggie'], words: ['ei']);

  static bool _hits(_Rule r, String line, List<String> tokens) {
    for (final u in r.unless) {
      if (line.contains(u)) return false;
    }
    for (final k in r.keywords) {
      if (line.contains(k)) return true;
    }
    for (final w in r.words) {
      if (tokens.contains(w)) return true;
    }
    return false;
  }

  /// Zutaten (eine pro Zeile) und Titel auswerten.
  static RecipeAnalysis analyze(
    String ingredients, {
    String title = '',
    Set<String> extraCodes = const {},
    Set<String> freeOf = const {},
  }) {
    final allergens = <Allergen>{};
    final evidence = <Allergen, String>{};
    var meat = false, fish = false, animal = false;
    final lines = [
      ...ingredients.split('\n'),
      title,
    ].map((l) => l.trim()).where((l) => l.isNotEmpty && !l.endsWith(':'));
    for (final raw in lines) {
      final line = _norm(raw);
      final tokens = line.split(RegExp(r'[^a-z0-9]+'));
      for (final e in _rules.entries) {
        if (_hits(e.value, line, tokens)) {
          allergens.add(e.key);
          evidence.putIfAbsent(e.key, () => raw);
        }
      }
      if (_hits(_meat, line, tokens)) meat = true;
      if (_hits(_honeyEtc, line, tokens) || _hits(_dairy, line, tokens)) {
        animal = true;
      }
    }
    if (allergens.contains(Allergen.fish) ||
        allergens.contains(Allergen.shellfish) ||
        allergens.contains(Allergen.mollusc)) {
      fish = true;
    }
    allergens.addAll(Allergen.parseAll(extraCodes));
    allergens.removeAll(Allergen.parseAll(freeOf));
    if (allergens.contains(Allergen.lactose) ||
        allergens.contains(Allergen.egg)) {
      animal = true;
    }
    return RecipeAnalysis(
      allergens: allergens,
      containsMeat: meat,
      containsFish: fish,
      containsAnimalProducts: animal || meat || fish,
      evidence: evidence,
    );
  }
}
