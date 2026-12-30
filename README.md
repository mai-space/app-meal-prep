# Meal Prep (mai-meal-prep)

Ernährung, Einkauf und Rezepte für die ganze Familie — **lokal zuerst**,
optional über den eigenen [Mai Hub](https://github.com/mai-space/app-hub)
Ende-zu-Ende-verschlüsselt geteilt.

- **Familie & Profile:** jedes Familienmitglied (auch Kinder ohne eigenes
  Gerät) mit Unverträglichkeiten (Laktose, Fruktose, Gluten/Zöliakie …),
  Allergien (14 EU-Hauptallergene), Ernährungsform (alles, pescetarisch,
  vegetarisch, vegan) und Abneigungen. Profile und Ernährungsangaben liegen im
  Familien-Space des Hubs und sind damit in allen Mai-Apps dieselben.
- **Rezepte:** eigenes Rezeptbuch (Portionen skalieren, Tipps, Sammlungen,
  ganzes Rezept als Text einfügen, Kochmodus mit Timern). Zutaten werden auf
  Allergene und Ernährungsform geprüft; Hinweise lassen sich je Rezept
  korrigieren („enthält“/„frei von“).
- **Familienplan:** schlägt für die Woche Rezepte vor, die für alle passen,
  die mitessen — ohne harte Konflikte (Allergie, Unverträglichkeit,
  Ernährungsform), mit Abwechslung und Rücksicht auf Abneigungen. Konflikte
  im Plan werden mit Austauschvorschlag angezeigt.
- **Mit KI planen (optional):** über das KI-Gateway des Hubs (Standardmodell
  Gemma 4). Nur mit Einwilligung; an die KI gehen nur Pseudonyme (P1, P2 …),
  Ernährungsangaben und Rezepttitel. Vorschläge werden lokal noch einmal
  gegen alle Profile geprüft. Ohne KI funktioniert alles.
- **Einkauf:** eine Liste für alle, automatische Abteilungen, Läden mit
  Ladenmodus (lernt die Gang-Reihenfolge), Spracheingabe; Zutaten der Woche
  mit einem Tipp auf die Liste.
- **Homescreen-Widgets (Android):** Einkaufsliste und Essensplan, frei
  skalierbar, direkt abhaken. Der Mai Launcher liest den Stand über
  `SummaryProvider` (`space.mai.mai_meal_prep.summary`).

Konzept: [`project-docs/KONZEPT.md`](project-docs/KONZEPT.md)

## Entwicklung

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # nach Schema-Änderungen
python3 tool/merge_arb.py && flutter gen-l10n              # nach Text-Änderungen
flutter analyze
flutter test
flutter build apk --release
```

Abgleich gegen einen echten Hub (wie in der CI):

```bash
# im Repo app-hub/server
HUB_ADDR=127.0.0.1:8099 HUB_SETUP_CODE=dev HUB_DATA_DIR=/tmp/hub go run ./cmd/mai-hub
# hier
HUB_E2E_URL=http://127.0.0.1:8099 HUB_E2E_SETUP=dev flutter test test/hub_sync_test.dart
```

CI (`.github/workflows/ci.yml`) prüft, testet (auch gegen einen Hub) und
baut bei jedem Push eine Release-APK (Artefakt `mai-meal-prep-apk`, Datei
`mai-meal-prep.apk`, mit Debug-Schlüssel signiert).

## Release (Google Play)

Auf dem Standard-Branch baut die CI zusätzlich ein signiertes App-Bundle
(Artefakt `mai-meal-prep-release-aab`), sobald diese Repository-Secrets
angelegt sind: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`,
`ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`. Anleitung:
[`project-docs/RELEASE.md`](project-docs/RELEASE.md).

Store-Eintrag (Texte, Datensicherheit, Berechtigungen):
[`store/android/`](store/android/README.md). Website und
Datenschutzerklärung für GitHub Pages: [`docs/`](docs/datenschutz/index.html).
