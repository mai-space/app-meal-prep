import '../domain/diet/compat.dart';
import '../domain/diet/diet.dart';
import '../l10n/l10n.dart';

/// Texte für Allergene, Ernährungsformen und Konflikte.
extension DietLabels on AppLocalizations {
  String allergenName(Allergen a) => switch (a) {
    Allergen.gluten => allergenGluten,
    Allergen.lactose => allergenLactose,
    Allergen.fructose => allergenFructose,
    Allergen.histamine => allergenHistamine,
    Allergen.sorbitol => allergenSorbitol,
    Allergen.peanut => allergenPeanut,
    Allergen.treeNut => allergenTreeNut,
    Allergen.egg => allergenEgg,
    Allergen.fish => allergenFish,
    Allergen.shellfish => allergenShellfish,
    Allergen.soy => allergenSoy,
    Allergen.sesame => allergenSesame,
    Allergen.celery => allergenCelery,
    Allergen.mustard => allergenMustard,
    Allergen.lupin => allergenLupin,
    Allergen.sulphite => allergenSulphite,
    Allergen.mollusc => allergenMollusc,
  };

  String dietName(DietKind d) => switch (d) {
    DietKind.omnivore => dietOmnivore,
    DietKind.pescatarian => dietPescatarian,
    DietKind.vegetarian => dietVegetarian,
    DietKind.vegan => dietVegan,
  };

  /// Kurzform für die Rezeptansicht („vegetarisch“, „mit Fleisch“).
  String recipeDietName(DietKind d) => switch (d) {
    DietKind.omnivore => recipeDietOmnivore,
    DietKind.pescatarian => recipeDietPescatarian,
    DietKind.vegetarian => recipeDietVegetarian,
    DietKind.vegan => recipeDietVegan,
  };

  /// Was am Konflikt stört („Laktose“, „Nicht vegetarisch“, „Koriander“).
  String conflictWhat(Conflict c) => switch (c.kind) {
    ConflictKind.allergy || ConflictKind.intolerance =>
      c.allergen == null ? '' : allergenName(c.allergen!),
    ConflictKind.diet => conflictDiet(
      dietName(DietKind.fromCode(c.detail)).toLowerCase(),
    ),
    ConflictKind.dislike => c.detail ?? '',
  };

  /// Kurze Zusammenfassung eines Profils („Vegetarisch · Laktose, Erdnuss“).
  String dietSummary(DietProfile d) {
    if (d.isEmpty) return dietNone;
    final parts = <String>[
      if (d.diet != DietKind.omnivore) dietName(d.diet),
      if (d.avoid.isNotEmpty)
        (d.avoid.toList()..sort((a, b) => a.index.compareTo(b.index)))
            .map(allergenName)
            .join(', '),
      if (d.dislikes.isNotEmpty) planSoft(d.dislikes.join(', ')),
    ];
    return parts.join(' · ');
  }
}
