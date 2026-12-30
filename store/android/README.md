# Play-Store-Material — Meal Prep

Alles für den Store-Eintrag in der Play Console (Wachstum › Store-Präsenz ›
Haupt-Store-Eintrag). Deutsch ist die Standardsprache, Englisch eine
Übersetzung (über *Übersetzungen verwalten* hinzufügen).
Paket: `space.mai.mai_meal_prep`.

| Play-Console-Feld | Datei | Grenze |
|---|---|---|
| App-Name | `de/title.txt`, `en/title.txt` | 30 Zeichen |
| Kurzbeschreibung | `de/short-description.txt`, `en/…` | 80 Zeichen |
| Vollständige Beschreibung | `de/full-description.txt`, `en/…` | 4000 Zeichen |
| Versionshinweise (Release) | `de/release-notes.txt`, `en/…` | 500 Zeichen |
| Datensicherheit, Berechtigungen, Altersfreigabe | `play-console.md` | – |
| Rückfragen zu Berechtigungen | `permissions.md` | – |
| App-Symbol | *fehlt noch* (512 × 512 PNG, aus `assets/branding/logo.svg`) | – |
| Vorstellungsgrafik | *fehlt noch* (1024 × 500 PNG je Sprache) | – |
| Smartphone-Screenshots | *fehlen noch* (1080 × 1920, 2–8 Stück je Sprache) | – |

Weitere Angaben:

- **Kategorie:** Essen & Trinken (Food & Drink)
- **Kontakt-E-Mail:** joel@maispace.de
- **Entwickler:** maispace (Joël Maximilian Mai)
- **Website:** `https://mai-space.github.io/app-meal-prep/`
- **Datenschutzerklärung:** `https://mai-space.github.io/app-meal-prep/datenschutz/`
  (Englisch `…/datenschutz/#en`, `…/privacy/` leitet weiter). Die Seite liegt
  in `docs/`; dafür GitHub Pages einschalten (Settings → Pages → Branch
  `main`, Ordner `/docs`).

## Bilder

Icon, Vorstellungsgrafik und Screenshots gibt es noch nicht. Wie bei Ruf
durch und Haushalt sollen sie aus der echten App per Flutter-Widget-Test mit
frei erfundenen Beispieldaten („Alex“, „Sam“) entstehen – nie mit echten
Familien- oder Ernährungsdaten. Vorschlag für die Reihenfolge: Plan ·
Einkaufsliste · Ladenmodus · Rezept · Kochmodus · Familie/Profil mit
Allergien · Familienplan-Vorschlag · Familienserver.

Die Texte beschreiben nur, was die App tatsächlich kann. Bei neuen
Funktionen Texte, Datenschutzerklärung (`docs/datenschutz/`) und
`play-console.md` hier mitpflegen.
