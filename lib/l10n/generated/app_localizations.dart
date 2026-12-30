import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @backupTitle.
  ///
  /// In de, this message translates to:
  /// **'Sicherung'**
  String get backupTitle;

  /// No description provided for @backupIntro.
  ///
  /// In de, this message translates to:
  /// **'Alle Listen, Rezepte und Einstellungen verschlüsselt in einer Datei — für ein neues Handy oder zur Vorsorge. Ohne Passwort ist sie nicht lesbar.'**
  String get backupIntro;

  /// No description provided for @backupCreate.
  ///
  /// In de, this message translates to:
  /// **'Sichern'**
  String get backupCreate;

  /// No description provided for @backupRestore.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellen'**
  String get backupRestore;

  /// No description provided for @backupCreated.
  ///
  /// In de, this message translates to:
  /// **'Sicherung erstellt'**
  String get backupCreated;

  /// No description provided for @backupFailed.
  ///
  /// In de, this message translates to:
  /// **'Das hat leider nicht geklappt.'**
  String get backupFailed;

  /// No description provided for @backupPassphrase.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get backupPassphrase;

  /// No description provided for @backupPassphraseCreateHint.
  ///
  /// In de, this message translates to:
  /// **'Wähle ein Passwort für die Sicherung. Ohne dieses Passwort lässt sie sich nicht wiederherstellen — gut merken!'**
  String get backupPassphraseCreateHint;

  /// No description provided for @backupPassphraseRestoreHint.
  ///
  /// In de, this message translates to:
  /// **'Passwort der Sicherung'**
  String get backupPassphraseRestoreHint;

  /// No description provided for @backupPassphraseRepeat.
  ///
  /// In de, this message translates to:
  /// **'Passwort wiederholen'**
  String get backupPassphraseRepeat;

  /// No description provided for @backupPassphraseMismatch.
  ///
  /// In de, this message translates to:
  /// **'Die Passwörter stimmen nicht überein'**
  String get backupPassphraseMismatch;

  /// No description provided for @backupPassphraseTooShort.
  ///
  /// In de, this message translates to:
  /// **'Mindestens 8 Zeichen'**
  String get backupPassphraseTooShort;

  /// No description provided for @backupPick.
  ///
  /// In de, this message translates to:
  /// **'Sicherung auswählen'**
  String get backupPick;

  /// No description provided for @backupReplace.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get backupReplace;

  /// No description provided for @backupRestoreConfirmTitle.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten ersetzen?'**
  String get backupRestoreConfirmTitle;

  /// No description provided for @backupRestoreConfirmText.
  ///
  /// In de, this message translates to:
  /// **'Einkaufsliste, Rezepte und Einstellungen auf diesem Gerät werden durch die Sicherung ersetzt. Mit Familienserver gleicht sich das Gerät danach wieder ab — neuere Änderungen der anderen bleiben erhalten.'**
  String get backupRestoreConfirmText;

  /// No description provided for @backupRestored.
  ///
  /// In de, this message translates to:
  /// **'Sicherung vom {date} wiederhergestellt'**
  String backupRestored(String date);

  /// No description provided for @backupShareSubject.
  ///
  /// In de, this message translates to:
  /// **'Meal Prep-Sicherung'**
  String get backupShareSubject;

  /// No description provided for @backupTooNew.
  ///
  /// In de, this message translates to:
  /// **'Diese Sicherung stammt aus einer neueren App-Version. Bitte aktualisiere die App.'**
  String get backupTooNew;

  /// No description provided for @backupUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Sicherungen sind hier nicht verfügbar.'**
  String get backupUnsupported;

  /// No description provided for @backupWrongApp.
  ///
  /// In de, this message translates to:
  /// **'Das ist keine Sicherung der Meal Prep-App.'**
  String get backupWrongApp;

  /// No description provided for @backupContinue.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get backupContinue;

  /// No description provided for @onboardingRestore.
  ///
  /// In de, this message translates to:
  /// **'Ich habe eine Sicherung'**
  String get onboardingRestore;

  /// No description provided for @depProduce.
  ///
  /// In de, this message translates to:
  /// **'Obst & Gemüse'**
  String get depProduce;

  /// No description provided for @depBakery.
  ///
  /// In de, this message translates to:
  /// **'Brot & Backwaren'**
  String get depBakery;

  /// No description provided for @depDairy.
  ///
  /// In de, this message translates to:
  /// **'Kühlregal'**
  String get depDairy;

  /// No description provided for @depMeat.
  ///
  /// In de, this message translates to:
  /// **'Fleisch & Wurst'**
  String get depMeat;

  /// No description provided for @depFish.
  ///
  /// In de, this message translates to:
  /// **'Fisch'**
  String get depFish;

  /// No description provided for @depFrozen.
  ///
  /// In de, this message translates to:
  /// **'Tiefkühl'**
  String get depFrozen;

  /// No description provided for @depPasta.
  ///
  /// In de, this message translates to:
  /// **'Nudeln, Reis & Getreide'**
  String get depPasta;

  /// No description provided for @depCanned.
  ///
  /// In de, this message translates to:
  /// **'Konserven & Fertiges'**
  String get depCanned;

  /// No description provided for @depBaking.
  ///
  /// In de, this message translates to:
  /// **'Backen'**
  String get depBaking;

  /// No description provided for @depSpices.
  ///
  /// In de, this message translates to:
  /// **'Gewürze, Öl & Saucen'**
  String get depSpices;

  /// No description provided for @depBreakfast.
  ///
  /// In de, this message translates to:
  /// **'Frühstück, Kaffee & Tee'**
  String get depBreakfast;

  /// No description provided for @depSweets.
  ///
  /// In de, this message translates to:
  /// **'Süßes & Snacks'**
  String get depSweets;

  /// No description provided for @depDrinks.
  ///
  /// In de, this message translates to:
  /// **'Getränke'**
  String get depDrinks;

  /// No description provided for @depDrugstore.
  ///
  /// In de, this message translates to:
  /// **'Drogerie & Hygiene'**
  String get depDrugstore;

  /// No description provided for @depHousehold.
  ///
  /// In de, this message translates to:
  /// **'Haushalt & Putzmittel'**
  String get depHousehold;

  /// No description provided for @depBaby.
  ///
  /// In de, this message translates to:
  /// **'Baby'**
  String get depBaby;

  /// No description provided for @depPet.
  ///
  /// In de, this message translates to:
  /// **'Tier'**
  String get depPet;

  /// No description provided for @depOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get depOther;

  /// No description provided for @areaGeneral.
  ///
  /// In de, this message translates to:
  /// **'Ganze Wohnung'**
  String get areaGeneral;

  /// No description provided for @areaKitchen.
  ///
  /// In de, this message translates to:
  /// **'Küche'**
  String get areaKitchen;

  /// No description provided for @areaBath.
  ///
  /// In de, this message translates to:
  /// **'Bad'**
  String get areaBath;

  /// No description provided for @areaLiving.
  ///
  /// In de, this message translates to:
  /// **'Wohnzimmer'**
  String get areaLiving;

  /// No description provided for @areaBedroom.
  ///
  /// In de, this message translates to:
  /// **'Schlafzimmer'**
  String get areaBedroom;

  /// No description provided for @areaLaundry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche'**
  String get areaLaundry;

  /// No description provided for @areaOutside.
  ///
  /// In de, this message translates to:
  /// **'Draußen'**
  String get areaOutside;

  /// No description provided for @tplVacuum.
  ///
  /// In de, this message translates to:
  /// **'Staubsaugen'**
  String get tplVacuum;

  /// No description provided for @tplMop.
  ///
  /// In de, this message translates to:
  /// **'Boden wischen'**
  String get tplMop;

  /// No description provided for @tplDust.
  ///
  /// In de, this message translates to:
  /// **'Staub wischen'**
  String get tplDust;

  /// No description provided for @tplTrash.
  ///
  /// In de, this message translates to:
  /// **'Mülleimer leeren'**
  String get tplTrash;

  /// No description provided for @tplDishwasher.
  ///
  /// In de, this message translates to:
  /// **'Spülmaschine ausräumen'**
  String get tplDishwasher;

  /// No description provided for @tplFridge.
  ///
  /// In de, this message translates to:
  /// **'Kühlschrank auswischen'**
  String get tplFridge;

  /// No description provided for @tplStove.
  ///
  /// In de, this message translates to:
  /// **'Herd & Ofen reinigen'**
  String get tplStove;

  /// No description provided for @tplBathroom.
  ///
  /// In de, this message translates to:
  /// **'Bad putzen'**
  String get tplBathroom;

  /// No description provided for @tplTowels.
  ///
  /// In de, this message translates to:
  /// **'Handtücher wechseln'**
  String get tplTowels;

  /// No description provided for @tplDrain.
  ///
  /// In de, this message translates to:
  /// **'Abfluss reinigen'**
  String get tplDrain;

  /// No description provided for @tplBedding.
  ///
  /// In de, this message translates to:
  /// **'Bettwäsche wechseln'**
  String get tplBedding;

  /// No description provided for @tplLaundry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche waschen'**
  String get tplLaundry;

  /// No description provided for @tplPlants.
  ///
  /// In de, this message translates to:
  /// **'Pflanzen gießen'**
  String get tplPlants;

  /// No description provided for @tplGlass.
  ///
  /// In de, this message translates to:
  /// **'Altglas wegbringen'**
  String get tplGlass;

  /// No description provided for @tplWindows.
  ///
  /// In de, this message translates to:
  /// **'Fenster putzen'**
  String get tplWindows;

  /// No description provided for @wasteResidual.
  ///
  /// In de, this message translates to:
  /// **'Restmüll'**
  String get wasteResidual;

  /// No description provided for @wasteOrganic.
  ///
  /// In de, this message translates to:
  /// **'Bio'**
  String get wasteOrganic;

  /// No description provided for @wastePaper.
  ///
  /// In de, this message translates to:
  /// **'Papier'**
  String get wastePaper;

  /// No description provided for @wastePackaging.
  ///
  /// In de, this message translates to:
  /// **'Gelber Sack'**
  String get wastePackaging;

  /// No description provided for @wasteGlass.
  ///
  /// In de, this message translates to:
  /// **'Glas'**
  String get wasteGlass;

  /// No description provided for @wasteOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get wasteOther;

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'Meal Prep'**
  String get appTitle;

  /// No description provided for @commonAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get commonAdd;

  /// No description provided for @commonCancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get commonEdit;

  /// No description provided for @commonNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get commonNext;

  /// No description provided for @commonRename.
  ///
  /// In de, this message translates to:
  /// **'Umbenennen'**
  String get commonRename;

  /// No description provided for @commonSave.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get commonSave;

  /// No description provided for @commonUndo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get commonUndo;

  /// No description provided for @tabToday.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get tabToday;

  /// No description provided for @tabShopping.
  ///
  /// In de, this message translates to:
  /// **'Einkauf'**
  String get tabShopping;

  /// No description provided for @tabKitchen.
  ///
  /// In de, this message translates to:
  /// **'Rezepte'**
  String get tabKitchen;

  /// No description provided for @commonRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get commonRetry;

  /// No description provided for @commonUnderstood.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get commonUnderstood;

  /// No description provided for @keyUnavailableTitle.
  ///
  /// In de, this message translates to:
  /// **'Daten gerade nicht lesbar'**
  String get keyUnavailableTitle;

  /// No description provided for @keyUnavailableText.
  ///
  /// In de, this message translates to:
  /// **'Der Schlüssel deiner verschlüsselten Daten ist gerade nicht erreichbar. Deine Daten sind sicher — versuch es gleich noch einmal oder starte das Gerät neu.'**
  String get keyUnavailableText;

  /// No description provided for @unreadableTitle.
  ///
  /// In de, this message translates to:
  /// **'Alte Daten nicht lesbar'**
  String get unreadableTitle;

  /// No description provided for @unreadableText.
  ///
  /// In de, this message translates to:
  /// **'Deine bisherigen Daten ließen sich auf diesem Gerät nicht mehr entschlüsseln und wurden beiseitegelegt. Teilst du den Haushalt mit anderen Geräten, kommen die gemeinsamen Listen beim nächsten Abgleich zurück.'**
  String get unreadableText;

  /// No description provided for @tabPlan.
  ///
  /// In de, this message translates to:
  /// **'Plan'**
  String get tabPlan;

  /// No description provided for @tabRecipes.
  ///
  /// In de, this message translates to:
  /// **'Rezepte'**
  String get tabRecipes;

  /// No description provided for @tabFamily.
  ///
  /// In de, this message translates to:
  /// **'Familie'**
  String get tabFamily;

  /// No description provided for @commonClose.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get commonClose;

  /// No description provided for @commonCopy.
  ///
  /// In de, this message translates to:
  /// **'Kopieren'**
  String get commonCopy;

  /// No description provided for @commonCopied.
  ///
  /// In de, this message translates to:
  /// **'Kopiert'**
  String get commonCopied;

  /// No description provided for @commonShare.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get commonShare;

  /// No description provided for @familyTitle.
  ///
  /// In de, this message translates to:
  /// **'Familie'**
  String get familyTitle;

  /// No description provided for @familyProfiles.
  ///
  /// In de, this message translates to:
  /// **'Profile'**
  String get familyProfiles;

  /// No description provided for @familyProfilesHint.
  ///
  /// In de, this message translates to:
  /// **'Für jede Person: Unverträglichkeiten, Allergien und was sie nicht mag. Plan und Einkaufsliste richten sich danach.'**
  String get familyProfilesHint;

  /// No description provided for @memberMe.
  ///
  /// In de, this message translates to:
  /// **'{name} (ich)'**
  String memberMe(String name);

  /// No description provided for @memberAdd.
  ///
  /// In de, this message translates to:
  /// **'Person hinzufügen'**
  String get memberAdd;

  /// No description provided for @memberAddHint.
  ///
  /// In de, this message translates to:
  /// **'Auch ohne eigenes Handy, z. B. Kinder'**
  String get memberAddHint;

  /// No description provided for @memberRemove.
  ///
  /// In de, this message translates to:
  /// **'Profil entfernen'**
  String get memberRemove;

  /// No description provided for @profileTitle.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileKind.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get profileKind;

  /// No description provided for @profileKindAdult.
  ///
  /// In de, this message translates to:
  /// **'Erwachsen'**
  String get profileKindAdult;

  /// No description provided for @profileKindChild.
  ///
  /// In de, this message translates to:
  /// **'Kind'**
  String get profileKindChild;

  /// No description provided for @profileKindPet.
  ///
  /// In de, this message translates to:
  /// **'Haustier'**
  String get profileKindPet;

  /// No description provided for @profileEatsWithFamily.
  ///
  /// In de, this message translates to:
  /// **'Isst normalerweise mit'**
  String get profileEatsWithFamily;

  /// No description provided for @profileEatsWithFamilyHint.
  ///
  /// In de, this message translates to:
  /// **'Wird beim Planen automatisch berücksichtigt'**
  String get profileEatsWithFamilyHint;

  /// No description provided for @dietTitle.
  ///
  /// In de, this message translates to:
  /// **'Ernährung'**
  String get dietTitle;

  /// No description provided for @dietKind.
  ///
  /// In de, this message translates to:
  /// **'Ernährungsform'**
  String get dietKind;

  /// No description provided for @dietOmnivore.
  ///
  /// In de, this message translates to:
  /// **'Alles'**
  String get dietOmnivore;

  /// No description provided for @dietPescatarian.
  ///
  /// In de, this message translates to:
  /// **'Pescetarisch'**
  String get dietPescatarian;

  /// No description provided for @dietVegetarian.
  ///
  /// In de, this message translates to:
  /// **'Vegetarisch'**
  String get dietVegetarian;

  /// No description provided for @dietVegan.
  ///
  /// In de, this message translates to:
  /// **'Vegan'**
  String get dietVegan;

  /// No description provided for @dietIntolerances.
  ///
  /// In de, this message translates to:
  /// **'Unverträglichkeiten'**
  String get dietIntolerances;

  /// No description provided for @dietAllergies.
  ///
  /// In de, this message translates to:
  /// **'Allergien'**
  String get dietAllergies;

  /// No description provided for @dietAllergiesHint.
  ///
  /// In de, this message translates to:
  /// **'Allergene kommen nie in den Plan — auch nicht als Vorschlag der KI.'**
  String get dietAllergiesHint;

  /// No description provided for @dietDislikes.
  ///
  /// In de, this message translates to:
  /// **'Mag nicht'**
  String get dietDislikes;

  /// No description provided for @dietDislikesHint.
  ///
  /// In de, this message translates to:
  /// **'Eine Zutat pro Zeile, z. B. Koriander'**
  String get dietDislikesHint;

  /// No description provided for @dietNotes.
  ///
  /// In de, this message translates to:
  /// **'Notizen'**
  String get dietNotes;

  /// No description provided for @dietNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Einschränkungen'**
  String get dietNone;

  /// No description provided for @allergenGluten.
  ///
  /// In de, this message translates to:
  /// **'Gluten'**
  String get allergenGluten;

  /// No description provided for @allergenLactose.
  ///
  /// In de, this message translates to:
  /// **'Laktose'**
  String get allergenLactose;

  /// No description provided for @allergenFructose.
  ///
  /// In de, this message translates to:
  /// **'Fruktose'**
  String get allergenFructose;

  /// No description provided for @allergenHistamine.
  ///
  /// In de, this message translates to:
  /// **'Histamin'**
  String get allergenHistamine;

  /// No description provided for @allergenSorbitol.
  ///
  /// In de, this message translates to:
  /// **'Sorbit'**
  String get allergenSorbitol;

  /// No description provided for @allergenPeanut.
  ///
  /// In de, this message translates to:
  /// **'Erdnuss'**
  String get allergenPeanut;

  /// No description provided for @allergenTreeNut.
  ///
  /// In de, this message translates to:
  /// **'Schalenfrüchte (Nüsse)'**
  String get allergenTreeNut;

  /// No description provided for @allergenEgg.
  ///
  /// In de, this message translates to:
  /// **'Ei'**
  String get allergenEgg;

  /// No description provided for @allergenFish.
  ///
  /// In de, this message translates to:
  /// **'Fisch'**
  String get allergenFish;

  /// No description provided for @allergenShellfish.
  ///
  /// In de, this message translates to:
  /// **'Krebstiere'**
  String get allergenShellfish;

  /// No description provided for @allergenSoy.
  ///
  /// In de, this message translates to:
  /// **'Soja'**
  String get allergenSoy;

  /// No description provided for @allergenSesame.
  ///
  /// In de, this message translates to:
  /// **'Sesam'**
  String get allergenSesame;

  /// No description provided for @allergenCelery.
  ///
  /// In de, this message translates to:
  /// **'Sellerie'**
  String get allergenCelery;

  /// No description provided for @allergenMustard.
  ///
  /// In de, this message translates to:
  /// **'Senf'**
  String get allergenMustard;

  /// No description provided for @allergenLupin.
  ///
  /// In de, this message translates to:
  /// **'Lupine'**
  String get allergenLupin;

  /// No description provided for @allergenSulphite.
  ///
  /// In de, this message translates to:
  /// **'Sulfite'**
  String get allergenSulphite;

  /// No description provided for @allergenMollusc.
  ///
  /// In de, this message translates to:
  /// **'Weichtiere'**
  String get allergenMollusc;

  /// No description provided for @onboardingWelcome.
  ///
  /// In de, this message translates to:
  /// **'Essen für die ganze Familie'**
  String get onboardingWelcome;

  /// No description provided for @onboardingIntro.
  ///
  /// In de, this message translates to:
  /// **'Rezepte, Wochenplan und Einkaufsliste — passend zu allen Unverträglichkeiten. Alles bleibt auf deinem Gerät, teilen geht optional über euren eigenen Server.'**
  String get onboardingIntro;

  /// No description provided for @onboardingName.
  ///
  /// In de, this message translates to:
  /// **'Wie heißt du?'**
  String get onboardingName;

  /// No description provided for @onboardingStart.
  ///
  /// In de, this message translates to:
  /// **'Los geht’s'**
  String get onboardingStart;

  /// No description provided for @onboardingJoin.
  ///
  /// In de, this message translates to:
  /// **'Mit Familienserver verbinden'**
  String get onboardingJoin;

  /// No description provided for @onboardingJoinHint.
  ///
  /// In de, this message translates to:
  /// **'Ihr habt einen eigenen Mai Hub? Dann einfach die Einladung scannen — Profile, Rezepte und Liste kommen von selbst.'**
  String get onboardingJoinHint;

  /// No description provided for @onboardingStores.
  ///
  /// In de, this message translates to:
  /// **'Wo kauft ihr ein?'**
  String get onboardingStores;

  /// No description provided for @onboardingStoresHint.
  ///
  /// In de, this message translates to:
  /// **'Artikel lassen sich einem Laden zuordnen; im Laden siehst du sie in Gang-Reihenfolge.'**
  String get onboardingStoresHint;

  /// No description provided for @onboardingStoresMore.
  ///
  /// In de, this message translates to:
  /// **'Weitere Läden kannst du später hinzufügen.'**
  String get onboardingStoresMore;

  /// No description provided for @onboardingDiet.
  ///
  /// In de, this message translates to:
  /// **'Und du?'**
  String get onboardingDiet;

  /// No description provided for @onboardingDietHint.
  ///
  /// In de, this message translates to:
  /// **'Was verträgst du nicht, was isst du nicht? Weitere Personen legst du danach unter „Familie“ an.'**
  String get onboardingDietHint;

  /// No description provided for @onboardingFinish.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get onboardingFinish;

  /// No description provided for @familyStores.
  ///
  /// In de, this message translates to:
  /// **'Läden'**
  String get familyStores;

  /// No description provided for @familyAbout.
  ///
  /// In de, this message translates to:
  /// **'Über die App'**
  String get familyAbout;

  /// No description provided for @familyPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten liegen verschlüsselt auf diesem Gerät. Kein Konto bei uns, keine Werbung, keine Analyse. Mit einem eigenen Familienserver (Mai Hub) wird Ende-zu-Ende verschlüsselt geteilt — der Server sieht nur Chiffrat. Nur KI-Anfragen gehen auf ausdrücklichen Wunsch im Klartext an euren Server und werden dort nicht gespeichert.'**
  String get familyPrivacy;

  /// No description provided for @hubTitle.
  ///
  /// In de, this message translates to:
  /// **'Familienserver'**
  String get hubTitle;

  /// No description provided for @hubIntro.
  ///
  /// In de, this message translates to:
  /// **'Optional: Über euren eigenen Mai Hub teilt die Familie Profile, Rezepte, Wochenplan und Einkaufsliste — Ende-zu-Ende verschlüsselt.'**
  String get hubIntro;

  /// No description provided for @hubConnect.
  ///
  /// In de, this message translates to:
  /// **'Verbinden'**
  String get hubConnect;

  /// No description provided for @hubNotConnected.
  ///
  /// In de, this message translates to:
  /// **'Nicht verbunden — alles bleibt auf diesem Gerät'**
  String get hubNotConnected;

  /// No description provided for @hubConnectedAs.
  ///
  /// In de, this message translates to:
  /// **'Verbunden als {handle}'**
  String hubConnectedAs(String handle);

  /// No description provided for @hubFamily.
  ///
  /// In de, this message translates to:
  /// **'Familie: {name}'**
  String hubFamily(String name);

  /// No description provided for @hubNoFamily.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Familie'**
  String get hubNoFamily;

  /// No description provided for @hubCreateFamily.
  ///
  /// In de, this message translates to:
  /// **'Familie anlegen'**
  String get hubCreateFamily;

  /// No description provided for @hubFamilyName.
  ///
  /// In de, this message translates to:
  /// **'Name der Familie'**
  String get hubFamilyName;

  /// No description provided for @hubInvite.
  ///
  /// In de, this message translates to:
  /// **'Familienmitglied einladen'**
  String get hubInvite;

  /// No description provided for @hubInviteIntro.
  ///
  /// In de, this message translates to:
  /// **'Auf dem anderen Handy Meal Prep öffnen → Familie → Familienserver → „Einladung scannen“. Der Code gilt 72 Stunden und einmal.'**
  String get hubInviteIntro;

  /// No description provided for @hubSecurityCode.
  ///
  /// In de, this message translates to:
  /// **'Sicherheitscode: {code}'**
  String hubSecurityCode(String code);

  /// No description provided for @hubSecurityCodeHint.
  ///
  /// In de, this message translates to:
  /// **'Vergleicht den Code laut — so kann sich niemand dazwischenschalten.'**
  String get hubSecurityCodeHint;

  /// No description provided for @hubLinkApp.
  ///
  /// In de, this message translates to:
  /// **'Andere Mai-App verbinden'**
  String get hubLinkApp;

  /// No description provided for @hubLinkAppIntro.
  ///
  /// In de, this message translates to:
  /// **'In der anderen Mai-App (oder auf einem weiteren Gerät) „Mit bestehendem Konto“ wählen und diesen Code scannen. Gültig für kurze Zeit.'**
  String get hubLinkAppIntro;

  /// No description provided for @hubRecovery.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellungsschlüssel'**
  String get hubRecovery;

  /// No description provided for @hubRecoveryIntro.
  ///
  /// In de, this message translates to:
  /// **'Schreib ihn auf oder drucke ihn aus. Ohne ihn sind eure geteilten Daten weg, wenn alle Geräte verloren gehen.'**
  String get hubRecoveryIntro;

  /// No description provided for @hubSyncNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt abgleichen'**
  String get hubSyncNow;

  /// No description provided for @hubSyncing.
  ///
  /// In de, this message translates to:
  /// **'Gleiche ab …'**
  String get hubSyncing;

  /// No description provided for @hubLastSync.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt abgeglichen: {time}'**
  String hubLastSync(String time);

  /// No description provided for @hubNeverSynced.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht abgeglichen'**
  String get hubNeverSynced;

  /// No description provided for @hubWaitingForKeys.
  ///
  /// In de, this message translates to:
  /// **'Warte auf Freigabe durch ein Familienmitglied (passiert automatisch, sobald dessen App abgleicht).'**
  String get hubWaitingForKeys;

  /// No description provided for @hubError.
  ///
  /// In de, this message translates to:
  /// **'Abgleich fehlgeschlagen: {error}'**
  String hubError(String error);

  /// No description provided for @hubIdentityChanged.
  ///
  /// In de, this message translates to:
  /// **'Achtung: Der Sicherheitscode eines Familienmitglieds hat sich geändert. Abgleich angehalten.'**
  String get hubIdentityChanged;

  /// No description provided for @hubDisconnect.
  ///
  /// In de, this message translates to:
  /// **'Verbindung trennen'**
  String get hubDisconnect;

  /// No description provided for @hubDisconnectConfirm.
  ///
  /// In de, this message translates to:
  /// **'Dieses Gerät gleicht danach nicht mehr ab. Alle Daten bleiben hier erhalten.'**
  String get hubDisconnectConfirm;

  /// No description provided for @hubServer.
  ///
  /// In de, this message translates to:
  /// **'Server-Adresse'**
  String get hubServer;

  /// No description provided for @hubServerHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. https://hub.familie.example'**
  String get hubServerHint;

  /// No description provided for @hubHandle.
  ///
  /// In de, this message translates to:
  /// **'Benutzername'**
  String get hubHandle;

  /// No description provided for @hubHandleHint.
  ///
  /// In de, this message translates to:
  /// **'Kleinbuchstaben, z. B. alex'**
  String get hubHandleHint;

  /// No description provided for @hubScanInvite.
  ///
  /// In de, this message translates to:
  /// **'Einladung scannen'**
  String get hubScanInvite;

  /// No description provided for @hubModeInvite.
  ///
  /// In de, this message translates to:
  /// **'Mit Einladung'**
  String get hubModeInvite;

  /// No description provided for @hubModeSetup.
  ///
  /// In de, this message translates to:
  /// **'Neuer Server'**
  String get hubModeSetup;

  /// No description provided for @hubModeLink.
  ///
  /// In de, this message translates to:
  /// **'Bestehendes Konto'**
  String get hubModeLink;

  /// No description provided for @hubModeRecover.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellen'**
  String get hubModeRecover;

  /// No description provided for @hubSetupCode.
  ///
  /// In de, this message translates to:
  /// **'Einrichtungscode'**
  String get hubSetupCode;

  /// No description provided for @hubSetupCodeHint.
  ///
  /// In de, this message translates to:
  /// **'Steht beim ersten Start im Log des Servers'**
  String get hubSetupCodeHint;

  /// No description provided for @hubLinkCode.
  ///
  /// In de, this message translates to:
  /// **'Kopplungs-Link (maihub:1/link…)'**
  String get hubLinkCode;

  /// No description provided for @hubInviteCode.
  ///
  /// In de, this message translates to:
  /// **'Einladungs-Link (maihub:1/invite…)'**
  String get hubInviteCode;

  /// No description provided for @hubRecoveryKey.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellungsschlüssel'**
  String get hubRecoveryKey;

  /// No description provided for @hubScan.
  ///
  /// In de, this message translates to:
  /// **'QR-Code scannen'**
  String get hubScan;

  /// No description provided for @hubScanHint.
  ///
  /// In de, this message translates to:
  /// **'Einladung oder Kopplungs-Link vom anderen Gerät'**
  String get hubScanHint;

  /// No description provided for @hubCheck.
  ///
  /// In de, this message translates to:
  /// **'Server prüfen'**
  String get hubCheck;

  /// No description provided for @hubCheckOk.
  ///
  /// In de, this message translates to:
  /// **'Server erreichbar (Mai Hub {version})'**
  String hubCheckOk(String version);

  /// No description provided for @hubCheckFailed.
  ///
  /// In de, this message translates to:
  /// **'Server nicht erreichbar oder kein Mai Hub'**
  String get hubCheckFailed;

  /// No description provided for @hubConnected.
  ///
  /// In de, this message translates to:
  /// **'Verbunden'**
  String get hubConnected;

  /// No description provided for @hubFailed.
  ///
  /// In de, this message translates to:
  /// **'Verbinden fehlgeschlagen: {error}'**
  String hubFailed(String error);

  /// No description provided for @hubInviteFrom.
  ///
  /// In de, this message translates to:
  /// **'Einladung in die Familie „{name}“'**
  String hubInviteFrom(String name);

  /// No description provided for @hubNetworkNote.
  ///
  /// In de, this message translates to:
  /// **'Die App verbindet sich nur mit der hier eingetragenen Adresse.'**
  String get hubNetworkNote;

  /// No description provided for @aiTitle.
  ///
  /// In de, this message translates to:
  /// **'KI-Vorschläge'**
  String get aiTitle;

  /// No description provided for @aiSwitch.
  ///
  /// In de, this message translates to:
  /// **'KI über den Familienserver'**
  String get aiSwitch;

  /// No description provided for @aiSwitchHint.
  ///
  /// In de, this message translates to:
  /// **'Wochenplan und neue Rezeptideen von eurem eigenen Sprachmodell (Standard: Gemma 4). Alles geht auch ohne KI.'**
  String get aiSwitchHint;

  /// No description provided for @aiNeedsServer.
  ///
  /// In de, this message translates to:
  /// **'Braucht einen verbundenen Familienserver mit KI.'**
  String get aiNeedsServer;

  /// No description provided for @aiNotAllowed.
  ///
  /// In de, this message translates to:
  /// **'Auf dem Server ist KI aus oder für Meal Prep nicht freigegeben.'**
  String get aiNotAllowed;

  /// No description provided for @aiReady.
  ///
  /// In de, this message translates to:
  /// **'Bereit ({model})'**
  String aiReady(String model);

  /// No description provided for @aiConsentTitle.
  ///
  /// In de, this message translates to:
  /// **'Anfrage an euren Server'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentText.
  ///
  /// In de, this message translates to:
  /// **'Für den Vorschlag gehen Kürzel der Personen, ihre Unverträglichkeiten/Allergien, Ernährungsform, Abneigungen und eure Rezepttitel im Klartext an euren Familienserver. Namen werden nicht gesendet, und der Server speichert nichts davon.'**
  String get aiConsentText;

  /// No description provided for @aiConsentOk.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get aiConsentOk;

  /// No description provided for @kitchenRecipes.
  ///
  /// In de, this message translates to:
  /// **'Rezepte'**
  String get kitchenRecipes;

  /// No description provided for @kitchenPlan.
  ///
  /// In de, this message translates to:
  /// **'Wochenplan'**
  String get kitchenPlan;

  /// No description provided for @recipeAdd.
  ///
  /// In de, this message translates to:
  /// **'Rezept'**
  String get recipeAdd;

  /// No description provided for @recipeEdit.
  ///
  /// In de, this message translates to:
  /// **'Rezept bearbeiten'**
  String get recipeEdit;

  /// No description provided for @recipeAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get recipeAll;

  /// No description provided for @recipeFavorites.
  ///
  /// In de, this message translates to:
  /// **'Lieblinge'**
  String get recipeFavorites;

  /// No description provided for @recipeFavorite.
  ///
  /// In de, this message translates to:
  /// **'Liebling'**
  String get recipeFavorite;

  /// No description provided for @recipeNewCollection.
  ///
  /// In de, this message translates to:
  /// **'Sammlung'**
  String get recipeNewCollection;

  /// No description provided for @recipeSearch.
  ///
  /// In de, this message translates to:
  /// **'Rezept oder Zutat suchen'**
  String get recipeSearch;

  /// No description provided for @recipeEmptyTitle.
  ///
  /// In de, this message translates to:
  /// **'Euer Rezeptbuch'**
  String get recipeEmptyTitle;

  /// No description provided for @recipeEmptyMessage.
  ///
  /// In de, this message translates to:
  /// **'Schreib eure Lieblingsrezepte auf — oder füge ein ganzes Rezept als Text ein. Familiengeschichten passen auch dazu.'**
  String get recipeEmptyMessage;

  /// No description provided for @recipeNoMatch.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden'**
  String get recipeNoMatch;

  /// No description provided for @recipeServings.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Portion} other{{count} Portionen}}'**
  String recipeServings(int count);

  /// No description provided for @recipeServingsLabel.
  ///
  /// In de, this message translates to:
  /// **'Portionen'**
  String get recipeServingsLabel;

  /// No description provided for @recipeMinutes.
  ///
  /// In de, this message translates to:
  /// **'{count} min'**
  String recipeMinutes(int count);

  /// No description provided for @recipeTitle.
  ///
  /// In de, this message translates to:
  /// **'Name des Gerichts'**
  String get recipeTitle;

  /// No description provided for @recipeNeedsTitle.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib dem Rezept einen Namen.'**
  String get recipeNeedsTitle;

  /// No description provided for @recipeIngredients.
  ///
  /// In de, this message translates to:
  /// **'Zutaten'**
  String get recipeIngredients;

  /// No description provided for @recipeIngredientsHint.
  ///
  /// In de, this message translates to:
  /// **'Eine pro Zeile, in der Reihenfolge der Verwendung:\n200 g Mehl\n2 Eier\nFür die Soße:'**
  String get recipeIngredientsHint;

  /// No description provided for @recipeSteps.
  ///
  /// In de, this message translates to:
  /// **'Zubereitung'**
  String get recipeSteps;

  /// No description provided for @recipeStepsHint.
  ///
  /// In de, this message translates to:
  /// **'Schritte durch eine Leerzeile trennen. Zeiten wie „20 Minuten“ werden im Kochmodus zum Timer.'**
  String get recipeStepsHint;

  /// No description provided for @recipeMoreDetails.
  ///
  /// In de, this message translates to:
  /// **'Mehr Details (Zeiten, Tipps, Geschichte …)'**
  String get recipeMoreDetails;

  /// No description provided for @recipePrep.
  ///
  /// In de, this message translates to:
  /// **'Vorbereiten'**
  String get recipePrep;

  /// No description provided for @recipeCook.
  ///
  /// In de, this message translates to:
  /// **'Kochen'**
  String get recipeCook;

  /// No description provided for @recipeRest.
  ///
  /// In de, this message translates to:
  /// **'Ruhen'**
  String get recipeRest;

  /// No description provided for @recipeEasy.
  ///
  /// In de, this message translates to:
  /// **'Leicht'**
  String get recipeEasy;

  /// No description provided for @recipeMedium.
  ///
  /// In de, this message translates to:
  /// **'Mittel'**
  String get recipeMedium;

  /// No description provided for @recipeHard.
  ///
  /// In de, this message translates to:
  /// **'Anspruchsvoll'**
  String get recipeHard;

  /// No description provided for @recipeTags.
  ///
  /// In de, this message translates to:
  /// **'Schlagworte'**
  String get recipeTags;

  /// No description provided for @recipeTagsHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. vegetarisch, Sommer, italienisch'**
  String get recipeTagsHint;

  /// No description provided for @recipeTips.
  ///
  /// In de, this message translates to:
  /// **'Tipps & Tricks'**
  String get recipeTips;

  /// No description provided for @recipeStory.
  ///
  /// In de, this message translates to:
  /// **'Geschichte zum Rezept'**
  String get recipeStory;

  /// No description provided for @recipeStoryHint.
  ///
  /// In de, this message translates to:
  /// **'Woran erinnert euch das Gericht? Von wem stammt es?'**
  String get recipeStoryHint;

  /// No description provided for @recipeSource.
  ///
  /// In de, this message translates to:
  /// **'Quelle'**
  String get recipeSource;

  /// No description provided for @recipeSourceLabel.
  ///
  /// In de, this message translates to:
  /// **'Quelle: {name}'**
  String recipeSourceLabel(String name);

  /// No description provided for @recipePasteTitle.
  ///
  /// In de, this message translates to:
  /// **'Ganzes Rezept einfügen'**
  String get recipePasteTitle;

  /// No description provided for @recipePasteHint.
  ///
  /// In de, this message translates to:
  /// **'Text einfügen — Zutaten und Zubereitung werden automatisch erkannt.'**
  String get recipePasteHint;

  /// No description provided for @recipePasteApply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get recipePasteApply;

  /// No description provided for @recipeGone.
  ///
  /// In de, this message translates to:
  /// **'Dieses Rezept gibt es nicht mehr.'**
  String get recipeGone;

  /// No description provided for @recipeDeleted.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ gelöscht'**
  String recipeDeleted(String name);

  /// No description provided for @recipePlan.
  ///
  /// In de, this message translates to:
  /// **'Im Wochenplan einplanen'**
  String get recipePlan;

  /// No description provided for @recipeToList.
  ///
  /// In de, this message translates to:
  /// **'Einkaufen'**
  String get recipeToList;

  /// No description provided for @recipeCookNow.
  ///
  /// In de, this message translates to:
  /// **'Kochen'**
  String get recipeCookNow;

  /// No description provided for @recipeToListTitle.
  ///
  /// In de, this message translates to:
  /// **'Was fehlt euch?'**
  String get recipeToListTitle;

  /// No description provided for @recipeToListHint.
  ///
  /// In de, this message translates to:
  /// **'Abhaken, was ihr schon da habt. Gleiche Artikel auf der Liste werden zusammengeführt.'**
  String get recipeToListHint;

  /// No description provided for @recipeToListConfirm.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Zutat auf die Liste} other{{count} Zutaten auf die Liste}}'**
  String recipeToListConfirm(int count);

  /// No description provided for @cookStep.
  ///
  /// In de, this message translates to:
  /// **'Schritt'**
  String get cookStep;

  /// No description provided for @cookStepOf.
  ///
  /// In de, this message translates to:
  /// **'{a} / {b}'**
  String cookStepOf(int a, int b);

  /// No description provided for @cookBack.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get cookBack;

  /// No description provided for @cookNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get cookNext;

  /// No description provided for @cookFinish.
  ///
  /// In de, this message translates to:
  /// **'Guten Appetit!'**
  String get cookFinish;

  /// No description provided for @planAdd.
  ///
  /// In de, this message translates to:
  /// **'Gericht einplanen'**
  String get planAdd;

  /// No description provided for @planAdded.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ eingeplant'**
  String planAdded(String name);

  /// No description provided for @planFreeText.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ eintragen'**
  String planFreeText(String name);

  /// No description provided for @planPickHint.
  ///
  /// In de, this message translates to:
  /// **'Rezept suchen oder z. B. „Pizza bestellen“'**
  String get planPickHint;

  /// No description provided for @planToday.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get planToday;

  /// No description provided for @planWeekToList.
  ///
  /// In de, this message translates to:
  /// **'Zutaten der Woche einkaufen'**
  String get planWeekToList;

  /// No description provided for @planWeekSource.
  ///
  /// In de, this message translates to:
  /// **'Wochenplan'**
  String get planWeekSource;

  /// No description provided for @planNothingToBuy.
  ///
  /// In de, this message translates to:
  /// **'In dieser Woche sind keine Rezepte eingeplant.'**
  String get planNothingToBuy;

  /// No description provided for @todayMeal.
  ///
  /// In de, this message translates to:
  /// **'Heute gibt’s'**
  String get todayMeal;

  /// No description provided for @todayShoppingEmpty.
  ///
  /// In de, this message translates to:
  /// **'Einkaufsliste ist leer'**
  String get todayShoppingEmpty;

  /// No description provided for @planFamily.
  ///
  /// In de, this message translates to:
  /// **'Familienplan'**
  String get planFamily;

  /// No description provided for @planFamilyHint.
  ///
  /// In de, this message translates to:
  /// **'Füllt freie Tage mit Rezepten, die für alle passen'**
  String get planFamilyHint;

  /// No description provided for @planWithAi.
  ///
  /// In de, this message translates to:
  /// **'Mit KI planen'**
  String get planWithAi;

  /// No description provided for @planEaters.
  ///
  /// In de, this message translates to:
  /// **'Wer isst mit?'**
  String get planEaters;

  /// No description provided for @planDays.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 freier Tag} other{{count} freie Tage}}'**
  String planDays(int count);

  /// No description provided for @planReroll.
  ///
  /// In de, this message translates to:
  /// **'Neu würfeln'**
  String get planReroll;

  /// No description provided for @planApply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get planApply;

  /// No description provided for @planApplied.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Mahlzeit eingeplant} other{{count} Mahlzeiten eingeplant}}'**
  String planApplied(int count);

  /// No description provided for @planExcluded.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Rezept passt nicht für alle} other{{count} Rezepte passen nicht für alle}}'**
  String planExcluded(int count);

  /// No description provided for @planUnfilled.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Für 1 Tag fehlt ein passendes Rezept} other{Für {count} Tage fehlen passende Rezepte}}'**
  String planUnfilled(int count);

  /// No description provided for @planNoRecipes.
  ///
  /// In de, this message translates to:
  /// **'Noch keine passenden Rezepte. Lege Rezepte an oder lass dir von der KI welche vorschlagen.'**
  String get planNoRecipes;

  /// No description provided for @planNothingFree.
  ///
  /// In de, this message translates to:
  /// **'Diese Woche ist schon komplett geplant.'**
  String get planNothingFree;

  /// No description provided for @planSoft.
  ///
  /// In de, this message translates to:
  /// **'Mag nicht: {what}'**
  String planSoft(String what);

  /// No description provided for @conflictFor.
  ///
  /// In de, this message translates to:
  /// **'Nicht für {name}: {what}'**
  String conflictFor(String name, String what);

  /// No description provided for @conflictDiet.
  ///
  /// In de, this message translates to:
  /// **'Nicht {diet}'**
  String conflictDiet(String diet);

  /// No description provided for @conflictsTitle.
  ///
  /// In de, this message translates to:
  /// **'Passt nicht für alle'**
  String get conflictsTitle;

  /// No description provided for @conflictSubstitutes.
  ///
  /// In de, this message translates to:
  /// **'Ersatz-Ideen'**
  String get conflictSubstitutes;

  /// No description provided for @aiWish.
  ///
  /// In de, this message translates to:
  /// **'Wünsche (optional)'**
  String get aiWish;

  /// No description provided for @aiWishHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. schnell unter der Woche, mehr Gemüse'**
  String get aiWishHint;

  /// No description provided for @aiSuggest.
  ///
  /// In de, this message translates to:
  /// **'Vorschlagen'**
  String get aiSuggest;

  /// No description provided for @aiThinking.
  ///
  /// In de, this message translates to:
  /// **'Das Modell denkt nach … (kann auf dem Server einige Minuten dauern)'**
  String get aiThinking;

  /// No description provided for @aiFailed.
  ///
  /// In de, this message translates to:
  /// **'Kein Vorschlag möglich: {error}'**
  String aiFailed(String error);

  /// No description provided for @aiEmpty.
  ///
  /// In de, this message translates to:
  /// **'Die Antwort war nicht verwertbar. Versuch es noch einmal.'**
  String get aiEmpty;

  /// No description provided for @aiNewRecipe.
  ///
  /// In de, this message translates to:
  /// **'Neue Idee · wird als Rezept gespeichert'**
  String get aiNewRecipe;

  /// No description provided for @aiUnsafe.
  ///
  /// In de, this message translates to:
  /// **'Verworfen — passt nicht für alle'**
  String get aiUnsafe;

  /// No description provided for @aiSource.
  ///
  /// In de, this message translates to:
  /// **'KI-Vorschlag'**
  String get aiSource;

  /// No description provided for @recipeContains.
  ///
  /// In de, this message translates to:
  /// **'Enthält'**
  String get recipeContains;

  /// No description provided for @recipeContainsHint.
  ///
  /// In de, this message translates to:
  /// **'Automatisch aus den Zutaten erkannt — antippen zum Korrigieren'**
  String get recipeContainsHint;

  /// No description provided for @recipeAllergensEdit.
  ///
  /// In de, this message translates to:
  /// **'Allergene korrigieren'**
  String get recipeAllergensEdit;

  /// No description provided for @recipeAllergensDetected.
  ///
  /// In de, this message translates to:
  /// **'erkannt'**
  String get recipeAllergensDetected;

  /// No description provided for @recipeFitsAll.
  ///
  /// In de, this message translates to:
  /// **'Passt für alle'**
  String get recipeFitsAll;

  /// No description provided for @recipeDietVegan.
  ///
  /// In de, this message translates to:
  /// **'vegan'**
  String get recipeDietVegan;

  /// No description provided for @recipeDietVegetarian.
  ///
  /// In de, this message translates to:
  /// **'vegetarisch'**
  String get recipeDietVegetarian;

  /// No description provided for @recipeDietPescatarian.
  ///
  /// In de, this message translates to:
  /// **'mit Fisch'**
  String get recipeDietPescatarian;

  /// No description provided for @recipeDietOmnivore.
  ///
  /// In de, this message translates to:
  /// **'mit Fleisch'**
  String get recipeDietOmnivore;

  /// No description provided for @shopAddHint.
  ///
  /// In de, this message translates to:
  /// **'Was fehlt? z. B. „2 l Milch, Eier“'**
  String get shopAddHint;

  /// No description provided for @shopVoiceTooltip.
  ///
  /// In de, this message translates to:
  /// **'Per Sprache hinzufügen'**
  String get shopVoiceTooltip;

  /// No description provided for @shopAdded.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Nichts hinzugefügt} =1{1 Artikel auf der Liste} other{{count} Artikel auf der Liste}}'**
  String shopAdded(int count);

  /// No description provided for @shopAddedNames.
  ///
  /// In de, this message translates to:
  /// **'Auf der Liste: {name}'**
  String shopAddedNames(String name);

  /// No description provided for @shopAllStores.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get shopAllStores;

  /// No description provided for @shopAmount.
  ///
  /// In de, this message translates to:
  /// **'Menge'**
  String get shopAmount;

  /// No description provided for @shopUnit.
  ///
  /// In de, this message translates to:
  /// **'Einheit'**
  String get shopUnit;

  /// No description provided for @shopNote.
  ///
  /// In de, this message translates to:
  /// **'Notiz'**
  String get shopNote;

  /// No description provided for @shopItemName.
  ///
  /// In de, this message translates to:
  /// **'Artikel'**
  String get shopItemName;

  /// No description provided for @shopAnyStore.
  ///
  /// In de, this message translates to:
  /// **'Egal wo'**
  String get shopAnyStore;

  /// No description provided for @shopWhere.
  ///
  /// In de, this message translates to:
  /// **'Wo kaufen?'**
  String get shopWhere;

  /// No description provided for @shopUsuallyAt.
  ///
  /// In de, this message translates to:
  /// **'Meist bei {name} gekauft'**
  String shopUsuallyAt(String name);

  /// No description provided for @shopDepartment.
  ///
  /// In de, this message translates to:
  /// **'Abteilung'**
  String get shopDepartment;

  /// No description provided for @shopDepartmentHint.
  ///
  /// In de, this message translates to:
  /// **'Wird für diesen Artikel gemerkt — auch auf den anderen Geräten.'**
  String get shopDepartmentHint;

  /// No description provided for @shopStaple.
  ///
  /// In de, this message translates to:
  /// **'Immer da haben'**
  String get shopStaple;

  /// No description provided for @shopStapleHint.
  ///
  /// In de, this message translates to:
  /// **'Erscheint als Vorschlag, wenn es länger nicht gekauft wurde.'**
  String get shopStapleHint;

  /// No description provided for @shopDeleted.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ gelöscht'**
  String shopDeleted(String name);

  /// No description provided for @shopFor.
  ///
  /// In de, this message translates to:
  /// **'für {name}'**
  String shopFor(String name);

  /// No description provided for @shopManageStores.
  ///
  /// In de, this message translates to:
  /// **'Läden & Gänge'**
  String get shopManageStores;

  /// No description provided for @shopClearDone.
  ///
  /// In de, this message translates to:
  /// **'Erledigte entfernen'**
  String get shopClearDone;

  /// No description provided for @shopCleared.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Nichts zu entfernen} =1{1 erledigter Artikel entfernt} other{{count} erledigte Artikel entfernt}}'**
  String shopCleared(int count);

  /// No description provided for @shopGoShopping.
  ///
  /// In de, this message translates to:
  /// **'Einkaufen'**
  String get shopGoShopping;

  /// No description provided for @shopGoShoppingAt.
  ///
  /// In de, this message translates to:
  /// **'Einkaufen bei {name}'**
  String shopGoShoppingAt(String name);

  /// No description provided for @shopWhichStore.
  ///
  /// In de, this message translates to:
  /// **'Wo kaufst du ein?'**
  String get shopWhichStore;

  /// No description provided for @shopEmptyTitle.
  ///
  /// In de, this message translates to:
  /// **'Alles da!'**
  String get shopEmptyTitle;

  /// No description provided for @shopEmptyMessage.
  ///
  /// In de, this message translates to:
  /// **'Tippe oben, was fehlt — oder sag es einfach: „Milch, Eier und Spülmittel bei Rewe“.'**
  String get shopEmptyMessage;

  /// No description provided for @shopVoiceButton.
  ///
  /// In de, this message translates to:
  /// **'Sprechen'**
  String get shopVoiceButton;

  /// No description provided for @shopVoiceTitle.
  ///
  /// In de, this message translates to:
  /// **'Was fehlt?'**
  String get shopVoiceTitle;

  /// No description provided for @shopVoiceHint.
  ///
  /// In de, this message translates to:
  /// **'Zum Beispiel: „Zwei Liter Milch, Eier und Spülmittel bei Rewe“'**
  String get shopVoiceHint;

  /// No description provided for @shopOtherHint.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf ⋯ und wähle eine Abteilung — die App merkt es sich.'**
  String get shopOtherHint;

  /// No description provided for @shopDoneSection.
  ///
  /// In de, this message translates to:
  /// **'Erledigt ({count})'**
  String shopDoneSection(int count);

  /// No description provided for @shopRestock.
  ///
  /// In de, this message translates to:
  /// **'Bald wieder nötig:'**
  String get shopRestock;

  /// No description provided for @shopNotFoundAt.
  ///
  /// In de, this message translates to:
  /// **'Gab’s nicht bei {name}'**
  String shopNotFoundAt(String name);

  /// No description provided for @shopLastStore.
  ///
  /// In de, this message translates to:
  /// **'letztem Laden'**
  String get shopLastStore;

  /// No description provided for @storeModeTitle.
  ///
  /// In de, this message translates to:
  /// **'Bei {name}'**
  String storeModeTitle(String name);

  /// No description provided for @storeModeDone.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get storeModeDone;

  /// No description provided for @storeModeAllDone.
  ///
  /// In de, this message translates to:
  /// **'Alles im Wagen!'**
  String get storeModeAllDone;

  /// No description provided for @storeModeNotFound.
  ///
  /// In de, this message translates to:
  /// **'Gab’s nicht'**
  String get storeModeNotFound;

  /// No description provided for @storeModeCart.
  ///
  /// In de, this message translates to:
  /// **'Im Wagen ({count})'**
  String storeModeCart(int count);

  /// No description provided for @storeModeLeft.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Artikel ist noch offen.} other{{count} Artikel sind noch offen.}}'**
  String storeModeLeft(int count);

  /// No description provided for @storeModeMoveTo.
  ///
  /// In de, this message translates to:
  /// **'Für {name} vormerken'**
  String storeModeMoveTo(String name);

  /// No description provided for @storeModeKeep.
  ///
  /// In de, this message translates to:
  /// **'Auf der Liste lassen'**
  String get storeModeKeep;

  /// No description provided for @storesAdd.
  ///
  /// In de, this message translates to:
  /// **'Laden hinzufügen'**
  String get storesAdd;

  /// No description provided for @storesAddHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Lidl, Edeka, dm, Wochenmarkt'**
  String get storesAddHint;

  /// No description provided for @storesIntro.
  ///
  /// In de, this message translates to:
  /// **'Halte gedrückt und ziehe, um die Reihenfolge zu ändern. Tippe auf einen Laden für Name, Farbe und Gänge.'**
  String get storesIntro;

  /// No description provided for @storesOpen.
  ///
  /// In de, this message translates to:
  /// **'{count} offen'**
  String storesOpen(int count);

  /// No description provided for @storesDeleted.
  ///
  /// In de, this message translates to:
  /// **'{name} gelöscht'**
  String storesDeleted(String name);

  /// No description provided for @storesAisles.
  ///
  /// In de, this message translates to:
  /// **'Gang-Reihenfolge'**
  String get storesAisles;

  /// No description provided for @storesAislesHint.
  ///
  /// In de, this message translates to:
  /// **'Lernt beim Einkaufen von selbst mit. Hier kannst du sie auch selbst ziehen.'**
  String get storesAislesHint;

  /// No description provided for @storesAislesOf.
  ///
  /// In de, this message translates to:
  /// **'Gänge bei {name}'**
  String storesAislesOf(String name);

  /// No description provided for @storesDepartments.
  ///
  /// In de, this message translates to:
  /// **'Abteilungen'**
  String get storesDepartments;

  /// No description provided for @storesDepartmentsHint.
  ///
  /// In de, this message translates to:
  /// **'Reihenfolge der Ansicht „Alle“. Eigene Abteilungen mit +.'**
  String get storesDepartmentsHint;

  /// No description provided for @storesAddDepartment.
  ///
  /// In de, this message translates to:
  /// **'Abteilung hinzufügen'**
  String get storesAddDepartment;

  /// No description provided for @voiceListening.
  ///
  /// In de, this message translates to:
  /// **'Ich höre zu …'**
  String get voiceListening;

  /// No description provided for @voiceStarting.
  ///
  /// In de, this message translates to:
  /// **'Einen Moment …'**
  String get voiceStarting;

  /// No description provided for @voiceUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Spracherkennung ist auf diesem Gerät nicht verfügbar. Tippe es einfach:'**
  String get voiceUnavailable;

  /// No description provided for @voiceError.
  ///
  /// In de, this message translates to:
  /// **'Das hat nicht geklappt. Nochmal versuchen oder tippen:'**
  String get voiceError;

  /// No description provided for @voiceTypeInstead.
  ///
  /// In de, this message translates to:
  /// **'Milch, Eier, Brot …'**
  String get voiceTypeInstead;

  /// No description provided for @voiceRetry.
  ///
  /// In de, this message translates to:
  /// **'Nochmal'**
  String get voiceRetry;

  /// No description provided for @voiceDone.
  ///
  /// In de, this message translates to:
  /// **'Fertig'**
  String get voiceDone;

  /// No description provided for @voiceNothing.
  ///
  /// In de, this message translates to:
  /// **'Ich habe keinen Artikel verstanden.'**
  String get voiceNothing;

  /// No description provided for @voiceNothingHeard.
  ///
  /// In de, this message translates to:
  /// **'Nichts gehört. Tippe aufs Mikrofon und sprich.'**
  String get voiceNothingHeard;

  /// No description provided for @widgetOverdue.
  ///
  /// In de, this message translates to:
  /// **'überfällig'**
  String get widgetOverdue;

  /// No description provided for @widgetMealsTitle.
  ///
  /// In de, this message translates to:
  /// **'Essensplan'**
  String get widgetMealsTitle;

  /// No description provided for @widgetMealsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts geplant'**
  String get widgetMealsEmpty;

  /// No description provided for @widgetTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen'**
  String get widgetTomorrow;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
