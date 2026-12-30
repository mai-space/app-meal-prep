// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get backupTitle => 'Sicherung';

  @override
  String get backupIntro =>
      'Alle Listen, Rezepte und Einstellungen verschlüsselt in einer Datei — für ein neues Handy oder zur Vorsorge. Ohne Passwort ist sie nicht lesbar.';

  @override
  String get backupCreate => 'Sichern';

  @override
  String get backupRestore => 'Wiederherstellen';

  @override
  String get backupCreated => 'Sicherung erstellt';

  @override
  String get backupFailed => 'Das hat leider nicht geklappt.';

  @override
  String get backupPassphrase => 'Passwort';

  @override
  String get backupPassphraseCreateHint =>
      'Wähle ein Passwort für die Sicherung. Ohne dieses Passwort lässt sie sich nicht wiederherstellen — gut merken!';

  @override
  String get backupPassphraseRestoreHint => 'Passwort der Sicherung';

  @override
  String get backupPassphraseRepeat => 'Passwort wiederholen';

  @override
  String get backupPassphraseMismatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get backupPassphraseTooShort => 'Mindestens 8 Zeichen';

  @override
  String get backupPick => 'Sicherung auswählen';

  @override
  String get backupReplace => 'Ersetzen';

  @override
  String get backupRestoreConfirmTitle => 'Alle Daten ersetzen?';

  @override
  String get backupRestoreConfirmText =>
      'Einkaufsliste, Rezepte und Einstellungen auf diesem Gerät werden durch die Sicherung ersetzt. Mit Familienserver gleicht sich das Gerät danach wieder ab — neuere Änderungen der anderen bleiben erhalten.';

  @override
  String backupRestored(String date) {
    return 'Sicherung vom $date wiederhergestellt';
  }

  @override
  String get backupShareSubject => 'Meal Prep-Sicherung';

  @override
  String get backupTooNew =>
      'Diese Sicherung stammt aus einer neueren App-Version. Bitte aktualisiere die App.';

  @override
  String get backupUnsupported => 'Sicherungen sind hier nicht verfügbar.';

  @override
  String get backupWrongApp => 'Das ist keine Sicherung der Meal Prep-App.';

  @override
  String get backupContinue => 'Weiter';

  @override
  String get onboardingRestore => 'Ich habe eine Sicherung';

  @override
  String get depProduce => 'Obst & Gemüse';

  @override
  String get depBakery => 'Brot & Backwaren';

  @override
  String get depDairy => 'Kühlregal';

  @override
  String get depMeat => 'Fleisch & Wurst';

  @override
  String get depFish => 'Fisch';

  @override
  String get depFrozen => 'Tiefkühl';

  @override
  String get depPasta => 'Nudeln, Reis & Getreide';

  @override
  String get depCanned => 'Konserven & Fertiges';

  @override
  String get depBaking => 'Backen';

  @override
  String get depSpices => 'Gewürze, Öl & Saucen';

  @override
  String get depBreakfast => 'Frühstück, Kaffee & Tee';

  @override
  String get depSweets => 'Süßes & Snacks';

  @override
  String get depDrinks => 'Getränke';

  @override
  String get depDrugstore => 'Drogerie & Hygiene';

  @override
  String get depHousehold => 'Haushalt & Putzmittel';

  @override
  String get depBaby => 'Baby';

  @override
  String get depPet => 'Tier';

  @override
  String get depOther => 'Sonstiges';

  @override
  String get areaGeneral => 'Ganze Wohnung';

  @override
  String get areaKitchen => 'Küche';

  @override
  String get areaBath => 'Bad';

  @override
  String get areaLiving => 'Wohnzimmer';

  @override
  String get areaBedroom => 'Schlafzimmer';

  @override
  String get areaLaundry => 'Wäsche';

  @override
  String get areaOutside => 'Draußen';

  @override
  String get tplVacuum => 'Staubsaugen';

  @override
  String get tplMop => 'Boden wischen';

  @override
  String get tplDust => 'Staub wischen';

  @override
  String get tplTrash => 'Mülleimer leeren';

  @override
  String get tplDishwasher => 'Spülmaschine ausräumen';

  @override
  String get tplFridge => 'Kühlschrank auswischen';

  @override
  String get tplStove => 'Herd & Ofen reinigen';

  @override
  String get tplBathroom => 'Bad putzen';

  @override
  String get tplTowels => 'Handtücher wechseln';

  @override
  String get tplDrain => 'Abfluss reinigen';

  @override
  String get tplBedding => 'Bettwäsche wechseln';

  @override
  String get tplLaundry => 'Wäsche waschen';

  @override
  String get tplPlants => 'Pflanzen gießen';

  @override
  String get tplGlass => 'Altglas wegbringen';

  @override
  String get tplWindows => 'Fenster putzen';

  @override
  String get wasteResidual => 'Restmüll';

  @override
  String get wasteOrganic => 'Bio';

  @override
  String get wastePaper => 'Papier';

  @override
  String get wastePackaging => 'Gelber Sack';

  @override
  String get wasteGlass => 'Glas';

  @override
  String get wasteOther => 'Sonstiges';

  @override
  String get appTitle => 'Meal Prep';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonNext => 'Weiter';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get tabToday => 'Heute';

  @override
  String get tabShopping => 'Einkauf';

  @override
  String get tabKitchen => 'Rezepte';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonUnderstood => 'Verstanden';

  @override
  String get keyUnavailableTitle => 'Daten gerade nicht lesbar';

  @override
  String get keyUnavailableText =>
      'Der Schlüssel deiner verschlüsselten Daten ist gerade nicht erreichbar. Deine Daten sind sicher — versuch es gleich noch einmal oder starte das Gerät neu.';

  @override
  String get unreadableTitle => 'Alte Daten nicht lesbar';

  @override
  String get unreadableText =>
      'Deine bisherigen Daten ließen sich auf diesem Gerät nicht mehr entschlüsseln und wurden beiseitegelegt. Teilst du den Haushalt mit anderen Geräten, kommen die gemeinsamen Listen beim nächsten Abgleich zurück.';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabRecipes => 'Rezepte';

  @override
  String get tabFamily => 'Familie';

  @override
  String get commonClose => 'Schließen';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonCopied => 'Kopiert';

  @override
  String get commonShare => 'Teilen';

  @override
  String get familyTitle => 'Familie';

  @override
  String get familyProfiles => 'Profile';

  @override
  String get familyProfilesHint =>
      'Für jede Person: Unverträglichkeiten, Allergien und was sie nicht mag. Plan und Einkaufsliste richten sich danach.';

  @override
  String memberMe(String name) {
    return '$name (ich)';
  }

  @override
  String get memberAdd => 'Person hinzufügen';

  @override
  String get memberAddHint => 'Auch ohne eigenes Handy, z. B. Kinder';

  @override
  String get memberRemove => 'Profil entfernen';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileName => 'Name';

  @override
  String get profileKind => 'Art';

  @override
  String get profileKindAdult => 'Erwachsen';

  @override
  String get profileKindChild => 'Kind';

  @override
  String get profileKindPet => 'Haustier';

  @override
  String get profileEatsWithFamily => 'Isst normalerweise mit';

  @override
  String get profileEatsWithFamilyHint =>
      'Wird beim Planen automatisch berücksichtigt';

  @override
  String get dietTitle => 'Ernährung';

  @override
  String get dietKind => 'Ernährungsform';

  @override
  String get dietOmnivore => 'Alles';

  @override
  String get dietPescatarian => 'Pescetarisch';

  @override
  String get dietVegetarian => 'Vegetarisch';

  @override
  String get dietVegan => 'Vegan';

  @override
  String get dietIntolerances => 'Unverträglichkeiten';

  @override
  String get dietAllergies => 'Allergien';

  @override
  String get dietAllergiesHint =>
      'Allergene kommen nie in den Plan — auch nicht als Vorschlag der KI.';

  @override
  String get dietDislikes => 'Mag nicht';

  @override
  String get dietDislikesHint => 'Eine Zutat pro Zeile, z. B. Koriander';

  @override
  String get dietNotes => 'Notizen';

  @override
  String get dietNone => 'Keine Einschränkungen';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenLactose => 'Laktose';

  @override
  String get allergenFructose => 'Fruktose';

  @override
  String get allergenHistamine => 'Histamin';

  @override
  String get allergenSorbitol => 'Sorbit';

  @override
  String get allergenPeanut => 'Erdnuss';

  @override
  String get allergenTreeNut => 'Schalenfrüchte (Nüsse)';

  @override
  String get allergenEgg => 'Ei';

  @override
  String get allergenFish => 'Fisch';

  @override
  String get allergenShellfish => 'Krebstiere';

  @override
  String get allergenSoy => 'Soja';

  @override
  String get allergenSesame => 'Sesam';

  @override
  String get allergenCelery => 'Sellerie';

  @override
  String get allergenMustard => 'Senf';

  @override
  String get allergenLupin => 'Lupine';

  @override
  String get allergenSulphite => 'Sulfite';

  @override
  String get allergenMollusc => 'Weichtiere';

  @override
  String get onboardingWelcome => 'Essen für die ganze Familie';

  @override
  String get onboardingIntro =>
      'Rezepte, Wochenplan und Einkaufsliste — passend zu allen Unverträglichkeiten. Alles bleibt auf deinem Gerät, teilen geht optional über euren eigenen Server.';

  @override
  String get onboardingName => 'Wie heißt du?';

  @override
  String get onboardingStart => 'Los geht’s';

  @override
  String get onboardingJoin => 'Mit Familienserver verbinden';

  @override
  String get onboardingJoinHint =>
      'Ihr habt einen eigenen Mai Hub? Dann einfach die Einladung scannen — Profile, Rezepte und Liste kommen von selbst.';

  @override
  String get onboardingStores => 'Wo kauft ihr ein?';

  @override
  String get onboardingStoresHint =>
      'Artikel lassen sich einem Laden zuordnen; im Laden siehst du sie in Gang-Reihenfolge.';

  @override
  String get onboardingStoresMore =>
      'Weitere Läden kannst du später hinzufügen.';

  @override
  String get onboardingDiet => 'Und du?';

  @override
  String get onboardingDietHint =>
      'Was verträgst du nicht, was isst du nicht? Weitere Personen legst du danach unter „Familie“ an.';

  @override
  String get onboardingFinish => 'Fertig';

  @override
  String get familyStores => 'Läden';

  @override
  String get familyAbout => 'Über die App';

  @override
  String get familyPrivacy =>
      'Alle Daten liegen verschlüsselt auf diesem Gerät. Kein Konto bei uns, keine Werbung, keine Analyse. Mit einem eigenen Familienserver (Mai Hub) wird Ende-zu-Ende verschlüsselt geteilt — der Server sieht nur Chiffrat. Nur KI-Anfragen gehen auf ausdrücklichen Wunsch im Klartext an euren Server und werden dort nicht gespeichert.';

  @override
  String get hubTitle => 'Familienserver';

  @override
  String get hubIntro =>
      'Optional: Über euren eigenen Mai Hub teilt die Familie Profile, Rezepte, Wochenplan und Einkaufsliste — Ende-zu-Ende verschlüsselt.';

  @override
  String get hubConnect => 'Verbinden';

  @override
  String get hubNotConnected =>
      'Nicht verbunden — alles bleibt auf diesem Gerät';

  @override
  String hubConnectedAs(String handle) {
    return 'Verbunden als $handle';
  }

  @override
  String hubFamily(String name) {
    return 'Familie: $name';
  }

  @override
  String get hubNoFamily => 'Noch keine Familie';

  @override
  String get hubCreateFamily => 'Familie anlegen';

  @override
  String get hubFamilyName => 'Name der Familie';

  @override
  String get hubInvite => 'Familienmitglied einladen';

  @override
  String get hubInviteIntro =>
      'Auf dem anderen Handy Meal Prep öffnen → Familie → Familienserver → „Einladung scannen“. Der Code gilt 72 Stunden und einmal.';

  @override
  String hubSecurityCode(String code) {
    return 'Sicherheitscode: $code';
  }

  @override
  String get hubSecurityCodeHint =>
      'Vergleicht den Code laut — so kann sich niemand dazwischenschalten.';

  @override
  String get hubLinkApp => 'Andere Mai-App verbinden';

  @override
  String get hubLinkAppIntro =>
      'In der anderen Mai-App (oder auf einem weiteren Gerät) „Mit bestehendem Konto“ wählen und diesen Code scannen. Gültig für kurze Zeit.';

  @override
  String get hubRecovery => 'Wiederherstellungsschlüssel';

  @override
  String get hubRecoveryIntro =>
      'Schreib ihn auf oder drucke ihn aus. Ohne ihn sind eure geteilten Daten weg, wenn alle Geräte verloren gehen.';

  @override
  String get hubSyncNow => 'Jetzt abgleichen';

  @override
  String get hubSyncing => 'Gleiche ab …';

  @override
  String hubLastSync(String time) {
    return 'Zuletzt abgeglichen: $time';
  }

  @override
  String get hubNeverSynced => 'Noch nicht abgeglichen';

  @override
  String get hubWaitingForKeys =>
      'Warte auf Freigabe durch ein Familienmitglied (passiert automatisch, sobald dessen App abgleicht).';

  @override
  String hubError(String error) {
    return 'Abgleich fehlgeschlagen: $error';
  }

  @override
  String get hubIdentityChanged =>
      'Achtung: Der Sicherheitscode eines Familienmitglieds hat sich geändert. Abgleich angehalten.';

  @override
  String get hubDisconnect => 'Verbindung trennen';

  @override
  String get hubDisconnectConfirm =>
      'Dieses Gerät gleicht danach nicht mehr ab. Alle Daten bleiben hier erhalten.';

  @override
  String get hubServer => 'Server-Adresse';

  @override
  String get hubServerHint => 'z. B. https://hub.familie.example';

  @override
  String get hubHandle => 'Benutzername';

  @override
  String get hubHandleHint => 'Kleinbuchstaben, z. B. alex';

  @override
  String get hubScanInvite => 'Einladung scannen';

  @override
  String get hubModeInvite => 'Mit Einladung';

  @override
  String get hubModeSetup => 'Neuer Server';

  @override
  String get hubModeLink => 'Bestehendes Konto';

  @override
  String get hubModeRecover => 'Wiederherstellen';

  @override
  String get hubSetupCode => 'Einrichtungscode';

  @override
  String get hubSetupCodeHint => 'Steht beim ersten Start im Log des Servers';

  @override
  String get hubLinkCode => 'Kopplungs-Link (maihub:1/link…)';

  @override
  String get hubInviteCode => 'Einladungs-Link (maihub:1/invite…)';

  @override
  String get hubRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get hubScan => 'QR-Code scannen';

  @override
  String get hubScanHint => 'Einladung oder Kopplungs-Link vom anderen Gerät';

  @override
  String get hubCheck => 'Server prüfen';

  @override
  String hubCheckOk(String version) {
    return 'Server erreichbar (Mai Hub $version)';
  }

  @override
  String get hubCheckFailed => 'Server nicht erreichbar oder kein Mai Hub';

  @override
  String get hubConnected => 'Verbunden';

  @override
  String hubFailed(String error) {
    return 'Verbinden fehlgeschlagen: $error';
  }

  @override
  String hubInviteFrom(String name) {
    return 'Einladung in die Familie „$name“';
  }

  @override
  String get hubNetworkNote =>
      'Die App verbindet sich nur mit der hier eingetragenen Adresse.';

  @override
  String get aiTitle => 'KI-Vorschläge';

  @override
  String get aiSwitch => 'KI über den Familienserver';

  @override
  String get aiSwitchHint =>
      'Wochenplan und neue Rezeptideen von eurem eigenen Sprachmodell (Standard: Gemma 4). Alles geht auch ohne KI.';

  @override
  String get aiNeedsServer =>
      'Braucht einen verbundenen Familienserver mit KI.';

  @override
  String get aiNotAllowed =>
      'Auf dem Server ist KI aus oder für Meal Prep nicht freigegeben.';

  @override
  String aiReady(String model) {
    return 'Bereit ($model)';
  }

  @override
  String get aiConsentTitle => 'Anfrage an euren Server';

  @override
  String get aiConsentText =>
      'Für den Vorschlag gehen Kürzel der Personen, ihre Unverträglichkeiten/Allergien, Ernährungsform, Abneigungen und eure Rezepttitel im Klartext an euren Familienserver. Namen werden nicht gesendet, und der Server speichert nichts davon.';

  @override
  String get aiConsentOk => 'Verstanden';

  @override
  String get kitchenRecipes => 'Rezepte';

  @override
  String get kitchenPlan => 'Wochenplan';

  @override
  String get recipeAdd => 'Rezept';

  @override
  String get recipeEdit => 'Rezept bearbeiten';

  @override
  String get recipeAll => 'Alle';

  @override
  String get recipeFavorites => 'Lieblinge';

  @override
  String get recipeFavorite => 'Liebling';

  @override
  String get recipeNewCollection => 'Sammlung';

  @override
  String get recipeSearch => 'Rezept oder Zutat suchen';

  @override
  String get recipeEmptyTitle => 'Euer Rezeptbuch';

  @override
  String get recipeEmptyMessage =>
      'Schreib eure Lieblingsrezepte auf — oder füge ein ganzes Rezept als Text ein. Familiengeschichten passen auch dazu.';

  @override
  String get recipeNoMatch => 'Nichts gefunden';

  @override
  String recipeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Portionen',
      one: '1 Portion',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsLabel => 'Portionen';

  @override
  String recipeMinutes(int count) {
    return '$count min';
  }

  @override
  String get recipeTitle => 'Name des Gerichts';

  @override
  String get recipeNeedsTitle => 'Bitte gib dem Rezept einen Namen.';

  @override
  String get recipeIngredients => 'Zutaten';

  @override
  String get recipeIngredientsHint =>
      'Eine pro Zeile, in der Reihenfolge der Verwendung:\n200 g Mehl\n2 Eier\nFür die Soße:';

  @override
  String get recipeSteps => 'Zubereitung';

  @override
  String get recipeStepsHint =>
      'Schritte durch eine Leerzeile trennen. Zeiten wie „20 Minuten“ werden im Kochmodus zum Timer.';

  @override
  String get recipeMoreDetails => 'Mehr Details (Zeiten, Tipps, Geschichte …)';

  @override
  String get recipePrep => 'Vorbereiten';

  @override
  String get recipeCook => 'Kochen';

  @override
  String get recipeRest => 'Ruhen';

  @override
  String get recipeEasy => 'Leicht';

  @override
  String get recipeMedium => 'Mittel';

  @override
  String get recipeHard => 'Anspruchsvoll';

  @override
  String get recipeTags => 'Schlagworte';

  @override
  String get recipeTagsHint => 'z. B. vegetarisch, Sommer, italienisch';

  @override
  String get recipeTips => 'Tipps & Tricks';

  @override
  String get recipeStory => 'Geschichte zum Rezept';

  @override
  String get recipeStoryHint =>
      'Woran erinnert euch das Gericht? Von wem stammt es?';

  @override
  String get recipeSource => 'Quelle';

  @override
  String recipeSourceLabel(String name) {
    return 'Quelle: $name';
  }

  @override
  String get recipePasteTitle => 'Ganzes Rezept einfügen';

  @override
  String get recipePasteHint =>
      'Text einfügen — Zutaten und Zubereitung werden automatisch erkannt.';

  @override
  String get recipePasteApply => 'Übernehmen';

  @override
  String get recipeGone => 'Dieses Rezept gibt es nicht mehr.';

  @override
  String recipeDeleted(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String get recipePlan => 'Im Wochenplan einplanen';

  @override
  String get recipeToList => 'Einkaufen';

  @override
  String get recipeCookNow => 'Kochen';

  @override
  String get recipeToListTitle => 'Was fehlt euch?';

  @override
  String get recipeToListHint =>
      'Abhaken, was ihr schon da habt. Gleiche Artikel auf der Liste werden zusammengeführt.';

  @override
  String recipeToListConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zutaten auf die Liste',
      one: '1 Zutat auf die Liste',
    );
    return '$_temp0';
  }

  @override
  String get cookStep => 'Schritt';

  @override
  String cookStepOf(int a, int b) {
    return '$a / $b';
  }

  @override
  String get cookBack => 'Zurück';

  @override
  String get cookNext => 'Weiter';

  @override
  String get cookFinish => 'Guten Appetit!';

  @override
  String get planAdd => 'Gericht einplanen';

  @override
  String planAdded(String name) {
    return '„$name“ eingeplant';
  }

  @override
  String planFreeText(String name) {
    return '„$name“ eintragen';
  }

  @override
  String get planPickHint => 'Rezept suchen oder z. B. „Pizza bestellen“';

  @override
  String get planToday => 'Heute';

  @override
  String get planWeekToList => 'Zutaten der Woche einkaufen';

  @override
  String get planWeekSource => 'Wochenplan';

  @override
  String get planNothingToBuy =>
      'In dieser Woche sind keine Rezepte eingeplant.';

  @override
  String get todayMeal => 'Heute gibt’s';

  @override
  String get todayShoppingEmpty => 'Einkaufsliste ist leer';

  @override
  String get planFamily => 'Familienplan';

  @override
  String get planFamilyHint =>
      'Füllt freie Tage mit Rezepten, die für alle passen';

  @override
  String get planWithAi => 'Mit KI planen';

  @override
  String get planEaters => 'Wer isst mit?';

  @override
  String planDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count freie Tage',
      one: '1 freier Tag',
    );
    return '$_temp0';
  }

  @override
  String get planReroll => 'Neu würfeln';

  @override
  String get planApply => 'Übernehmen';

  @override
  String planApplied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten eingeplant',
      one: '1 Mahlzeit eingeplant',
    );
    return '$_temp0';
  }

  @override
  String planExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rezepte passen nicht für alle',
      one: '1 Rezept passt nicht für alle',
    );
    return '$_temp0';
  }

  @override
  String planUnfilled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Für $count Tage fehlen passende Rezepte',
      one: 'Für 1 Tag fehlt ein passendes Rezept',
    );
    return '$_temp0';
  }

  @override
  String get planNoRecipes =>
      'Noch keine passenden Rezepte. Lege Rezepte an oder lass dir von der KI welche vorschlagen.';

  @override
  String get planNothingFree => 'Diese Woche ist schon komplett geplant.';

  @override
  String planSoft(String what) {
    return 'Mag nicht: $what';
  }

  @override
  String conflictFor(String name, String what) {
    return 'Nicht für $name: $what';
  }

  @override
  String conflictDiet(String diet) {
    return 'Nicht $diet';
  }

  @override
  String get conflictsTitle => 'Passt nicht für alle';

  @override
  String get conflictSubstitutes => 'Ersatz-Ideen';

  @override
  String get aiWish => 'Wünsche (optional)';

  @override
  String get aiWishHint => 'z. B. schnell unter der Woche, mehr Gemüse';

  @override
  String get aiSuggest => 'Vorschlagen';

  @override
  String get aiThinking =>
      'Das Modell denkt nach … (kann auf dem Server einige Minuten dauern)';

  @override
  String aiFailed(String error) {
    return 'Kein Vorschlag möglich: $error';
  }

  @override
  String get aiEmpty =>
      'Die Antwort war nicht verwertbar. Versuch es noch einmal.';

  @override
  String get aiNewRecipe => 'Neue Idee · wird als Rezept gespeichert';

  @override
  String get aiUnsafe => 'Verworfen — passt nicht für alle';

  @override
  String get aiSource => 'KI-Vorschlag';

  @override
  String get recipeContains => 'Enthält';

  @override
  String get recipeContainsHint =>
      'Automatisch aus den Zutaten erkannt — antippen zum Korrigieren';

  @override
  String get recipeAllergensEdit => 'Allergene korrigieren';

  @override
  String get recipeAllergensDetected => 'erkannt';

  @override
  String get recipeFitsAll => 'Passt für alle';

  @override
  String get recipeDietVegan => 'vegan';

  @override
  String get recipeDietVegetarian => 'vegetarisch';

  @override
  String get recipeDietPescatarian => 'mit Fisch';

  @override
  String get recipeDietOmnivore => 'mit Fleisch';

  @override
  String get shopAddHint => 'Was fehlt? z. B. „2 l Milch, Eier“';

  @override
  String get shopVoiceTooltip => 'Per Sprache hinzufügen';

  @override
  String shopAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel auf der Liste',
      one: '1 Artikel auf der Liste',
      zero: 'Nichts hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String shopAddedNames(String name) {
    return 'Auf der Liste: $name';
  }

  @override
  String get shopAllStores => 'Alle';

  @override
  String get shopAmount => 'Menge';

  @override
  String get shopUnit => 'Einheit';

  @override
  String get shopNote => 'Notiz';

  @override
  String get shopItemName => 'Artikel';

  @override
  String get shopAnyStore => 'Egal wo';

  @override
  String get shopWhere => 'Wo kaufen?';

  @override
  String shopUsuallyAt(String name) {
    return 'Meist bei $name gekauft';
  }

  @override
  String get shopDepartment => 'Abteilung';

  @override
  String get shopDepartmentHint =>
      'Wird für diesen Artikel gemerkt — auch auf den anderen Geräten.';

  @override
  String get shopStaple => 'Immer da haben';

  @override
  String get shopStapleHint =>
      'Erscheint als Vorschlag, wenn es länger nicht gekauft wurde.';

  @override
  String shopDeleted(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String shopFor(String name) {
    return 'für $name';
  }

  @override
  String get shopManageStores => 'Läden & Gänge';

  @override
  String get shopClearDone => 'Erledigte entfernen';

  @override
  String shopCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erledigte Artikel entfernt',
      one: '1 erledigter Artikel entfernt',
      zero: 'Nichts zu entfernen',
    );
    return '$_temp0';
  }

  @override
  String get shopGoShopping => 'Einkaufen';

  @override
  String shopGoShoppingAt(String name) {
    return 'Einkaufen bei $name';
  }

  @override
  String get shopWhichStore => 'Wo kaufst du ein?';

  @override
  String get shopEmptyTitle => 'Alles da!';

  @override
  String get shopEmptyMessage =>
      'Tippe oben, was fehlt — oder sag es einfach: „Milch, Eier und Spülmittel bei Rewe“.';

  @override
  String get shopVoiceButton => 'Sprechen';

  @override
  String get shopVoiceTitle => 'Was fehlt?';

  @override
  String get shopVoiceHint =>
      'Zum Beispiel: „Zwei Liter Milch, Eier und Spülmittel bei Rewe“';

  @override
  String get shopOtherHint =>
      'Tippe auf ⋯ und wähle eine Abteilung — die App merkt es sich.';

  @override
  String shopDoneSection(int count) {
    return 'Erledigt ($count)';
  }

  @override
  String get shopRestock => 'Bald wieder nötig:';

  @override
  String shopNotFoundAt(String name) {
    return 'Gab’s nicht bei $name';
  }

  @override
  String get shopLastStore => 'letztem Laden';

  @override
  String storeModeTitle(String name) {
    return 'Bei $name';
  }

  @override
  String get storeModeDone => 'Fertig';

  @override
  String get storeModeAllDone => 'Alles im Wagen!';

  @override
  String get storeModeNotFound => 'Gab’s nicht';

  @override
  String storeModeCart(int count) {
    return 'Im Wagen ($count)';
  }

  @override
  String storeModeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Artikel sind noch offen.',
      one: '1 Artikel ist noch offen.',
    );
    return '$_temp0';
  }

  @override
  String storeModeMoveTo(String name) {
    return 'Für $name vormerken';
  }

  @override
  String get storeModeKeep => 'Auf der Liste lassen';

  @override
  String get storesAdd => 'Laden hinzufügen';

  @override
  String get storesAddHint => 'z. B. Lidl, Edeka, dm, Wochenmarkt';

  @override
  String get storesIntro =>
      'Halte gedrückt und ziehe, um die Reihenfolge zu ändern. Tippe auf einen Laden für Name, Farbe und Gänge.';

  @override
  String storesOpen(int count) {
    return '$count offen';
  }

  @override
  String storesDeleted(String name) {
    return '$name gelöscht';
  }

  @override
  String get storesAisles => 'Gang-Reihenfolge';

  @override
  String get storesAislesHint =>
      'Lernt beim Einkaufen von selbst mit. Hier kannst du sie auch selbst ziehen.';

  @override
  String storesAislesOf(String name) {
    return 'Gänge bei $name';
  }

  @override
  String get storesDepartments => 'Abteilungen';

  @override
  String get storesDepartmentsHint =>
      'Reihenfolge der Ansicht „Alle“. Eigene Abteilungen mit +.';

  @override
  String get storesAddDepartment => 'Abteilung hinzufügen';

  @override
  String get voiceListening => 'Ich höre zu …';

  @override
  String get voiceStarting => 'Einen Moment …';

  @override
  String get voiceUnavailable =>
      'Spracherkennung ist auf diesem Gerät nicht verfügbar. Tippe es einfach:';

  @override
  String get voiceError =>
      'Das hat nicht geklappt. Nochmal versuchen oder tippen:';

  @override
  String get voiceTypeInstead => 'Milch, Eier, Brot …';

  @override
  String get voiceRetry => 'Nochmal';

  @override
  String get voiceDone => 'Fertig';

  @override
  String get voiceNothing => 'Ich habe keinen Artikel verstanden.';

  @override
  String get voiceNothingHeard =>
      'Nichts gehört. Tippe aufs Mikrofon und sprich.';

  @override
  String get widgetOverdue => 'überfällig';

  @override
  String get widgetMealsTitle => 'Essensplan';

  @override
  String get widgetMealsEmpty => 'Noch nichts geplant';

  @override
  String get widgetTomorrow => 'Morgen';
}
