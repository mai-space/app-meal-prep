# Play Console – Meal Prep

Paket `space.mai.mai_meal_prep` · Repo `app-meal-prep` · Stand 30.12.2026

> Keine Rechtsberatung. Die Antworten beruhen auf dem Code im Repo (Manifest,
> Gradle, Dart/Kotlin) zum heutigen Stand. Ändert sich die App, prüfe sie neu.
> Die Fragen und Optionen in der Play Console benennt Google gelegentlich um;
> ordne sie sinngemäß zu.

## 1. Datenschutzerklärung (App-Inhalte → Datenschutzerklärung)

- URL: `https://mai-space.github.io/app-meal-prep/datenschutz/`
  (Englisch: `…/datenschutz/#en`; `…/privacy/` leitet weiter)
- Quelle: `docs/datenschutz/index.html`. Vorher GitHub Pages einschalten
  (Settings → Pages → Branch `main`, Ordner `/docs`), sonst ist die URL leer.

## 2. Data safety (App-Inhalte → Datensicherheit)

Die App hat keinen Server des Entwicklers. Der QR-Scanner (`mobile_scanner`,
gebündeltes Google ML Kit Barcode-Scanning) sendet aber technische
Diagnosedaten an Google. Die muss man angeben – gleiche Lage wie bei Haushalt.

### Datenerhebung und Sicherheit

| Frage | Antwort |
|---|---|
| Erhebt oder teilt deine App erforderliche Nutzerdatentypen? | **Ja** |
| Werden alle erhobenen Nutzerdaten bei der Übertragung verschlüsselt? | **Ja** (ML Kit: HTTPS; Familienserver im Release nur HTTPS) |
| Kontoerstellung | **Die App erlaubt keine Kontoerstellung** (das Hub-Konto entsteht auf dem eigenen Server des Nutzers, nicht bei dir) |
| Können Nutzer die Löschung ihrer Daten beantragen? | **Nein** – du hast keine Nutzerdaten; App-Daten löscht der Nutzer selbst |

### Datentypen

| Datentyp (Play-Kategorie) | Erhoben | Geteilt | Nur flüchtig verarbeitet | Erforderlich/optional | Zwecke |
|---|---|---|---|---|---|
| App-Informationen und -Leistung → **Diagnosedaten** | Ja | Nein | Nein | Erforderlich | Analysen |
| Geräte- oder andere IDs → **Geräte- oder andere IDs** | Ja | Nein | Nein | Erforderlich | Analysen |
| Audio → **Sprach- oder Tonaufnahmen** (vorsichtige Variante, siehe unten) | Ja | Nein | **Ja** | Optional | App-Funktionen |

Warum so: Laut Googles ML-Kit-Offenlegung
(https://developers.google.com/ml-kit/android-data-disclosure) sendet ML Kit
Geräteinfos, Paketname/Version, Leistungswerte, Fehlercodes und eine
Installations- bzw. Gerätekennung „for diagnostics and usage analytics“ per
HTTPS, ohne Weitergabe an Dritte. Google ist hier dein Dienstleister, daher
„Geteilt: Nein“. „Erforderlich“, weil der Nutzer die Übertragung nicht
abschalten kann, wenn er den Scanner nutzt (vorsichtige Wahl).

### Ermessensfragen und was nicht anzugeben ist

- **Spracheingabe → Audio**: Die App nutzt den Spracherkennungsdienst von
  Android und fragt zuerst nach Erkennung auf dem Gerät. Klappt das nicht,
  versucht sie die Standard-Erkennung, die online laufen kann
  (`lib/features/shopping/voice_sheet.dart`, `_start(onDevice: false)`).
  Die Aufnahme verarbeitet dann der Systemdienst, nicht die App. Empfehlung
  wie bei Haushalt: vorsichtig angeben (Zeile oben), weil Google bei Audio
  genau hinschaut.
- **Familienserver (Mai Hub)**: Server des Nutzers bzw. seiner Familie, vom
  Nutzer selbst eingetragen, Inhalte Ende-zu-Ende-verschlüsselt; weder du
  noch Dritte bekommen sie. Daher „nicht erhoben“.
- **KI-Wochenplan**: geht nur an das KI-Gateway desselben, selbst
  betriebenen Servers (Standard: Gemma 4 lokal über Ollama), nur auf
  ausdrückliches Tippen, nach Einwilligung, mit Kürzeln statt Namen. Kein
  Entwickler- oder Drittanbieterserver → „nicht erhoben“. Ermessensfrage:
  Die Anfrage enthält Allergie-/Unverträglichkeitscodes (Gesundheitsdaten)
  im Klartext an den Server des Nutzers. Wer ganz vorsichtig sein will, gibt
  „Gesundheit und Fitness → Gesundheitsinformationen“ an: erhoben, nicht
  geteilt, nur flüchtig verarbeitet, optional, Zweck „App-Funktionen“.
  Meine Empfehlung bleibt „Nein“, weil der Server dem Nutzer selbst gehört.
- **Kamera**: nur Live-Erkennung des QR-Codes, keine Bilder.
- **Profile, Ernährungsangaben, Rezepte, Einkaufsliste**: nur lokal bzw.
  Ende-zu-Ende-verschlüsselt auf dem eigenen Server.
- **Lokale Speicherung**: Datenbank verschlüsselt (SQLite3 Multiple Ciphers,
  Schlüssel im Android Keystore), kein Cloud-Backup, kein Gerätetransfer
  (`allowBackup=false`, `data_extraction_rules.xml`).
- **Sicherung (`.maimeal`)**: nur auf Wunsch, mit dem Passwort des Nutzers
  verschlüsselt, an einen vom Nutzer gewählten Ort – keine Erhebung.
- **Mai Launcher (`SummaryProvider`)**: Widget-Stand nur an Mai-Apps mit
  gleicher Signatur auf demselben Gerät – verlässt das Gerät nicht.

## 3. Gesundheits-Apps

„Meine App hat keine Gesundheitsfunktionen“ wählen. Die App speichert zwar
Allergien und Unverträglichkeiten, aber nur als Filter für Rezepte und
Einkauf, ohne medizinische Aussagen. Falls Google nachfragt: Kategorie
„Ernährung und Gewichtskontrolle“ ist die nächstliegende; dann ebenfalls
„keine medizinische Funktion“.

## 4. Erklärungen zu Berechtigungen

`INTERNET`, `CAMERA`, `RECORD_AUDIO`: keine eigene Erklärung nötig.
Begründungstexte für Rückfragen stehen in `permissions.md`. Die Kamera- und
Mikrofon-Abfrage kommt erst beim Tippen auf „Einladung scannen“ bzw. das
Mikrofon.

## 5. Altersfreigabe (IARC-Fragebogen)

- Kategorie: **Alle anderen App-Typen** (bzw. Lifestyle/Essen & Trinken)
- Gewalt, Sexualität, Sprache, Drogen, Glücksspiel, Horror: **Nein**
  (Alkohol als Rezeptzutat ist keine Darstellung von Drogenkonsum)
- Nutzer interagieren oder tauschen Inhalte aus: **Ja** ist die vorsichtige
  Antwort, weil Familienmitglieder über den eigenen Server gemeinsame Listen
  und Rezepte sehen. Sonst „Nein“, weil es nur die eigene Familie ist.
- Teilt den Standort: **Nein** · Digitale Käufe: **Nein**
- Erwartetes Ergebnis: USK 0 / PEGI 3

## 6. KI-generierte Inhalte

Googles Richtlinie zu KI-generierten Inhalten verlangt eine Möglichkeit, anstößige
Antworten in der App zu melden. Die KI läuft hier auf dem eigenen Server
des Nutzers und schlägt nur Rezepte vor, die der Nutzer übernimmt oder
verwirft. Eine Meldefunktion gibt es noch nicht – das ist das größte
Ablehnungsrisiko (wie bei Ärzte). Kleinste Lösung: im KI-Vorschlag ein
„Problem melden“, das eine E-Mail an joel@maispace.de vorbereitet.

## Weitere App-Inhalte (für alle Mai-Apps gleich)

| Abschnitt | Antwort |
|---|---|
| Werbung | Nein, die App enthält keine Werbung |
| App-Zugriff | Alle Funktionen sind ohne Zugangsdaten verfügbar (kein Konto). Familienserver und KI sind optional und brauchen einen eigenen Server; für das Review nicht nötig |
| Werbe-ID | Nein. Vorher im Release-APK prüfen, dass `com.google.android.gms.permission.AD_ID` nicht drin ist: `aapt2 dump permissions app-release.apk` |
| Nachrichten-App | Nein |
| Behörden-App | Nein |
| COVID-19 | Nein bzw. nicht zutreffend |
| Zielgruppe | 18 und älter empfohlen (hält dich aus den Familien-Richtlinien heraus). „Spricht die App Kinder an?“: Nein – Kinderprofile legen Eltern an |
