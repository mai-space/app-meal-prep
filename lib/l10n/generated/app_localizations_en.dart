// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupIntro =>
      'All lists, recipes and settings, encrypted in one file — for a new phone or just in case. It cannot be read without the password.';

  @override
  String get backupCreate => 'Back up';

  @override
  String get backupRestore => 'Restore';

  @override
  String get backupCreated => 'Backup created';

  @override
  String get backupFailed => 'Sorry, that did not work.';

  @override
  String get backupPassphrase => 'Password';

  @override
  String get backupPassphraseCreateHint =>
      'Choose a password for the backup. It cannot be restored without it — keep it safe!';

  @override
  String get backupPassphraseRestoreHint => 'Backup password';

  @override
  String get backupPassphraseRepeat => 'Repeat password';

  @override
  String get backupPassphraseMismatch => 'Passwords do not match';

  @override
  String get backupPassphraseTooShort => 'At least 8 characters';

  @override
  String get backupPick => 'Choose backup';

  @override
  String get backupReplace => 'Replace';

  @override
  String get backupRestoreConfirmTitle => 'Replace all data?';

  @override
  String get backupRestoreConfirmText =>
      'Shopping list, recipes and settings on this device will be replaced by the backup. If you share your household, the devices sync again afterwards — newer changes from the others are kept.';

  @override
  String backupRestored(String date) {
    return 'Backup from $date restored';
  }

  @override
  String get backupShareSubject => 'Meal Prep backup';

  @override
  String get backupTooNew =>
      'This backup is from a newer app version. Please update the app.';

  @override
  String get backupUnsupported => 'Backups are not available here.';

  @override
  String get backupWrongApp => 'This is not a Meal Prep backup.';

  @override
  String get backupContinue => 'Continue';

  @override
  String get onboardingRestore => 'I have a backup';

  @override
  String get depProduce => 'Fruit & vegetables';

  @override
  String get depBakery => 'Bakery';

  @override
  String get depDairy => 'Dairy & chilled';

  @override
  String get depMeat => 'Meat & sausages';

  @override
  String get depFish => 'Fish';

  @override
  String get depFrozen => 'Frozen';

  @override
  String get depPasta => 'Pasta, rice & grains';

  @override
  String get depCanned => 'Canned & ready meals';

  @override
  String get depBaking => 'Baking';

  @override
  String get depSpices => 'Spices, oil & sauces';

  @override
  String get depBreakfast => 'Breakfast, coffee & tea';

  @override
  String get depSweets => 'Sweets & snacks';

  @override
  String get depDrinks => 'Drinks';

  @override
  String get depDrugstore => 'Toiletries';

  @override
  String get depHousehold => 'Household & cleaning';

  @override
  String get depBaby => 'Baby';

  @override
  String get depPet => 'Pets';

  @override
  String get depOther => 'Other';

  @override
  String get areaGeneral => 'Whole home';

  @override
  String get areaKitchen => 'Kitchen';

  @override
  String get areaBath => 'Bathroom';

  @override
  String get areaLiving => 'Living room';

  @override
  String get areaBedroom => 'Bedroom';

  @override
  String get areaLaundry => 'Laundry';

  @override
  String get areaOutside => 'Outside';

  @override
  String get tplVacuum => 'Vacuum';

  @override
  String get tplMop => 'Mop the floor';

  @override
  String get tplDust => 'Dusting';

  @override
  String get tplTrash => 'Empty the bins';

  @override
  String get tplDishwasher => 'Unload dishwasher';

  @override
  String get tplFridge => 'Clean the fridge';

  @override
  String get tplStove => 'Clean stove & oven';

  @override
  String get tplBathroom => 'Clean the bathroom';

  @override
  String get tplTowels => 'Change towels';

  @override
  String get tplDrain => 'Clean the drain';

  @override
  String get tplBedding => 'Change bedding';

  @override
  String get tplLaundry => 'Do the laundry';

  @override
  String get tplPlants => 'Water the plants';

  @override
  String get tplGlass => 'Take out glass';

  @override
  String get tplWindows => 'Clean windows';

  @override
  String get wasteResidual => 'General waste';

  @override
  String get wasteOrganic => 'Organic';

  @override
  String get wastePaper => 'Paper';

  @override
  String get wastePackaging => 'Packaging';

  @override
  String get wasteGlass => 'Glass';

  @override
  String get wasteOther => 'Other';

  @override
  String get appTitle => 'Meal Prep';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonNext => 'Next';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonSave => 'Save';

  @override
  String get commonUndo => 'Undo';

  @override
  String get tabToday => 'Today';

  @override
  String get tabShopping => 'Shopping';

  @override
  String get tabKitchen => 'Recipes';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonUnderstood => 'Got it';

  @override
  String get keyUnavailableTitle => 'Data not readable right now';

  @override
  String get keyUnavailableText =>
      'The key for your encrypted data is not available right now. Your data is safe — try again in a moment or restart your device.';

  @override
  String get unreadableTitle => 'Old data could not be read';

  @override
  String get unreadableText =>
      'Your previous data could no longer be decrypted on this device and was set aside. If you share your household with other devices, the shared lists come back with the next sync.';

  @override
  String get tabPlan => 'Plan';

  @override
  String get tabRecipes => 'Recipes';

  @override
  String get tabFamily => 'Family';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonCopied => 'Copied';

  @override
  String get commonShare => 'Share';

  @override
  String get familyTitle => 'Family';

  @override
  String get familyProfiles => 'Profiles';

  @override
  String get familyProfilesHint =>
      'For each person: intolerances, allergies and dislikes. The plan and shopping list follow them.';

  @override
  String memberMe(String name) {
    return '$name (me)';
  }

  @override
  String get memberAdd => 'Add person';

  @override
  String get memberAddHint => 'Also without their own phone, e.g. kids';

  @override
  String get memberRemove => 'Remove profile';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileName => 'Name';

  @override
  String get profileKind => 'Type';

  @override
  String get profileKindAdult => 'Adult';

  @override
  String get profileKindChild => 'Child';

  @override
  String get profileKindPet => 'Pet';

  @override
  String get profileEatsWithFamily => 'Usually eats with us';

  @override
  String get profileEatsWithFamilyHint =>
      'Included automatically when planning';

  @override
  String get dietTitle => 'Diet';

  @override
  String get dietKind => 'Diet';

  @override
  String get dietOmnivore => 'Everything';

  @override
  String get dietPescatarian => 'Pescatarian';

  @override
  String get dietVegetarian => 'Vegetarian';

  @override
  String get dietVegan => 'Vegan';

  @override
  String get dietIntolerances => 'Intolerances';

  @override
  String get dietAllergies => 'Allergies';

  @override
  String get dietAllergiesHint =>
      'Allergens never make it into the plan — not even as an AI suggestion.';

  @override
  String get dietDislikes => 'Dislikes';

  @override
  String get dietDislikesHint => 'One ingredient per line, e.g. coriander';

  @override
  String get dietNotes => 'Notes';

  @override
  String get dietNone => 'No restrictions';

  @override
  String get allergenGluten => 'Gluten';

  @override
  String get allergenLactose => 'Lactose';

  @override
  String get allergenFructose => 'Fructose';

  @override
  String get allergenHistamine => 'Histamine';

  @override
  String get allergenSorbitol => 'Sorbitol';

  @override
  String get allergenPeanut => 'Peanut';

  @override
  String get allergenTreeNut => 'Tree nuts';

  @override
  String get allergenEgg => 'Egg';

  @override
  String get allergenFish => 'Fish';

  @override
  String get allergenShellfish => 'Crustaceans';

  @override
  String get allergenSoy => 'Soy';

  @override
  String get allergenSesame => 'Sesame';

  @override
  String get allergenCelery => 'Celery';

  @override
  String get allergenMustard => 'Mustard';

  @override
  String get allergenLupin => 'Lupin';

  @override
  String get allergenSulphite => 'Sulphites';

  @override
  String get allergenMollusc => 'Molluscs';

  @override
  String get onboardingWelcome => 'Food for the whole family';

  @override
  String get onboardingIntro =>
      'Recipes, weekly plan and shopping list — matching everyone’s intolerances. Everything stays on your device; sharing is optional through your own server.';

  @override
  String get onboardingName => 'What’s your name?';

  @override
  String get onboardingStart => 'Let’s go';

  @override
  String get onboardingJoin => 'Connect to family server';

  @override
  String get onboardingJoinHint =>
      'You run your own Mai Hub? Just scan the invite — profiles, recipes and the list arrive by themselves.';

  @override
  String get onboardingStores => 'Where do you shop?';

  @override
  String get onboardingStoresHint =>
      'Items can be assigned to a store; in the store you see them in aisle order.';

  @override
  String get onboardingStoresMore => 'You can add more stores later.';

  @override
  String get onboardingDiet => 'And you?';

  @override
  String get onboardingDietHint =>
      'What can’t you eat, what don’t you eat? Add more people later under “Family”.';

  @override
  String get onboardingFinish => 'Done';

  @override
  String get familyStores => 'Stores';

  @override
  String get familyAbout => 'About';

  @override
  String get familyPrivacy =>
      'All data is stored encrypted on this device. No account with us, no ads, no analytics. With your own family server (Mai Hub) data is shared end-to-end encrypted — the server only sees ciphertext. Only AI requests go to your server in plain text, on explicit request, and are not stored there.';

  @override
  String get hubTitle => 'Family server';

  @override
  String get hubIntro =>
      'Optional: through your own Mai Hub the family shares profiles, recipes, weekly plan and shopping list — end-to-end encrypted.';

  @override
  String get hubConnect => 'Connect';

  @override
  String get hubNotConnected =>
      'Not connected — everything stays on this device';

  @override
  String hubConnectedAs(String handle) {
    return 'Connected as $handle';
  }

  @override
  String hubFamily(String name) {
    return 'Family: $name';
  }

  @override
  String get hubNoFamily => 'No family yet';

  @override
  String get hubCreateFamily => 'Create family';

  @override
  String get hubFamilyName => 'Family name';

  @override
  String get hubInvite => 'Invite family member';

  @override
  String get hubInviteIntro =>
      'On the other phone open Meal Prep → Family → Family server → “Scan invite”. The code is valid once, for 72 hours.';

  @override
  String hubSecurityCode(String code) {
    return 'Security code: $code';
  }

  @override
  String get hubSecurityCodeHint =>
      'Compare the code out loud — so nobody can get in between.';

  @override
  String get hubLinkApp => 'Connect another Mai app';

  @override
  String get hubLinkAppIntro =>
      'In the other Mai app (or on another device) choose “Existing account” and scan this code. Valid for a short time.';

  @override
  String get hubRecovery => 'Recovery key';

  @override
  String get hubRecoveryIntro =>
      'Write it down or print it. Without it your shared data is gone if all devices are lost.';

  @override
  String get hubSyncNow => 'Sync now';

  @override
  String get hubSyncing => 'Syncing …';

  @override
  String hubLastSync(String time) {
    return 'Last synced: $time';
  }

  @override
  String get hubNeverSynced => 'Not synced yet';

  @override
  String get hubWaitingForKeys =>
      'Waiting for a family member to grant access (happens automatically when their app syncs).';

  @override
  String hubError(String error) {
    return 'Sync failed: $error';
  }

  @override
  String get hubIdentityChanged =>
      'Warning: a family member’s security code changed. Sync paused.';

  @override
  String get hubDisconnect => 'Disconnect';

  @override
  String get hubDisconnectConfirm =>
      'This device will stop syncing. All data stays here.';

  @override
  String get hubServer => 'Server address';

  @override
  String get hubServerHint => 'e.g. https://hub.family.example';

  @override
  String get hubHandle => 'User name';

  @override
  String get hubHandleHint => 'lower case, e.g. alex';

  @override
  String get hubScanInvite => 'Scan invite';

  @override
  String get hubModeInvite => 'With invite';

  @override
  String get hubModeSetup => 'New server';

  @override
  String get hubModeLink => 'Existing account';

  @override
  String get hubModeRecover => 'Recover';

  @override
  String get hubSetupCode => 'Setup code';

  @override
  String get hubSetupCodeHint => 'Printed in the server log on first start';

  @override
  String get hubLinkCode => 'Pairing link (maihub:1/link…)';

  @override
  String get hubInviteCode => 'Invite link (maihub:1/invite…)';

  @override
  String get hubRecoveryKey => 'Recovery key';

  @override
  String get hubScan => 'Scan QR code';

  @override
  String get hubScanHint => 'Invite or pairing link from the other device';

  @override
  String get hubCheck => 'Check server';

  @override
  String hubCheckOk(String version) {
    return 'Server reachable (Mai Hub $version)';
  }

  @override
  String get hubCheckFailed => 'Server not reachable or not a Mai Hub';

  @override
  String get hubConnected => 'Connected';

  @override
  String hubFailed(String error) {
    return 'Connecting failed: $error';
  }

  @override
  String hubInviteFrom(String name) {
    return 'Invite to the family “$name”';
  }

  @override
  String get hubNetworkNote =>
      'The app only connects to the address entered here.';

  @override
  String get aiTitle => 'AI suggestions';

  @override
  String get aiSwitch => 'AI via the family server';

  @override
  String get aiSwitchHint =>
      'Weekly plan and new recipe ideas from your own language model (default: Gemma 4). Everything also works without AI.';

  @override
  String get aiNeedsServer => 'Needs a connected family server with AI.';

  @override
  String get aiNotAllowed =>
      'AI is off on the server or not enabled for Meal Prep.';

  @override
  String aiReady(String model) {
    return 'Ready ($model)';
  }

  @override
  String get aiConsentTitle => 'Request to your server';

  @override
  String get aiConsentText =>
      'For the suggestion, people’s short codes, their intolerances/allergies, diet, dislikes and your recipe titles are sent in plain text to your family server. Names are not sent, and the server stores none of it.';

  @override
  String get aiConsentOk => 'Got it';

  @override
  String get kitchenRecipes => 'Recipes';

  @override
  String get kitchenPlan => 'Meal plan';

  @override
  String get recipeAdd => 'Recipe';

  @override
  String get recipeEdit => 'Edit recipe';

  @override
  String get recipeAll => 'All';

  @override
  String get recipeFavorites => 'Favourites';

  @override
  String get recipeFavorite => 'Favourite';

  @override
  String get recipeNewCollection => 'Collection';

  @override
  String get recipeSearch => 'Search recipe or ingredient';

  @override
  String get recipeEmptyTitle => 'Your recipe book';

  @override
  String get recipeEmptyMessage =>
      'Write down your favourite recipes — or paste a whole recipe as text. Family stories belong here too.';

  @override
  String get recipeNoMatch => 'Nothing found';

  @override
  String recipeServings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servings',
      one: '1 serving',
    );
    return '$_temp0';
  }

  @override
  String get recipeServingsLabel => 'Servings';

  @override
  String recipeMinutes(int count) {
    return '$count min';
  }

  @override
  String get recipeTitle => 'Dish name';

  @override
  String get recipeNeedsTitle => 'Please give the recipe a name.';

  @override
  String get recipeIngredients => 'Ingredients';

  @override
  String get recipeIngredientsHint =>
      'One per line, in order of use:\n200 g flour\n2 eggs\nFor the sauce:';

  @override
  String get recipeSteps => 'Method';

  @override
  String get recipeStepsHint =>
      'Separate steps with a blank line. Times like “20 minutes” become timers in cooking mode.';

  @override
  String get recipeMoreDetails => 'More details (times, tips, story …)';

  @override
  String get recipePrep => 'Prep';

  @override
  String get recipeCook => 'Cook';

  @override
  String get recipeRest => 'Rest';

  @override
  String get recipeEasy => 'Easy';

  @override
  String get recipeMedium => 'Medium';

  @override
  String get recipeHard => 'Challenging';

  @override
  String get recipeTags => 'Tags';

  @override
  String get recipeTagsHint => 'e.g. vegetarian, summer, Italian';

  @override
  String get recipeTips => 'Tips & tricks';

  @override
  String get recipeStory => 'The story behind it';

  @override
  String get recipeStoryHint =>
      'What does this dish remind you of? Who is it from?';

  @override
  String get recipeSource => 'Source';

  @override
  String recipeSourceLabel(String name) {
    return 'Source: $name';
  }

  @override
  String get recipePasteTitle => 'Paste a whole recipe';

  @override
  String get recipePasteHint =>
      'Paste text — ingredients and method are detected automatically.';

  @override
  String get recipePasteApply => 'Apply';

  @override
  String get recipeGone => 'This recipe no longer exists.';

  @override
  String recipeDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String get recipePlan => 'Add to meal plan';

  @override
  String get recipeToList => 'Shop';

  @override
  String get recipeCookNow => 'Cook';

  @override
  String get recipeToListTitle => 'What do you need?';

  @override
  String get recipeToListHint =>
      'Uncheck what you already have. Matching items on the list are merged.';

  @override
  String recipeToListConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count ingredients',
      one: 'Add 1 ingredient',
    );
    return '$_temp0';
  }

  @override
  String get cookStep => 'Step';

  @override
  String cookStepOf(int a, int b) {
    return '$a / $b';
  }

  @override
  String get cookBack => 'Back';

  @override
  String get cookNext => 'Next';

  @override
  String get cookFinish => 'Enjoy!';

  @override
  String get planAdd => 'Plan a meal';

  @override
  String planAdded(String name) {
    return '“$name” planned';
  }

  @override
  String planFreeText(String name) {
    return 'Add “$name”';
  }

  @override
  String get planPickHint => 'Search recipe or e.g. “order pizza”';

  @override
  String get planToday => 'Today';

  @override
  String get planWeekToList => 'Shop this week’s ingredients';

  @override
  String get planWeekSource => 'meal plan';

  @override
  String get planNothingToBuy => 'No recipes planned this week.';

  @override
  String get todayMeal => 'Today';

  @override
  String get todayShoppingEmpty => 'Shopping list is empty';

  @override
  String get planFamily => 'Family plan';

  @override
  String get planFamilyHint =>
      'Fills free days with recipes that suit everyone';

  @override
  String get planWithAi => 'Plan with AI';

  @override
  String get planEaters => 'Who’s eating?';

  @override
  String planDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free days',
      one: '1 free day',
    );
    return '$_temp0';
  }

  @override
  String get planReroll => 'Shuffle';

  @override
  String get planApply => 'Apply';

  @override
  String planApplied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meals planned',
      one: '1 meal planned',
    );
    return '$_temp0';
  }

  @override
  String planExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes don’t suit everyone',
      one: '1 recipe doesn’t suit everyone',
    );
    return '$_temp0';
  }

  @override
  String planUnfilled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No suitable recipes for $count days',
      one: 'No suitable recipe for 1 day',
    );
    return '$_temp0';
  }

  @override
  String get planNoRecipes =>
      'No suitable recipes yet. Add recipes or let the AI suggest some.';

  @override
  String get planNothingFree => 'This week is already fully planned.';

  @override
  String planSoft(String what) {
    return 'Dislikes: $what';
  }

  @override
  String conflictFor(String name, String what) {
    return 'Not for $name: $what';
  }

  @override
  String conflictDiet(String diet) {
    return 'Not $diet';
  }

  @override
  String get conflictsTitle => 'Doesn’t suit everyone';

  @override
  String get conflictSubstitutes => 'Substitutes';

  @override
  String get aiWish => 'Wishes (optional)';

  @override
  String get aiWishHint => 'e.g. quick on weekdays, more veggies';

  @override
  String get aiSuggest => 'Suggest';

  @override
  String get aiThinking =>
      'The model is thinking … (can take a few minutes on the server)';

  @override
  String aiFailed(String error) {
    return 'No suggestion possible: $error';
  }

  @override
  String get aiEmpty => 'The answer was not usable. Please try again.';

  @override
  String get aiNewRecipe => 'New idea · saved as a recipe';

  @override
  String get aiUnsafe => 'Discarded — doesn’t suit everyone';

  @override
  String get aiSource => 'AI suggestion';

  @override
  String get recipeContains => 'Contains';

  @override
  String get recipeContainsHint =>
      'Detected from the ingredients — tap to correct';

  @override
  String get recipeAllergensEdit => 'Correct allergens';

  @override
  String get recipeAllergensDetected => 'detected';

  @override
  String get recipeFitsAll => 'Suits everyone';

  @override
  String get recipeDietVegan => 'vegan';

  @override
  String get recipeDietVegetarian => 'vegetarian';

  @override
  String get recipeDietPescatarian => 'with fish';

  @override
  String get recipeDietOmnivore => 'with meat';

  @override
  String get shopAddHint => 'What’s missing? e.g. “2 l milk, eggs”';

  @override
  String get shopVoiceTooltip => 'Add by voice';

  @override
  String shopAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items on the list',
      one: '1 item on the list',
      zero: 'Nothing added',
    );
    return '$_temp0';
  }

  @override
  String shopAddedNames(String name) {
    return 'On the list: $name';
  }

  @override
  String get shopAllStores => 'All';

  @override
  String get shopAmount => 'Amount';

  @override
  String get shopUnit => 'Unit';

  @override
  String get shopNote => 'Note';

  @override
  String get shopItemName => 'Item';

  @override
  String get shopAnyStore => 'Anywhere';

  @override
  String get shopWhere => 'Where to buy?';

  @override
  String shopUsuallyAt(String name) {
    return 'Usually bought at $name';
  }

  @override
  String get shopDepartment => 'Department';

  @override
  String get shopDepartmentHint =>
      'Remembered for this item — on the other devices too.';

  @override
  String get shopStaple => 'Always keep in stock';

  @override
  String get shopStapleHint =>
      'Suggested again when it hasn’t been bought for a while.';

  @override
  String shopDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String shopFor(String name) {
    return 'for $name';
  }

  @override
  String get shopManageStores => 'Stores & aisles';

  @override
  String get shopClearDone => 'Remove checked items';

  @override
  String shopCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checked items removed',
      one: '1 checked item removed',
      zero: 'Nothing to remove',
    );
    return '$_temp0';
  }

  @override
  String get shopGoShopping => 'Go shopping';

  @override
  String shopGoShoppingAt(String name) {
    return 'Shop at $name';
  }

  @override
  String get shopWhichStore => 'Where are you shopping?';

  @override
  String get shopEmptyTitle => 'All stocked up!';

  @override
  String get shopEmptyMessage =>
      'Type what’s missing above — or just say it: “milk, eggs and dish soap at Rewe”.';

  @override
  String get shopVoiceButton => 'Speak';

  @override
  String get shopVoiceTitle => 'What’s missing?';

  @override
  String get shopVoiceHint =>
      'For example: “Two litres of milk, eggs and dish soap at Rewe”';

  @override
  String get shopOtherHint =>
      'Tap ⋯ and pick a department — the app will remember.';

  @override
  String shopDoneSection(int count) {
    return 'Checked ($count)';
  }

  @override
  String get shopRestock => 'Needed again soon:';

  @override
  String shopNotFoundAt(String name) {
    return 'Not available at $name';
  }

  @override
  String get shopLastStore => 'last store';

  @override
  String storeModeTitle(String name) {
    return 'At $name';
  }

  @override
  String get storeModeDone => 'Done';

  @override
  String get storeModeAllDone => 'All in the cart!';

  @override
  String get storeModeNotFound => 'Not available';

  @override
  String storeModeCart(int count) {
    return 'In the cart ($count)';
  }

  @override
  String storeModeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are still open.',
      one: '1 item is still open.',
    );
    return '$_temp0';
  }

  @override
  String storeModeMoveTo(String name) {
    return 'Save for $name';
  }

  @override
  String get storeModeKeep => 'Keep on the list';

  @override
  String get storesAdd => 'Add store';

  @override
  String get storesAddHint => 'e.g. Lidl, Edeka, farmers market';

  @override
  String get storesIntro =>
      'Long-press and drag to reorder. Tap a store for name, colour and aisles.';

  @override
  String storesOpen(int count) {
    return '$count open';
  }

  @override
  String storesDeleted(String name) {
    return '$name deleted';
  }

  @override
  String get storesAisles => 'Aisle order';

  @override
  String get storesAislesHint =>
      'Learns automatically while you shop. You can also drag it yourself here.';

  @override
  String storesAislesOf(String name) {
    return 'Aisles at $name';
  }

  @override
  String get storesDepartments => 'Departments';

  @override
  String get storesDepartmentsHint =>
      'Order of the “All” view. Add your own with +.';

  @override
  String get storesAddDepartment => 'Add department';

  @override
  String get voiceListening => 'Listening …';

  @override
  String get voiceStarting => 'One moment …';

  @override
  String get voiceUnavailable =>
      'Speech recognition isn’t available on this device. Just type it:';

  @override
  String get voiceError => 'That didn’t work. Try again or type:';

  @override
  String get voiceTypeInstead => 'Milk, eggs, bread …';

  @override
  String get voiceRetry => 'Try again';

  @override
  String get voiceDone => 'Done';

  @override
  String get voiceNothing => 'I didn’t catch any items.';

  @override
  String get voiceNothingHeard =>
      'Didn’t hear anything. Tap the microphone and speak.';

  @override
  String get widgetOverdue => 'overdue';

  @override
  String get widgetMealsTitle => 'Meal plan';

  @override
  String get widgetMealsEmpty => 'Nothing planned yet';

  @override
  String get widgetTomorrow => 'Tomorrow';
}
