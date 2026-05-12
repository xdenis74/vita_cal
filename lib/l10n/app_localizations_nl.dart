// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTagline => 'Eet goed. Leef lang.';

  @override
  String get navHome => 'Home';

  @override
  String get navRecipes => 'Recepten';

  @override
  String get navWellness => 'Welzijn';

  @override
  String get navProfile => 'Profiel';

  @override
  String get authTagline => 'Eet goed. Leef lang.';

  @override
  String get authEmailHint => 'Voer uw e-mailadres in';

  @override
  String get authEmailInvalid => 'Ongeldig e-mailadres';

  @override
  String get authPasswordHint => 'Voer uw wachtwoord in';

  @override
  String get authPasswordMinLength =>
      'Wachtwoord moet minimaal 6 tekens bevatten';

  @override
  String get authSignIn => 'Inloggen';

  @override
  String get authSignUp => 'Account aanmaken';

  @override
  String get authNoAccount => 'Geen account? Maak er een aan';

  @override
  String get authHasAccount => 'Heb je al een account? Log in';

  @override
  String get onboardingWelcomeTitle => 'Eet goed. Leef lang.';

  @override
  String get onboardingStartJourney => 'Begin de reis';

  @override
  String get onboardingTellUsAboutYou => 'Vertel ons over jezelf';

  @override
  String get onboardingPersonalizeDesc =>
      'We hebben een paar gegevens nodig om je plan te personaliseren.';

  @override
  String get onboardingFirstName => 'Voornaam';

  @override
  String get onboardingFirstNameHint => 'Hoe heet je?';

  @override
  String get onboardingSex => 'Geslacht';

  @override
  String get onboardingSexMale => 'Man';

  @override
  String get onboardingSexFemale => 'Vrouw';

  @override
  String get onboardingAge => 'Leeftijd';

  @override
  String get onboardingWeightKg => 'Gewicht (kg)';

  @override
  String get onboardingHeightCm => 'Lengte (cm)';

  @override
  String get onboardingContinue => 'Verder';

  @override
  String get onboardingGoalTitle => 'Wat is je doel?';

  @override
  String get onboardingActivityTitle => 'Hoe actief ben je?';

  @override
  String get onboardingDailyPlan => 'Je dagelijks plan';

  @override
  String get onboardingKcalPerDay => 'kcal / dag';

  @override
  String get onboardingProtein => 'Eiwitten';

  @override
  String get onboardingCarbs => 'Koolhydraten';

  @override
  String get onboardingFat => 'Vetten';

  @override
  String get onboardingLetsStart => 'Laten we beginnen!';

  @override
  String get goalLoseWeight => 'Afvallen';

  @override
  String get goalMaintain => 'Gewicht behouden';

  @override
  String get goalMuscle => 'Spieren opbouwen';

  @override
  String get goalRemodel => 'Lichaamsrecompositie';

  @override
  String get goalLongevity => 'Lang leven';

  @override
  String get goalPerformance => 'Prestatie';

  @override
  String get activitySedentary => 'Zittend';

  @override
  String get activitySedentaryDesc => 'Kantoor, auto, bank. Ik geef het toe.';

  @override
  String get activityLightlyActive => 'Licht actief';

  @override
  String get activityLightlyActiveDesc =>
      'Korte wandelingen, lichte dagelijkse beweging.';

  @override
  String get activityModeratelyActive => 'Matig actief';

  @override
  String get activityModeratelyActiveDesc => '3-5 keer per week sporten.';

  @override
  String get activityVeryActive => 'Zeer actief';

  @override
  String get activityVeryActiveDesc => 'Bijna dagelijks intensieve trainingen.';

  @override
  String get activityAthlete => 'Atleet';

  @override
  String get activityAthleteDesc => 'Dagelijkse prestatietraining.';

  @override
  String get greetingMorning => 'Goedemorgen';

  @override
  String get greetingAfternoon => 'Goedemiddag';

  @override
  String get greetingEvening => 'Goedenavond';

  @override
  String get mealTypeBreakfast => 'Ontbijt';

  @override
  String get mealTypeLunch => 'Lunch';

  @override
  String get mealTypeDinner => 'Diner';

  @override
  String get mealTypeSnack => 'Tussendoortje';

  @override
  String get homeCaloriesConsumed => 'kcal geconsumeerd';

  @override
  String homeRemainingCalories(int count) {
    return '$count resterend';
  }

  @override
  String get homeTodaysMeals => 'Maaltijden van vandaag';

  @override
  String get homeAdd => 'Toevoegen';

  @override
  String get homePhotographFirstMeal => 'Fotografeer je eerste maaltijd';

  @override
  String get homeScanFood => 'Scan je eten';

  @override
  String get homeDeleteMealTitle => 'Maaltijd verwijderen?';

  @override
  String get homeDeleteMealConfirm =>
      'Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get homeLoadingMealsError => 'Fout bij het laden van maaltijden.';

  @override
  String get waterTitle => 'Water';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target glazen';
  }

  @override
  String get macroProtein => 'Eiwitten';

  @override
  String get macroCarbs => 'Koolhydraten';

  @override
  String get macroFat => 'Vetten';

  @override
  String get cameraAddMeal => 'Maaltijd toevoegen';

  @override
  String get cameraPhotoOrGallery =>
      'Maak een foto of kies een afbeelding van je eten';

  @override
  String get cameraPhotograph => 'Maak een foto';

  @override
  String get cameraOpenCamera => 'Camera openen';

  @override
  String get cameraChooseGallery => 'Kies uit galerij';

  @override
  String get cameraSelectExisting => 'Kies een bestaande foto';

  @override
  String get cameraAnalyzing => 'Calora Ai analyseert...';

  @override
  String get cameraIdentifying => 'Voedsel herkennen...';

  @override
  String get cameraCalculating => 'Voedingswaarden berekenen...';

  @override
  String get cameraAnalysisError => 'Analysefout:';

  @override
  String get analysisKilocalories => 'kilocalorieën';

  @override
  String get analysisProtein => 'Eiwitten';

  @override
  String get analysisCarbs => 'Koolhydraten';

  @override
  String get analysisFat => 'Vetten';

  @override
  String get analysisTipTitle => 'Calora Ai Tip';

  @override
  String get analysisMealType => 'Type maaltijd';

  @override
  String get analysisAddToJournal => 'Toevoegen aan dagboek';

  @override
  String get analysisMealAdded => 'Maaltijd succesvol toegevoegd!';

  @override
  String get analysisModify => 'Wijzigen';

  @override
  String get analysisRetakePhoto => 'Foto opnieuw maken';

  @override
  String get analysisUserNotAuth => 'Gebruiker niet geauthenticeerd';

  @override
  String get recipesTitle => 'Recepten';

  @override
  String get recipesSearchPlaceholder => 'Recepten zoeken...';

  @override
  String get recipesCategoryAll => 'Alles';

  @override
  String get recipesCategoryBreakfast => 'Ontbijt';

  @override
  String get recipesCategoryLunch => 'Lunch';

  @override
  String get recipesCategoryDinner => 'Diner';

  @override
  String get recipesCategorySnack => 'Tussendoortje';

  @override
  String get recipesCategoryQuick => 'Snel';

  @override
  String get recipesCategoryVegetarian => 'Vegetarisch';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Geen recepten gevonden';

  @override
  String get recipeNutritionPerServing => 'Voedingswaarde per portie';

  @override
  String get recipeIngredients => 'Ingrediënten';

  @override
  String get recipePreparationSteps => 'Bereidingsstappen';

  @override
  String get recipeServing => 'portie';

  @override
  String get recipeServings => 'porties';

  @override
  String get recipeAddToJournalToday => 'Toevoegen aan dagboek van vandaag';

  @override
  String get recipeAddedToJournal => 'Toegevoegd aan dagboek van vandaag!';

  @override
  String get recipeMustBeAuth => 'Je moet ingelogd zijn';

  @override
  String get recipeAddedFromCollection =>
      'Recept toegevoegd uit de Calora Ai collectie.';

  @override
  String get addRecipeTitle => 'Recept toevoegen';

  @override
  String get addRecipeQuote => 'Wij zijn niet alleen voor onszelf geboren';

  @override
  String get addRecipeRecipeName => 'Titel';

  @override
  String get addRecipeRecipeNameHint => 'Receptnaam';

  @override
  String get addRecipePhoto => 'Foto';

  @override
  String get addRecipeChoosePhoto => 'Kies een foto';

  @override
  String get addRecipeChangePhoto => 'Foto wijzigen';

  @override
  String get addRecipeIngredients => 'Ingrediënten';

  @override
  String get addRecipeIngredient => 'Ingrediënt';

  @override
  String get addRecipeQuantity => 'Hoeveelheid';

  @override
  String get addRecipeAddIngredient => 'Ingrediënt toevoegen';

  @override
  String get addRecipeSteps => 'Bereidingsstappen';

  @override
  String get addRecipeDescribeStep => 'Beschrijf de stap...';

  @override
  String get addRecipeAddStep => 'Stap toevoegen';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Bereidingstijd (min)';

  @override
  String get addRecipeServingsCount => 'Porties';

  @override
  String get addRecipeCaloriesPerServing => 'Calorieën per portie';

  @override
  String get addRecipeMacrosPerServing => 'Macro\'s per portie';

  @override
  String get addRecipeProteinG => 'Eiwitten (g)';

  @override
  String get addRecipeCarbsG => 'Koolhydraten (g)';

  @override
  String get addRecipeFatG => 'Vetten (g)';

  @override
  String get addRecipeCategory => 'Categorie';

  @override
  String get addRecipeSave => 'Recept opslaan';

  @override
  String get addRecipeSuccess => 'Recept succesvol toegevoegd!';

  @override
  String get addRecipeError => 'Fout bij het opslaan. Probeer het opnieuw.';

  @override
  String get addRecipeAtLeastOneIngredient =>
      'Voeg minstens één ingrediënt toe.';

  @override
  String get addRecipeAtLeastOneStep => 'Voeg minstens één bereidingsstap toe.';

  @override
  String get addRecipeEnterTitle => 'Voer een titel in';

  @override
  String get addRecipeRequired => 'Verplicht';

  @override
  String get wellnessExercisesForYou => 'Oefeningen voor jou';

  @override
  String get wellnessLongevityTips => 'Tips voor een lang leven';

  @override
  String get wellnessLongevityScore => 'Je levensduursscore';

  @override
  String get wellnessLongevityScoreDesc =>
      'Berekend op basis van reeks, calorie-inname en oefeningen';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count opeenvolgende dagen';
  }

  @override
  String get wellnessBodyRemodeling => 'Lichaamsrecompositie';

  @override
  String get wellnessRecommendedExercises => 'Aanbevolen oefeningen';

  @override
  String get wellnessRomeNotBuilt => 'Rome is niet in één dag gebouwd';

  @override
  String get exerciseStretchingName => 'Ochtendstretching';

  @override
  String get exerciseStretchingDesc =>
      '10 minuten stretchen voor flexibiliteit en energie.';

  @override
  String get exerciseSquatsName => 'Squats';

  @override
  String get exerciseSquatsDesc =>
      '3 sets × 15 herhalingen. De basis van een sterk lichaam.';

  @override
  String get exerciseGluteBridgeName => 'Glutebridge';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 sets × 20 herhalingen. Uitstekend voor lichaamsrecompositie.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 seconden. Sterke romp = elegante houding.';

  @override
  String get exercisePostMealWalkName => 'Wandeling na de maaltijd';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minuten rustig wandelen. Verlaagt de bloedsuiker met 30%.';

  @override
  String get exerciseBreathingName => '4-7-8 Ademhaling';

  @override
  String get exerciseBreathingDesc =>
      'Inademen 4s, vasthouden 7s, uitademen 8s. Vermindert stress.';

  @override
  String get tipHydrationTitle => 'Ochtendhydratie';

  @override
  String get tipHydrationDesc =>
      'Een glas water \'s ochtends activeert je metabolisme.';

  @override
  String get tipHarvardPlateTitle => 'Harvard Bord';

  @override
  String get tipHarvardPlateDesc =>
      '½ groenten, ¼ eiwitten, ¼ volkoren granen.';

  @override
  String get tipPostMealWalkTitle => 'Wandeling na de maaltijd';

  @override
  String get tipPostMealWalkDesc =>
      '15 minuten wandelen verlaagt de bloedsuiker met 30%.';

  @override
  String get tipSleepTitle => '7-8 uur slaap';

  @override
  String get tipSleepDesc => 'Goede slaap is de basis van gezondheid.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Vette vis 2-3 keer per week.';

  @override
  String get tipStressTitle => 'Stress en cortisol';

  @override
  String get tipStressDesc => 'Meditatie verlaagt cortisol en ontstekingen.';

  @override
  String get tipEatRainbowTitle => 'Eet de regenboog';

  @override
  String get tipEatRainbowDesc => 'Hoe kleurrijker je bord, hoe gezonder.';

  @override
  String get tipMuscleTitle => 'Spieren = lang leven';

  @override
  String get tipMuscleDesc =>
      'Spiermassa is de beste voorspeller van lang leven.';

  @override
  String get tipSocialTitle => 'Sociale contacten';

  @override
  String get tipSocialDesc =>
      'Gezonde sociale relaties verhogen de levensverwachting.';

  @override
  String get tipHydrationStudy =>
      'Voldoende hydratatie is essentieel voor het metabolisme, temperatuurregeling en orgaanfunctie. Zelfs milde dehydratatie kan cognitieve en fysieke prestaties aantasten.';

  @override
  String get tipHarvardPlateStudy =>
      'Een dieet rijk aan groenten (half bord), volkoren producten en mager eiwit vermindert het risico op chronische ziekten met tot 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Slechts 2-5 minuten licht wandelen na maaltijden vermindert bloedsuikerpieken aanzienlijk.';

  @override
  String get tipSleepStudy =>
      'Meta-analyse van 1,3 miljoen deelnemers: 7-8 uur slaap is geassocieerd met het laagste sterfterisico.';

  @override
  String get tipOmega3Study =>
      'Regelmatige consumptie van omega-3 vetzuren uit vis vermindert cardiovasculaire sterfte met 8%.';

  @override
  String get tipStressStudy =>
      'Systematische review toont aan dat mindfulness meditatie cortisolniveaus significant verlaagt.';

  @override
  String get tipEatRainbowStudy =>
      '5 gevarieerde porties fruit en groenten per dag was geassocieerd met 13% lagere totale sterfte.';

  @override
  String get tipMuscleStudy =>
      'Knijpkracht is een sterkere voorspeller van sterfte dan systolische bloeddruk.';

  @override
  String get tipSocialStudy =>
      'Meta-analyse van 308.849 deelnemers: sterke sociale relaties verhogen de overlevingskansen met 50%.';

  @override
  String get wellnessTapToReadStudy => 'Tik om het onderzoek te lezen';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Studie door $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Volledig onderzoek lezen';

  @override
  String get profileActiveDays => 'Actieve dagen';

  @override
  String get profileMealsLogged => 'Gelogde maaltijden';

  @override
  String get profileAverageCalories => 'Gem. calorieën';

  @override
  String get profileAchievements => 'Prestaties';

  @override
  String get profileBadgeFirstStep => 'Eerste stap';

  @override
  String get profileBadge7Days => '7 dagen op rij';

  @override
  String get profileBadge30Days => '30 dagen';

  @override
  String get profileBadge50Meals => '50 maaltijden gelogd';

  @override
  String get profileBadgeFirstRecipe => 'Eerste recept';

  @override
  String get profileBadge100Days => '100 dagen';

  @override
  String get profileYourWeight => 'Je gewicht';

  @override
  String get profileNoRecordYet => 'Nog geen gegevens';

  @override
  String get profileAddWeight => 'Gewicht toevoegen';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Opslaan';

  @override
  String get profileWeeklyCalories => 'Wekelijkse calorieën';

  @override
  String get profileSettings => 'Instellingen';

  @override
  String get profileDarkMode => 'Donkere modus';

  @override
  String get profileDarkModeAutomatic =>
      'Verandert automatisch met het systeem';

  @override
  String get profileNotifications => 'Meldingen';

  @override
  String get profileUnits => 'Eenheden';

  @override
  String get profileMetric => 'Metrisch';

  @override
  String get profileSignOut => 'Uitloggen';

  @override
  String get profileLanguage => 'Taal';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonDelete => 'Verwijderen';

  @override
  String get commonError => 'Fout';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonMeal => 'Maaltijd';

  @override
  String get commonExcellentChoice => 'Uitstekende keuze!';

  @override
  String get proverbMensSana => 'Een gezonde geest in een gezond lichaam';

  @override
  String get proverbNullaDies => 'Geen dag zonder vooruitgang';

  @override
  String get proverbGuttaCavat =>
      'De druppel holt de steen uit, volharding wint van intensiteit';

  @override
  String get proverbFestinaLente =>
      'Haast je langzaam, resultaten komen geleidelijk';

  @override
  String get proverbFaberEst => 'Iedereen is de architect van zijn eigen lot';

  @override
  String get proverbPerAspera => 'Door ontberingen naar de sterren';

  @override
  String get proverbInMedio => 'Deugd staat in balans';

  @override
  String get proverbOmulSfinteste => 'Jij geeft waarde aan je gewoontes';

  @override
  String get proverbGrijaDeAzi =>
      'De zorg van vandaag voorkomt de schade van morgen';

  @override
  String get proverbCineSeScola => 'De morgenstond heeft goud in de mond';

  @override
  String get proverbPicaturaMica => 'De kleine druppel holt de grote steen uit';

  @override
  String get cameraAddFood => 'Voedsel toevoegen';

  @override
  String get cameraAddFoodDesc => 'Kies hoe je wilt toevoegen';

  @override
  String get cameraScanFood => 'Eten scannen';

  @override
  String get cameraScanFoodDesc => 'Maak een foto of kies uit galerij';

  @override
  String get cameraScanBarcode => 'Barcode';

  @override
  String get cameraScanBarcodeDesc => 'Scan de barcode van het product';

  @override
  String get cameraScanLabel => 'Voedingslabel';

  @override
  String get cameraScanLabelDesc => 'Maak een foto van het label';

  @override
  String get cameraManualEntry => 'Handmatige invoer';

  @override
  String get cameraManualEntryDesc => 'Voer voedingswaarden in';

  @override
  String get cameraScanFridge => 'Koelkast scannen';

  @override
  String get cameraScanFridgeDesc =>
      'Ontdek recepten op basis van ingrediënten';

  @override
  String get manualEntryTitle => 'Handmatig toevoegen';

  @override
  String get manualEntryFoodName => 'Voedingsmiddel';

  @override
  String get manualEntryFoodNameHint => 'bijv. Kipfilet';

  @override
  String get manualEntryEstimate => 'Schatten met AI';

  @override
  String get manualEntryEstimating => 'Waarden schatten...';

  @override
  String get manualEntryEstimated => 'Waarden geschat door AI';

  @override
  String get manualEntryOrManual => 'of handmatig invullen';

  @override
  String get manualEntryCalories => 'Calorieën (kcal)';

  @override
  String get manualEntryProtein => 'Eiwitten (g)';

  @override
  String get manualEntryCarbs => 'Koolhydraten (g)';

  @override
  String get manualEntryFat => 'Vetten (g)';

  @override
  String get manualEntryQuantity => 'Hoeveelheid';

  @override
  String get manualEntryQuantityHint => 'bijv. 200g, 1 stuk';

  @override
  String get manualEntryAdd => 'Toevoegen aan dagboek';

  @override
  String get manualEntrySuccess => 'Voedsel succesvol toegevoegd!';

  @override
  String get manualEntryRequiredField => 'Verplicht veld';

  @override
  String get manualEntryInvalidNumber => 'Voer een geldig getal in';

  @override
  String get manualEntryNegativeError => 'Kan niet negatief zijn';

  @override
  String get manualEntryHighCalorieWarning => 'Meer dan 2000 kcal per maaltijd';

  @override
  String get wellnessScoreStreak => 'Reeks';

  @override
  String get wellnessScoreExercises => 'Oefeningen';

  @override
  String get wellnessScoreNutrition => 'Voeding';

  @override
  String get wellnessScoreConsistency => 'Consistentie';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points punten';
  }

  @override
  String get wellnessProfileError => 'Fout bij het laden van het profiel.';

  @override
  String get barcodeTitle => 'Barcode scannen';

  @override
  String get barcodePointCamera => 'Richt de camera op een barcode';

  @override
  String get barcodeProductNotFound => 'Product niet gevonden';

  @override
  String get barcodeProductNotFoundDesc =>
      'Dit product staat niet in de database';

  @override
  String get barcodeTryAgain => 'Opnieuw proberen';

  @override
  String get barcodeAddToJournal => 'Toevoegen aan dagboek';

  @override
  String get barcodeNutritionPer100g => 'Voedingswaarde per 100g';

  @override
  String get barcodeServingSize => 'Portiegrootte';

  @override
  String get barcodeNoNutrition => 'Voedingsinformatie niet beschikbaar';

  @override
  String get barcodeProductAdded => 'Product succesvol toegevoegd!';

  @override
  String get barcodeServings => 'Porties';

  @override
  String get labelScanTitle => 'Label scannen';

  @override
  String get labelScanDesc => 'Maak een foto van het voedingslabel';

  @override
  String get labelAnalyzing => 'Voedingslabel wordt gelezen...';

  @override
  String get fridgeScanTitle => 'Koelkast scannen';

  @override
  String get fridgeScanDesc => 'Maak een foto van de inhoud van je koelkast';

  @override
  String get fridgeAnalyzing => 'Inhoud van de koelkast wordt geanalyseerd...';

  @override
  String get fridgeIdentifying => 'Ingrediënten worden herkend...';

  @override
  String get fridgeFindingRecipes => 'Passende recepten zoeken...';

  @override
  String get fridgeIngredientsFound => 'Gevonden ingrediënten';

  @override
  String get fridgeSuggestedRecipes => 'Voorgestelde recepten';

  @override
  String get fridgeNoRecipesFound => 'Geen passende recepten gevonden';

  @override
  String get fridgeCookThis => 'Dit koken';

  @override
  String fridgeServings(int count) {
    return '$count porties';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Kies een taal';

  @override
  String get languageSelectionContinue => 'Verder';

  @override
  String get recipeCatBreakfast => 'Ontbijt';

  @override
  String get recipeCatLunch => 'Lunch';

  @override
  String get recipeCatDinner => 'Diner';

  @override
  String get recipeCatSnack => 'Tussendoortje';

  @override
  String get recipeByAuthor => 'door';

  @override
  String get recipeDetailError => 'Fout';

  @override
  String get recipeTitle_local_1 => 'Groenteomelet';

  @override
  String get recipeCat_local_1 => 'Ontbijt';

  @override
  String get recipeIng_local_1_0 => 'Eieren';

  @override
  String get recipeIngQty_local_1_0 => '3 st';

  @override
  String get recipeIng_local_1_1 => 'Rode paprika';

  @override
  String get recipeIngQty_local_1_1 => '½ st';

  @override
  String get recipeIng_local_1_2 => 'Cherrytomaatjes';

  @override
  String get recipeIngQty_local_1_2 => '5 st';

  @override
  String get recipeIng_local_1_3 => 'Bosui';

  @override
  String get recipeIngQty_local_1_3 => '2 stengels';

  @override
  String get recipeIng_local_1_4 => 'Fetakaas';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Olijfolie';

  @override
  String get recipeIngQty_local_1_5 => '1 el';

  @override
  String get recipeIng_local_1_6 => 'Zout en peper';

  @override
  String get recipeIngQty_local_1_6 => 'naar smaak';

  @override
  String get recipeStep_local_1_0 =>
      'Klop de eieren los met een snufje zout en peper.';

  @override
  String get recipeStep_local_1_1 =>
      'Snijd de paprika en cherrytomaatjes in kleine blokjes, de bosui in dunne ringen.';

  @override
  String get recipeStep_local_1_2 =>
      'Verhit de olie in een antiaanbakpan op middelhoog vuur.';

  @override
  String get recipeStep_local_1_3 =>
      'Giet de losgeklopte eieren erin en laat 1-2 minuten stollen.';

  @override
  String get recipeStep_local_1_4 =>
      'Voeg de groenten en verkruimelde feta toe, vouw de omelet dicht en bak nog 2 minuten.';

  @override
  String get recipeTitle_local_2 => 'Gegrilde Kipfilet';

  @override
  String get recipeCat_local_2 => 'Lunch';

  @override
  String get recipeIng_local_2_0 => 'Kipfilet';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Olijfolie';

  @override
  String get recipeIngQty_local_2_1 => '1 el';

  @override
  String get recipeIng_local_2_2 => 'Knoflook';

  @override
  String get recipeIngQty_local_2_2 => '2 teentjes';

  @override
  String get recipeIng_local_2_3 => 'Citroen';

  @override
  String get recipeIngQty_local_2_3 => '½ st';

  @override
  String get recipeIng_local_2_4 => 'Gedroogde oregano';

  @override
  String get recipeIngQty_local_2_4 => '1 tl';

  @override
  String get recipeIng_local_2_5 => 'Zout en peper';

  @override
  String get recipeIngQty_local_2_5 => 'naar smaak';

  @override
  String get recipeIng_local_2_6 => 'Gemengde sla';

  @override
  String get recipeIngQty_local_2_6 => 'om te serveren';

  @override
  String get recipeStep_local_2_0 =>
      'Marineer de kipfilet met olie, geperste knoflook, citroensap, oregano, zout en peper gedurende 10 minuten.';

  @override
  String get recipeStep_local_2_1 =>
      'Verwarm de grill of grillpan op hoog vuur.';

  @override
  String get recipeStep_local_2_2 =>
      'Bak de kip 5-6 minuten aan elke kant tot er gouden grillstrepen ontstaan.';

  @override
  String get recipeStep_local_2_3 =>
      'Laat het vlees 3 minuten rusten voor het snijden.';

  @override
  String get recipeStep_local_2_4 =>
      'Serveer in plakjes op een bedje van gemengde sla met een partje citroen.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Ontbijt';

  @override
  String get recipeIng_local_3_0 => 'Havervlokken';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Amandelmelk';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Griekse yoghurt';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Chiazaad';

  @override
  String get recipeIngQty_local_3_3 => '1 el';

  @override
  String get recipeIng_local_3_4 => 'Honing';

  @override
  String get recipeIngQty_local_3_4 => '1 tl';

  @override
  String get recipeIng_local_3_5 => 'Rode vruchten';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banaan';

  @override
  String get recipeIngQty_local_3_6 => '½ st';

  @override
  String get recipeStep_local_3_0 =>
      'Meng havervlokken, amandelmelk, yoghurt en chiazaad in een pot.';

  @override
  String get recipeStep_local_3_1 => 'Voeg de honing toe en roer goed.';

  @override
  String get recipeStep_local_3_2 =>
      'Dek af en zet een nacht in de koelkast (minimaal 6 uur).';

  @override
  String get recipeStep_local_3_3 =>
      'Voeg \'s ochtends plakjes banaan en rode vruchten toe.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Ontbijt';

  @override
  String get recipeIng_local_4_0 => 'Bevroren banaan';

  @override
  String get recipeIngQty_local_4_0 => '1 st';

  @override
  String get recipeIng_local_4_1 => 'Bevroren rode vruchten';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Kokosmelk';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Lijnzaad';

  @override
  String get recipeIngQty_local_4_4 => '1 tl';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ st';

  @override
  String get recipeStep_local_4_0 =>
      'Blend de bevroren banaan, rode vruchten en kokosmelk tot een dikke crème.';

  @override
  String get recipeStep_local_4_1 => 'Giet het mengsel in een kom.';

  @override
  String get recipeStep_local_4_2 =>
      'Garneer met granola, plakjes kiwi en lijnzaad.';

  @override
  String get recipeTitle_local_5 => 'Avocado Toast';

  @override
  String get recipeCat_local_5 => 'Ontbijt';

  @override
  String get recipeIng_local_5_0 => 'Volkoren brood';

  @override
  String get recipeIngQty_local_5_0 => '2 plakjes';

  @override
  String get recipeIng_local_5_1 => 'Rijpe avocado';

  @override
  String get recipeIngQty_local_5_1 => '1 st';

  @override
  String get recipeIng_local_5_2 => 'Citroen';

  @override
  String get recipeIngQty_local_5_2 => 'een paar druppels';

  @override
  String get recipeIng_local_5_3 => 'Cherrytomaatjes';

  @override
  String get recipeIngQty_local_5_3 => '4 st';

  @override
  String get recipeIng_local_5_4 => 'Chilivlokken';

  @override
  String get recipeIngQty_local_5_4 => 'optioneel';

  @override
  String get recipeIng_local_5_5 => 'Zeezout';

  @override
  String get recipeIngQty_local_5_5 => 'een snufje';

  @override
  String get recipeStep_local_5_0 =>
      'Rooster de plakjes volkoren brood tot ze knapperig zijn.';

  @override
  String get recipeStep_local_5_1 =>
      'Schil de avocado en prak deze met een vork, voeg citroensap en zout toe.';

  @override
  String get recipeStep_local_5_2 =>
      'Smeer de avocadopuree op het geroosterde brood.';

  @override
  String get recipeStep_local_5_3 =>
      'Garneer met gehalveerde cherrytomaatjes en chilivlokken.';

  @override
  String get recipeTitle_local_6 => 'Griekse Salade';

  @override
  String get recipeCat_local_6 => 'Lunch';

  @override
  String get recipeIng_local_6_0 => 'Komkommer';

  @override
  String get recipeIngQty_local_6_0 => '1 st';

  @override
  String get recipeIng_local_6_1 => 'Tomaten';

  @override
  String get recipeIngQty_local_6_1 => '2 st';

  @override
  String get recipeIng_local_6_2 => 'Groene paprika';

  @override
  String get recipeIngQty_local_6_2 => '1 st';

  @override
  String get recipeIng_local_6_3 => 'Rode ui';

  @override
  String get recipeIngQty_local_6_3 => '½ st';

  @override
  String get recipeIng_local_6_4 => 'Kalamata olijven';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Fetakaas';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Extra vierge olijfolie';

  @override
  String get recipeIngQty_local_6_6 => '2 el';

  @override
  String get recipeIng_local_6_7 => 'Gedroogde oregano';

  @override
  String get recipeIngQty_local_6_7 => '½ tl';

  @override
  String get recipeStep_local_6_0 =>
      'Snijd komkommer, tomaten en paprika in grote stukken.';

  @override
  String get recipeStep_local_6_1 => 'Snijd de rode ui in dunne halve ringen.';

  @override
  String get recipeStep_local_6_2 =>
      'Meng de groenten in een grote kom, voeg de olijven toe.';

  @override
  String get recipeStep_local_6_3 =>
      'Leg de feta er bovenop (heel of verkruimeld).';

  @override
  String get recipeStep_local_6_4 =>
      'Besprenkel met olijfolie en bestrooi met oregano.';

  @override
  String get recipeTitle_local_7 => 'Pasta met Tonijn';

  @override
  String get recipeCat_local_7 => 'Diner';

  @override
  String get recipeIng_local_7_0 => 'Volkoren penne';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Tonijn in water (blik)';

  @override
  String get recipeIngQty_local_7_1 => '1 blik';

  @override
  String get recipeIng_local_7_2 => 'Cherrytomaatjes';

  @override
  String get recipeIngQty_local_7_2 => '8 st';

  @override
  String get recipeIng_local_7_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_7_3 => '2 teentjes';

  @override
  String get recipeIng_local_7_4 => 'Olijfolie';

  @override
  String get recipeIngQty_local_7_4 => '1 el';

  @override
  String get recipeIng_local_7_5 => 'Verse basilicum';

  @override
  String get recipeIngQty_local_7_5 => 'een paar blaadjes';

  @override
  String get recipeIng_local_7_6 => 'Parmezaanse kaas';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Kook de pasta volgens de aanwijzingen op de verpakking. Giet af en bewaar 50 ml kookvocht.';

  @override
  String get recipeStep_local_7_1 =>
      'Fruit de knoflook in olijfolie in een grote pan gedurende 30 seconden.';

  @override
  String get recipeStep_local_7_2 =>
      'Voeg de gehalveerde cherrytomaatjes toe en bak 3-4 minuten.';

  @override
  String get recipeStep_local_7_3 =>
      'Voeg de uitgelekte tonijn en gekookte pasta toe, plus een scheut kookvocht.';

  @override
  String get recipeStep_local_7_4 =>
      'Serveer met geraspte Parmezaan en verse basilicum.';

  @override
  String get recipeTitle_local_8 => 'Romige Tomatensoep';

  @override
  String get recipeCat_local_8 => 'Lunch';

  @override
  String get recipeIng_local_8_0 => 'Geroosterde tomaten (blik)';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Ui';

  @override
  String get recipeIngQty_local_8_1 => '1 st';

  @override
  String get recipeIng_local_8_2 => 'Knoflook';

  @override
  String get recipeIngQty_local_8_2 => '3 teentjes';

  @override
  String get recipeIng_local_8_3 => 'Groentebouillon';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Kookroom';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Olijfolie';

  @override
  String get recipeIngQty_local_8_5 => '1 el';

  @override
  String get recipeIng_local_8_6 => 'Gedroogde basilicum';

  @override
  String get recipeIngQty_local_8_6 => '1 tl';

  @override
  String get recipeIng_local_8_7 => 'Zout en peper';

  @override
  String get recipeIngQty_local_8_7 => 'naar smaak';

  @override
  String get recipeStep_local_8_0 =>
      'Fruit de gesnipperde ui en knoflook in olijfolie gedurende 3-4 minuten.';

  @override
  String get recipeStep_local_8_1 =>
      'Voeg de tomaten uit blik, bouillon en basilicum toe. Laat 15 minuten sudderen.';

  @override
  String get recipeStep_local_8_2 =>
      'Pureer alles met een staafmixer tot een gladde soep.';

  @override
  String get recipeStep_local_8_3 =>
      'Roer de room erdoor en breng op smaak met zout en peper.';

  @override
  String get recipeStep_local_8_4 =>
      'Serveer warm met een toefje room en croutons.';

  @override
  String get recipeTitle_local_9 => 'Gegrilde Zalm';

  @override
  String get recipeCat_local_9 => 'Diner';

  @override
  String get recipeIng_local_9_0 => 'Zalmfilet';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Olijfolie';

  @override
  String get recipeIngQty_local_9_1 => '1 el';

  @override
  String get recipeIng_local_9_2 => 'Citroen';

  @override
  String get recipeIngQty_local_9_2 => '1 st';

  @override
  String get recipeIng_local_9_3 => 'Verse dille';

  @override
  String get recipeIngQty_local_9_3 => '2 el';

  @override
  String get recipeIng_local_9_4 => 'Asperges';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Zout en peper';

  @override
  String get recipeIngQty_local_9_5 => 'naar smaak';

  @override
  String get recipeStep_local_9_0 =>
      'Breng de zalmfilet op smaak met zout, peper en citroensap.';

  @override
  String get recipeStep_local_9_1 =>
      'Verwarm de grill op hoog vuur. Bestrijk de zalm met olijfolie.';

  @override
  String get recipeStep_local_9_2 =>
      'Gril de zalm met de huid naar beneden 4 minuten, draai om en gril nog 3 minuten.';

  @override
  String get recipeStep_local_9_3 =>
      'Gril ondertussen de asperges met olie 3-4 minuten.';

  @override
  String get recipeStep_local_9_4 =>
      'Serveer de zalm op de asperges met verse dille en een partje citroen.';

  @override
  String get recipeTitle_local_10 => 'Caesar Salade';

  @override
  String get recipeCat_local_10 => 'Lunch';

  @override
  String get recipeIng_local_10_0 => 'Romeinse sla';

  @override
  String get recipeIngQty_local_10_0 => '1 groot';

  @override
  String get recipeIng_local_10_1 => 'Gegrilde kipfilet';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmezaanse kaas';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Croutons';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Caesardressing';

  @override
  String get recipeIngQty_local_10_4 => '2 el';

  @override
  String get recipeIng_local_10_5 => 'Citroen';

  @override
  String get recipeIngQty_local_10_5 => 'een paar druppels';

  @override
  String get recipeStep_local_10_0 =>
      'Was en scheur de Romeinse sla in grote stukken.';

  @override
  String get recipeStep_local_10_1 =>
      'Snijd de gekookte kipfilet in dunne reepjes.';

  @override
  String get recipeStep_local_10_2 => 'Meng de sla met de Caesardressing.';

  @override
  String get recipeStep_local_10_3 =>
      'Leg de kip, croutons en geraspte Parmezaan erbovenop.';

  @override
  String get recipeStep_local_10_4 =>
      'Besprenkel met een paar druppels citroen en serveer direct.';

  @override
  String get recipeTitle_local_11 => 'Polenta met Kaas';

  @override
  String get recipeCat_local_11 => 'Diner';

  @override
  String get recipeIng_local_11_0 => 'Maïsmeel';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Water';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Telemeakaas';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Zure room';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Boter';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Zout';

  @override
  String get recipeIngQty_local_11_5 => '½ tl';

  @override
  String get recipeStep_local_11_0 =>
      'Breng het gezouten water aan de kook in een pan.';

  @override
  String get recipeStep_local_11_1 =>
      'Voeg wanneer het kookt geleidelijk het maïsmeel toe terwijl je continu roert.';

  @override
  String get recipeStep_local_11_2 =>
      'Kook op laag vuur 20 minuten, af en toe roerend.';

  @override
  String get recipeStep_local_11_3 =>
      'Serveer de warme polenta met verkruimelde telemeakaas, zure room en een klontje boter.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Lunch';

  @override
  String get recipeIng_local_12_0 => 'Zilvervliesrijst';

  @override
  String get recipeIngQty_local_12_0 => '80 g (droog)';

  @override
  String get recipeIng_local_12_1 => 'Kikkererwten (blik)';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocado';

  @override
  String get recipeIngQty_local_12_2 => '½ st';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Wortel';

  @override
  String get recipeIngQty_local_12_4 => '1 st';

  @override
  String get recipeIng_local_12_5 => 'Rode kool';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Tahinisaus';

  @override
  String get recipeIngQty_local_12_6 => '2 el';

  @override
  String get recipeIng_local_12_7 => 'Sesamzaad';

  @override
  String get recipeIngQty_local_12_7 => '1 tl';

  @override
  String get recipeStep_local_12_0 =>
      'Kook de zilvervliesrijst volgens de aanwijzingen op de verpakking.';

  @override
  String get recipeStep_local_12_1 =>
      'Rasp de wortel en snijd de rode kool in dunne reepjes. Snijd de avocado in plakjes.';

  @override
  String get recipeStep_local_12_2 =>
      'Verwarm de kikkererwten in een pan met een snufje paprika en zout gedurende 3 minuten.';

  @override
  String get recipeStep_local_12_3 =>
      'Schik alles in een kom: rijst, kikkererwten, avocado, edamame, wortel, kool.';

  @override
  String get recipeStep_local_12_4 =>
      'Besprenkel met tahinisaus en bestrooi met sesamzaad.';

  @override
  String get recipeTitle_local_13 => 'Proteïne Pannenkoeken';

  @override
  String get recipeCat_local_13 => 'Ontbijt';

  @override
  String get recipeIng_local_13_0 => 'Rijpe banaan';

  @override
  String get recipeIngQty_local_13_0 => '1 st';

  @override
  String get recipeIng_local_13_1 => 'Eieren';

  @override
  String get recipeIngQty_local_13_1 => '2 st';

  @override
  String get recipeIng_local_13_2 => 'Vanille whey proteïne';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Havervlokken';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bakpoeder';

  @override
  String get recipeIngQty_local_13_4 => 'een snufje';

  @override
  String get recipeIng_local_13_5 => 'Rode vruchten';

  @override
  String get recipeIngQty_local_13_5 => 'voor garnering';

  @override
  String get recipeIng_local_13_6 => 'Ahornsiroop';

  @override
  String get recipeIngQty_local_13_6 => '1 tl';

  @override
  String get recipeStep_local_13_0 =>
      'Blend de banaan, eieren, proteïne, havervlokken en bakpoeder tot een glad beslag.';

  @override
  String get recipeStep_local_13_1 =>
      'Verhit een antiaanbakpan op middelhoog vuur.';

  @override
  String get recipeStep_local_13_2 =>
      'Giet ongeveer 2 eetlepels beslag per pannenkoek.';

  @override
  String get recipeStep_local_13_3 =>
      'Bak 2 minuten aan één kant (tot er belletjes verschijnen), draai om voor 1 minuut.';

  @override
  String get recipeStep_local_13_4 =>
      'Serveer gestapeld met rode vruchten en een straaltje ahornsiroop.';

  @override
  String get recipeTitle_local_14 => 'Kipwrap';

  @override
  String get recipeCat_local_14 => 'Lunch';

  @override
  String get recipeIng_local_14_0 => 'Volkoren tortilla';

  @override
  String get recipeIngQty_local_14_0 => '1 groot';

  @override
  String get recipeIng_local_14_1 => 'Gekookte kipfilet';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'IJsbergsla';

  @override
  String get recipeIngQty_local_14_2 => '2 bladeren';

  @override
  String get recipeIng_local_14_3 => 'Tomaat';

  @override
  String get recipeIngQty_local_14_3 => '½ st';

  @override
  String get recipeIng_local_14_4 => 'Griekse yoghurt';

  @override
  String get recipeIngQty_local_14_4 => '2 el';

  @override
  String get recipeIng_local_14_5 => 'Dijonmosterd';

  @override
  String get recipeIngQty_local_14_5 => '1 tl';

  @override
  String get recipeIng_local_14_6 => 'Maïskorrels';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Meng de yoghurt met de mosterd voor de dressing.';

  @override
  String get recipeStep_local_14_1 => 'Smeer de dressing op de tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Voeg de gescheurde sla, gesneden kip, gesneden tomaat en maïs toe.';

  @override
  String get recipeStep_local_14_3 =>
      'Rol de tortilla strak op, vouw eerst de uiteinden in.';

  @override
  String get recipeStep_local_14_4 => 'Snijd diagonaal doormidden en serveer.';

  @override
  String get recipeTitle_local_15 => 'Quinoa Bowl';

  @override
  String get recipeCat_local_15 => 'Diner';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (droog)';

  @override
  String get recipeIng_local_15_1 => 'Zoete aardappel';

  @override
  String get recipeIngQty_local_15_1 => '1 middelgroot';

  @override
  String get recipeIng_local_15_2 => 'Verse spinazie';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Kikkererwten (blik)';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Zongedroogde tomaten';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Olijfolie';

  @override
  String get recipeIngQty_local_15_5 => '1 el';

  @override
  String get recipeIng_local_15_6 => 'Citroen';

  @override
  String get recipeIngQty_local_15_6 => '½ st';

  @override
  String get recipeIng_local_15_7 => 'Pompoenpitten';

  @override
  String get recipeIngQty_local_15_7 => '1 el';

  @override
  String get recipeStep_local_15_0 =>
      'Kook de quinoa volgens de aanwijzingen (meestal 15 minuten in dubbel water).';

  @override
  String get recipeStep_local_15_1 =>
      'Snijd de zoete aardappel in blokjes en rooster op 200°C gedurende 15 minuten met een beetje olie.';

  @override
  String get recipeStep_local_15_2 =>
      'Verwarm de kikkererwten in een pan met een snufje paprika.';

  @override
  String get recipeStep_local_15_3 =>
      'Schik in een kom: quinoa, zoete aardappel, spinazie, kikkererwten, zongedroogde tomaten.';

  @override
  String get recipeStep_local_15_4 =>
      'Besprenkel met olijfolie en citroensap, bestrooi met pompoenpitten.';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'Body Mass Index';

  @override
  String get profileBmiUnderweight => 'Ondergewicht';

  @override
  String get profileBmiNormal => 'Normaal';

  @override
  String get profileBmiOverweight => 'Overgewicht';

  @override
  String get profileBmiObese => 'Obesitas';

  @override
  String get homeLongevityScore => 'Levensduur-score';

  @override
  String homeBiologicalAge(int age) {
    return 'Je lichaam is $age jaar oud';
  }

  @override
  String get homeLongevityMotivationHigh => 'Uitstekend! Ga zo door!';

  @override
  String get homeLongevityMotivationMedium => 'Goede voortgang, ga door!';

  @override
  String get homeLongevityMotivationLow => 'Elke stap telt!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Je voegt $years jaar toe aan je leven';
  }

  @override
  String homeStreakDays(int count) {
    return '$count dagen';
  }

  @override
  String get profileBadge200Meals => '200 maaltijden';

  @override
  String get profileBadge365Days => '365 dagen';

  @override
  String get profileBadgeHealthyBmi => 'Gezonde BMI';

  @override
  String get wellnessAiGuidance => 'Persoonlijk advies';

  @override
  String get aiGuidanceLowCalories =>
      'Je hebt vandaag niet genoeg gegeten. Vergeet niet je lichaam te voeden!';

  @override
  String get aiGuidanceHighCalories =>
      'Je bent iets over het doel gegaan. Morgen is een nieuwe dag!';

  @override
  String get aiGuidanceGoodCalories =>
      'Uitstekend! Je zit vandaag goed met de calorieën.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count opeenvolgende dagen! Je gewoontes bouwen aan een lang leven.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Alle oefeningen voltooid! Je levensduur-score stijgt.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Je hebt vandaag nog oefeningen te doen. Elke beweging telt!';

  @override
  String get aiGuidanceHydration =>
      'Vergeet het water niet! Hydratatie is de sleutel tot energie.';

  @override
  String get aiGuidanceWalk =>
      'Een wandeling van 15 min na het eten verlaagt de bloedsuiker met 30%.';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authPasswordLabel => 'Wachtwoord';

  @override
  String get languageSelectionSubtitle =>
      'Je kunt dit later wijzigen in instellingen';

  @override
  String get offlineBanner => 'Geen internetverbinding';

  @override
  String get onboardingDietaryTitle => 'Dieetvoorkeuren?';

  @override
  String get onboardingDietarySubtitle =>
      'We passen recepten en tips voor je aan';

  @override
  String get onboardingDietaryNone => 'Geen beperkingen';

  @override
  String get onboardingDietaryVegetarian => 'Vegetarisch';

  @override
  String get onboardingDietaryVegan => 'Veganistisch';

  @override
  String get onboardingDietaryPescatarian => 'Pescotarisch';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Dagelijks waterdoel';

  @override
  String get onboardingWaterSubtitle => 'Hoeveel glazen water per dag?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count glazen';
  }

  @override
  String get onboardingMealsTitle => 'Maaltijden per dag';

  @override
  String get onboardingMealsSubtitle => 'Hoeveel maaltijden eet je normaal?';

  @override
  String onboardingMealsCount(int count) {
    return '$count maaltijden';
  }

  @override
  String get onboardingNotifTitle => 'Blijf op koers';

  @override
  String get onboardingNotifSubtitle =>
      'Ontvang zachte herinneringen voor maaltijden, water en oefeningen';

  @override
  String get onboardingNotifEnable => 'Meldingen inschakelen';

  @override
  String get onboardingNotifSkip => 'Misschien later';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Koolrolletjes)';

  @override
  String get recipeCat_local_16 => 'Diner';

  @override
  String get recipeIng_local_16_0 => 'Zuurkoolbladeren';

  @override
  String get recipeIngQty_local_16_0 => '8 st';

  @override
  String get recipeIng_local_16_1 => 'Gemengd gehakt';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Rijst';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Ui';

  @override
  String get recipeIngQty_local_16_3 => '1 st';

  @override
  String get recipeIng_local_16_4 => 'Tomatenpuree';

  @override
  String get recipeIngQty_local_16_4 => '2 el';

  @override
  String get recipeIng_local_16_5 => 'Zure room';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Zout en peper';

  @override
  String get recipeIngQty_local_16_6 => 'naar smaak';

  @override
  String get recipeStep_local_16_0 =>
      'Bereid de vulling door gehakt te mengen met gekookte rijst, fijngehakte ui, zout en peper.';

  @override
  String get recipeStep_local_16_1 =>
      'Leg een lepel vulling op elk koolblad en rol strak op, vouw de uiteinden in.';

  @override
  String get recipeStep_local_16_2 =>
      'Leg de rolletjes in lagen in een zware pan, voeg tomatenpuree gemengd met water toe tussen de lagen.';

  @override
  String get recipeStep_local_16_3 =>
      'Dek af en laat op laag vuur 2 uur sudderen, controleer regelmatig het vloeistofniveau.';

  @override
  String get recipeStep_local_16_4 => 'Serveer warm met zure room.';

  @override
  String get recipeTitle_local_17 => 'Pensensoep';

  @override
  String get recipeCat_local_17 => 'Lunch';

  @override
  String get recipeIng_local_17_0 => 'Runderpens';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Ui';

  @override
  String get recipeIngQty_local_17_1 => '1 st';

  @override
  String get recipeIng_local_17_2 => 'Wortel';

  @override
  String get recipeIngQty_local_17_2 => '1 st';

  @override
  String get recipeIng_local_17_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_17_3 => '4 teentjes';

  @override
  String get recipeIng_local_17_4 => 'Zure room';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Eidooiers';

  @override
  String get recipeIngQty_local_17_5 => '2 st';

  @override
  String get recipeIng_local_17_6 => 'Azijn';

  @override
  String get recipeIngQty_local_17_6 => '2 el';

  @override
  String get recipeIng_local_17_7 => 'Hete pepers';

  @override
  String get recipeIngQty_local_17_7 => 'naar smaak';

  @override
  String get recipeStep_local_17_0 =>
      'Kook de schoongemaakte pens in gezouten water gedurende 2-3 uur tot deze mals is.';

  @override
  String get recipeStep_local_17_1 =>
      'Snijd de gekookte pens in dunne reepjes.';

  @override
  String get recipeStep_local_17_2 =>
      'Fruit de gesnipperde ui en geraspte wortel, voeg toe aan de pensbouillon.';

  @override
  String get recipeStep_local_17_3 =>
      'Laat 15 minuten sudderen en voeg dan de pensreepjes toe.';

  @override
  String get recipeStep_local_17_4 =>
      'Meng eidooiers met zure room en azijn, temper met hete bouillon en roer door de soep.';

  @override
  String get recipeStep_local_17_5 =>
      'Serveer warm met hete pepers en extra azijn ernaast.';

  @override
  String get recipeTitle_local_18 => 'Gevulde Paprika';

  @override
  String get recipeCat_local_18 => 'Diner';

  @override
  String get recipeIng_local_18_0 => 'Paprika\'s';

  @override
  String get recipeIngQty_local_18_0 => '4 st';

  @override
  String get recipeIng_local_18_1 => 'Gemengd gehakt (varken en rund)';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Rijst';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Ui';

  @override
  String get recipeIngQty_local_18_3 => '1 st';

  @override
  String get recipeIng_local_18_4 => 'Tomaten (blik)';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Zure room';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Verse peterselie';

  @override
  String get recipeIngQty_local_18_6 => 'een handje';

  @override
  String get recipeStep_local_18_0 =>
      'Hol de paprika\'s uit, verwijder zaadjes en vliezen.';

  @override
  String get recipeStep_local_18_1 =>
      'Meng gehakt met gekookte rijst, gesnipperde ui, gehakte peterselie, zout en peper.';

  @override
  String get recipeStep_local_18_2 =>
      'Vul elke paprika met het mengsel en zet ze rechtop in een pan.';

  @override
  String get recipeStep_local_18_3 =>
      'Giet de tomaten uit blik over de paprika\'s, voeg water toe tot halverwege en laat 45 minuten sudderen.';

  @override
  String get recipeStep_local_18_4 => 'Serveer met zure room.';

  @override
  String get recipeTitle_local_19 => 'Energy Balls';

  @override
  String get recipeCat_local_19 => 'Tussendoortje';

  @override
  String get recipeIng_local_19_0 => 'Havervlokken';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Pindakaas';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Honing';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Pure chocoladestukjes';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Chiazaad';

  @override
  String get recipeIngQty_local_19_4 => '1 el';

  @override
  String get recipeIng_local_19_5 => 'Kokosvlokken';

  @override
  String get recipeIngQty_local_19_5 => 'om in te rollen';

  @override
  String get recipeStep_local_19_0 =>
      'Meng havervlokken, pindakaas, honing, chocoladestukjes en chiazaad in een kom.';

  @override
  String get recipeStep_local_19_1 =>
      'Laat het mengsel 15 minuten in de koelkast staan tot het stevig is.';

  @override
  String get recipeStep_local_19_2 =>
      'Rol met vochtige handen tot hapklare balletjes.';

  @override
  String get recipeStep_local_19_3 =>
      'Rol elk balletje door de kokosvlokken en koel minimaal 30 minuten.';

  @override
  String get recipeTitle_local_20 => 'Teriyaki Zalm Bowl';

  @override
  String get recipeCat_local_20 => 'Diner';

  @override
  String get recipeIng_local_20_0 => 'Zalmfilet';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Sojasaus';

  @override
  String get recipeIngQty_local_20_1 => '2 el';

  @override
  String get recipeIng_local_20_2 => 'Honing';

  @override
  String get recipeIngQty_local_20_2 => '1 el';

  @override
  String get recipeIng_local_20_3 => 'Sesamolie';

  @override
  String get recipeIngQty_local_20_3 => '1 tl';

  @override
  String get recipeIng_local_20_4 => 'Gestoomde broccoli';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Jasmijnrijst';

  @override
  String get recipeIngQty_local_20_5 => '100 g droog';

  @override
  String get recipeIng_local_20_6 => 'Sesamzaad';

  @override
  String get recipeIngQty_local_20_6 => '1 tl';

  @override
  String get recipeStep_local_20_0 =>
      'Meng sojasaus, honing en sesamolie voor de teriyakiglazuur.';

  @override
  String get recipeStep_local_20_1 =>
      'Marineer de zalm in de helft van de glazuur gedurende 10 minuten.';

  @override
  String get recipeStep_local_20_2 =>
      'Kook de rijst volgens de aanwijzingen op de verpakking, stoom de broccoli.';

  @override
  String get recipeStep_local_20_3 =>
      'Bak de zalm 3-4 minuten per kant in de pan en bestrijk met de resterende glazuur.';

  @override
  String get recipeStep_local_20_4 =>
      'Serveer in een kom met rijst en broccoli, bestrooid met sesamzaad.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Lunch';

  @override
  String get recipeIng_local_21_0 => 'Rijpe tomaten';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Komkommer';

  @override
  String get recipeIngQty_local_21_1 => '1 st';

  @override
  String get recipeIng_local_21_2 => 'Rode paprika';

  @override
  String get recipeIngQty_local_21_2 => '1 st';

  @override
  String get recipeIng_local_21_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_21_3 => '1 teentje';

  @override
  String get recipeIng_local_21_4 => 'Olijfolie';

  @override
  String get recipeIngQty_local_21_4 => '2 el';

  @override
  String get recipeIng_local_21_5 => 'Sherryazijn';

  @override
  String get recipeIngQty_local_21_5 => '1 el';

  @override
  String get recipeStep_local_21_0 =>
      'Snijd tomaten, komkommer en paprika grof.';

  @override
  String get recipeStep_local_21_1 =>
      'Blend alle groenten met knoflook, olijfolie en azijn tot een gladde massa.';

  @override
  String get recipeStep_local_21_2 =>
      'Breng op smaak met zout en peper, koel minimaal 1 uur.';

  @override
  String get recipeStep_local_21_3 =>
      'Serveer koud met een scheut olijfolie en blokjes komkommer erop.';

  @override
  String get recipeTitle_local_22 => 'Kalkoen Roerbak';

  @override
  String get recipeCat_local_22 => 'Diner';

  @override
  String get recipeIng_local_22_0 => 'Kalkoenfilet';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Gemengde paprika';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Broccoliroosjes';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Sojasaus';

  @override
  String get recipeIngQty_local_22_3 => '2 el';

  @override
  String get recipeIng_local_22_4 => 'Gember';

  @override
  String get recipeIngQty_local_22_4 => '1 tl geraspt';

  @override
  String get recipeIng_local_22_5 => 'Knoflook';

  @override
  String get recipeIngQty_local_22_5 => '2 teentjes';

  @override
  String get recipeIng_local_22_6 => 'Zilvervliesrijst';

  @override
  String get recipeIngQty_local_22_6 => '100 g droog';

  @override
  String get recipeStep_local_22_0 =>
      'Kook de zilvervliesrijst volgens de aanwijzingen op de verpakking.';

  @override
  String get recipeStep_local_22_1 =>
      'Snijd de kalkoen in reepjes, roerbak in een hete wok gedurende 3-4 minuten.';

  @override
  String get recipeStep_local_22_2 =>
      'Voeg gesneden paprika, broccoli, gehakte knoflook en geraspte gember toe en bak 4 minuten.';

  @override
  String get recipeStep_local_22_3 =>
      'Giet sojasaus erover en schep om tot alles gelijkmatig bedekt is.';

  @override
  String get recipeStep_local_22_4 => 'Serveer de roerbak op zilvervliesrijst.';

  @override
  String get recipeTitle_local_23 => 'Eiwit Omelet';

  @override
  String get recipeCat_local_23 => 'Ontbijt';

  @override
  String get recipeIng_local_23_0 => 'Eiwitten';

  @override
  String get recipeIngQty_local_23_0 => '5 st';

  @override
  String get recipeIng_local_23_1 => 'Verse spinazie';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Champignons';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Magere kaas';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Cherrytomaatjes';

  @override
  String get recipeIngQty_local_23_4 => '4 st';

  @override
  String get recipeIng_local_23_5 => 'Zout en peper';

  @override
  String get recipeIngQty_local_23_5 => 'naar smaak';

  @override
  String get recipeStep_local_23_0 =>
      'Klop de eiwitten met zout en peper tot ze licht schuimig zijn.';

  @override
  String get recipeStep_local_23_1 =>
      'Bak gesneden champignons en spinazie in een antiaanbakpan gedurende 2 minuten.';

  @override
  String get recipeStep_local_23_2 =>
      'Giet de eiwitten erin en bak op middelhoog vuur tot ze bijna gestold zijn.';

  @override
  String get recipeStep_local_23_3 =>
      'Voeg gehalveerde tomaatjes en kaas toe, vouw dicht en serveer direct.';

  @override
  String get recipeTitle_local_24 => 'Lamskoteletten met Kruiden';

  @override
  String get recipeCat_local_24 => 'Diner';

  @override
  String get recipeIng_local_24_0 => 'Lamskoteletten';

  @override
  String get recipeIngQty_local_24_0 => '4 st';

  @override
  String get recipeIng_local_24_1 => 'Verse rozemarijn';

  @override
  String get recipeIngQty_local_24_1 => '2 takjes';

  @override
  String get recipeIng_local_24_2 => 'Verse tijm';

  @override
  String get recipeIngQty_local_24_2 => '2 takjes';

  @override
  String get recipeIng_local_24_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_24_3 => '3 teentjes';

  @override
  String get recipeIng_local_24_4 => 'Olijfolie';

  @override
  String get recipeIngQty_local_24_4 => '2 el';

  @override
  String get recipeIng_local_24_5 => 'Citroen';

  @override
  String get recipeIngQty_local_24_5 => '1 st';

  @override
  String get recipeIng_local_24_6 => 'Zoete aardappel';

  @override
  String get recipeIngQty_local_24_6 => '1 middelgroot';

  @override
  String get recipeIng_local_24_7 => 'Zout en peper';

  @override
  String get recipeIngQty_local_24_7 => 'naar smaak';

  @override
  String get recipeStep_local_24_0 =>
      'Wrijf de lamskoteletten in met olijfolie, gehakte knoflook, gehakte rozemarijn en tijm, zout en peper.';

  @override
  String get recipeStep_local_24_1 =>
      'Laat 20 minuten op kamertemperatuur marineren.';

  @override
  String get recipeStep_local_24_2 =>
      'Snijd ondertussen de zoete aardappel in blokjes en rooster op 200°C gedurende 20 minuten.';

  @override
  String get recipeStep_local_24_3 =>
      'Verhit een gietijzeren pan op hoog vuur. Bak de lamskoteletten 3 minuten per kant voor medium-rare.';

  @override
  String get recipeStep_local_24_4 =>
      'Laat het vlees 5 minuten rusten voor het serveren.';

  @override
  String get recipeStep_local_24_5 =>
      'Serveer met geroosterde zoete aardappel en een scheut citroen.';

  @override
  String get recipeTitle_local_25 => 'Banaan Haver Smoothie';

  @override
  String get recipeCat_local_25 => 'Ontbijt';

  @override
  String get recipeIng_local_25_0 => 'Rijpe banaan';

  @override
  String get recipeIngQty_local_25_0 => '1 st';

  @override
  String get recipeIng_local_25_1 => 'Havervlokken';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Melk';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Kaneel';

  @override
  String get recipeIngQty_local_25_3 => '½ tl';

  @override
  String get recipeIng_local_25_4 => 'Honing';

  @override
  String get recipeIngQty_local_25_4 => '1 tl';

  @override
  String get recipeIng_local_25_5 => 'IJsblokjes';

  @override
  String get recipeIngQty_local_25_5 => '4 st';

  @override
  String get recipeStep_local_25_0 =>
      'Doe banaan, havervlokken, melk, kaneel en honing in een blender.';

  @override
  String get recipeStep_local_25_1 =>
      'Voeg ijsblokjes toe en blend 45 seconden op de hoogste stand tot het glad is.';

  @override
  String get recipeStep_local_25_2 => 'Giet in een hoog glas.';

  @override
  String get recipeStep_local_25_3 =>
      'Bestrooi met een snufje kaneel en serveer direct.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Roemeense Moussaka)';

  @override
  String get recipeCat_local_26 => 'Diner';

  @override
  String get recipeIng_local_26_0 => 'Aardappelen';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Rundergehakt';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Ui';

  @override
  String get recipeIngQty_local_26_2 => '1 st';

  @override
  String get recipeIng_local_26_3 => 'Eieren';

  @override
  String get recipeIngQty_local_26_3 => '3 st';

  @override
  String get recipeIng_local_26_4 => 'Zure room';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Tomaten (blik)';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Boter';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Verse dille';

  @override
  String get recipeIngQty_local_26_7 => 'een handje';

  @override
  String get recipeStep_local_26_0 =>
      'Schil de aardappelen, snijd ze dun en kook ze 5 minuten voor.';

  @override
  String get recipeStep_local_26_1 =>
      'Bak het rundergehakt met gesnipperde ui, voeg tomaten uit blik toe, breng op smaak en laat 10 minuten sudderen.';

  @override
  String get recipeStep_local_26_2 =>
      'Vet een ovenschaal in met boter, leg afwisselend lagen aardappelen en vleessaus.';

  @override
  String get recipeStep_local_26_3 =>
      'Klop eieren met zure room en giet over de bovenste laag.';

  @override
  String get recipeStep_local_26_4 =>
      'Bak op 180°C gedurende 35-40 minuten tot de bovenkant goudbruin is.';

  @override
  String get recipeStep_local_26_5 =>
      'Laat 5 minuten rusten, garneer met verse dille en serveer.';

  @override
  String get recipeTitle_local_27 => 'Griekse Yoghurt Bowl';

  @override
  String get recipeCat_local_27 => 'Ontbijt';

  @override
  String get recipeIng_local_27_0 => 'Griekse yoghurt';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Honing';

  @override
  String get recipeIngQty_local_27_1 => '1 el';

  @override
  String get recipeIng_local_27_2 => 'Walnoten';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Vers fruit';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Schep yoghurt in een kom.';

  @override
  String get recipeStep_local_27_1 =>
      'Garneer met granola, walnoten en vers fruit.';

  @override
  String get recipeStep_local_27_2 =>
      'Besprenkel met honing en serveer direct.';

  @override
  String get recipeTitle_local_28 => 'Kip Tikka Bowl';

  @override
  String get recipeCat_local_28 => 'Lunch';

  @override
  String get recipeIng_local_28_0 => 'Kippendij';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Yoghurtmarinade';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Tikka kruidenmix';

  @override
  String get recipeIngQty_local_28_2 => '1 el';

  @override
  String get recipeIng_local_28_3 => 'Basmatirijst';

  @override
  String get recipeIngQty_local_28_3 => '100 g droog';

  @override
  String get recipeIng_local_28_4 => 'Komkommer';

  @override
  String get recipeIngQty_local_28_4 => '½ st';

  @override
  String get recipeIng_local_28_5 => 'Rode ui';

  @override
  String get recipeIngQty_local_28_5 => '¼ st';

  @override
  String get recipeIng_local_28_6 => 'Verse koriander';

  @override
  String get recipeIngQty_local_28_6 => 'een handje';

  @override
  String get recipeStep_local_28_0 =>
      'Marineer de blokjes kip in yoghurt en tikka kruiden gedurende minimaal 30 minuten.';

  @override
  String get recipeStep_local_28_1 =>
      'Kook de basmatirijst volgens de aanwijzingen op de verpakking.';

  @override
  String get recipeStep_local_28_2 =>
      'Gril of bak de gemarineerde kip 6-8 minuten tot deze licht verkoold is.';

  @override
  String get recipeStep_local_28_3 =>
      'Snijd komkommer en rode ui in blokjes voor een snelle salade.';

  @override
  String get recipeStep_local_28_4 =>
      'Stel de bowl samen met rijst, kip, salade en verse koriander.';

  @override
  String get recipeTitle_local_29 => 'Caprese Toast';

  @override
  String get recipeCat_local_29 => 'Ontbijt';

  @override
  String get recipeIng_local_29_0 => 'Zuurdesembrood';

  @override
  String get recipeIngQty_local_29_0 => '2 plakjes';

  @override
  String get recipeIng_local_29_1 => 'Verse mozzarella';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Rijpe tomaten';

  @override
  String get recipeIngQty_local_29_2 => '1 groot';

  @override
  String get recipeIng_local_29_3 => 'Verse basilicum';

  @override
  String get recipeIngQty_local_29_3 => '4 blaadjes';

  @override
  String get recipeIng_local_29_4 => 'Balsamicoglazuur';

  @override
  String get recipeIngQty_local_29_4 => '1 el';

  @override
  String get recipeIng_local_29_5 => 'Olijfolie';

  @override
  String get recipeIngQty_local_29_5 => '1 tl';

  @override
  String get recipeStep_local_29_0 =>
      'Rooster het zuurdesembrood tot het goudbruin en knapperig is.';

  @override
  String get recipeStep_local_29_1 =>
      'Snijd mozzarella en tomaten in gelijke plakjes.';

  @override
  String get recipeStep_local_29_2 =>
      'Leg tomaat en mozzarella op de toast, voeg basilicumblaadjes toe.';

  @override
  String get recipeStep_local_29_3 =>
      'Besprenkel met balsamicoglazuur en olijfolie, breng op smaak met zout.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Roemeense Varkensstoofpot)';

  @override
  String get recipeCat_local_30 => 'Diner';

  @override
  String get recipeIng_local_30_0 => 'Varkensschouder';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Rookworst';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Tomatensaus';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Rode paprika';

  @override
  String get recipeIngQty_local_30_3 => '1 st';

  @override
  String get recipeIng_local_30_4 => 'Knoflook';

  @override
  String get recipeIngQty_local_30_4 => '4 teentjes';

  @override
  String get recipeIng_local_30_5 => 'Paprikapoeder';

  @override
  String get recipeIngQty_local_30_5 => '1 el';

  @override
  String get recipeIng_local_30_6 => 'Eieren';

  @override
  String get recipeIngQty_local_30_6 => '2 st';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'om te serveren';

  @override
  String get recipeStep_local_30_0 =>
      'Snijd het varkensvlees in blokjes en braad aan in een zware pan op hoog vuur.';

  @override
  String get recipeStep_local_30_1 =>
      'Voeg gesneden worst, blokjes paprika en gehakte knoflook toe en bak 5 minuten.';

  @override
  String get recipeStep_local_30_2 =>
      'Roer tomatensaus en paprikapoeder erdoor, voeg water toe tot het bedekt is en laat 30 minuten sudderen.';

  @override
  String get recipeStep_local_30_3 =>
      'Bak in de laatste 5 minuten de eieren als spiegeleieren in een aparte pan.';

  @override
  String get recipeStep_local_30_4 =>
      'Serveer de stoofpot op polenta, gegarneerd met spiegeleieren.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl met Bessen';

  @override
  String get recipeCat_local_31 => 'Ontbijt';

  @override
  String get recipeIng_local_31_0 => 'Bevroren bessenmix';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Bevroren banaan';

  @override
  String get recipeIngQty_local_31_1 => '1 stk.';

  @override
  String get recipeIng_local_31_2 => 'Amandelmelk';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Chiazaad';

  @override
  String get recipeIngQty_local_31_4 => '1 tl';

  @override
  String get recipeIng_local_31_5 => 'Honing';

  @override
  String get recipeIngQty_local_31_5 => '1 tl';

  @override
  String get recipeStep_local_31_0 =>
      'Blend de bevroren bessen, banaan en amandelmelk tot een dikke crème.';

  @override
  String get recipeStep_local_31_1 => 'Giet in een brede kom.';

  @override
  String get recipeStep_local_31_2 =>
      'Garneer met granola, chiazaad en een draadje honing.';

  @override
  String get recipeStep_local_31_3 => 'Serveer meteen voor de beste textuur.';

  @override
  String get recipeTitle_local_32 => 'Pompoensoep';

  @override
  String get recipeCat_local_32 => 'Lunch';

  @override
  String get recipeIng_local_32_0 => 'Pompoen';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Ui';

  @override
  String get recipeIngQty_local_32_1 => '1 stk.';

  @override
  String get recipeIng_local_32_2 => 'Knoflook';

  @override
  String get recipeIngQty_local_32_2 => '2 teentjes';

  @override
  String get recipeIng_local_32_3 => 'Groentebouillon';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Kookroom';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Olijfolie';

  @override
  String get recipeIngQty_local_32_5 => '1 el';

  @override
  String get recipeIng_local_32_6 => 'Zout en peper';

  @override
  String get recipeIngQty_local_32_6 => 'naar smaak';

  @override
  String get recipeStep_local_32_0 =>
      'Schil en snijd de pompoen. Hak ui en knoflook.';

  @override
  String get recipeStep_local_32_1 =>
      'Bak ui en knoflook in olijfolie 3 minuten.';

  @override
  String get recipeStep_local_32_2 =>
      'Voeg pompoen en bouillon toe, kook 20 min.';

  @override
  String get recipeStep_local_32_3 => 'Pureer alles, voeg room en kruiden toe.';

  @override
  String get recipeStep_local_32_4 =>
      'Serveer warm met geroosterde pompoenpitten.';

  @override
  String get recipeTitle_local_33 => 'Quinoa-Avocado Bowl';

  @override
  String get recipeCat_local_33 => 'Lunch';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (droog)';

  @override
  String get recipeIng_local_33_1 => 'Avocado';

  @override
  String get recipeIngQty_local_33_1 => '1 stk.';

  @override
  String get recipeIng_local_33_2 => 'Kerstomaatjes';

  @override
  String get recipeIngQty_local_33_2 => '8 stk.';

  @override
  String get recipeIng_local_33_3 => 'Maïs uit blik';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Zwarte bonen uit blik';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Limoen';

  @override
  String get recipeIngQty_local_33_5 => '½ stk.';

  @override
  String get recipeIng_local_33_6 => 'Olijfolie';

  @override
  String get recipeIngQty_local_33_6 => '1 el';

  @override
  String get recipeStep_local_33_0 =>
      'Kook de quinoa volgens de verpakking en laat afkoelen.';

  @override
  String get recipeStep_local_33_1 =>
      'Snijd de avocado en halveer de tomaatjes.';

  @override
  String get recipeStep_local_33_2 =>
      'Schik in een kom: quinoa, avocado, tomaat, maïs en bonen.';

  @override
  String get recipeStep_local_33_3 => 'Besprenkel met limoensap en olijfolie.';

  @override
  String get recipeTitle_local_34 => 'Proteïne Pannenkoeken met Banaan';

  @override
  String get recipeCat_local_34 => 'Ontbijt';

  @override
  String get recipeIng_local_34_0 => 'Rijpe banaan';

  @override
  String get recipeIngQty_local_34_0 => '1 groot';

  @override
  String get recipeIng_local_34_1 => 'Eieren';

  @override
  String get recipeIngQty_local_34_1 => '2 stk.';

  @override
  String get recipeIng_local_34_2 => 'Havervlokken';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Whey-proteïne';

  @override
  String get recipeIngQty_local_34_3 => '1 maatschep (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Kaneel';

  @override
  String get recipeIngQty_local_34_4 => '½ tl';

  @override
  String get recipeIng_local_34_5 => 'Kokosolie';

  @override
  String get recipeIngQty_local_34_5 => 'voor de pan';

  @override
  String get recipeStep_local_34_0 =>
      'Prak de banaan en meng met eieren, haver, proteïne en kaneel.';

  @override
  String get recipeStep_local_34_1 =>
      'Verhit een antiaanbakpan met kokosolie op middelhoog vuur.';

  @override
  String get recipeStep_local_34_2 =>
      'Schep 2-3 el beslag per pannenkoek, bak 2 min per kant.';

  @override
  String get recipeStep_local_34_3 =>
      'Serveer met vers fruit en honing of ahornsiroop.';

  @override
  String get recipeTitle_local_35 => 'Wrap met Hummus en Groenten';

  @override
  String get recipeCat_local_35 => 'Lunch';

  @override
  String get recipeIng_local_35_0 => 'Volkoren tortilla';

  @override
  String get recipeIngQty_local_35_0 => '1 groot';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 el';

  @override
  String get recipeIng_local_35_2 => 'Komkommer';

  @override
  String get recipeIngQty_local_35_2 => '½ stk.';

  @override
  String get recipeIng_local_35_3 => 'Wortel';

  @override
  String get recipeIngQty_local_35_3 => '1 stk.';

  @override
  String get recipeIng_local_35_4 => 'Sla';

  @override
  String get recipeIngQty_local_35_4 => 'enkele blaadjes';

  @override
  String get recipeIng_local_35_5 => 'Zongedroogde tomaten';

  @override
  String get recipeIngQty_local_35_5 => '3 stk.';

  @override
  String get recipeStep_local_35_0 => 'Smeer de hummus op de tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Rasp de wortel, snijd de komkommer in reepjes.';

  @override
  String get recipeStep_local_35_2 => 'Leg de groenten en sla op de tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Rol stevig op, snijd diagonaal en serveer.';

  @override
  String get recipeTitle_local_36 => 'Caesar Salade met Kip';

  @override
  String get recipeCat_local_36 => 'Lunch';

  @override
  String get recipeIng_local_36_0 => 'Kipfilet';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Romaine sla';

  @override
  String get recipeIngQty_local_36_1 => '1 krop';

  @override
  String get recipeIng_local_36_2 => 'Parmezaan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Volkoren croutons';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Griekse yoghurt';

  @override
  String get recipeIngQty_local_36_4 => '2 el';

  @override
  String get recipeIng_local_36_5 => 'Citroen';

  @override
  String get recipeIngQty_local_36_5 => '½ stk.';

  @override
  String get recipeIng_local_36_6 => 'Knoflook';

  @override
  String get recipeIngQty_local_36_6 => '1 teentje';

  @override
  String get recipeStep_local_36_0 =>
      'Grill de gekruide kipfilet, 5 min per kant.';

  @override
  String get recipeStep_local_36_1 =>
      'Maak de dressing: yoghurt, citroensap, knoflook en parmezaan.';

  @override
  String get recipeStep_local_36_2 => 'Scheur de sla in stukken in een kom.';

  @override
  String get recipeStep_local_36_3 =>
      'Snijd de kip in reepjes, voeg toe met croutons.';

  @override
  String get recipeStep_local_36_4 => 'Overgiet met dressing en serveer.';

  @override
  String get recipeTitle_local_37 => 'Avocado-Ei Toast';

  @override
  String get recipeCat_local_37 => 'Ontbijt';

  @override
  String get recipeIng_local_37_0 => 'Zadenbrood';

  @override
  String get recipeIngQty_local_37_0 => '2 sneetjes';

  @override
  String get recipeIng_local_37_1 => 'Rijpe avocado';

  @override
  String get recipeIngQty_local_37_1 => '1 stk.';

  @override
  String get recipeIng_local_37_2 => 'Eieren';

  @override
  String get recipeIngQty_local_37_2 => '2 stk.';

  @override
  String get recipeIng_local_37_3 => 'Chilivlokken';

  @override
  String get recipeIngQty_local_37_3 => 'een snuf';

  @override
  String get recipeIng_local_37_4 => 'Zout en peper';

  @override
  String get recipeIngQty_local_37_4 => 'naar smaak';

  @override
  String get recipeStep_local_37_0 =>
      'Toast het brood en maak gepocheerde of gebakken eieren.';

  @override
  String get recipeStep_local_37_1 => 'Prak de avocado op de toast, kruid.';

  @override
  String get recipeStep_local_37_2 =>
      'Leg de eieren erop en bestrooi met chilivlokken.';

  @override
  String get recipeTitle_local_38 => 'Rode Linzen Curry';

  @override
  String get recipeCat_local_38 => 'Diner';

  @override
  String get recipeIng_local_38_0 => 'Rode linzen';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Kokosmelk';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Ui';

  @override
  String get recipeIngQty_local_38_2 => '1 stk.';

  @override
  String get recipeIng_local_38_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_38_3 => '3 teentjes';

  @override
  String get recipeIng_local_38_4 => 'Currypasta';

  @override
  String get recipeIngQty_local_38_4 => '2 el';

  @override
  String get recipeIng_local_38_5 => 'Verse spinazie';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Basmatirijst';

  @override
  String get recipeIngQty_local_38_6 => 'voor erbij';

  @override
  String get recipeStep_local_38_0 => 'Bak ui en knoflook in olie 3 min.';

  @override
  String get recipeStep_local_38_1 => 'Voeg currypasta toe en roer 1 min.';

  @override
  String get recipeStep_local_38_2 =>
      'Voeg linzen, kokosmelk en 200 ml water toe. Kook 20 min.';

  @override
  String get recipeStep_local_38_3 => 'Voeg spinazie toe, breng op smaak.';

  @override
  String get recipeStep_local_38_4 =>
      'Serveer op basmatirijst met een schijfje limoen.';

  @override
  String get recipeTitle_local_39 => 'Zalm Poké Bowl';

  @override
  String get recipeCat_local_39 => 'Diner';

  @override
  String get recipeIng_local_39_0 => 'Verse zalm (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Sushirijst';

  @override
  String get recipeIngQty_local_39_1 => '100 g (droog)';

  @override
  String get recipeIng_local_39_2 => 'Avocado';

  @override
  String get recipeIngQty_local_39_2 => '½ stk.';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Komkommer';

  @override
  String get recipeIngQty_local_39_4 => '½ stk.';

  @override
  String get recipeIng_local_39_5 => 'Sojasaus';

  @override
  String get recipeIngQty_local_39_5 => '2 el';

  @override
  String get recipeIng_local_39_6 => 'Sesamzaad';

  @override
  String get recipeIngQty_local_39_6 => '1 tl';

  @override
  String get recipeStep_local_39_0 =>
      'Kook de sushirijst en laat afkoelen. Kruid met rijstazijn.';

  @override
  String get recipeStep_local_39_1 =>
      'Snijd de zalm in 2 cm blokjes, marineer 5 min in sojasaus.';

  @override
  String get recipeStep_local_39_2 => 'Snijd avocado en komkommer dun.';

  @override
  String get recipeStep_local_39_3 =>
      'Schik in kom: rijst, zalm, avocado, komkommer, edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Bestrooi met sesamzaad en besprenkel met sojasaus.';

  @override
  String get recipeTitle_local_40 => 'Chiapudding met Mango';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Chiazaad';

  @override
  String get recipeIngQty_local_40_0 => '3 el';

  @override
  String get recipeIng_local_40_1 => 'Kokosmelk';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Rijpe mango';

  @override
  String get recipeIngQty_local_40_2 => '½ stk.';

  @override
  String get recipeIng_local_40_3 => 'Honing';

  @override
  String get recipeIngQty_local_40_3 => '1 tl';

  @override
  String get recipeIng_local_40_4 => 'Vanille';

  @override
  String get recipeIngQty_local_40_4 => '½ tl extract';

  @override
  String get recipeStep_local_40_0 =>
      'Meng chiazaad met kokosmelk, honing en vanille.';

  @override
  String get recipeStep_local_40_1 =>
      'Dek af en zet minstens 4 uur in de koelkast.';

  @override
  String get recipeStep_local_40_2 =>
      'Snijd de mango in blokjes en garneer voor het serveren.';

  @override
  String get recipeTitle_local_41 => 'Volkoren Pasta met Basilicum Pesto';

  @override
  String get recipeCat_local_41 => 'Diner';

  @override
  String get recipeIng_local_41_0 => 'Volkoren pasta';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Verse basilicum';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmezaan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pijnboompitten';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Extra vierge olijfolie';

  @override
  String get recipeIngQty_local_41_4 => '3 el';

  @override
  String get recipeIng_local_41_5 => 'Knoflook';

  @override
  String get recipeIngQty_local_41_5 => '1 teentje';

  @override
  String get recipeStep_local_41_0 => 'Kook de pasta al dente.';

  @override
  String get recipeStep_local_41_1 =>
      'Maak de pesto: blend basilicum, pijnboompitten, parmezaan, knoflook en olie.';

  @override
  String get recipeStep_local_41_2 =>
      'Giet de pasta af, bewaar 2-3 el kookwater.';

  @override
  String get recipeStep_local_41_3 =>
      'Meng de pasta met pesto en kookwater voor een romige textuur.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta met Tomaat en Basilicum';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Rustiek stokbrood';

  @override
  String get recipeIngQty_local_42_0 => '½ stk.';

  @override
  String get recipeIng_local_42_1 => 'Rijpe tomaten';

  @override
  String get recipeIngQty_local_42_1 => '3 groot';

  @override
  String get recipeIng_local_42_2 => 'Verse basilicum';

  @override
  String get recipeIngQty_local_42_2 => 'enkele blaadjes';

  @override
  String get recipeIng_local_42_3 => 'Knoflook';

  @override
  String get recipeIngQty_local_42_3 => '1 teentje';

  @override
  String get recipeIng_local_42_4 => 'Extra vierge olijfolie';

  @override
  String get recipeIngQty_local_42_4 => '2 el';

  @override
  String get recipeIng_local_42_5 => 'Zeezout';

  @override
  String get recipeIngQty_local_42_5 => 'een snuf';

  @override
  String get recipeStep_local_42_0 =>
      'Snijd het stokbrood in plakjes van 2 cm en rooster ze.';

  @override
  String get recipeStep_local_42_1 =>
      'Snijd de tomaten in blokjes, meng met basilicum, olie en zout.';

  @override
  String get recipeStep_local_42_2 => 'Wrijf elke snee in met knoflook.';

  @override
  String get recipeStep_local_42_3 =>
      'Verdeel het tomatenmengsel en serveer meteen.';

  @override
  String get recipeTitle_local_43 => 'Gezonde Chili con Carne';

  @override
  String get recipeCat_local_43 => 'Diner';

  @override
  String get recipeIng_local_43_0 => 'Mager rundergehakt';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Kidneybonen uit blik';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Gezeefde tomaten';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Ui';

  @override
  String get recipeIngQty_local_43_3 => '1 stk.';

  @override
  String get recipeIng_local_43_4 => 'Rode paprika';

  @override
  String get recipeIngQty_local_43_4 => '1 stk.';

  @override
  String get recipeIng_local_43_5 => 'Knoflook';

  @override
  String get recipeIngQty_local_43_5 => '3 teentjes';

  @override
  String get recipeIng_local_43_6 => 'Komijn';

  @override
  String get recipeIngQty_local_43_6 => '1 tl';

  @override
  String get recipeIng_local_43_7 => 'Gerookt paprikapoeder';

  @override
  String get recipeIngQty_local_43_7 => '1 tl';

  @override
  String get recipeStep_local_43_0 =>
      'Bak het gehakt op hoog vuur, giet overtollig vet af.';

  @override
  String get recipeStep_local_43_1 => 'Bak ui, paprika en knoflook 3-4 min.';

  @override
  String get recipeStep_local_43_2 =>
      'Voeg vlees terug, voeg tomaten, komijn en paprika toe.';

  @override
  String get recipeStep_local_43_3 =>
      'Voeg bonen en 100 ml water toe, sudder 25 min.';

  @override
  String get recipeStep_local_43_4 =>
      'Breng op smaak, serveer met yoghurt of avocado.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats met Appel en Kaneel';

  @override
  String get recipeCat_local_44 => 'Ontbijt';

  @override
  String get recipeIng_local_44_0 => 'Havervlokken';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Amandelmelk';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Appel';

  @override
  String get recipeIngQty_local_44_2 => '1 stk.';

  @override
  String get recipeIng_local_44_3 => 'Griekse yoghurt';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Kaneel';

  @override
  String get recipeIngQty_local_44_4 => '½ tl';

  @override
  String get recipeIng_local_44_5 => 'Honing';

  @override
  String get recipeIngQty_local_44_5 => '1 tl';

  @override
  String get recipeStep_local_44_0 =>
      'Meng haver, amandelmelk, yoghurt, kaneel en honing in een pot.';

  @override
  String get recipeStep_local_44_1 =>
      'Dek af en zet de hele nacht in de koelkast (min. 6 uur).';

  @override
  String get recipeStep_local_44_2 =>
      'Rasp er \'s ochtends appel over en strooi extra kaneel.';

  @override
  String get recipeTitle_local_45 => 'Gegrilde Kipfilet met Groenten';

  @override
  String get recipeCat_local_45 => 'Diner';

  @override
  String get recipeIng_local_45_0 => 'Kipfilet';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Courgette';

  @override
  String get recipeIngQty_local_45_1 => '1 stk.';

  @override
  String get recipeIng_local_45_2 => 'Paprika';

  @override
  String get recipeIngQty_local_45_2 => '1 stk.';

  @override
  String get recipeIng_local_45_3 => 'Champignons';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Olijfolie';

  @override
  String get recipeIngQty_local_45_4 => '2 el';

  @override
  String get recipeIng_local_45_5 => 'Verse rozemarijn';

  @override
  String get recipeIngQty_local_45_5 => '1 takje';

  @override
  String get recipeIng_local_45_6 => 'Zout en peper';

  @override
  String get recipeIngQty_local_45_6 => 'naar smaak';

  @override
  String get recipeStep_local_45_0 =>
      'Marineer de kip met olie, rozemarijn, zout en peper 10 min.';

  @override
  String get recipeStep_local_45_1 => 'Snijd de groenten in grillbare stukken.';

  @override
  String get recipeStep_local_45_2 =>
      'Grill de kip 6 min per kant op middelhoog vuur.';

  @override
  String get recipeStep_local_45_3 => 'Grill de groenten met olie 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Serveer de gesneden kip met gegrilde groenten.';

  @override
  String get recipeTitle_local_46 => 'Gezonde Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Ontbijt';

  @override
  String get recipeIng_local_46_0 => 'Eieren';

  @override
  String get recipeIngQty_local_46_0 => '3 stk.';

  @override
  String get recipeIng_local_46_1 => 'Maïstortilla\'s';

  @override
  String get recipeIngQty_local_46_1 => '2 stk.';

  @override
  String get recipeIng_local_46_2 => 'Gezeefde tomaten';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Zwarte bonen uit blik';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocado';

  @override
  String get recipeIngQty_local_46_4 => '½ stk.';

  @override
  String get recipeIng_local_46_5 => 'Verse koriander';

  @override
  String get recipeIngQty_local_46_5 => 'enkele blaadjes';

  @override
  String get recipeIng_local_46_6 => 'Komijn';

  @override
  String get recipeIngQty_local_46_6 => '½ tl';

  @override
  String get recipeStep_local_46_0 =>
      'Verwarm de tomatensaus met komijn en bonen op middelhoog vuur.';

  @override
  String get recipeStep_local_46_1 => 'Maak 3 kuiltjes en breek in elk een ei.';

  @override
  String get recipeStep_local_46_2 =>
      'Dek af en kook 5-7 min tot de eieren gestold zijn.';

  @override
  String get recipeStep_local_46_3 =>
      'Verwarm de tortilla\'s op de grill of in droge pan.';

  @override
  String get recipeStep_local_46_4 =>
      'Serveer eieren met saus op tortilla\'s, met avocado en koriander.';

  @override
  String get recipeTitle_local_47 => 'Tonijnsalade met Bonen';

  @override
  String get recipeCat_local_47 => 'Lunch';

  @override
  String get recipeIng_local_47_0 => 'Tonijn in water (blik)';

  @override
  String get recipeIngQty_local_47_0 => '1 blik (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Witte bonen uit blik';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Rode ui';

  @override
  String get recipeIngQty_local_47_2 => '½ stk.';

  @override
  String get recipeIng_local_47_3 => 'Tomaten';

  @override
  String get recipeIngQty_local_47_3 => '2 stk.';

  @override
  String get recipeIng_local_47_4 => 'Verse peterselie';

  @override
  String get recipeIngQty_local_47_4 => '2 el gehakt';

  @override
  String get recipeIng_local_47_5 => 'Olijfolie en citroen';

  @override
  String get recipeIngQty_local_47_5 => '1 el elk';

  @override
  String get recipeStep_local_47_0 =>
      'Laat tonijn en bonen uitlekken, doe in een kom.';

  @override
  String get recipeStep_local_47_1 =>
      'Snijd de rode ui in ringen en de tomaten in blokjes.';

  @override
  String get recipeStep_local_47_2 =>
      'Combineer alles, voeg peterselie, olie en citroensap toe.';

  @override
  String get recipeStep_local_47_3 => 'Meng voorzichtig, kruid en serveer.';

  @override
  String get recipeTitle_local_48 => 'Oven Falafel met Tahini Saus';

  @override
  String get recipeCat_local_48 => 'Diner';

  @override
  String get recipeIng_local_48_0 => 'Kikkererwten uit blik';

  @override
  String get recipeIngQty_local_48_0 => '400 g (uitgelekt)';

  @override
  String get recipeIng_local_48_1 => 'Ui';

  @override
  String get recipeIngQty_local_48_1 => '½ stk.';

  @override
  String get recipeIng_local_48_2 => 'Knoflook';

  @override
  String get recipeIngQty_local_48_2 => '2 teentjes';

  @override
  String get recipeIng_local_48_3 => 'Verse peterselie';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Komijn';

  @override
  String get recipeIngQty_local_48_4 => '1 tl';

  @override
  String get recipeIng_local_48_5 => 'Kikkererwtenmeel';

  @override
  String get recipeIngQty_local_48_5 => '2 el';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 el';

  @override
  String get recipeStep_local_48_0 =>
      'Verwarm de oven op 200°C. Blend kikkererwten, ui, knoflook, peterselie en komijn.';

  @override
  String get recipeStep_local_48_1 =>
      'Blend tot een grove pasta, voeg meel toe.';

  @override
  String get recipeStep_local_48_2 => 'Vorm balletjes en leg op bakpapier.';

  @override
  String get recipeStep_local_48_3 => 'Bak 25 min, draai halverwege om.';

  @override
  String get recipeStep_local_48_4 =>
      'Maak tahini saus met water en citroen, serveer bij de falafel.';

  @override
  String get recipeTitle_local_49 => 'Zelfgemaakte Granola';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Havervlokken';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Honing';

  @override
  String get recipeIngQty_local_49_1 => '3 el';

  @override
  String get recipeIng_local_49_2 => 'Kokosolie';

  @override
  String get recipeIngQty_local_49_2 => '2 el';

  @override
  String get recipeIng_local_49_3 => 'Amandelen';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Zonnebloempitten';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Rozijnen';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Verwarm de oven op 160°C. Meng haver met amandelen en pitten.';

  @override
  String get recipeStep_local_49_1 =>
      'Verwarm honing met kokosolie en giet over het droge mengsel.';

  @override
  String get recipeStep_local_49_2 =>
      'Verdeel op een bakplaat en bak 20 min, halverwege roeren.';

  @override
  String get recipeStep_local_49_3 =>
      'Laat afkoelen, voeg rozijnen toe en bewaar luchtdicht.';

  @override
  String get recipeTitle_local_50 => 'Champignonrisotto';

  @override
  String get recipeCat_local_50 => 'Diner';

  @override
  String get recipeIng_local_50_0 => 'Arborio rijst';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Champignons';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Ui';

  @override
  String get recipeIngQty_local_50_2 => '1 stk.';

  @override
  String get recipeIng_local_50_3 => 'Droge witte wijn';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Groentebouillon';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (warm)';

  @override
  String get recipeIng_local_50_5 => 'Parmezaan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Boter';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Bak de gehakte ui in boter 3 min. Voeg champignons toe en bak 5 min.';

  @override
  String get recipeStep_local_50_1 => 'Voeg de rijst toe en roer 2 min.';

  @override
  String get recipeStep_local_50_2 =>
      'Giet de wijn erbij en roer tot opgenomen.';

  @override
  String get recipeStep_local_50_3 =>
      'Voeg warme bouillon scheut voor scheut toe, 18-20 min roerend.';

  @override
  String get recipeStep_local_50_4 =>
      'Haal van het vuur, roer parmezaan erdoor en serveer meteen.';

  @override
  String get socialFollowers => 'Volgers';

  @override
  String get socialFollowing => 'Volgend';

  @override
  String get socialStreak => 'Reeks';

  @override
  String get socialFollow => 'Volgen';

  @override
  String get socialUnfollow => 'Ontvolgen';

  @override
  String get socialUserRecipes => 'Recepten van gebruiker';

  @override
  String get socialCommunity => 'Community';

  @override
  String get socialMyRecipes => 'Mijn recepten';

  @override
  String get socialSearchUsers => 'Mensen zoeken';

  @override
  String get socialSearchHint => 'Zoeken op naam...';

  @override
  String get socialNoUsers => 'Geen gebruikers gevonden';

  @override
  String get socialFollowersList => 'Volgers';

  @override
  String get socialFollowingList => 'Volgend';

  @override
  String get socialNoFollowers => 'Nog geen volgers';

  @override
  String get socialNoFollowing => 'Volgt niemand';

  @override
  String get socialPublicRecipe => 'Openbaar recept';

  @override
  String get socialPublicRecipeDesc => 'Zichtbaar voor de community';

  @override
  String get socialCommunityRecipes => 'Communityrecepten';

  @override
  String get socialNoCommunityRecipes => 'Nog geen communityrecepten';

  @override
  String get socialComingSoon => 'Community recepten binnenkort beschikbaar';

  @override
  String get socialComingSoonDesc =>
      'Deel en ontdek recepten van de Calora Ai community';

  @override
  String socialProfileFollowers(int count) {
    return '$count volgers';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count volgend';
  }

  @override
  String get notifSettingsTitle => 'Meldingsinstellingen';

  @override
  String get notifMealReminders => 'Maaltijdherinneringen';

  @override
  String get notifMealRemindersDesc =>
      'Ontvang een melding op je maaltijdtijden';

  @override
  String get notifWaterReminders => 'Waterherinneringen';

  @override
  String get notifWaterRemindersDesc =>
      'Elke 2 uur een herinnering om water te drinken';

  @override
  String get notifDailySummary => 'Dagelijks overzicht';

  @override
  String get notifDailySummaryDesc => 'Ontvang om 20:00 uur een overzicht';

  @override
  String get notifBreakfastTime => 'Ontbijttijd';

  @override
  String get notifLunchTime => 'Lunchtijd';

  @override
  String get notifDinnerTime => 'Dinertijd';

  @override
  String get notifSnackTime => 'Snacktijd';

  @override
  String get notifMealReminderTitle => 'Tijd om te eten!';

  @override
  String get notifMealReminderBody =>
      'Vergeet niet je maaltijd te registreren.';

  @override
  String get notifWaterReminderTitle => 'Drink water!';

  @override
  String get notifWaterReminderBody => 'Een glas water houdt je fit.';

  @override
  String get notifDailySummaryTitle => 'Je dagelijks overzicht';

  @override
  String get notifDailySummaryBody =>
      'Bekijk je voortgang van vandaag in Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Prestatie ontgrendeld!';

  @override
  String get achievementFirstMeal => 'Eerste maaltijd geregistreerd';

  @override
  String get achievementStreak7 => '7 dagen op rij';

  @override
  String get achievementStreak30 => '30 dagen op rij';

  @override
  String get achievementMeals100 => '100 maaltijden geregistreerd';

  @override
  String get achievementFirstRecipe => 'Eerste recept aangemaakt';

  @override
  String get achievementFirstFollow => 'Eerste vriend gevolgd';

  @override
  String get achievementWellnessComplete => 'Welzijn voltooid';

  @override
  String get achievementWeightGoal => 'Gewichtsdoel bereikt';

  @override
  String get reportsTitle => 'Rapporten';

  @override
  String get reportsWeekly => 'Wekelijks';

  @override
  String get reportsMonthly => 'Maandelijks';

  @override
  String get reportsAverageCalories => 'Gem. calorieën';

  @override
  String get reportsTotalMeals => 'Geregistreerde maaltijden';

  @override
  String get reportsDaysLogged => 'Geregistreerde dagen';

  @override
  String get reportsBestDay => 'Beste dag';

  @override
  String get reportsCaloriesPerDay => 'Calorieën / dag';

  @override
  String get reportsMacroBreakdown => 'Macronutriënten';

  @override
  String get reportsVsPreviousWeek => 'vs. vorige week';

  @override
  String get reportsVsPreviousMonth => 'vs. vorige maand';

  @override
  String get reportsNoData => 'Onvoldoende gegevens';

  @override
  String get reportsViewReports => 'Rapporten bekijken';

  @override
  String get reportsInsights => 'Inzichten';

  @override
  String get insightWeekendMore => 'Je eet meer in het weekend';

  @override
  String get insightProteinLow => 'Eiwitinname ligt onder het doel';

  @override
  String get insightGreatConsistency => 'Geweldige consistentie!';

  @override
  String get insightCaloriesOnTarget => 'Calorieën op doel -- ga zo door!';

  @override
  String get insightCaloriesOver => 'Iets boven het dagelijkse caloriëdoel';

  @override
  String get insightFatHigh => 'Vetinname ligt boven het doel';

  @override
  String get insightImprovingTrend => 'Verbeterende trend vs. vorige periode';

  @override
  String get insightLowLogging =>
      'Probeer maaltijden regelmatiger te registreren';

  @override
  String get wellnessStreakExplanation =>
      'Dagen op rij dat je maaltijden hebt gelogd';

  @override
  String get wellnessStreakTip =>
      'Log elke dag maaltijden om je reeks op te bouwen';

  @override
  String get wellnessExerciseExplanation =>
      'Vandaag voltooide wellness-oefeningen';

  @override
  String get wellnessExerciseTip =>
      'Voltooi alle dagelijkse oefeningen voor maximale punten';

  @override
  String get wellnessNutritionExplanation => 'Hoe dicht bij je caloriëndoel';

  @override
  String get wellnessNutritionTip =>
      'Blijf tussen 90-110% van je dagelijkse doel';

  @override
  String get wellnessConsistencyExplanation =>
      'Consistentie van langetermijn-tracking';

  @override
  String get wellnessConsistencyTip =>
      'Hoe langer je reeks, hoe hoger dit wordt';

  @override
  String get wellnessWhatIsLongevity => 'Wat is de Levensduur Score?';

  @override
  String get wellnessTapToLearnMore => 'Tik voor meer informatie';

  @override
  String get wellnessInfoWellnessTitle => 'Wellness-toewijding';

  @override
  String get wellnessInfoWellnessDesc =>
      'Je Levensduur Score weerspiegelt hoe consequent je maaltijden bijhoudt, oefeningen afrondt en je voedingsdoelen haalt. Het is je dagelijkse wellness-cijfer.';

  @override
  String get wellnessInfoBioAgeTitle => 'Biologische leeftijd';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Op basis van je score schatten we een biologische leeftijd jonger dan je echte leeftijd. Hogere score = meer afgetrokken jaren.';

  @override
  String get wellnessInfoBreakdownTitle => 'Categorieën overzicht';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Voeding (25pt) + Hydratatie (15pt) + Beweging (25pt) + Herstel (15pt) + Consistentie (20pt) = 100 punten. Gemiddelde over 7 dagen.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years jr';
  }

  @override
  String get wellnessScoreHydration => 'Hydratatie';

  @override
  String get wellnessScoreMovement => 'Beweging';

  @override
  String get wellnessScoreRecovery => 'Herstel';

  @override
  String get wellnessHydrationExplanation =>
      'Dagelijkse waterinname vs je doel';

  @override
  String get wellnessHydrationTip => 'Drink minstens 8 glazen water per dag';

  @override
  String get wellnessMovementExplanation =>
      'Stappen uit Apple Health + voltooide oefeningen';

  @override
  String get wellnessMovementExplanationNoHK => 'Vandaag voltooide oefeningen';

  @override
  String get wellnessMovementTip =>
      'Streef naar 8.000 stappen en voltooi alle oefeningen';

  @override
  String get wellnessRecoveryExplanation =>
      'Rusthartslag + HRV van Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Goede slaap en stressmanagement verbeteren herstel';

  @override
  String get wellnessConnectAppleHealth => 'Apple Health verbinden';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Krijg stappen, hartslag en HRV voor een nauwkeuriger score';

  @override
  String get wellnessBuildingScore => 'Je score wordt opgebouwd';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days van 7 dagen geregistreerd. Blijf loggen om je score te ontgrendelen!';
  }

  @override
  String get dayMon => 'M';

  @override
  String get dayTue => 'D';

  @override
  String get dayWed => 'W';

  @override
  String get dayThu => 'D';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'Z';

  @override
  String get daySun => 'Z';

  @override
  String get proverbEdimusUtVivamus =>
      'We eten om te leven, niet leven om te eten';

  @override
  String get proverbValetudobonum => 'Gezondheid is het grootste goed';

  @override
  String get proverbNaturaNonFacit =>
      'De natuur maakt geen sprongen, vooruitgang is geleidelijk';

  @override
  String get proverbViresAcquirit => 'Het wint kracht naarmate het voortgaat';

  @override
  String get proverbAnimaSana => 'Een gezonde ziel in een gezond lichaam';

  @override
  String get proverbQuiBeneBibit => 'Wie goed drinkt, slaapt goed';

  @override
  String get proverbMediceCura => 'Arts, genees uzelf';

  @override
  String get proverbNonEstVivere => 'Leven is niet het leven, maar gezond zijn';

  @override
  String get proverbSanusPerAquam => 'Gezondheid door water';

  @override
  String get proverbSimiliaSimilibus => 'Het gelijke geneest het gelijke';

  @override
  String get proverbVitaBrevis => 'Het leven is kort, de kunst is lang';

  @override
  String get proverbMensAgitat => 'De geest beweegt de materie';

  @override
  String get proverbLaborOmniaVincit => 'Werk overwint alles';

  @override
  String get proverbCitiusAltiusFortius => 'Sneller, hoger, sterker';

  @override
  String get proverbCibusEstMedicina => 'Laat voedsel je medicijn zijn';

  @override
  String get proverbVincitQuiPatitur => 'Wie volhoudt, wint';

  @override
  String get proverbTempusFugit => 'De tijd vliegt, beweeg vandaag';

  @override
  String get proverbCarpeDiem => 'Pluk de dag';

  @override
  String get profileChangeName => 'Naam wijzigen';

  @override
  String get profileYourName => 'Jouw naam';

  @override
  String get profileGoalLabel => 'Doel';

  @override
  String get profileGoalQuestion => 'Wat is jouw doel?';

  @override
  String get profilePlanRecalculate => 'Je plan wordt automatisch herberekend';

  @override
  String get profileAlreadyThere => 'Je bent er al!';

  @override
  String get profileEstimateMonth => '~1 maand';

  @override
  String profileEstimateMonths(int count) {
    return '~$count maanden';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Je huidige gewicht: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Streefgewicht (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Schatting: $estimate';
  }

  @override
  String get profileNewPlan => 'Je nieuwe plan';

  @override
  String get profileKcalPerDay => 'kcal / dag';

  @override
  String get profileTips => 'Tips';

  @override
  String get profileConfirmGoal => 'Doel bevestigen';

  @override
  String get goalDescSlabesc =>
      'Calorietekort van ~500 kcal/dag. Focus op veel eiwit om spiermassa te behouden.';

  @override
  String get goalDescMentin =>
      'Calorieën op TDEE-niveau. Gebalanceerde macro\'s voor stabiliteit.';

  @override
  String get goalDescMasa =>
      'Calorieoverschot van ~300 kcal/dag. Veel eiwit + krachttraining.';

  @override
  String get goalDescRemodelare =>
      'Calorieën op TDEE-niveau met veel eiwit. Vet vervangen door spieren.';

  @override
  String get goalDescLongevitate =>
      'Licht calorietekort (~200 kcal). Ontstekingsremmend, voedingsrijk dieet.';

  @override
  String get goalDescPerformanta =>
      'Calorieoverschot van ~400 kcal/dag. Veel koolhydraten voor energie en herstel.';

  @override
  String get goalTipSlabesc1 => 'Kleine, frequente maaltijden';

  @override
  String get goalTipSlabesc2 => 'Eiwit bij elke maaltijd';

  @override
  String get goalTipSlabesc3 => 'Hydratatie 2-3L/dag';

  @override
  String get goalTipMentin1 => 'Dagelijkse consistentie';

  @override
  String get goalTipMentin2 => 'Variatie in voeding';

  @override
  String get goalTipMentin3 => 'Gematigde sport';

  @override
  String get goalTipMasa1 => 'Post-workout: eiwit + koolhydraten';

  @override
  String get goalTipMasa2 => 'Slaap 7-8u voor herstel';

  @override
  String get goalTipMasa3 => 'Progressieve training';

  @override
  String get goalTipRemodelare1 => 'Krachttraining 4x/week';

  @override
  String get goalTipRemodelare2 => 'Eiwit 2g/kg lichaamsgewicht';

  @override
  String get goalTipRemodelare3 => 'Geduld — duurt 3-6 maanden';

  @override
  String get goalTipLongevitate1 => 'Kleurrijke groenten dagelijks';

  @override
  String get goalTipLongevitate2 => 'Vette vis 2x/week';

  @override
  String get goalTipLongevitate3 => '30 min/dag wandelen';

  @override
  String get goalTipPerformanta1 => 'Koolhydraten voor de training';

  @override
  String get goalTipPerformanta2 => 'Actief herstel';

  @override
  String get goalTipPerformanta3 => 'Voedingsperiodisering';

  @override
  String get authPasswordNeedsUppercase =>
      'Het wachtwoord moet minimaal één hoofdletter bevatten';

  @override
  String get authPasswordNeedsNumber =>
      'Het wachtwoord moet minimaal één cijfer bevatten';

  @override
  String get authPasswordNeedsSpecial =>
      'Het wachtwoord moet minimaal één speciaal teken bevatten';

  @override
  String get authSignInWithApple => 'Sign in with Apple';

  @override
  String get authSignInWithGoogle => 'Sign in with Google';

  @override
  String get authOrDivider => 'or';

  @override
  String get authLegalNotice =>
      'By signing in, you agree to our Privacy Policy and Terms of Service.';

  @override
  String get profilePrivacyPolicy => 'Privacy Policy';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get profileDeleteAccountTitle => 'Delete account?';

  @override
  String get profileDeleteAccountConfirm =>
      'This will permanently delete your account and all your data. This action cannot be undone.';

  @override
  String get profileDeleteAccountAction => 'Delete';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyLastUpdated => 'Last updated: March 2026';

  @override
  String get privacySection1Title => '1. Information We Collect';

  @override
  String get privacySection1Body =>
      'We collect information you provide directly: name, email, age, weight, height, sex, dietary goals, and meal photos. We also collect Apple Health data (steps, heart rate, HRV) if you grant permission.';

  @override
  String get privacySection2Title => '2. How We Use Your Information';

  @override
  String get privacySection2Body =>
      'Your data is used to: calculate personalized calorie and macro targets, track your nutrition and wellness progress, compute your longevity score, and provide AI-powered dietary insights. We do not sell your personal data.';

  @override
  String get privacySection3Title => '3. Data Storage & Security';

  @override
  String get privacySection3Body =>
      'Your data is stored securely on Supabase cloud infrastructure with row-level security policies. All data transmission is encrypted via HTTPS/TLS.';

  @override
  String get privacySection4Title => '4. Apple Health Integration';

  @override
  String get privacySection4Body =>
      'If you connect Apple Health, we read steps, resting heart rate, HRV, and active energy data. This data is used solely to calculate your longevity and movement scores. We do not share Apple Health data with any third parties.';

  @override
  String get privacySection5Title => '5. Your Rights';

  @override
  String get privacySection5Body =>
      'You can delete your account and all associated data at any time from the app settings. You can revoke Apple Health permissions from iOS Settings.';

  @override
  String get privacySection6Title => '6. Data Retention';

  @override
  String get privacySection6Body =>
      'Your data is retained as long as your account is active. When you delete your account, all personal data is permanently removed within 30 days.';

  @override
  String get privacyContact => 'Questions? Contact us at: support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Slaap';

  @override
  String get wellnessSleepExplanation =>
      'Slaapduur en -kwaliteit van afgelopen nacht';

  @override
  String get wellnessSleepTip =>
      'Streef naar 7-9 uur slaap voor optimaal herstel';

  @override
  String get sleepTrackingTitle => 'Slaap';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Nog geen slaapgegevens';

  @override
  String get sleepLogManually => 'Slaap registreren';

  @override
  String get sleepFromAppleWatch => 'Vanaf Apple Watch';

  @override
  String get sleepDebtTitle => 'Slaapschuld';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}u openstaand';
  }

  @override
  String get sleepNoDebt => 'Gefeliciteerd! Geen slaapschuld';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Herstel in ~$nights nachten';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Gemiddelde 7 dagen: ${hours}u';
  }

  @override
  String get sleepOptimalRange => 'Optimaal bereik: 7-9 uur';

  @override
  String get sleepDialogTitle => 'Hoeveel uur heb je vannacht geslapen?';

  @override
  String get sleepDialogSubtitle =>
      'Geen zorgen, het is een stap naar verbetering!';

  @override
  String get sleepDialogSave => 'Opslaan';

  @override
  String get sleepDialogCancel => 'Annuleren';

  @override
  String sleepDialogHours(String hours) {
    return '$hours uur';
  }

  @override
  String get sleepQualityGreat => 'Uitstekende slaap!';

  @override
  String get sleepQualityGood => 'Lekker geslapen!';

  @override
  String get sleepQualityFair => 'Kan beter';

  @override
  String get sleepQualityPoor => 'Je hebt meer slaap nodig';

  @override
  String get sleepTipBedtime => 'Ga elke dag op dezelfde tijd naar bed';

  @override
  String get sleepTipNoPhone => 'Geen telefoon 30 min voor het slapengaan';

  @override
  String get sleepTipTemperature => 'Kamertemperatuur: 18-20°C';

  @override
  String get sleepSaved => 'Slaap succesvol opgeslagen!';

  @override
  String get privacySleepData =>
      'Als je Apple Health koppelt, lezen we ook slaapgegevens om je herstelscore en slaapschuld te berekenen.';

  @override
  String get paywallTitle => 'Ontgrendel je volledige potentieel';

  @override
  String get paywallSubtitle => 'Krijg toegang tot alle premium functies';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelWarrior => 'Krijger';

  @override
  String get levelChampion => 'Kampioen';

  @override
  String get levelLegend => 'Legende';

  @override
  String levelUp(String level) {
    return 'Je hebt level $level bereikt!';
  }

  @override
  String get dailyMissions => 'Dagelijkse missies';

  @override
  String missionScanMeals(int count) {
    return 'Scan $count maaltijden';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Drink $count glazen water';
  }

  @override
  String get missionStayUnder => 'Blijf onder je calorielimiet';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Ik wil afvallen';

  @override
  String get onboardingGoalMuscle => 'Ik wil spieren opbouwen';

  @override
  String get onboardingGoalMaintain => 'Ik wil mijn gewicht behouden';

  @override
  String get onboardingAboutTitle => 'Enkele details over jou';

  @override
  String get onboardingPlanReady => 'Je plan is klaar!';

  @override
  String get onboardingStartNow => 'Nu beginnen';

  @override
  String get scanLimitReached => 'Gratis scanlimiet bereikt';

  @override
  String get scanLimitDialogTitle => 'Free scans used up';

  @override
  String get scanLimitDialogBody =>
      'You\'ve used your 2 free AI scans for today. Come back tomorrow or upgrade to Calora Pro for unlimited scans.';

  @override
  String get scanLimitActivatePro => 'Activate Calora Pro';

  @override
  String scanBadgeFree(int used, int max) {
    return '$used/$max scans today';
  }

  @override
  String scansRemaining(int count) {
    return '$count scans over';
  }

  @override
  String get scansUnlimited => 'Onbeperkt scannen';

  @override
  String get onboardingGoalStepTitle => 'Choose your goal';

  @override
  String get onboardingGoalStepSubtitle =>
      'What do you want to achieve with Calora?';

  @override
  String get onboardingGoalSlabireTitle => 'Weight loss';

  @override
  String get onboardingGoalSlabireDesc =>
      'Lose weight healthily, without a drastic diet.';

  @override
  String get onboardingGoalMasaTitle => 'Build muscle';

  @override
  String get onboardingGoalMasaDesc =>
      'Build muscle mass with controlled surplus.';

  @override
  String get onboardingGoalMentinTitle => 'Maintenance';

  @override
  String get onboardingGoalMentinDesc =>
      'Maintain your weight and balanced lifestyle.';

  @override
  String get onboardingAboutYouTitle => 'About you';

  @override
  String get onboardingActivityLevelLabel => 'Activity level';

  @override
  String get onboardingAgeSuffix => 'years';

  @override
  String get onboardingPlanSubtitle => 'Here\'s what we calculated for you';

  @override
  String get onboardingDailyMacros => 'Daily macronutrients';

  @override
  String get onboardingLongevityScore => 'Longevity Score';

  @override
  String get onboardingStartingPoint => 'Starting point';

  @override
  String get onboardingMotivation => 'Every day counts. Let\'s start!';

  @override
  String get paywallFeatureScans => 'Unlimited AI scans';

  @override
  String get paywallFeatureCoach => 'Personal AI Coach';

  @override
  String get paywallFeatureWorkout => 'Complete workout plans';

  @override
  String get paywallFeatureRecipes => 'Premium recipes';

  @override
  String get paywallFeatureExport => 'PDF data export';

  @override
  String get paywallFeatureBadge => 'Exclusive Premium badge';

  @override
  String paywallMonthlyPrice(String price) {
    return '$price/month';
  }

  @override
  String paywallMonthlyDisclaimer(String price) {
    return 'Subscription auto-renews at $price/month unless cancelled at least 24 hours before the renewal date. Manage in Settings → Apple ID → Subscriptions.';
  }

  @override
  String get paywallStartFreeTrial => 'Start 7 days FREE';

  @override
  String get paywallRestorePurchase => 'Restore purchase';

  @override
  String get paywallStoreSoon => 'Store will be available soon!';

  @override
  String get paywallNoPurchaseFound => 'No previous purchase found.';

  @override
  String get paywallRestoreError => 'Error restoring purchase.';

  @override
  String get streakLostTitle => 'Streak lost...';

  @override
  String streakLostSubtitle(int days) {
    return 'You held $days consecutive days — that\'s extraordinary!';
  }

  @override
  String streakLostRecord(int days) {
    return 'Your record of $days days stays forever';
  }

  @override
  String get streakLostRestart => 'Restart today';

  @override
  String streakLostBuyFreeze(int xp) {
    return 'Buy Streak Freeze ($xp XP)';
  }

  @override
  String get streakLostMotivation =>
      'Even champions have bad days. What matters is coming back.';

  @override
  String get streakProgress => 'Streak progress';

  @override
  String streakDaysLabel(int current, int total) {
    return '$current / $total days';
  }

  @override
  String get streakConsecutiveDays => 'consecutive days';

  @override
  String get emptyMealsTitle => 'How was your breakfast?';

  @override
  String get emptyMealsSubtitle =>
      'Scan your first meal and discover the nutrients';

  @override
  String get emptyMealsButton => 'Scan now';

  @override
  String get emptyMealsFooter => 'Takes less than 30 seconds';

  @override
  String emptyFirstDayTitle(String name) {
    return 'Welcome, $name!';
  }

  @override
  String get emptyFirstDaySubtitle =>
      'You\'re 1 step away from your first badge';

  @override
  String get emptyFirstDayButton => 'Make your first scan';

  @override
  String get emptyNoRecipeTitle => 'No recipe found';

  @override
  String get emptyNoRecipeSubtitle =>
      'Try changing the filter or search for something else';

  @override
  String get emptyNoRecipeButton => 'Clear filters';

  @override
  String get emptyWellnessTitle => 'Your Longevity Score is building...';

  @override
  String get emptyWellnessSubtitle =>
      'Log 7 consecutive days for complete data';

  @override
  String get emptyWellnessFooter => 'Keep scanning your meals daily';

  @override
  String get emptyNoFriendsTitle => 'Be the first in your circle!';

  @override
  String get emptyNoFriendsSubtitle => 'Invite friends to compare';

  @override
  String get emptyNoFriendsButton => 'Invite friends';

  @override
  String get emptyNoBadgesTitle => 'Start your badge collection!';

  @override
  String get emptyNoBadgesSubtitle => 'Log your first meal for the first badge';

  @override
  String get emptyNoBadgesButton => 'Make your first scan';

  @override
  String get emptyNoWeightTitle => 'Add your first measurement';

  @override
  String get emptyNoWeightSubtitle => 'Track your body\'s progress over time';

  @override
  String get emptyNoWeightButton => '+ Add weight';

  @override
  String get emptyNoWorkoutTitle => 'Your first workout awaits';

  @override
  String get emptyNoWorkoutSubtitle => 'Choose a plan based on your goal';

  @override
  String get emptyNoWorkoutButton => 'Choose Workout Plan';

  @override
  String get voiceLoggingTitle => 'Voice Logging';

  @override
  String get voiceDescribeFood => 'Describe what you ate';

  @override
  String get voicePressAndSpeak => 'Press and speak';

  @override
  String get voiceExample =>
      'Ex: \"I had a chicken salad and a glass of juice\"';

  @override
  String get voiceListening => 'Listening...';

  @override
  String get voiceStop => 'Stop';

  @override
  String get voiceAnalyzing => 'Analyzing...';

  @override
  String voiceHealthScore(int score) {
    return 'Health score: $score/10';
  }

  @override
  String voiceAddCalories(int calories) {
    return 'Add $calories kcal';
  }

  @override
  String get voiceRetry => 'Retry';

  @override
  String voiceMealAdded(String name, int calories) {
    return '$name added — $calories kcal';
  }

  @override
  String voiceSaveError(String error) {
    return 'Error saving: $error';
  }

  @override
  String get voiceNotUnderstood => 'Didn\'t understand — try again or scan';

  @override
  String get voiceSpeechUnavailable =>
      'Speech recognition is not available on this device';

  @override
  String get voiceAnalysisError => 'Analysis error — check your connection';

  @override
  String get aiCoachTitle => 'AI Coach';

  @override
  String get aiCoachEmptyTitle => 'Your personal coach';

  @override
  String get aiCoachEmptySubtitle =>
      'Ask anything about nutrition\nand get personalized advice';

  @override
  String get aiCoachHint => 'Ask Coach...';

  @override
  String get aiCoachSuggestion1 => 'What should I eat for dinner?';

  @override
  String get aiCoachSuggestion2 => 'How can I eat healthier?';

  @override
  String get aiCoachSuggestion3 => 'Analyze my week';

  @override
  String get aiCoachError => 'Sorry, an error occurred. Try again.';

  @override
  String get aiCoachNoResponse => 'Could not generate a response. Try again.';

  @override
  String get aiCoachPremiumTitle => 'Premium Feature';

  @override
  String get aiCoachPremiumSubtitle =>
      'Unlock AI Coach for\nunlimited personalized advice';

  @override
  String get aiCoachPremiumCTA => 'See plans';

  @override
  String workoutError(String error) {
    return 'Error: $error';
  }

  @override
  String get workoutProfileUnavailable => 'Profile unavailable';

  @override
  String workoutDaysPerWeek(int count) {
    return '$count days / week';
  }

  @override
  String workoutDayTab(int number) {
    return 'Day $number';
  }

  @override
  String workoutExercisesCount(int count) {
    return '$count exercises';
  }

  @override
  String workoutRestSeconds(int seconds) {
    return '${seconds}s rest';
  }

  @override
  String get workoutComplete => 'Workout complete!';

  @override
  String get workoutCongrats => 'Congratulations! You finished all exercises.';

  @override
  String get workoutPremiumTitle => 'Unlock personalized workout plans';

  @override
  String get workoutPremiumSubtitle => 'Tap to see options';

  @override
  String get homeDailyMissions => 'Daily missions';

  @override
  String get homeInsightsAvailable => 'Weekly insights available';

  @override
  String homeLevel(String name) {
    return 'Level: $name';
  }

  @override
  String goalGradientStreakWarningEvening(int days) {
    return 'One meal and your $days-day streak is safe!';
  }

  @override
  String goalGradientStreakWarning(int days) {
    return 'Log today to continue your $days-day streak!';
  }

  @override
  String get goalGradientTargetPerfect =>
      'Target hit perfectly! Excellent day!';

  @override
  String goalGradientOverCalories(int count) {
    return 'You exceeded by $count kcal — tomorrow is a new day';
  }

  @override
  String goalGradientAlmostLimit(int count) {
    return 'Close to the limit — $count kcal remaining';
  }

  @override
  String goalGradientAlmostDone(int count) {
    return 'Almost there! Only $count kcal left — watch dinner';
  }

  @override
  String goalGradientHalfway(int count) {
    return 'Halfway! $count kcal more you can have today';
  }

  @override
  String goalGradientGoingWell(int count) {
    return 'Going well! $count kcal remaining — think about lunch';
  }

  @override
  String goalGradientGoodDay(int count) {
    return 'Good day! $count kcal available for today';
  }

  @override
  String goalGradientProtein100(int count) {
    return '${count}g protein left — equivalent to two chicken breasts';
  }

  @override
  String goalGradientProtein60(int count) {
    return '${count}g protein left — equivalent to a chicken breast';
  }

  @override
  String goalGradientProtein30(int count) {
    return '${count}g protein left — equivalent to a can of tuna';
  }

  @override
  String goalGradientProteinSmall(int count) {
    return '${count}g protein left — equivalent to a boiled egg';
  }

  @override
  String goalGradientWaterRemaining(int count) {
    return '$count glasses remaining for perfect hydration';
  }

  @override
  String get goalGradientWaterComplete => 'Perfect hydration today!';

  @override
  String get goalGradientAllMissions => 'Perfect Day! All missions completed!';

  @override
  String goalGradientAlmostPerfect(int completed, int total) {
    return '$completed/$total missions completed — one more and you get Perfect Day!';
  }

  @override
  String get missionScan2Meals => 'Scan 2 meals';

  @override
  String get missionHitProtein => 'Hit protein target';

  @override
  String get missionStayUnderCal => 'Stay under calorie target';

  @override
  String get missionBreakfastEarly => 'Breakfast before 9:00';

  @override
  String get missionDinnerEarly => 'Dinner before 20:00';

  @override
  String get missionLogAll3 => 'Log all 3 meals';

  @override
  String get missionDrink8Water => 'Drink 8 glasses of water';

  @override
  String get missionWaterEarly => 'Water before 9:00';

  @override
  String get missionPerfectHydration => 'Perfect hydration';

  @override
  String get missionCompleteWorkout => 'Complete a workout';

  @override
  String get missionMaintainStreak => 'Maintain your streak';

  @override
  String get missionOpenApp3 => 'Open app 3 times';

  @override
  String get missionScanNewFood => 'Scan a new food';

  @override
  String get missionViewReport => 'View daily report';

  @override
  String get missionTryRecipe => 'Try a recipe';

  @override
  String get missionCheckLongevity => 'Check longevity score';

  @override
  String get commentsTitle => 'Comments';

  @override
  String get commentsEmpty => 'Be the first to comment!';

  @override
  String get commentsAddHint => 'Add a comment...';

  @override
  String get commentsDeleteTitle => 'Delete comment';

  @override
  String get commentsDeleteConfirm =>
      'Are you sure you want to delete this comment?';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activityEmpty => 'No activity yet';

  @override
  String get activityLiked => 'liked your recipe';

  @override
  String get activityCommented => 'commented on';

  @override
  String get activityFollowed => 'started following you';

  @override
  String get activityNewRecipe => 'shared a new recipe';

  @override
  String get savedRecipes => 'Saved recipes';

  @override
  String get recipeSaved => 'Recipe saved!';

  @override
  String get recipeUnsaved => 'Recipe removed from saved';

  @override
  String get blockUser => 'Block user';

  @override
  String get blockUserConfirm =>
      'Are you sure you want to block this user? You will no longer see their content.';

  @override
  String get blockUserDone => 'User blocked';

  @override
  String get unblockUser => 'Unblock user';

  @override
  String get reportUser => 'Report user';

  @override
  String get reportContent => 'Report';

  @override
  String get reportReason => 'Why are you reporting this content?';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonInappropriate => 'Inappropriate content';

  @override
  String get reportReasonHarassment => 'Harassment';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportSent => 'Report sent. Thank you!';

  @override
  String get reportReasonHateSpeech => 'Hate speech';

  @override
  String get reportMessageTitle => 'Report message';

  @override
  String get reportUserTitle => 'Report user';

  @override
  String get reportDetailsLabel => 'Details (optional)';

  @override
  String get reportDetailsHint => 'Tell us what happened...';

  @override
  String get chatBlockedBanner => 'You have blocked this user.';

  @override
  String get chatBlockConfirmTitle => 'Block user?';

  @override
  String get chatBlockConfirmBody =>
      'You will no longer see their messages. You can unblock them from their profile.';

  @override
  String get chatBlockSuccess => 'User blocked.';

  @override
  String get tosTitle => 'Terms and Conditions';

  @override
  String get authAcceptTerms => 'I accept the Terms and Privacy Policy';

  @override
  String get authAcceptTermsRequired =>
      'You must accept the terms to continue.';

  @override
  String get settingsTerms => 'Terms and conditions';

  @override
  String get deleteComment => 'Delete';

  @override
  String get reportComment => 'Report';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get gymWorkouts => 'Workouts';

  @override
  String get gymNewWorkout => 'Nieuwe Workout';

  @override
  String get gymFromTemplate => 'Vanuit Sjabloon';

  @override
  String get gymDiscoverPrograms => 'Programma\'s Ontdekken';

  @override
  String get gymWorkoutHistory => 'Workout Geschiedenis';

  @override
  String gymWorkoutCount(Object count) {
    return '$count workouts';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days dagen reeks';
  }

  @override
  String get gymFinish => 'Beëindigen';

  @override
  String get gymDiscard => 'Verwijderen';

  @override
  String get gymDiscardTitle => 'Workout verwijderen?';

  @override
  String get gymDiscardMessage =>
      'Alle voortgang van deze workout gaat verloren.';

  @override
  String get gymContinue => 'Doorgaan';

  @override
  String get gymWorkoutSummary => 'Workout Samenvatting';

  @override
  String get gymDuration => 'Duur';

  @override
  String get gymTotalVolume => 'Totaal volume';

  @override
  String get gymCompletedSets => 'Voltooide sets';

  @override
  String get gymRecords => 'Records';

  @override
  String get gymSave => 'Opslaan';

  @override
  String get gymContinueWorkout => 'Workout hervatten';

  @override
  String get gymAddExercise => 'Oefening Toevoegen';

  @override
  String get gymAddExercises => 'Voeg oefeningen toe om te beginnen';

  @override
  String get gymAddSet => 'Set toevoegen';

  @override
  String get gymAddNote => 'Notitie toevoegen';

  @override
  String get gymDeleteExercise => 'Oefening verwijderen';

  @override
  String get gymTapToComplete => 'Tik om te voltooien';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Vorige: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Set Voltooien';

  @override
  String get gymWeight => 'GEWICHT (KG)';

  @override
  String get gymReps => 'HERHALINGEN';

  @override
  String get gymSets => 'SETS';

  @override
  String get gymWorkoutName => 'Workout naam';

  @override
  String gymPersonalRecords(Object count) {
    return '$count persoonlijk record(s) gebroken!';
  }

  @override
  String get gymRestTimer => 'Rust';

  @override
  String get gymSkip => 'Overslaan';

  @override
  String get gymSet => 'SET';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'HERH';

  @override
  String get pickerTitle => 'Oefeningen Kiezen';

  @override
  String get pickerReset => 'Resetten';

  @override
  String get pickerSearch => 'Oefeningen zoeken...';

  @override
  String get pickerAdd => 'Toevoegen';

  @override
  String pickerSelected(Object count) {
    return '$count oefening(en) geselecteerd';
  }

  @override
  String get pickerAll => 'Alle';

  @override
  String get pickerChest => 'Borst';

  @override
  String get pickerBack => 'Rug';

  @override
  String get pickerShoulders => 'Schouders';

  @override
  String get pickerBiceps => 'Biceps';

  @override
  String get pickerTriceps => 'Triceps';

  @override
  String get pickerLegs => 'Benen';

  @override
  String get pickerCore => 'Buik';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Hele lichaam';

  @override
  String get pickerNoResults => 'Geen oefeningen gevonden';

  @override
  String get pickerTryAnother =>
      'Probeer een andere zoekterm of maak een nieuwe aan';

  @override
  String get pickerCreateExercise => 'Oefening Aanmaken';

  @override
  String get pickerExerciseName => 'Naam oefening';

  @override
  String get pickerMuscleGroup => 'Spiergroep';

  @override
  String get pickerEquipment => 'Apparatuur';

  @override
  String get pickerCreate => 'Aanmaken';

  @override
  String get pickerBarbell => 'Halter';

  @override
  String get pickerDumbbell => 'Dumbbell';

  @override
  String get pickerMachine => 'Machine';

  @override
  String get pickerCable => 'Kabel';

  @override
  String get pickerBodyweight => 'Lichaamsgewicht';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Weerstandsband';

  @override
  String get leaderboardTitle => 'Ranglijst';

  @override
  String get leaderboardLongevity => 'Levensduur';

  @override
  String get leaderboardStreak => 'Reeks';

  @override
  String get leaderboardExercises => 'Oefeningen';

  @override
  String get leaderboardFriends => 'Vrienden';

  @override
  String get leaderboardGlobal => 'Globaal';

  @override
  String get leaderboardGroups => 'Groepen';

  @override
  String get leaderboardPts => 'ptn';

  @override
  String get leaderboardDays => 'dagen';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Nodig vrienden uit om te concurreren!';

  @override
  String get leaderboardEmptySubtitle =>
      'Stuur uitnodigingen en uitdagingen naar vrienden\nom hoger op de ranglijst te komen.';

  @override
  String get leaderboardInviteFriends => 'Vrienden Uitnodigen';

  @override
  String get leaderboardError => 'Fout bij laden ranglijst';

  @override
  String get groupsTitle => 'Groepen';

  @override
  String get groupsCode => 'Code';

  @override
  String get groupsCreateTitle => 'Nieuwe Groep Aanmaken';

  @override
  String get groupsCreateSubtitle =>
      'Nodig vrienden uit en neem het tegen elkaar op.';

  @override
  String get groupsName => 'Groepsnaam';

  @override
  String get groupsNameHint => 'bijv. Fitness Team';

  @override
  String get groupsDescription => 'Beschrijving (optioneel)';

  @override
  String get groupsDescriptionHint => 'bijv. Wekelijkse uitdagingen';

  @override
  String get groupsCreate => 'Aanmaken';

  @override
  String get groupsJoinTitle => 'Groep Deelnemen';

  @override
  String get groupsJoinSubtitle =>
      'Voer de uitnodigingscode van een vriend in.';

  @override
  String get groupsInviteCode => 'Uitnodigingscode';

  @override
  String get groupsInviteCodeHint => 'bijv. ABC12345';

  @override
  String get groupsJoin => 'Deelnemen';

  @override
  String get groupsError => 'Fout bij laden groepen';

  @override
  String groupsMembers(Object count) {
    return '$count leden';
  }

  @override
  String get groupsLeaveTitle => 'Groep Verlaten';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Weet je zeker dat je \"$name\" wilt verlaten?\nJe kunt altijd weer deelnemen met de uitnodigingscode.';
  }

  @override
  String get groupsCancel => 'Annuleren';

  @override
  String get groupsLeave => 'Verlaten';

  @override
  String get groupsDetails => 'Groep Details';

  @override
  String get groupsCopied => 'Code gekopieerd!';

  @override
  String get groupsNoMembers => 'Geen leden';

  @override
  String get groupsInviteMembers =>
      'Nodig vrienden uit met de uitnodigingscode.';

  @override
  String get groupsNoResults => 'Nog geen resultaten';

  @override
  String get groupsLeaderboardWillAppear =>
      'De groepsranglijst verschijnt hier.';

  @override
  String get groupsCreator => 'Maker';

  @override
  String get groupsAdmin => 'Beheerder';

  @override
  String get challengeTitle => 'Uitdaging';

  @override
  String get challengeSteps => 'Stappen';

  @override
  String get challengeCalories => 'Calorieën';

  @override
  String get challengeExercises => 'Oefeningen';

  @override
  String get challengeWater => 'Water';

  @override
  String get challengeLeaderboard => 'Uitdaging Ranglijst';

  @override
  String challengeParticipants(Object count) {
    return '$count deelnemers';
  }

  @override
  String get challengeError => 'Fout bij laden';

  @override
  String get challengeNotFound => 'Uitdaging niet gevonden';

  @override
  String get challengeNoParticipants => 'Nog geen deelnemers';

  @override
  String get challengeCompleted => 'Voltooid';

  @override
  String get challengeLastDay => 'Laatste dag';

  @override
  String get challengeOneDay => '1 dag over';

  @override
  String challengeDaysLeft(Object days) {
    return '$days dagen over';
  }

  @override
  String get challengeNewChallenge => 'Nieuwe Uitdaging';

  @override
  String get challengeNoActive => 'Geen actieve uitdagingen';

  @override
  String get challengeCreateMotivation =>
      'Maak een uitdaging aan om het team te motiveren.';

  @override
  String get challengeYourProgress => 'Jouw Voortgang';

  @override
  String get calorieRemaining => 'over';

  @override
  String calorieOf(Object target) {
    return 'van $target kcal';
  }

  @override
  String get paywallTerms => 'Voorwaarden';

  @override
  String get paywallPrivacy => 'Privacy';

  @override
  String get exerciseCompleted => 'Oefening voltooid!';

  @override
  String get homeLeaderboardTitle => 'Ranglijst & Uitdagingen';

  @override
  String get homeLeaderboardSubtitle => 'Neem het op tegen je vrienden';

  @override
  String get challengeDefault => 'Uitdaging';

  @override
  String get challengeFinished => 'Voltooid';

  @override
  String get challengeLoadError => 'Fout bij laden van uitdaging';

  @override
  String get challengeParticipantsError => 'Fout bij laden van deelnemers';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% voltooid';
  }

  @override
  String get challengeStreak => 'Reeks';

  @override
  String get challengeWorkouts => 'Workouts';

  @override
  String get groupDetailAdmin => 'Beheerder';

  @override
  String get groupDetailCancel => 'Annuleren';

  @override
  String get groupDetailChallenges => 'Uitdagingen';

  @override
  String get groupDetailChallengesError => 'Fout bij laden van uitdagingen';

  @override
  String get groupDetailCodeCopied => 'Code gekopieerd!';

  @override
  String get groupDetailCompleted => 'Voltooid';

  @override
  String get groupDetailCreateChallengeHint =>
      'Maak een uitdaging om het team te motiveren.';

  @override
  String get groupDetailCreator => 'Maker';

  @override
  String get groupDetailInvite => 'Uitnodigen';

  @override
  String get groupDetailInviteHint =>
      'Nodig vrienden uit met de uitnodigingscode.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Sinds $date';
  }

  @override
  String get groupDetailLeaderboard => 'Ranglijst';

  @override
  String get groupDetailLeaderboardEmpty =>
      'De groepsranglijst verschijnt hier.';

  @override
  String get groupDetailLeave => 'Verlaten';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Weet je zeker dat je \"$name\" wilt verlaten?\nJe kunt altijd opnieuw deelnemen met de uitnodigingscode.';
  }

  @override
  String get groupDetailLeaveTitle => 'Groep Verlaten';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count leden';
  }

  @override
  String get groupDetailMembers => 'Leden';

  @override
  String get groupDetailMembersError => 'Fout bij laden van leden';

  @override
  String get groupDetailNewChallenge => 'Nieuwe Uitdaging';

  @override
  String get groupDetailNoChallenges => 'Geen actieve uitdagingen';

  @override
  String get groupDetailNoMembers => 'Geen leden';

  @override
  String get groupDetailNoResults => 'Nog geen resultaten';

  @override
  String get groupDetailTitle => 'Groepsdetails';

  @override
  String get groupsCodeHint => 'bijv. ABC12345';

  @override
  String get groupsCodeLabel => 'Uitnodigingscode';

  @override
  String get groupsCreateGroup => 'Aanmaken';

  @override
  String get groupsCreateNew => 'Nieuwe Groep';

  @override
  String get groupsDescriptionLabel => 'Beschrijving (optioneel)';

  @override
  String get groupsEmptySubtitle =>
      'Maak een groep aan of doe mee met een code.';

  @override
  String get groupsEmptyTitle => 'Nog geen groepen';

  @override
  String get groupsHaveCode => 'Heb je een code?';

  @override
  String groupsMemberCount(Object count) {
    return '$count leden';
  }

  @override
  String get groupsNameLabel => 'Groepsnaam';

  @override
  String get groupsNewGroup => 'Nieuwe Groep';

  @override
  String get gymActiveProgram => 'Actief Programma';

  @override
  String get gymActiveWorkout => 'Actieve Workout';

  @override
  String get gymChooseTemplate => 'Kies Sjabloon';

  @override
  String gymDaysAgo(Object days) {
    return '${days}d geleden';
  }

  @override
  String get gymEmptySubtitle =>
      'Begin je eerste workout om je voortgang bij te houden.';

  @override
  String get gymEmptyTitle => 'Nog geen workouts';

  @override
  String get gymMyTemplates => 'Mijn Sjablonen';

  @override
  String get gymNameWorkout => 'Geef je workout een naam';

  @override
  String get gymNoTemplates => 'Geen opgeslagen sjablonen';

  @override
  String get gymStartNow => 'Nu Starten';

  @override
  String get gymStartWorkout => 'Workout Starten';

  @override
  String get gymToday => 'vandaag';

  @override
  String gymWeeksAgo(Object weeks) {
    return '${weeks}w geleden';
  }

  @override
  String get gymYesterday => 'gisteren';

  @override
  String get leaderboardInviteSubtitle =>
      'Stuur uitnodigingen en uitdagingen naar vrienden\nom op de ranglijst te stijgen.';

  @override
  String get leaderboardInviteTitle => 'Nodig vrienden uit om te strijden!';

  @override
  String get paywallAppStoreRating => '4,8 in de App Store';

  @override
  String get quoteText_mens_sana => 'Een gezonde geest in een gezond lichaam';

  @override
  String get quoteSub_mens_sana => 'De basis van een goed leven';

  @override
  String get quoteText_carpe_diem =>
      'Pluk de dag, vertrouw zo min mogelijk op morgen';

  @override
  String get quoteSub_carpe_diem => 'Maak het beste van vandaag';

  @override
  String get quoteText_per_aspera => 'Door de ontberingen naar de sterren';

  @override
  String get quoteSub_per_aspera => 'Uitdagingen maken je sterker';

  @override
  String get quoteText_veni_vidi_vici => 'Ik kwam, ik zag, ik overwon';

  @override
  String get quoteSub_veni_vidi_vici =>
      'De overwinning behoort toe aan de vastberadenen';

  @override
  String get quoteText_cibus_est_medicina => 'Laat voedsel je medicijn zijn';

  @override
  String get quoteSub_cibus_est_medicina =>
      'En je zult geen medicijnen nodig hebben';

  @override
  String get quoteText_obstacles => 'Het obstakel op het pad wordt het pad';

  @override
  String get quoteSub_obstacles => 'De belemmering van actie bevordert actie';

  @override
  String get quoteText_suffer_discipline =>
      'Kies je lijden: discipline of spijt';

  @override
  String get quoteSub_suffer_discipline =>
      'Discipline weegt grammen, spijt weegt tonnen';

  @override
  String get quoteText_socrates_shame => 'Wat een schande om oud te worden';

  @override
  String get quoteSub_socrates_shame =>
      'Zonder te zien wat je lichaam kan worden';

  @override
  String get quoteText_seneca_body => 'Het is niet dat we weinig tijd hebben';

  @override
  String get quoteSub_seneca_body => 'Maar dat we er veel van verspillen';

  @override
  String get quoteText_aristotle_habit => 'Wij zijn wat we herhaaldelijk doen';

  @override
  String get quoteSub_aristotle_habit =>
      'Uitmuntendheid is geen daad, maar een gewoonte';

  @override
  String get quoteText_ali_impossible => 'Onmogelijk is slechts een mening';

  @override
  String get quoteSub_ali_impossible =>
      'Het is een uitdaging die je laat groeien';

  @override
  String get quoteText_schwarzenegger =>
      'De laatste herhaling is waar de groei plaatsvindt';

  @override
  String get quoteSub_schwarzenegger =>
      'De zwaarste herhalingen zijn degene die tellen';

  @override
  String get quoteText_jordan_fail =>
      'Ik heb meer dan 9.000 keer gefaald in mijn carrière';

  @override
  String get quoteSub_jordan_fail => 'Daarom ben ik geslaagd';

  @override
  String get quoteText_nike => 'Je lichaam kan bijna alles';

  @override
  String get quoteSub_nike => 'Het is je geest die je moet overtuigen';

  @override
  String get quoteText_bruce_lee =>
      'Ik vrees niet de man die 10.000 trappen oefende';

  @override
  String get quoteSub_bruce_lee =>
      'Ik vrees de man die één trap 10.000 keer oefende';

  @override
  String get quoteText_gutta_cavat => 'De druppel holt de steen uit';

  @override
  String get quoteSub_gutta_cavat => 'Niet door kracht, maar door volharding';

  @override
  String get quoteText_labor_omnia_vincit => 'Hard werken overwint alles';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Aanhoudende inspanning overwint elk obstakel';

  @override
  String get quoteText_consistency => 'Het maakt niet uit hoe langzaam je gaat';

  @override
  String get quoteSub_consistency => 'Zolang je niet stopt';

  @override
  String get quoteText_mandela => 'Het lijkt altijd onmogelijk';

  @override
  String get quoteSub_mandela => 'Totdat het gedaan is';

  @override
  String get quoteText_churchill =>
      'Succes is niet definitief, falen is niet fataal';

  @override
  String get quoteSub_churchill => 'Het is de moed om door te gaan die telt';

  @override
  String get quoteText_da_vinci => 'Eenvoud is de ultieme verfijning';

  @override
  String get quoteSub_da_vinci => 'Eet eenvoudig, leef goed';

  @override
  String get quoteText_gandhi_health => 'Gezondheid is de echte rijkdom';

  @override
  String get quoteSub_gandhi_health => 'Niet stukken goud en zilver';

  @override
  String get quoteText_water_life =>
      'Water is de drijvende kracht van de hele natuur';

  @override
  String get quoteSub_water_life => 'Elk glas brengt je dichter bij balans';

  @override
  String get quoteText_sleep_power => 'Slaap is het beste medicijn';

  @override
  String get quoteSub_sleep_power =>
      'Een uitgerust lichaam is een sterk lichaam';

  @override
  String get quoteText_beginning => 'Het begin is de helft van alles';

  @override
  String get quoteSub_beginning =>
      'De moeilijkste stap is de eerste — je hebt hem al gezet';

  @override
  String get workoutTitle => 'Train';

  @override
  String get workoutSelectProgram => 'Selecteer programma';

  @override
  String get workoutContinueWhereLeft => 'Ga verder waar je gebleven was';

  @override
  String get workoutExercisesIncluded => 'Inbegrepen oefeningen';

  @override
  String get workoutStartWorkout => 'Start training';

  @override
  String get workoutCustomize => 'Aanpassen';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min geschat';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count oefeningen';
  }

  @override
  String get workoutPause => 'Rust';

  @override
  String get workoutSkipRest => 'Rust overslaan';

  @override
  String get workoutFinishBtn => 'Voltooien';

  @override
  String get workoutCompleteTitle => 'Training voltooid!';

  @override
  String get workoutExercises => 'Oefeningen';

  @override
  String get workoutSets => 'Sets';

  @override
  String get workoutVolume => 'Volume';

  @override
  String get workoutCalories => 'Calorieën';

  @override
  String get workoutSave => 'Training opslaan';

  @override
  String get workoutReview => 'Bekijken';

  @override
  String get workoutAddSet => 'Set toevoegen';

  @override
  String get workoutSetLabel => 'SET';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'HRH';

  @override
  String get workoutDurationLabel => 'DUUR';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Onvoltooide sets';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Je hebt nog $count sets over. Toch afronden?';
  }

  @override
  String get workoutCancel => 'Annuleren';

  @override
  String get workoutDiscardTitle => 'Training verwijderen?';

  @override
  String get workoutDiscardMessage => 'Alle voortgang gaat verloren.';

  @override
  String get workoutContinue => 'Doorgaan';

  @override
  String get workoutDiscard => 'Verwijderen';

  @override
  String get workoutChooseFirst => 'Kies je eerste training';

  @override
  String workoutMinutes(int min) {
    return '$min minuten';
  }

  @override
  String get workoutChest => 'Borst';

  @override
  String get workoutBack => 'Rug';

  @override
  String get workoutLegs => 'Benen';

  @override
  String get workoutShoulders => 'Schouders';

  @override
  String get workoutArms => 'Armen';

  @override
  String get workoutFullBody => 'Volledig lichaam';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Aangepast';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Maak je eigen';

  @override
  String workoutWorkoutName(String name) {
    return '$name-training';
  }

  @override
  String get authErrorInvalidCredentials => 'Incorrect email or password';

  @override
  String get authErrorEmailExists => 'This email is already registered';

  @override
  String get authErrorEmailNotConfirmed => 'Confirm your email to sign in';

  @override
  String get authErrorNetwork => 'Check your internet connection';

  @override
  String get authErrorGeneric => 'An error occurred. Please try again.';

  @override
  String get weightErrorSave => 'Could not save weight. Try again.';

  @override
  String get workoutPickExercises => 'Pick exercises';

  @override
  String get workoutBuildYours => 'Build Yours';

  @override
  String get scanFoodVoiceHint => 'Describe what you ate with your voice';

  @override
  String get mealSuggestionYes => 'Yes, add';

  @override
  String get mealSuggestionNo => 'No, something else';

  @override
  String get barcodeScanlabel => 'Scan the label';

  @override
  String servingsLabel(int count) {
    return '$count servings';
  }

  @override
  String get monthlySnapshotPageTitle => 'Monthly Report';

  @override
  String get authRequiredBody => 'You need to be logged in.';

  @override
  String get notifTestSent => 'Notification sent!';

  @override
  String get commonBack => 'Back';

  @override
  String get monthlySnapshotLoading => 'Generating your report...';

  @override
  String get monthlySnapshotError => 'Could not generate the report.';

  @override
  String get monthlySnapshotNoData =>
      'Not enough data available for the report.';

  @override
  String get convDeleteTitle => 'Delete conversation';

  @override
  String get convDeleteBody =>
      'Are you sure you want to delete this conversation?';

  @override
  String get commonRefresh => 'Refresh';

  @override
  String get commonPasswordShow => 'Show password';

  @override
  String get commonPasswordHide => 'Hide password';

  @override
  String get recipeLike => 'Like recipe';

  @override
  String get recipeBookmark => 'Save recipe';

  @override
  String get convNewMessage => 'New message';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesLoadError => 'Error loading conversations';

  @override
  String get messagesEmpty => 'No conversations yet';

  @override
  String get messagesEmptyHint => 'Send a message to someone to get started';

  @override
  String get commonFindPeople => 'Find people';

  @override
  String get timeNow => 'now';

  @override
  String get commonUser => 'User';

  @override
  String get chatMessageHint => 'Message...';

  @override
  String get onboardingAgeSubtitle => 'Your age affects your daily metabolism.';

  @override
  String get onboardingHeightTitle => 'Your height';

  @override
  String get onboardingHeightSubtitle => 'Calorie needs depend on your height.';

  @override
  String get onboardingWeightTitle => 'Your weight';

  @override
  String get onboardingWeightSubtitle =>
      'We\'ll adjust your plan as you progress.';

  @override
  String get dateToday => 'Today';

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String get notifPermTitle => 'Stay motivated';

  @override
  String get notifPermSubtitle =>
      'Get friendly reminders to hit your daily goal.';

  @override
  String get notifPermActivate => 'Enable notifications';

  @override
  String get notifPermSkip => 'Not now';

  @override
  String get notifPreview1Title => 'Don\'t forget lunch!';

  @override
  String get notifPreview1Body => 'Perfect time to log your meal.';

  @override
  String get notifPreview2Title => 'Your streak matters!';

  @override
  String get notifPreview2Body => '5 days in a row — keep going!';

  @override
  String get notifPreview3Title => 'Had enough water?';

  @override
  String get notifPreview3Body => 'Hydration supports your metabolism.';

  @override
  String get addFoodTitle => 'Add food';

  @override
  String get addFoodSubtitle => 'Choose how to log';

  @override
  String get addFoodScan => 'Scan food';

  @override
  String get addFoodScanSub => 'Automatic AI detection';

  @override
  String get addFoodBarcode => 'Barcode';

  @override
  String get addFoodBarcodeSub => 'Scan product barcode';

  @override
  String get addFoodLabel => 'Nutrition label';

  @override
  String get addFoodLabelSub => 'Photograph the label';

  @override
  String get addFoodManual => 'Add manually';

  @override
  String get addFoodManualSub => 'Enter nutrition values';

  @override
  String get addFoodVoice => 'Voice Logging';

  @override
  String get addFoodVoiceSub => 'Describe your meal with voice';

  @override
  String get addFoodFridge => 'Scan fridge';

  @override
  String get addFoodFridgeSub => 'Discover recipes from ingredients';

  @override
  String get sourcesTitle => 'Wetenschappelijke bronnen';

  @override
  String get sourcesCategoryCalories => 'Calorieën & Metabolisme';

  @override
  String get sourcesCategoryMacros => 'Macronutriënten';

  @override
  String get sourcesCategoryBmi => 'Body Mass Index';

  @override
  String get sourcesCategoryLongevity => 'Levensduur score';

  @override
  String get sourcesCaloriesDesc =>
      'Standaardvergelijking voor de berekening van de Basale Metabole Snelheid (BMR), gebruikt door Calora Ai om de dagelijkse caloriebehoefte te schatten.';

  @override
  String get sourcesMacrosDesc =>
      'AMDR-bereiken vastgesteld door het Institute of Medicine, gebruikt om doelen voor eiwitten, koolhydraten en vetten te berekenen.';

  @override
  String get sourcesBmiDesc =>
      'BMI-classificatie van de WHO voor de categorieën ondergewicht, normaal gewicht, overgewicht en obesitas.';

  @override
  String get sourcesLongevityTitle => 'Disclaimer — Schattingsindicator';

  @override
  String get sourcesLongevityDesc =>
      'De levensduur score in Calora Ai is een schattingsindicator op basis van BMI, lichamelijke activiteit en voedingsdoelen. Dit is geen medische diagnose en vervangt geen consultatie met een arts.';

  @override
  String get planCitationsHeading => 'Wetenschappelijke basis';

  @override
  String get planCitationCalories =>
      '• Calorieën: Mifflin-St Jeor vergelijking (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutriënten: AMDR-bereiken (NIH)';

  @override
  String get planCitationBmi => '• BMI: WHO-classificatie';

  @override
  String get planCitationLongevityDisclaimer =>
      'De levensduur score is een schattingsindicator, geen medische diagnose. Raadpleeg een arts voor persoonlijk advies.';

  @override
  String get planCitationViewAll => 'Alle bronnen bekijken →';

  @override
  String get restorePurchasesTitle => 'Aankopen herstellen';

  @override
  String get restoreSuccess => 'Aankopen succesvol hersteld!';

  @override
  String get restoreNoneFound => 'Geen eerdere aankopen gevonden.';
}
