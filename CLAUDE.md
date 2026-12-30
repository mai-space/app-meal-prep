# Meal Prep (mai-meal-prep) — Hinweise für Änderungen

Ernährung, Einkauf und Rezepte für die Familie (Flutter, Android; iOS
vorbereitet): Profile mit Unverträglichkeiten/Allergien/Ernährungsform,
Rezeptbuch, Familien-Wochenplan (regelbasiert, optional KI), Einkaufsliste
mit Abteilungs-/Ladensortierung und Spracheingabe. Lokal zuerst; Teilen
optional über den eigenen Mai Hub (`mai-space/app-hub`, E2E-verschlüsselt).
Angezeigter Name „Meal Prep“, Paket `space.mai.mai_meal_prep`, CI-Artefakt
`mai-meal-prep.apk`. UI Deutsch/Englisch nach Systemsprache.
Konzept: `project-docs/KONZEPT.md`.

## Datenschutz (Pflicht)

- Keine echten Familien-, Gesundheits- oder Ernährungsdaten ins Repo
  (Sicherungen, Exporte, Screenshots). Testdaten frei erfunden („Alex“,
  „Sam“). `.gitignore` blockt `*.maimeal`, `*.csv` — nicht aufweichen.
- Netzwerk nur zum vom Nutzer eingetragenen Hub; Release nur HTTPS
  (`network_security_config.xml`, Klartext nur localhost/Emulator).
- Kein Android-Backup (`allowBackup=false`, `data_extraction_rules.xml`),
  keine Analytics.
- Hub-Konto (`hub_account`, enthält private Schlüssel) liegt nur in der
  verschlüsselten Datenbank (`local_settings`) und nie in Sicherungen
  (`backup_service_io.dart` entfernt `hub_%`).
- KI nur nach Einwilligung (`ai_consent`) und nur über das Hub-Gateway;
  an die KI gehen Pseudonyme (`P1…`), keine Namen (`lib/domain/ai/`).

## Hub-Abgleich (`lib/hub/`)

- Protokoll: `app-hub/docs/PROTOCOL.md`, Client `mai_hub_client` (Git-Ref in
  `pubspec.yaml` und `HUB_REF` in der CI gemeinsam anheben).
- App-Name im Hub `mealprep`; Profile/Ernährung (`profiles`, `diets`) gehören
  der App `hub` (gemeinsam für alle Mai-Apps, Format § 9) — Feldnamen dort
  nie eigenmächtig ändern. Unbekannte Felder bleiben erhalten (Spalte
  `extra`); doppelte Profile einer Konto-ID: die kleinste ID gewinnt (gleiche
  Regel wie Mai Household).
- Jede lokale Änderung an geteilten Tabellen über `ctx.stamp()`
  (`updatedAt` hybride Uhr + `seq`) und `ctx.notifyChanged()`; Löschen nur als
  Grabstein (`deleted = true`). „Ungesendet“ = `updated_at > hub_pushed`.
- Neue geteilte Tabellen: `with SyncColumns`, in `appTableNames` bzw.
  `hubTableNames` und in `hub_mapping.dart` (Sammlung) aufnehmen.

## Datenbank (drift, `lib/data/app_database.dart`)

- Ab dem ersten verteilten Build: nur additive Migrationen (neue Tabellen,
  neue Spalten nullable/mit Default), `schemaVersion` +1, eigener Block
  `if (from < n)` in `onUpgrade`, Migrationstest mit Bestandsdaten.
- Enums mit gespeichertem Index nur am Ende erweitern; Allergen-/Diät-Codes
  (`lib/domain/diet/diet.dart`) nie umbenennen — sie stehen im Hub.
- Eingebaute Einträge haben feste IDs (`dep-…`, `store-…`) und
  `updatedAt = 1` — nie ändern, sonst entstehen Doppelte beim Teilen.
- Verschlüsselte Datenbank (`lib/data/connection/`, SQLite3 Multiple
  Ciphers): Dateiname `mai_meal_prep.sqlite`, Keystore-Alias
  `mai_meal_prep_db_wrap` und `db.key` in `noBackupFilesDir` nie ändern.
- Danach: `dart run build_runner build --delete-conflicting-outputs`.

## Weitere Formate

- **Sicherungen (`packages/mai_backup_format`, `.maimeal`)** — Manifest nur
  erweitern; `app` bleibt `mai_meal_prep`. Beim Restore bleiben Geräte-ID und
  Hub-Anmeldung, `hub_pushed`/`hub_rev` werden zurückgesetzt.
- **Mai Launcher (`SummaryProvider`, Authority
  `space.mai.mai_meal_prep.summary`, Spalte `json`)** — Widget-Stand nur an
  `space.mai.*`-Apps mit gleicher Signatur. Authority, Spalte und Format nie
  ändern (nur erweitern; `v` bleibt 1). Widget-Klassen
  `widgets.ShoppingWidgetProvider`/`MealsWidgetProvider` nicht umbenennen
  (der Launcher kennt sie).

## Arbeitsweise

- Regeln (Zutaten-Analyse, Verträglichkeit, Planer, KI-Antwort) sind reines
  Dart in `lib/domain/` und getestet — neue Regeln immer mit Test.
- Strings: `lib/l10n/parts/<bereich>.<de|en>.json` (neue Schlüssel anhängen),
  dann `python3 tool/merge_arb.py && flutter gen-l10n`.
- Prüfen vor jedem Commit: `flutter analyze` (sauber) und `flutter test`;
  bei Änderungen am Abgleich zusätzlich `test/hub_sync_test.dart` gegen einen
  lokalen Hub (siehe README); bei `packages/mai_backup_format` dort
  `dart analyze --fatal-infos && dart test`.
- Kein `dart format` auf ganze bestehende Dateien (erzeugt fremde Diffs).
- Kommentare im Code auf Deutsch.
