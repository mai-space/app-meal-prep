import 'package:drift/drift.dart';

import 'connection/connection.dart';

part 'app_database.g.dart';

/// Spalten jeder geteilten Tabelle.
///
/// * `id` — UUID oder feste ID eingebauter Einträge (`dep-dairy`).
/// * `updatedAt` — Zeitstempel (hybride Uhr des Mai Hub:
///   `(ms << 16) | Zähler`) der letzten Änderung;
///   beim Zusammenführen gewinnt der neuere Stand (pro Zeile).
/// * `seq` — lokale, streng steigende Änderungsnummer; Geräte fragen
///   „alles nach seq X“ ab. Auch übernommene Zeilen bekommen eine neue
///   lokale seq, damit sie an Dritte weitergereicht werden.
/// * `deleted` — Grabstein statt Löschen, damit Löschungen ankommen.
/// * `hubPushed` — `updatedAt` des zuletzt mit dem Familienserver
///   abgeglichenen Stands. `updatedAt > hubPushed` = noch hochzuladen.
///   So müssen die Repositories nichts vom Server wissen.
/// * `hubRev` — zuletzt bekannte Server-Revision (`base_rev`).
/// * `hubNode` — Gerät der zuletzt übernommenen fremden Änderung.
mixin SyncColumns on Table {
  TextColumn get id => text()();
  IntColumn get updatedAt => integer()();
  IntColumn get seq => integer()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  IntColumn get hubPushed => integer().withDefault(const Constant(0))();
  IntColumn get hubRev => integer().withDefault(const Constant(0))();
  TextColumn get hubNode => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// Familie (Profile, Ernährung) — Sammlungen `profile`/`diet` im
// gemeinsamen `hub`-Bereich (Protokoll § 9)
// ---------------------------------------------------------------------------

/// Eine Person der Familie (mit oder ohne eigenes Gerät).
class Profiles extends Table with SyncColumns {
  TextColumn get name => text()();

  /// Kürzel für Chips und für KI-Anfragen (statt Namen).
  TextColumn get short => text().nullable()();
  IntColumn get color => integer()();

  /// `adult`, `child` oder `pet`.
  TextColumn get kind => text().withDefault(const Constant('adult'))();
  IntColumn get birthYear => integer().nullable()();

  /// Konto auf dem Familienserver, wenn es das eigene Profil eines Kontos ist.
  TextColumn get userId => text().nullable()();

  /// Kommagetrennte Konto-IDs, die ein verwaltetes Profil bearbeiten dürfen.
  TextColumn get managedBy => text().withDefault(const Constant(''))();

  /// Isst normalerweise mit (Standard für neue Mahlzeiten).
  BoolColumn get eatsWithFamily =>
      boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  /// Unbekannte Felder aus dem Hub (andere Mai-Apps, neuere Versionen),
  /// als JSON-Objekt; werden beim Hochladen unverändert mitgeschickt.
  TextColumn get extra => text().withDefault(const Constant('{}'))();
}

/// Ernährung je Profil. ID = Profil-ID.
class Diets extends Table with SyncColumns {
  /// Kommagetrennte Codes (`lactose`, `fructose`, …), Protokoll § 9.
  TextColumn get intolerances => text().withDefault(const Constant(''))();

  /// Kommagetrennte Codes (`peanut`, `egg`, …).
  TextColumn get allergies => text().withDefault(const Constant(''))();

  /// `omnivore`, `vegetarian`, `vegan`, `pescatarian`.
  TextColumn get diet => text().withDefault(const Constant('omnivore'))();

  /// Mag nicht (frei, eine Angabe pro Zeile).
  TextColumn get dislikes => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();

  /// Unbekannte Felder aus dem Hub (andere Mai-Apps, neuere Versionen),
  /// als JSON-Objekt; werden beim Hochladen unverändert mitgeschickt.
  TextColumn get extra => text().withDefault(const Constant('{}'))();
}

// ---------------------------------------------------------------------------
// Einkauf
// ---------------------------------------------------------------------------

class Stores extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get color => integer()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

class Departments extends Table with SyncColumns {
  /// `null` bei eingebauten Abteilungen → Name aus der Übersetzung.
  TextColumn get name => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

/// Gang-Reihenfolge je Laden. ID = `<storeId>|<departmentId>`.
class StoreDepartmentOrders extends Table with SyncColumns {
  TextColumn get storeId => text()();
  TextColumn get departmentId => text()();
  RealColumn get position => real()();
}

class ShoppingItems extends Table with SyncColumns {
  TextColumn get name => text()();

  /// `TextNorm.key(name)` — für Zusammenführen und Historie.
  TextColumn get normalized => text()();
  RealColumn get amount => real().nullable()();
  TextColumn get unit => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get departmentId => text()();

  /// Kommagetrennte Laden-IDs; leer = egal.
  TextColumn get storeIds => text().withDefault(const Constant(''))();

  /// `ItemStatus`-Index (offen, erledigt, gab's nicht).
  IntColumn get status => integer().withDefault(const Constant(0))();
  TextColumn get addedBy => text().nullable()();

  /// Herkunft, z. B. „Lasagne (Do)“, wenn aus einem Rezept.
  TextColumn get source => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get doneAt => integer().nullable()();
  TextColumn get doneStoreId => text().nullable()();
}

/// Was der Haushalt schon einmal gekauft hat. ID = normalisierter Name.
class ProductMemories extends Table with SyncColumns {
  TextColumn get name => text()();
  TextColumn get departmentId => text()();

  /// Laden-ID → Anzahl Käufe dort, als `id:n,id:n`.
  TextColumn get storeCounts => text().withDefault(const Constant(''))();
  IntColumn get usageCount => integer().withDefault(const Constant(0))();
  IntColumn get lastBoughtAt => integer().nullable()();

  /// Gleitender Mittelwert der Tage zwischen zwei Käufen.
  RealColumn get avgIntervalDays => real().nullable()();

  /// „Immer da haben“ (Vorrat) — Vorschlag, wenn lange nicht gekauft.
  BoolColumn get staple => boolean().withDefault(const Constant(false))();
}

// ---------------------------------------------------------------------------
// Küche
// ---------------------------------------------------------------------------

class Recipes extends Table with SyncColumns {
  TextColumn get title => text()();
  IntColumn get servings => integer().withDefault(const Constant(4))();
  IntColumn get prepMinutes => integer().nullable()();
  IntColumn get cookMinutes => integer().nullable()();
  IntColumn get restMinutes => integer().nullable()();

  /// 0 = keine Angabe, 1 leicht, 2 mittel, 3 anspruchsvoll.
  IntColumn get difficulty => integer().withDefault(const Constant(0))();

  /// Eine Zutat pro Zeile („200 g Mehl“), Reihenfolge der Verwendung.
  TextColumn get ingredients => text().withDefault(const Constant(''))();

  /// Schritte, durch Leerzeile getrennt.
  TextColumn get steps => text().withDefault(const Constant(''))();
  TextColumn get tips => text().nullable()();

  /// Anekdote / Familiengeschichte (steht am Ende des Rezepts).
  TextColumn get story => text().nullable()();
  TextColumn get source => text().nullable()();

  /// Kommagetrennte Schlagworte.
  TextColumn get tags => text().withDefault(const Constant(''))();

  /// Zusätzlich angegebene Allergene/Unverträglichkeiten (Codes, kommagetrennt),
  /// die die Erkennung aus den Zutaten nicht findet.
  TextColumn get allergens => text().withDefault(const Constant(''))();

  /// Codes, die die Erkennung fälschlich findet (z. B. laktosefreie Milch).
  TextColumn get freeOf => text().withDefault(const Constant(''))();

  /// Kommagetrennte Sammlungs-IDs.
  TextColumn get collectionIds => text().withDefault(const Constant(''))();
  BoolColumn get favorite => boolean().withDefault(const Constant(false))();
  TextColumn get createdBy => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get lastCookedAt => integer().nullable()();
}

class RecipeCollections extends Table with SyncColumns {
  TextColumn get name => text()();
  IntColumn get color => integer().withDefault(const Constant(0))();
}

class MealPlanEntries extends Table with SyncColumns {
  TextColumn get day => text()();
  TextColumn get recipeId => text().nullable()();
  TextColumn get title => text()();
  IntColumn get servings => integer().nullable()();
  TextColumn get cookId => text().nullable()();

  /// Wer mitisst (Profil-IDs, kommagetrennt); leer = alle, die mitessen.
  TextColumn get eaterIds => text().withDefault(const Constant(''))();

  /// `MealSlot`-Index (Abendessen, Mittag, Frühstück, Snack).
  IntColumn get slot => integer().withDefault(const Constant(0))();

  /// Herkunft: 0 von Hand, 1 Familien-Planer, 2 KI-Vorschlag.
  IntColumn get origin => integer().withDefault(const Constant(0))();
}

// ---------------------------------------------------------------------------
// Nur lokal (nicht geteilt)
// ---------------------------------------------------------------------------

class LocalSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// Bekannte Bereiche (Spaces) auf dem Familienserver und Abhol-Stand.
class HubSpaces extends Table {
  TextColumn get spaceId => text()();

  /// `mealprep` oder `hub` (Profile).
  TextColumn get app => text()();

  /// `personal` oder `family`.
  TextColumn get kind => text()();
  TextColumn get familyId => text().nullable()();
  IntColumn get cursor => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {spaceId};
}

@DriftDatabase(
  tables: [
    Profiles,
    Diets,
    Stores,
    Departments,
    StoreDepartmentOrders,
    ShoppingItems,
    ProductMemories,
    Recipes,
    RecipeCollections,
    MealPlanEntries,
    LocalSettings,
    HubSpaces,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? openAppDatabase());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _createIndexes();
    },
    // Ab Version 2: nur additive Schritte, je ein `if (from < n)`-Block.
    onUpgrade: (m, from, to) async {},
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = OFF');
    },
  );

  Future<void> _createIndexes() async {
    for (final table in syncTableNames) {
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_${table}_seq ON $table (seq)',
      );
    }
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_shopping_items_status '
      'ON shopping_items (deleted, status)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_meal_plan_entries_day '
      'ON meal_plan_entries (day)',
    );
  }

  /// SQL-Namen aller geteilten Tabellen (Reihenfolge = Sync-Reihenfolge).
  static const syncTableNames = [
    ...hubTableNames,
    ...appTableNames,
  ];

  /// Tabellen im gemeinsamen `hub`-Bereich (Profile für alle Mai-Apps).
  static const hubTableNames = ['profiles', 'diets'];

  /// Tabellen im Bereich `mealprep`.
  static const appTableNames = [
    'stores',
    'departments',
    'store_department_orders',
    'product_memories',
    'shopping_items',
    'recipe_collections',
    'recipes',
    'meal_plan_entries',
  ];
}
