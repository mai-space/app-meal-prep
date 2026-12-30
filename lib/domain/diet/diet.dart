/// Ernährungsangaben einer Person — Codes wie im Mai Hub (Protokoll § 9),
/// damit alle Mai-Apps dieselben Werte verstehen. Codes nur ergänzen, nie
/// umbenennen.
library;

/// Allergene (EU-14) und häufige Unverträglichkeiten.
enum Allergen {
  gluten,
  lactose,
  fructose,
  histamine,
  sorbitol,
  peanut,
  treeNut('tree_nut'),
  egg,
  fish,
  shellfish,
  soy,
  sesame,
  celery,
  mustard,
  lupin,
  sulphite,
  mollusc;

  const Allergen([this._code]);

  final String? _code;

  /// Code im Datenmodell und im Hub.
  String get code => _code ?? name;

  /// Typische Unverträglichkeiten (statt Allergien) — Vorauswahl im Formular.
  bool get isIntolerance =>
      this == lactose ||
      this == fructose ||
      this == histamine ||
      this == sorbitol ||
      this == gluten;

  static Allergen? fromCode(String code) {
    for (final a in values) {
      if (a.code == code) return a;
    }
    return null;
  }

  /// Unbekannte Codes (neuere App-Version) werden übersprungen.
  static Set<Allergen> parseAll(Iterable<String> codes) => {
    for (final c in codes) ?fromCode(c.trim()),
  };
}

/// Ernährungsform. Reihenfolge = wie streng (vegan am strengsten).
enum DietKind {
  omnivore,
  pescatarian,
  vegetarian,
  vegan;

  String get code => name;

  static DietKind fromCode(String? code) {
    for (final d in values) {
      if (d.code == code) return d;
    }
    return omnivore;
  }

  bool get allowsMeat => this == omnivore;
  bool get allowsFish => this == omnivore || this == pescatarian;

  /// Milch, Ei, Honig.
  bool get allowsAnimalProducts => this != vegan;
}

/// Ernährung einer Person.
class DietProfile {
  const DietProfile({
    this.intolerances = const {},
    this.allergies = const {},
    this.diet = DietKind.omnivore,
    this.dislikes = const [],
    this.notes = '',
  });

  /// Codes (siehe [Allergen.code]); unbekannte bleiben erhalten.
  final Set<String> intolerances;
  final Set<String> allergies;
  final DietKind diet;
  final List<String> dislikes;
  final String notes;

  Set<Allergen> get avoid => Allergen.parseAll({...intolerances, ...allergies});

  bool get isEmpty =>
      intolerances.isEmpty &&
      allergies.isEmpty &&
      diet == DietKind.omnivore &&
      dislikes.isEmpty;

  DietProfile copyWith({
    Set<String>? intolerances,
    Set<String>? allergies,
    DietKind? diet,
    List<String>? dislikes,
    String? notes,
  }) => DietProfile(
    intolerances: intolerances ?? this.intolerances,
    allergies: allergies ?? this.allergies,
    diet: diet ?? this.diet,
    dislikes: dislikes ?? this.dislikes,
    notes: notes ?? this.notes,
  );

  /// Format im Hub (`diet`-Sammlung, Protokoll § 9).
  Map<String, Object?> toHub() => {
    'intolerances': intolerances.toList()..sort(),
    'allergies': allergies.toList()..sort(),
    'diet': diet.code,
    'dislikes': dislikes,
    'notes': notes,
  };

  /// Tolerant lesen: fehlende oder falsche Felder = keine Angabe.
  static DietProfile fromHub(Map<String, Object?> d) {
    Set<String> codes(Object? v) =>
        v is List ? {for (final e in v) if (e is String) e} : const {};
    return DietProfile(
      intolerances: codes(d['intolerances']),
      allergies: codes(d['allergies']),
      diet: DietKind.fromCode(d['diet'] as String?),
      dislikes: d['dislikes'] is List
          ? [for (final e in d['dislikes'] as List) if (e is String) e]
          : const [],
      notes: d['notes'] is String ? d['notes'] as String : '',
    );
  }

  /// Gemeinsame Ernährung mehrerer Personen: alles, was irgendwer meiden
  /// muss, und die strengste Ernährungsform.
  static DietProfile combine(Iterable<DietProfile> all) {
    var diet = DietKind.omnivore;
    final intol = <String>{};
    final allergies = <String>{};
    final dislikes = <String>[];
    for (final d in all) {
      if (d.diet.index > diet.index) diet = d.diet;
      intol.addAll(d.intolerances);
      allergies.addAll(d.allergies);
      for (final x in d.dislikes) {
        if (!dislikes.contains(x)) dislikes.add(x);
      }
    }
    return DietProfile(
      intolerances: intol,
      allergies: allergies,
      diet: diet,
      dislikes: dislikes,
    );
  }
}
