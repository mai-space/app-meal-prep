# Meal Prep — Produkt- und Technikkonzept

Meal Prep kümmert sich um **Ernährung, Einkauf und Rezepte** der Familie.
Alltägliche Arbeiten (Abfuhrkalender, Wäsche, Putzen) bleiben in Mai
Household; Rezepte, Wochenplan und Einkaufsliste sind von dort hierher
umgezogen. Gleicher Stack wie die anderen Mai-Apps (Flutter, drift mit
SQLite3 Multiple Ciphers, lokale Sicherungen `mai_backup_format`).

## 1. Leitidee

Man hinterlegt einmal, wer in der Familie was **nicht verträgt, nicht darf
oder nicht mag** — danach entstehen Rezeptvorschläge, Wochenplan und
Einkaufsliste **gesammelt für alle, die mitessen**.

- **Lokal zuerst:** alles funktioniert ohne Konto, ohne Netz, ohne KI.
- **Teilen optional** über den selbst gehosteten Mai Hub (Docker), Ende-zu-
  Ende-verschlüsselt (X25519/Ed25519-Schlüssel je Konto, Space-Schlüssel je
  Familie). Der Server sieht keine Inhalte.
- **KI optional** über das KI-Gateway des Hubs (Ollama, Standard Gemma 4) —
  nur mit Einwilligung, nur Pseudonyme.
- **Profile als Standard:** auch ohne Hub gibt es von Anfang an Profile
  (das eigene plus Familienmitglieder, Kinder, Gäste).

## 2. Profile & Ernährung

| Feld | Bedeutung |
|---|---|
| Name, Kürzel, Farbe | Anzeige (Avatar) |
| Art | Erwachsene·r, Kind, Haustier (Haustiere essen nie mit) |
| Isst mit | Standard für Familienplan und Portionen |
| Allergien | 14 EU-Hauptallergene (Codes im Hub, `diet.dart`) |
| Unverträglichkeiten | Laktose, Fruktose, Histamin, Gluten (Zöliakie) … |
| Ernährungsform | alles < pescetarisch < vegetarisch < vegan |
| Abneigungen | freie Zutaten, je Zeile („Pilze“) — weicher Konflikt |

Profile (`profiles`) und Ernährungsangaben (`diets`) liegen im Hub in der
App `hub` und damit für **alle Mai-Apps gemeinsam** (Format PROTOCOL § 9).
Das eigene Profil ist über `user_id` mit dem Hub-Konto verbunden (mehrere Profile derselben Konto-ID: es bleibt die kleinste ID, wie in allen Mai-Apps); unbekannte Felder anderer Apps bleiben erhalten (`extra`); Kinder ohne
Gerät werden von einem Elternteil verwaltet (`managedBy`).

### Verträglichkeit (`lib/domain/diet/`)

- `IngredientAnalysis` erkennt in Zutaten (DE/EN) Allergene, Fleisch, Fisch
  und tierische Produkte über Schlüsselwörter mit Ausnahmen
  („Kokosmilch“ ≠ Milch, „Hafermilch“ ≠ Milch). Pro Rezept kann man
  korrigieren: „enthält“ (`allergens`) und „frei von“ (`freeOf`).
- `DietCompat` liefert je Esser Konflikte: **hart** = Allergie,
  Unverträglichkeit, Ernährungsform; **weich** = Abneigung. Zu Konflikten
  gibt es Austauschvorschläge (z. B. laktosefreie Milch, Tamari).

## 3. Rezepte

Rezepte können wie bisher selbst erfasst werden.

### 3.1 Rezept erfassen — drei Wege, alle kurz

Erkenntnis aus dem Rezept-Projekt: Der 14-Schritte-Wizard sichert Qualität,
ist aber für Familienrezepte im Alltag zu lang. Deshalb **progressive
Offenlegung**:

1. **Schnell**: Titel, Zutaten (eine pro Zeile, freier Text wie
   „200 g Mehl“ — gleicher Parser wie Sprache), Zubereitung (Absätze = Schritte).
   Alles andere optional, später ergänzbar.
2. **Foto/Scan**: Rezeptzettel oder Kochbuchseite fotografieren → OCR (ML Kit
   Texterkennung + Dokumentenscanner, beides schon im Doctor Hub) → Vorschau
   mit erkannten Zutaten/Schritten zum Korrigieren. Originalfoto bleibt am
   Rezept („Omas Handschrift“).
3. **Link-Import**: Rezept-URL teilen → schema.org-`Recipe`-JSON-LD auslesen
   (Chefkoch & Co. liefern das) → Quelle wird gespeichert.

Optionale Felder (aus dem Domänenmodell): Portionen, Zeiten (Vorbereitung /
Kochen / Ruhen), Schwierigkeit, Haushaltsgeräte, Kategorien (Herkunft,
Ernährungsart, Unverträglichkeit, Anlass, Saison — Taxonomie aus
`PPSS21_Mai_Filter_und_Kategorien.md`), Tipps & Tricks, **Anekdote**, Fotos.

### 3.2 Rezept lesen & kochen

- Kopf: Foto, Titel (dicke Schrift), Labels dünn; Zeiten/Portionen als Chips.
- **Portionen-Stepper** skaliert alle Mengen (Einheiten sinnvoll runden,
  „1,5 Eier“ → „1–2 Eier“).
- Zutaten in Verwendungsreihenfolge, gerahmte Liste (Styleguide-Erkenntnis).
- „Tipps & Tricks“ als **eingeklapptes Akkordeon** über der Anleitung.
- **Anekdote/Familiengeschichte am Ende**, deutlich als solche gestaltet.
- **Kochmodus**: Bildschirm bleibt an, ein Schritt pro Seite, große Schrift,
  Zutaten des Schritts eingeblendet, Timer aus erkannten Zeitangaben
  („20 Minuten köcheln“ → Timer-Button), Sprachbefehl „weiter“/„zurück“.
- **„Auf die Einkaufsliste“**: Bottom-Sheet mit allen Zutaten, Vorrats-
  artikel (Salz, Öl) vorab abgewählt, Haken entfernen = „haben wir“. Mengen
  werden mit bestehenden Artikeln zusammengeführt, Herkunft „für Lasagne“.

### 3.3 Organisieren

- **Sammlungen** (wichtigste Personalisierung lt. Umfrage, 100 %) mit eigenem
  Titelbild; Favoriten; Lesezeichen nur nachrangig.
- Suche über Titel, Zutaten, Tags („was kann ich mit Zucchini machen?“).
- Export als PDF / Teilen als Datei (Drucken ist selten, aber gewünscht).


## 4. Familienplan

`FamilyPlanner` (reines Dart, getestet) füllt N Tage für die gewählten Esser:

1. Rezepte mit **hartem Konflikt** für einen Esser fallen raus (mit Grund
   angezeigt: „1 Rezept passt nicht für alle“).
2. Gewichtete Zufallsauswahl, je Plan fest (Seed): Favorit ×2, noch nie
   gekocht ×1,3, in den letzten 10 Tagen gekocht ×0,15, unter der Woche
   schnelle Rezepte ×1,4 / aufwendige ×0,5, Abneigung ×0,3.
3. Keine Wiederholung, bis alle passenden Rezepte dran waren; nie zweimal
   hintereinander dasselbe.
4. Der Vorschlag ist eine Vorschau; erst „Übernehmen“ schreibt in den Plan
   (`origin = planner`). Danach: Zutaten der Woche → Einkaufsliste.

### Mit KI planen

- Verfügbar, wenn KI eingeschaltet ist, eingewilligt wurde und der Hub das
  Gateway für `mealprep` freigibt (`/v1/ai/info`, Familieneinstellung
  `ai_apps`).
- Nachricht an die KI: Esser als `P1, P2 …` mit Ernährungsangaben, bekannte
  Rezepttitel, gewünschte Tage; Antwort als JSON (`AiPlan.schema`).
- Antwort wird geprüft (`AiPlan.parse`) und **lokal erneut gegen alle
  Profile analysiert**; Konflikte werden markiert, nichts wird ungefragt
  übernommen. Neue KI-Rezepte landen mit Quelle „KI“ im Rezeptbuch.

## 5. Einkaufsliste

### 5.1 Automatische Sortierung nach Abteilung

Standard-Abteilungen (anpassbar, ergänzbar, als `intEnum`-freie Tabelle):

Obst & Gemüse · Brot & Backwaren · Kühlregal (Milch, Käse, Joghurt) ·
Fleisch & Wurst · Fisch · Tiefkühl · Nudeln, Reis & Getreide · Konserven &
Fertiges · Backen · Gewürze, Öl & Saucen · Frühstück (Müsli, Aufstrich,
Kaffee/Tee) · Süßes & Snacks · Getränke · Drogerie & Hygiene · Haushalt &
Putzmittel · Baby · Tier · Sonstiges

**Klassifikation — Kaskade, schnellste/persönlichste Quelle zuerst:**

1. **Haushalts-Historie** (wie Koffan `item_history.last_section_id`): Wurde
   „Hafermilch“ einmal nach *Kühlregal* verschoben, landet sie dort für immer.
2. **Mitgeliefertes Wörterbuch** (`assets/catalog/products.de.json`,
   ~2 000 Begriffe inkl. Synonyme, Plural, Marken-Gattungen: „Tempos“ →
   Drogerie). Normalisierung: Kleinschreibung, Umlaute, Singular
   („Tomaten“ → „tomate“), Mengen/Einheiten abgeschnitten.
3. **Fuzzy-Treffer** (Levenshtein/Teilwort: „Vollkorntoast“ → *toast*).
4. **Optional On-Device-KI** (wenn Gemma-Modell geladen, wie im Doctor Hub):
   nur für unbekannte Begriffe, Ergebnis wird in die Historie übernommen.
5. Sonst *Sonstiges* — mit dezentem Hinweis „Wohin gehört das?“ (ein Tap auf
   eine Abteilung lernt dauerhaft).

Korrektur ist **Drag & Drop** in eine andere Abteilung oder Long-Press →
Abteilung wählen. Kein Dialog beim Anlegen.

### 5.2 Supermärkte (Aldi, HIT, Rewe, Netto …)

- Läden als eigene Einträge mit Farbe/Logo-Kürzel (keine Markenlogos
  einbinden — nur Name + Farbe), vorbelegt: **Aldi, HIT, Rewe, Netto**;
  beliebig ergänzbar (Lidl, Edeka, dm, Wochenmarkt …), optional mit Filiale.
- Jeder Artikel hat **„Wo?“ = egal (Standard) oder ein/mehrere Läden**.
  „Hafermilch nur bei Rewe“ wird ebenfalls gelernt: wurde ein Artikel dreimal
  im selben Laden abgehakt, schlägt die App diesen Laden vor (als Chip, nicht
  automatisch gesetzt).
- **Pro Laden eine eigene Abteilungs-Reihenfolge** (Aldi beginnt mit Obst,
  HIT mit Getränken). Sie wird
  - initial aus einer Vorlage je Kette gesetzt und
  - **implizit gelernt**: die Reihenfolge, in der im Ladenmodus abgehakt
    wird, verschiebt die Abteilungen schrittweise (gleitender Mittelwert der
    Abhak-Position je Abteilung). Nach 2–3 Einkäufen entspricht die Liste dem
    eigenen Laufweg — ohne Einstellungsseite.
- Ansicht oben als Chip-Leiste: `Alle · Aldi 8 · HIT 3 · Rewe 5 · Netto 2`
  (Zähler = offene Artikel inkl. „egal“).

### 5.3 Ladenmodus („Ich bin bei …“)

Ein Tap auf „Einkaufen bei Aldi“:

- Liste zeigt nur Artikel für Aldi + „egal“, in Aldi-Reihenfolge.
- Display bleibt an, größere Schrift, Abhaken per Tap oder Wisch nach rechts;
  abgehakte wandern in einen eingeklappten Bereich „Im Wagen (7)“.
- Wisch nach links = **„Gab’s nicht“** (Koffan „unsicher“): Artikel bleibt
  offen und wird für den nächsten Laden markiert.
- „Fertig“ → Zusammenfassung: „3 Dinge noch offen — bei Rewe vormerken?“
- Andere Familienmitglieder sehen über den Hub-Abgleich, was schon im
  Wagen liegt, und können noch etwas ergänzen (siehe 6).
- Später: Geofence-Vorschlag „Du bist bei Netto — Liste öffnen?“ (opt-in).

### 5.4 Sprachgesteuert Einkaufsliste erstellen

**Interaktion:** Großer Mikrofon-FAB (global), Homescreen-Widget und
Quick-Settings-Kachel. Gedrückt halten = sprechen, loslassen = fertig
(alternativ Tap-Start/Auto-Stopp bei Stille).

**Beispiel:** *„Zwei Liter Milch, ein Brot, Eier und drei Paprika, und
Spülmittel bei Rewe“*

```
✓ Milch          2 l     Kühlregal
✓ Brot           1       Brot & Backwaren
✓ Eier                   Kühlregal
✓ Paprika        3       Obst & Gemüse
✓ Spülmittel             Haushalt        · Rewe
                         [Rückgängig]  (Snackbar, 8 s)
```

**Pipeline (alles auf dem Gerät):**

1. **Spracherkennung**: Android `SpeechRecognizer` mit Offline-Präferenz
   (`speech_to_text`-Plugin bzw. eigener Kanal wie die Kotlin/Swift-Kanäle im
   Doctor Hub), Sprache = Systemsprache.
2. **Zerlegung** (deterministischer Parser, getestet): Trennung an „,“,
   „und“, „sowie“, „außerdem“; Zahlwörter („zwei“, „ein halbes“), Einheiten
   (l, ml, g, kg, Packung, Dose, Bund, Flasche, Stück); Ladenerkennung
   („bei/von/im Rewe“ – gilt für den letzten oder alle Artikel, je nach
   Position); Verben ignorieren („wir brauchen noch“, „kauf mal“).
3. **Abgleich** mit offenen Artikeln: „Milch“ steht schon drauf → Menge
   erhöhen statt Duplikat.
4. **Klassifikation** nach 4.1.
5. **Bestätigung ohne Dialog**: Ergebnis animiert in die Liste, Undo-Snackbar,
   Tippen auf eine Zeile korrigiert.

Optional: Gemma (wenn installiert) als Fallback für freie Sätze
(„für Pfannkuchen fehlt noch alles“ → Rezept erkennen → Zutaten anbieten).
Später: Google-Assistant-App-Actions / Siri-Kurzbefehl „Füge Milch zur
Einkaufsliste hinzu“.


### 5.5 Weitere Einkaufs-Details

- **Schnell-Hinzufügen** per Text mit Vorschlägen aus Historie (häufigste
  zuerst, wie `SuggestionRepository`), leeres Feld zeigt „Oft gekauft“.
- **Standardartikel/Vorrat**: „Immer da haben“ (Milch, Klopapier) → Vorschlag,
  wenn lange nicht gekauft (Ø-Intervall aus Historie).
- Notiz und Menge je Artikel, Foto optional („diese Sorte“).
- Herkunft sichtbar: „für Lasagne (Do)“ bei Artikeln aus Rezepten.

---


## 6. Teilen über den Mai Hub (`lib/hub/`)

- **Verbinden:** Hub-Adresse + Einrichtungscode (erste Person) oder
  Einladungs-QR (`maihub:1/invite?…`) der Familie; weitere Geräte per Geräte-QR.
  Wiederherstellung per Wiederherstellungsschlüssel.
- **Spaces:** persönlich (`mealprep`, `hub`) und Familie (`mealprep`, `hub`).
  Ist man in einer Familie, gehen alle geteilten Tabellen in den
  Familien-Space; vorher in den persönlichen.
- **Sync:** `HubSync` (Client-Paket) mit `DriftHubAdapter`: ungesendet =
  `updated_at > hub_pushed`; Konflikte per hybrider Uhr (letzte Änderung
  gewinnt), Löschen als Grabstein. Abgleich 2 s nach jeder Änderung, alle
  5 Minuten und beim Öffnen.
- **Vertrauen:** Fingerabdrücke der Familienmitglieder werden beim Beitritt
  über die Einladung bestätigt (Pinning); geänderte Schlüssel blockieren
  bis zur Bestätigung.
- **Sicherungen** (`.maimeal`) enthalten nie die Hub-Anmeldung.

## 7. Bildschirme

Tabs: **Plan · Einkauf · Rezepte · Familie**

- *Plan:* Woche mit Mahlzeiten, Esser-Chips, Konflikt-Hinweise,
  „Familienplan“ und „Mit KI planen“.
- *Einkauf:* Liste, Läden, Ladenmodus, Spracheingabe.
- *Rezepte:* Rezeptbuch, Sammlungen, Formular, Kochmodus.
- *Familie:* Profile und Ernährung, Hub-Verbindung, KI, Läden,
  Sicherung, Über.

## 8. Offene Punkte

- Nährwerte/Kalorien und Kinderportionen.
- Vorrat („haben wir noch“) gegen die Einkaufsliste rechnen.
- Rezept aus Foto (KI mit Bild, Gateway `vision`).
