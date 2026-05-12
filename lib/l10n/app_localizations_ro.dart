// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTagline => 'Mănâncă bine. Trăiești mult.';

  @override
  String get navHome => 'Acasă';

  @override
  String get navRecipes => 'Rețete';

  @override
  String get navWellness => 'Wellness';

  @override
  String get navProfile => 'Profil';

  @override
  String get authTagline => 'Mănâncă bine. Trăiești mult.';

  @override
  String get authEmailHint => 'Introdu adresa de email';

  @override
  String get authEmailInvalid => 'Adresă de email invalidă';

  @override
  String get authPasswordHint => 'Introdu parola';

  @override
  String get authPasswordMinLength =>
      'Parola trebuie să aibă cel puțin 8 caractere';

  @override
  String get authSignIn => 'Intră în cont';

  @override
  String get authSignUp => 'Creează cont';

  @override
  String get authNoAccount => 'Nu ai cont? Creează unul';

  @override
  String get authHasAccount => 'Ai deja cont? Intră';

  @override
  String get onboardingWelcomeTitle => 'Mănâncă bine. Trăiești mult.';

  @override
  String get onboardingStartJourney => 'Începe călătoria';

  @override
  String get onboardingTellUsAboutYou => 'Spune-ne despre tine';

  @override
  String get onboardingPersonalizeDesc =>
      'Avem nevoie de câteva detalii pentru a personaliza planul tău.';

  @override
  String get onboardingFirstName => 'Prenume';

  @override
  String get onboardingFirstNameHint => 'Cum te cheamă?';

  @override
  String get onboardingSex => 'Sex';

  @override
  String get onboardingSexMale => 'Masculin';

  @override
  String get onboardingSexFemale => 'Feminin';

  @override
  String get onboardingAge => 'Vârstă';

  @override
  String get onboardingWeightKg => 'Greutate (kg)';

  @override
  String get onboardingHeightCm => 'Înălțime (cm)';

  @override
  String get onboardingContinue => 'Continuă';

  @override
  String get onboardingGoalTitle => 'Care e obiectivul tău?';

  @override
  String get onboardingActivityTitle => 'Cât de activ ești?';

  @override
  String get onboardingDailyPlan => 'Planul tău zilnic';

  @override
  String get onboardingKcalPerDay => 'kcal / zi';

  @override
  String get onboardingProtein => 'Proteine';

  @override
  String get onboardingCarbs => 'Carbohidrați';

  @override
  String get onboardingFat => 'Grăsimi';

  @override
  String get onboardingLetsStart => 'Hai să începem!';

  @override
  String get goalLoseWeight => 'Slăbesc';

  @override
  String get goalMaintain => 'Mă mențin';

  @override
  String get goalMuscle => 'Masă musculară';

  @override
  String get goalRemodel => 'Remodelare corporală';

  @override
  String get goalLongevity => 'Longevitate';

  @override
  String get goalPerformance => 'Performanță';

  @override
  String get activitySedentary => 'Sedentar';

  @override
  String get activitySedentaryDesc => 'Birou, mașină, canapea. Recunosc.';

  @override
  String get activityLightlyActive => 'Ușor activ';

  @override
  String get activityLightlyActiveDesc =>
      'Plimbări scurte, mișcare ușoară zilnic.';

  @override
  String get activityModeratelyActive => 'Moderat activ';

  @override
  String get activityModeratelyActiveDesc => 'Sport de 3-5 ori pe săptămână.';

  @override
  String get activityVeryActive => 'Foarte activ';

  @override
  String get activityVeryActiveDesc => 'Antrenamente intense aproape zilnic.';

  @override
  String get activityAthlete => 'Atlet';

  @override
  String get activityAthleteDesc => 'Antrenamente de performanță zilnice.';

  @override
  String get greetingMorning => 'Bună dimineața';

  @override
  String get greetingAfternoon => 'Bună ziua';

  @override
  String get greetingEvening => 'Bună seara';

  @override
  String get mealTypeBreakfast => 'Mic dejun';

  @override
  String get mealTypeLunch => 'Prânz';

  @override
  String get mealTypeDinner => 'Cină';

  @override
  String get mealTypeSnack => 'Gustare';

  @override
  String get homeCaloriesConsumed => 'kcal consumate';

  @override
  String homeRemainingCalories(int count) {
    return '$count rămase';
  }

  @override
  String get homeTodaysMeals => 'Mesele de azi';

  @override
  String get homeAdd => 'Adaugă';

  @override
  String get homePhotographFirstMeal => 'Fotografiază prima masă';

  @override
  String get homeScanFood => 'Scanează mâncarea';

  @override
  String get homeDeleteMealTitle => 'Șterge masa?';

  @override
  String get homeDeleteMealConfirm => 'Această acțiune nu poate fi anulată.';

  @override
  String get homeLoadingMealsError => 'Eroare la încărcarea meselor.';

  @override
  String get waterTitle => 'Apă';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target pahare';
  }

  @override
  String get macroProtein => 'Proteine';

  @override
  String get macroCarbs => 'Carbohidrați';

  @override
  String get macroFat => 'Grăsimi';

  @override
  String get cameraAddMeal => 'Adaugă o masă';

  @override
  String get cameraPhotoOrGallery =>
      'Fotografiază sau alege o poză cu mâncarea ta';

  @override
  String get cameraPhotograph => 'Fotografiază';

  @override
  String get cameraOpenCamera => 'Deschide camera';

  @override
  String get cameraChooseGallery => 'Alege din galerie';

  @override
  String get cameraSelectExisting => 'Selectează o poză existentă';

  @override
  String get cameraAnalyzing => 'Calora Ai analizează...';

  @override
  String get cameraIdentifying => 'Identificăm alimentele...';

  @override
  String get cameraCalculating => 'Calculăm nutrienții...';

  @override
  String get cameraAnalysisError => 'Eroare la analiză:';

  @override
  String get analysisKilocalories => 'kilocalorii';

  @override
  String get analysisProtein => 'Proteine';

  @override
  String get analysisCarbs => 'Carbohidrați';

  @override
  String get analysisFat => 'Grăsimi';

  @override
  String get analysisTipTitle => 'Sfat Calora Ai';

  @override
  String get analysisMealType => 'Tipul mesei';

  @override
  String get analysisAddToJournal => 'Adaugă la jurnal';

  @override
  String get analysisMealAdded => 'Masă adăugată cu succes!';

  @override
  String get analysisModify => 'Modifică';

  @override
  String get analysisRetakePhoto => 'Refă poza';

  @override
  String get analysisUserNotAuth => 'Utilizator neautentificat';

  @override
  String get recipesTitle => 'Rețete';

  @override
  String get recipesSearchPlaceholder => 'Caută rețete...';

  @override
  String get recipesCategoryAll => 'Toate';

  @override
  String get recipesCategoryBreakfast => 'Mic dejun';

  @override
  String get recipesCategoryLunch => 'Prânz';

  @override
  String get recipesCategoryDinner => 'Cină';

  @override
  String get recipesCategorySnack => 'Snack';

  @override
  String get recipesCategoryQuick => 'Rapid';

  @override
  String get recipesCategoryVegetarian => 'Vegetarian';

  @override
  String get recipesCategoryFavorite => 'Apreciate';

  @override
  String get recipesNoResults => 'Nicio rețetă găsită';

  @override
  String get recipeNutritionPerServing => 'Nutriție per porție';

  @override
  String get recipeIngredients => 'Ingrediente';

  @override
  String get recipePreparationSteps => 'Pași de preparare';

  @override
  String get recipeServing => 'porție';

  @override
  String get recipeServings => 'porții';

  @override
  String get recipeAddToJournalToday => 'Adaugă la jurnal azi';

  @override
  String get recipeAddedToJournal => 'Adăugat în jurnalul de azi!';

  @override
  String get recipeMustBeAuth => 'Trebuie să fii autentificat';

  @override
  String get recipeAddedFromCollection =>
      'Rețetă adăugată din colecția Calora Ai.';

  @override
  String get addRecipeTitle => 'Adaugă rețetă';

  @override
  String get addRecipeQuote => 'Nu ne-am născut doar pentru noi';

  @override
  String get addRecipeRecipeName => 'Titlu';

  @override
  String get addRecipeRecipeNameHint => 'Numele rețetei';

  @override
  String get addRecipePhoto => 'Poză';

  @override
  String get addRecipeChoosePhoto => 'Alege o poză';

  @override
  String get addRecipeChangePhoto => 'Schimbă poza';

  @override
  String get addRecipeIngredients => 'Ingrediente';

  @override
  String get addRecipeIngredient => 'Ingredient';

  @override
  String get addRecipeQuantity => 'Cantitate';

  @override
  String get addRecipeAddIngredient => 'Adaugă ingredient';

  @override
  String get addRecipeSteps => 'Pași de preparare';

  @override
  String get addRecipeDescribeStep => 'Descrie pasul...';

  @override
  String get addRecipeAddStep => 'Adaugă pas';

  @override
  String get addRecipeNextStep => 'Adaugă pasul următor';

  @override
  String get addRecipePrepTime => 'Timp preparare (min)';

  @override
  String get addRecipeServingsCount => 'Porții';

  @override
  String get addRecipeCaloriesPerServing => 'Calorii per porție';

  @override
  String get addRecipeMacrosPerServing => 'Macronutrienți per porție';

  @override
  String get addRecipeProteinG => 'Proteine (g)';

  @override
  String get addRecipeCarbsG => 'Carbohidrați (g)';

  @override
  String get addRecipeFatG => 'Grăsimi (g)';

  @override
  String get addRecipeCategory => 'Categorie';

  @override
  String get addRecipeSave => 'Salvează rețeta';

  @override
  String get addRecipeSuccess => 'Rețetă adăugată cu succes!';

  @override
  String get addRecipeError => 'Eroare la salvarea rețetei. Încearcă din nou.';

  @override
  String get addRecipeAtLeastOneIngredient => 'Adaugă cel puțin un ingredient.';

  @override
  String get addRecipeAtLeastOneStep => 'Adaugă cel puțin un pas de preparare.';

  @override
  String get addRecipeEnterTitle => 'Introdu un titlu';

  @override
  String get addRecipeRequired => 'Necesar';

  @override
  String get wellnessExercisesForYou => 'Exerciții pentru tine';

  @override
  String get wellnessLongevityTips => 'Sfaturi pentru o viață lungă';

  @override
  String get wellnessLongevityScore => 'Scorul tău de longevitate';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calculat din streak, aderență calorică și exerciții';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count zile consecutive';
  }

  @override
  String get wellnessBodyRemodeling => 'Remodelare corporală';

  @override
  String get wellnessRecommendedExercises => 'Exerciții recomandate';

  @override
  String get wellnessRomeNotBuilt => 'Roma nu a fost construită într-o zi';

  @override
  String get exerciseStretchingName => 'Stretching dimineață';

  @override
  String get exerciseStretchingDesc =>
      '10 minute de stretching pentru flexibilitate și energie.';

  @override
  String get exerciseSquatsName => 'Genuflexiuni';

  @override
  String get exerciseSquatsDesc =>
      '3 seturi × 15 repetări. Baza unui corp puternic.';

  @override
  String get exerciseGluteBridgeName => 'Glute Bridge';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 seturi × 20 repetări. Excelent pentru remodelare.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 secunde. Core puternic = postură elegantă.';

  @override
  String get exercisePostMealWalkName => 'Mers după masă';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minute mers ușor. Reduce glicemia cu 30%.';

  @override
  String get exerciseBreathingName => 'Respirație 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Inspiră 4s, ține 7s, expiră 8s. Reduce stresul.';

  @override
  String get tipHydrationTitle => 'Hidratare matinală';

  @override
  String get tipHydrationDesc =>
      'Un pahar de apă dimineața activează metabolismul.';

  @override
  String get tipHarvardPlateTitle => 'Placa Harvard';

  @override
  String get tipHarvardPlateDesc =>
      '½ legume, ¼ proteine, ¼ cereale integrale.';

  @override
  String get tipPostMealWalkTitle => 'Mers după masă';

  @override
  String get tipPostMealWalkDesc => '15 minute de mers reduc glicemia cu 30%.';

  @override
  String get tipSleepTitle => 'Somn 7-8h';

  @override
  String get tipSleepDesc => 'Somnul de calitate e fundația sănătății.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Pește gras de 2-3 ori pe săptămână.';

  @override
  String get tipStressTitle => 'Stres și cortizol';

  @override
  String get tipStressDesc => 'Meditația reduce cortizolul și inflamația.';

  @override
  String get tipEatRainbowTitle => 'Mănâncă curcubeul';

  @override
  String get tipEatRainbowDesc =>
      'Cu cât mai colorate farfuriile, cu atât mai sănătos.';

  @override
  String get tipMuscleTitle => 'Mușchi = longevitate';

  @override
  String get tipMuscleDesc =>
      'Masa musculară e cel mai bun predictor de longevitate.';

  @override
  String get tipSocialTitle => 'Conexiuni sociale';

  @override
  String get tipSocialDesc =>
      'Relațiile sociale sănătoase cresc speranța de viață.';

  @override
  String get tipHydrationStudy =>
      'Hidratarea adecvată este esențială pentru metabolism, reglarea temperaturii corporale și funcția organelor. Chiar și deshidratarea ușoară poate afecta performanța cognitivă și fizică.';

  @override
  String get tipHarvardPlateStudy =>
      'O dietă bogată în legume (jumătate din farfurie), cereale integrale și proteine slabe reduce riscul de boli cronice cu până la 25% comparativ cu dietele occidentale tipice.';

  @override
  String get tipPostMealWalkStudy =>
      'Doar 2-5 minute de mers ușor după mese reduc semnificativ vârfurile de glucoză din sânge. Efectul este cel mai pronunțat după cină și la persoanele cu rezistență la insulină.';

  @override
  String get tipSleepStudy =>
      'Meta-analiză pe 1,3 milioane de participanți: somnul de 7-8 ore pe noapte este asociat cu cel mai scăzut risc de mortalitate. Atât somnul scurt (<6h) cât și cel lung (>9h) sunt legate de un risc mai mare.';

  @override
  String get tipOmega3Study =>
      'Consumul regulat de acizi grași omega-3 din pește (2-3 porții/săptămână) reduce mortalitatea cardiovasculară cu 8% și evenimentele de boală coronariană cu 15%.';

  @override
  String get tipStressStudy =>
      'Revizuire sistematică care arată că meditația mindfulness reduce semnificativ nivelurile de cortizol, cu efecte comparabile cu unele intervenții farmacologice pentru stres.';

  @override
  String get tipEatRainbowStudy =>
      'Consumul a 5 porții de fructe și legume diverse zilnic a fost asociat cu o mortalitate generală cu 13% mai mică. O varietate mai mare de culori corelează cu un aport mai larg de fitonutrienți.';

  @override
  String get tipMuscleStudy =>
      'Forța de prindere este un predictor mai puternic al mortalității decât tensiunea arterială sistolică. Menținerea masei musculare prin antrenament de rezistență este unul dintre cei mai puternici predictori ai longevității.';

  @override
  String get tipSocialStudy =>
      'Meta-analiză pe 308.849 de participanți: relațiile sociale puternice cresc șansele de supraviețuire cu 50%, comparabil ca magnitudine cu renunțarea la fumat.';

  @override
  String get wellnessTapToReadStudy => 'Apasă pentru a citi studiul';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Studiu de $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Citește studiul complet';

  @override
  String get profileActiveDays => 'Zile active';

  @override
  String get profileMealsLogged => 'Mese loggate';

  @override
  String get profileAverageCalories => 'Media calorii';

  @override
  String get profileAchievements => 'Realizări';

  @override
  String get profileBadgeFirstStep => 'Primul pas';

  @override
  String get profileBadge7Days => '7 zile consecutive';

  @override
  String get profileBadge30Days => '30 de zile';

  @override
  String get profileBadge50Meals => '50 de mese loggate';

  @override
  String get profileBadgeFirstRecipe => 'Prima rețetă';

  @override
  String get profileBadge100Days => '100 de zile';

  @override
  String get profileYourWeight => 'Greutatea ta';

  @override
  String get profileNoRecordYet => 'Nicio înregistrare încă';

  @override
  String get profileAddWeight => 'Adaugă greutate';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Salvează';

  @override
  String get profileWeeklyCalories => 'Caloriile săptămânale';

  @override
  String get profileSettings => 'Setări';

  @override
  String get profileDarkMode => 'Mod întunecat';

  @override
  String get profileDarkModeAutomatic => 'Se schimbă automat cu sistemul';

  @override
  String get profileNotifications => 'Notificări';

  @override
  String get profileUnits => 'Unități';

  @override
  String get profileMetric => 'Metric';

  @override
  String get profileSignOut => 'Deconectare';

  @override
  String get profileLanguage => 'Limbă';

  @override
  String get commonCancel => 'Anulează';

  @override
  String get commonDelete => 'Șterge';

  @override
  String get commonError => 'Eroare';

  @override
  String get commonSave => 'Salvează';

  @override
  String get commonMeal => 'Masă';

  @override
  String get commonExcellentChoice => 'Alegere excelentă!';

  @override
  String get proverbMensSana => 'Minte sănătoasă în corp sănătos';

  @override
  String get proverbNullaDies => 'Nicio zi fără progres';

  @override
  String get proverbGuttaCavat =>
      'Picătura găurește piatra, consecvența bate intensitatea';

  @override
  String get proverbFestinaLente =>
      'Grăbește-te încet, rezultatele vin treptat';

  @override
  String get proverbFaberEst => 'Fiecare e arhitectul propriei sorți';

  @override
  String get proverbPerAspera => 'Prin greutăți spre stele';

  @override
  String get proverbInMedio => 'Virtutea stă în echilibru';

  @override
  String get proverbOmulSfinteste => 'Tu dai valoare obiceiurilor tale';

  @override
  String get proverbGrijaDeAzi => 'Grija de azi scutește de paguba de mâine';

  @override
  String get proverbCineSeScola => 'Cine se scoală de dimineață departe ajunge';

  @override
  String get proverbPicaturaMica => 'Picătura mică găurește piatra cea mare';

  @override
  String get cameraAddFood => 'Adaugă alimente';

  @override
  String get cameraAddFoodDesc => 'Alege cum vrei să adaugi';

  @override
  String get cameraScanFood => 'Scanează mâncarea';

  @override
  String get cameraScanFoodDesc => 'Fotografiază sau alege din galerie';

  @override
  String get cameraScanBarcode => 'Cod de bare';

  @override
  String get cameraScanBarcodeDesc => 'Scanează codul de bare al produsului';

  @override
  String get cameraScanLabel => 'Etichetă nutrițională';

  @override
  String get cameraScanLabelDesc => 'Fotografiază eticheta produsului';

  @override
  String get cameraManualEntry => 'Adaugă manual';

  @override
  String get cameraManualEntryDesc => 'Introdu valorile nutriționale';

  @override
  String get cameraScanFridge => 'Scanează frigiderul';

  @override
  String get cameraScanFridgeDesc => 'Descoperă rețete din ingrediente';

  @override
  String get manualEntryTitle => 'Adaugă manual';

  @override
  String get manualEntryFoodName => 'Ce ai mâncat?';

  @override
  String get manualEntryFoodNameHint => 'ex. Shaorma mare, Salată Caesar';

  @override
  String get manualEntryEstimate => 'Estimează cu AI';

  @override
  String get manualEntryEstimating => 'Estimăm valorile...';

  @override
  String get manualEntryEstimated => 'Valorile au fost estimate de AI';

  @override
  String get manualEntryOrManual => 'sau completează manual';

  @override
  String get manualEntryCalories => 'Calorii (kcal)';

  @override
  String get manualEntryProtein => 'Proteine (g)';

  @override
  String get manualEntryCarbs => 'Carbohidrați (g)';

  @override
  String get manualEntryFat => 'Grăsimi (g)';

  @override
  String get manualEntryQuantity => 'Cantitate';

  @override
  String get manualEntryQuantityHint => 'ex. 200g, 1 bucată';

  @override
  String get manualEntryAdd => 'Adaugă la jurnal';

  @override
  String get manualEntrySuccess => 'Aliment adăugat cu succes!';

  @override
  String get manualEntryRequiredField => 'Câmp obligatoriu';

  @override
  String get manualEntryInvalidNumber => 'Introdu un număr valid';

  @override
  String get manualEntryNegativeError => 'Nu poate fi negativ';

  @override
  String get manualEntryHighCalorieWarning => 'Peste 2000 kcal per masă';

  @override
  String get wellnessScoreStreak => 'Streak';

  @override
  String get wellnessScoreExercises => 'Exerciții';

  @override
  String get wellnessScoreNutrition => 'Nutriție';

  @override
  String get wellnessScoreConsistency => 'Constanță';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points puncte';
  }

  @override
  String get wellnessProfileError => 'Eroare la încărcarea profilului.';

  @override
  String get barcodeTitle => 'Scanează codul de bare';

  @override
  String get barcodePointCamera => 'Îndreaptă camera spre codul de bare';

  @override
  String get barcodeProductNotFound => 'Produs negăsit';

  @override
  String get barcodeProductNotFoundDesc =>
      'Acest produs nu se află în baza de date';

  @override
  String get barcodeTryAgain => 'Încearcă din nou';

  @override
  String get barcodeAddToJournal => 'Adaugă la jurnal';

  @override
  String get barcodeNutritionPer100g => 'Nutriție per 100g';

  @override
  String get barcodeServingSize => 'Porție';

  @override
  String get barcodeNoNutrition => 'Informații nutriționale indisponibile';

  @override
  String get barcodeProductAdded => 'Produs adăugat cu succes!';

  @override
  String get barcodeServings => 'Porții';

  @override
  String get labelScanTitle => 'Scanează eticheta';

  @override
  String get labelScanDesc => 'Fotografiază eticheta nutrițională';

  @override
  String get labelAnalyzing => 'Citim eticheta nutrițională...';

  @override
  String get fridgeScanTitle => 'Scanează frigiderul';

  @override
  String get fridgeScanDesc => 'Fotografiază conținutul frigiderului';

  @override
  String get fridgeAnalyzing => 'Analizăm conținutul frigiderului...';

  @override
  String get fridgeIdentifying => 'Identificăm ingredientele...';

  @override
  String get fridgeFindingRecipes => 'Căutăm rețete potrivite...';

  @override
  String get fridgeIngredientsFound => 'Ingrediente găsite';

  @override
  String get fridgeSuggestedRecipes => 'Rețete sugerate';

  @override
  String get fridgeNoRecipesFound => 'Nicio rețetă potrivită găsită';

  @override
  String get fridgeCookThis => 'Gătește asta';

  @override
  String fridgeServings(int count) {
    return '$count porții';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Alege limba';

  @override
  String get languageSelectionContinue => 'Continuă';

  @override
  String get recipeCatBreakfast => 'Mic dejun';

  @override
  String get recipeCatLunch => 'Prânz';

  @override
  String get recipeCatDinner => 'Cină';

  @override
  String get recipeCatSnack => 'Gustare';

  @override
  String get recipeByAuthor => 'de';

  @override
  String get recipeDetailError => 'Eroare';

  @override
  String get recipeTitle_local_1 => 'Omletă cu Legume';

  @override
  String get recipeCat_local_1 => 'Mic dejun';

  @override
  String get recipeIng_local_1_0 => 'Ouă';

  @override
  String get recipeIngQty_local_1_0 => '3 buc';

  @override
  String get recipeIng_local_1_1 => 'Ardei gras roșu';

  @override
  String get recipeIngQty_local_1_1 => '½ buc';

  @override
  String get recipeIng_local_1_2 => 'Roșii cherry';

  @override
  String get recipeIngQty_local_1_2 => '5 buc';

  @override
  String get recipeIng_local_1_3 => 'Ceapă verde';

  @override
  String get recipeIngQty_local_1_3 => '2 fire';

  @override
  String get recipeIng_local_1_4 => 'Brânză feta';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_1_5 => '1 lingură';

  @override
  String get recipeIng_local_1_6 => 'Sare și piper';

  @override
  String get recipeIngQty_local_1_6 => 'după gust';

  @override
  String get recipeStep_local_1_0 =>
      'Bate ouăle într-un bol cu un praf de sare și piper.';

  @override
  String get recipeStep_local_1_1 =>
      'Taie ardeiul și roșiile cherry în cubulețe mici, ceapa verde felii subțiri.';

  @override
  String get recipeStep_local_1_2 =>
      'Încinge uleiul într-o tigaie antiadezivă la foc mediu.';

  @override
  String get recipeStep_local_1_3 =>
      'Toarnă ouăle bătute și lasă-le să se prindă ușor 1-2 minute.';

  @override
  String get recipeStep_local_1_4 =>
      'Adaugă legumele și brânza feta sfărâmată, pliază omleta și gătește încă 2 minute.';

  @override
  String get recipeTitle_local_2 => 'Piept de Pui la Grătar';

  @override
  String get recipeCat_local_2 => 'Prânz';

  @override
  String get recipeIng_local_2_0 => 'Piept de pui';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_2_1 => '1 lingură';

  @override
  String get recipeIng_local_2_2 => 'Usturoi';

  @override
  String get recipeIngQty_local_2_2 => '2 căței';

  @override
  String get recipeIng_local_2_3 => 'Lămâie';

  @override
  String get recipeIngQty_local_2_3 => '½ buc';

  @override
  String get recipeIng_local_2_4 => 'Oregano uscat';

  @override
  String get recipeIngQty_local_2_4 => '1 linguriță';

  @override
  String get recipeIng_local_2_5 => 'Sare și piper';

  @override
  String get recipeIngQty_local_2_5 => 'după gust';

  @override
  String get recipeIng_local_2_6 => 'Salată verde';

  @override
  String get recipeIngQty_local_2_6 => 'pentru servire';

  @override
  String get recipeStep_local_2_0 =>
      'Marinează pieptul de pui cu ulei, usturoi presat, zeamă de lămâie, oregano, sare și piper timp de 10 minute.';

  @override
  String get recipeStep_local_2_1 =>
      'Preîncălzește grătarul sau tigaia grill la foc mare.';

  @override
  String get recipeStep_local_2_2 =>
      'Gătește puiul 5-6 minute pe fiecare parte până se formează urme de grătar aurii.';

  @override
  String get recipeStep_local_2_3 =>
      'Lasă carnea să se odihnească 3 minute înainte de tăiere.';

  @override
  String get recipeStep_local_2_4 =>
      'Servește feliat pe un pat de salată verde cu o felie de lămâie.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Mic dejun';

  @override
  String get recipeIng_local_3_0 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Lapte de migdale';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Iaurt grecesc';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Semințe de chia';

  @override
  String get recipeIngQty_local_3_3 => '1 lingură';

  @override
  String get recipeIng_local_3_4 => 'Miere';

  @override
  String get recipeIngQty_local_3_4 => '1 linguriță';

  @override
  String get recipeIng_local_3_5 => 'Fructe de pădure';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banană';

  @override
  String get recipeIngQty_local_3_6 => '½ buc';

  @override
  String get recipeStep_local_3_0 =>
      'Amestecă fulgi de ovăz, laptele de migdale, iaurtul și semințele de chia într-un borcan.';

  @override
  String get recipeStep_local_3_1 => 'Adaugă mierea și amestecă bine.';

  @override
  String get recipeStep_local_3_2 =>
      'Acoperă și pune la frigider peste noapte (minim 6 ore).';

  @override
  String get recipeStep_local_3_3 =>
      'Dimineața, adaugă felii de banană și fructe de pădure deasupra.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Mic dejun';

  @override
  String get recipeIng_local_4_0 => 'Banană congelată';

  @override
  String get recipeIngQty_local_4_0 => '1 buc';

  @override
  String get recipeIng_local_4_1 => 'Fructe de pădure congelate';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Lapte de cocos';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Semințe de in';

  @override
  String get recipeIngQty_local_4_4 => '1 linguriță';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ buc';

  @override
  String get recipeStep_local_4_0 =>
      'Blendează banana congelată, fructele de pădure și laptele de cocos până obții o cremă densă.';

  @override
  String get recipeStep_local_4_1 => 'Toarnă crema în bol.';

  @override
  String get recipeStep_local_4_2 =>
      'Decorează cu granola, felii de kiwi și semințe de in.';

  @override
  String get recipeTitle_local_5 => 'Avocado Toast';

  @override
  String get recipeCat_local_5 => 'Mic dejun';

  @override
  String get recipeIng_local_5_0 => 'Pâine integrală';

  @override
  String get recipeIngQty_local_5_0 => '2 felii';

  @override
  String get recipeIng_local_5_1 => 'Avocado copt';

  @override
  String get recipeIngQty_local_5_1 => '1 buc';

  @override
  String get recipeIng_local_5_2 => 'Lămâie';

  @override
  String get recipeIngQty_local_5_2 => 'câteva picături';

  @override
  String get recipeIng_local_5_3 => 'Roșii cherry';

  @override
  String get recipeIngQty_local_5_3 => '4 buc';

  @override
  String get recipeIng_local_5_4 => 'Fulgi de chili';

  @override
  String get recipeIngQty_local_5_4 => 'opțional';

  @override
  String get recipeIng_local_5_5 => 'Sare de mare';

  @override
  String get recipeIngQty_local_5_5 => 'un praf';

  @override
  String get recipeStep_local_5_0 =>
      'Prăjește feliile de pâine integrală până sunt crocante.';

  @override
  String get recipeStep_local_5_1 =>
      'Curăță avocado și zdrobește-l cu o furculiță, adaugă zeamă de lămâie și sare.';

  @override
  String get recipeStep_local_5_2 =>
      'Întinde crema de avocado pe pâinea prăjită.';

  @override
  String get recipeStep_local_5_3 =>
      'Decorează cu roșii cherry tăiate în jumătăți și fulgi de chili.';

  @override
  String get recipeTitle_local_6 => 'Salată Grecească';

  @override
  String get recipeCat_local_6 => 'Prânz';

  @override
  String get recipeIng_local_6_0 => 'Castraveți';

  @override
  String get recipeIngQty_local_6_0 => '1 buc';

  @override
  String get recipeIng_local_6_1 => 'Roșii';

  @override
  String get recipeIngQty_local_6_1 => '2 buc';

  @override
  String get recipeIng_local_6_2 => 'Ardei gras verde';

  @override
  String get recipeIngQty_local_6_2 => '1 buc';

  @override
  String get recipeIng_local_6_3 => 'Ceapă roșie';

  @override
  String get recipeIngQty_local_6_3 => '½ buc';

  @override
  String get recipeIng_local_6_4 => 'Măsline Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Brânză feta';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Ulei de măsline extravirgin';

  @override
  String get recipeIngQty_local_6_6 => '2 linguri';

  @override
  String get recipeIng_local_6_7 => 'Oregano uscat';

  @override
  String get recipeIngQty_local_6_7 => '½ linguriță';

  @override
  String get recipeStep_local_6_0 =>
      'Taie castraveții, roșiile și ardeiul în cuburi mari.';

  @override
  String get recipeStep_local_6_1 =>
      'Feliază ceapa roșie în semicercuri subțiri.';

  @override
  String get recipeStep_local_6_2 =>
      'Combină legumele într-un bol mare, adaugă măslinele.';

  @override
  String get recipeStep_local_6_3 =>
      'Pune brânza feta deasupra (bucată întreagă sau sfărâmată).';

  @override
  String get recipeStep_local_6_4 =>
      'Stropește cu ulei de măsline și presară oregano.';

  @override
  String get recipeTitle_local_7 => 'Paste cu Ton';

  @override
  String get recipeCat_local_7 => 'Cină';

  @override
  String get recipeIng_local_7_0 => 'Penne integrale';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Ton în apă (conservă)';

  @override
  String get recipeIngQty_local_7_1 => '1 cutie';

  @override
  String get recipeIng_local_7_2 => 'Roșii cherry';

  @override
  String get recipeIngQty_local_7_2 => '8 buc';

  @override
  String get recipeIng_local_7_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_7_3 => '2 căței';

  @override
  String get recipeIng_local_7_4 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_7_4 => '1 lingură';

  @override
  String get recipeIng_local_7_5 => 'Busuioc proaspăt';

  @override
  String get recipeIngQty_local_7_5 => 'câteva frunze';

  @override
  String get recipeIng_local_7_6 => 'Parmezan';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Fierbe pastele conform instrucțiunilor de pe pachet. Scurge și păstrează 50 ml din apa de fierbere.';

  @override
  String get recipeStep_local_7_1 =>
      'Într-o tigaie mare, călește usturoiul în ulei de măsline 30 secunde.';

  @override
  String get recipeStep_local_7_2 =>
      'Adaugă roșiile cherry tăiate în jumătăți și gătește 3-4 minute.';

  @override
  String get recipeStep_local_7_3 =>
      'Adaugă tonul scurs și pastele fierte, plus puțin din apa de fierbere.';

  @override
  String get recipeStep_local_7_4 =>
      'Servește cu parmezan ras și busuioc proaspăt deasupra.';

  @override
  String get recipeTitle_local_8 => 'Supă Cremă de Roșii';

  @override
  String get recipeCat_local_8 => 'Prânz';

  @override
  String get recipeIng_local_8_0 => 'Roșii coapte conservă';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Ceapă';

  @override
  String get recipeIngQty_local_8_1 => '1 buc';

  @override
  String get recipeIng_local_8_2 => 'Usturoi';

  @override
  String get recipeIngQty_local_8_2 => '3 căței';

  @override
  String get recipeIng_local_8_3 => 'Bulion de legume';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Smântână de gătit';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_8_5 => '1 lingură';

  @override
  String get recipeIng_local_8_6 => 'Busuioc uscat';

  @override
  String get recipeIngQty_local_8_6 => '1 linguriță';

  @override
  String get recipeIng_local_8_7 => 'Sare și piper';

  @override
  String get recipeIngQty_local_8_7 => 'după gust';

  @override
  String get recipeStep_local_8_0 =>
      'Călește ceapa tăiată mărunt și usturoiul în ulei de măsline 3-4 minute.';

  @override
  String get recipeStep_local_8_1 =>
      'Adaugă roșiile conservă, bulionul și busuiocul. Lasă la fiert 15 minute.';

  @override
  String get recipeStep_local_8_2 =>
      'Blendează totul cu un blender vertical până obții o cremă netedă.';

  @override
  String get recipeStep_local_8_3 =>
      'Adaugă smântâna, amestecă și potrivește de sare și piper.';

  @override
  String get recipeStep_local_8_4 =>
      'Servește fierbinte cu o spirală de smântână și crutoane.';

  @override
  String get recipeTitle_local_9 => 'Somon la Grătar';

  @override
  String get recipeCat_local_9 => 'Cină';

  @override
  String get recipeIng_local_9_0 => 'File de somon';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_9_1 => '1 lingură';

  @override
  String get recipeIng_local_9_2 => 'Lămâie';

  @override
  String get recipeIngQty_local_9_2 => '1 buc';

  @override
  String get recipeIng_local_9_3 => 'Mărar proaspăt';

  @override
  String get recipeIngQty_local_9_3 => '2 linguri';

  @override
  String get recipeIng_local_9_4 => 'Sparanghel';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Sare și piper';

  @override
  String get recipeIngQty_local_9_5 => 'după gust';

  @override
  String get recipeStep_local_9_0 =>
      'Asezonează fileul de somon cu sare, piper și zeamă de lămâie.';

  @override
  String get recipeStep_local_9_1 =>
      'Preîncălzește grătarul la foc mare. Unge somonul cu ulei de măsline.';

  @override
  String get recipeStep_local_9_2 =>
      'Gătește somonul cu pielea în jos 4 minute, apoi întoarce și gătește încă 3 minute.';

  @override
  String get recipeStep_local_9_3 =>
      'În paralel, grătarește sparanghelul uns cu ulei 3-4 minute.';

  @override
  String get recipeStep_local_9_4 =>
      'Servește somonul peste sparanghel cu mărar proaspăt și o felie de lămâie.';

  @override
  String get recipeTitle_local_10 => 'Salată César';

  @override
  String get recipeCat_local_10 => 'Prânz';

  @override
  String get recipeIng_local_10_0 => 'Salată romană';

  @override
  String get recipeIngQty_local_10_0 => '1 buc mare';

  @override
  String get recipeIng_local_10_1 => 'Piept de pui la grătar';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Crutoane';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Sos César';

  @override
  String get recipeIngQty_local_10_4 => '2 linguri';

  @override
  String get recipeIng_local_10_5 => 'Lămâie';

  @override
  String get recipeIngQty_local_10_5 => 'câteva picături';

  @override
  String get recipeStep_local_10_0 =>
      'Spală și rupe frunzele de salată romană în bucăți mari.';

  @override
  String get recipeStep_local_10_1 =>
      'Taie pieptul de pui gătit în fâșii subțiri.';

  @override
  String get recipeStep_local_10_2 =>
      'Combină salata cu sosul César și amestecă ușor.';

  @override
  String get recipeStep_local_10_3 =>
      'Adaugă puiul, crutoanele și parmezanul ras deasupra.';

  @override
  String get recipeStep_local_10_4 =>
      'Stropește cu câteva picături de lămâie și servește imediat.';

  @override
  String get recipeTitle_local_11 => 'Mămăligă cu Brânză';

  @override
  String get recipeCat_local_11 => 'Cină';

  @override
  String get recipeIng_local_11_0 => 'Mălai';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Apă';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Brânză telemea';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Smântână';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Unt';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Sare';

  @override
  String get recipeIngQty_local_11_5 => '½ linguriță';

  @override
  String get recipeStep_local_11_0 => 'Pune apa cu sare la fiert într-o oală.';

  @override
  String get recipeStep_local_11_1 =>
      'Când fierbe, adaugă mălaiul în ploaie, amestecând continuu.';

  @override
  String get recipeStep_local_11_2 =>
      'Gătește la foc mic 20 minute, amestecând din când în când.';

  @override
  String get recipeStep_local_11_3 =>
      'Servește mămăliga fierbinte cu brânză telemea sfărâmată, smântână și un cub de unt deasupra.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Prânz';

  @override
  String get recipeIng_local_12_0 => 'Orez brun';

  @override
  String get recipeIngQty_local_12_0 => '80 g (uscat)';

  @override
  String get recipeIng_local_12_1 => 'Năut conservă';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocado';

  @override
  String get recipeIngQty_local_12_2 => '½ buc';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Morcov';

  @override
  String get recipeIngQty_local_12_4 => '1 buc';

  @override
  String get recipeIng_local_12_5 => 'Varză roșie';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Sos tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 linguri';

  @override
  String get recipeIng_local_12_7 => 'Semințe de susan';

  @override
  String get recipeIngQty_local_12_7 => '1 linguriță';

  @override
  String get recipeStep_local_12_0 =>
      'Fierbe orezul brun conform instrucțiunilor de pe pachet.';

  @override
  String get recipeStep_local_12_1 =>
      'Rade morcovul și taie varza roșie julienne. Feliază avocado.';

  @override
  String get recipeStep_local_12_2 =>
      'Încălzește năutul cu un praf de boia și sare la tigaie 3 minute.';

  @override
  String get recipeStep_local_12_3 =>
      'Aranjează totul în bol: orez, năut, avocado, edamame, morcov, varză.';

  @override
  String get recipeStep_local_12_4 =>
      'Toarnă sosul tahini deasupra și presară semințe de susan.';

  @override
  String get recipeTitle_local_13 => 'Pancakes Proteice';

  @override
  String get recipeCat_local_13 => 'Mic dejun';

  @override
  String get recipeIng_local_13_0 => 'Banană coaptă';

  @override
  String get recipeIngQty_local_13_0 => '1 buc';

  @override
  String get recipeIng_local_13_1 => 'Ouă';

  @override
  String get recipeIngQty_local_13_1 => '2 buc';

  @override
  String get recipeIng_local_13_2 => 'Proteină whey vanilie';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bicarbonat de sodiu';

  @override
  String get recipeIngQty_local_13_4 => 'un vârf';

  @override
  String get recipeIng_local_13_5 => 'Fructe de pădure';

  @override
  String get recipeIngQty_local_13_5 => 'pentru topping';

  @override
  String get recipeIng_local_13_6 => 'Sirop de arțar';

  @override
  String get recipeIngQty_local_13_6 => '1 linguriță';

  @override
  String get recipeStep_local_13_0 =>
      'Blendează banana, ouăle, proteina, ovăzul și bicarbonatul până obții un aluat omogen.';

  @override
  String get recipeStep_local_13_1 =>
      'Încinge o tigaie antiadezivă la foc mediu-mic.';

  @override
  String get recipeStep_local_13_2 =>
      'Toarnă câte 2 linguri de aluat pentru fiecare pancake.';

  @override
  String get recipeStep_local_13_3 =>
      'Gătește 2 minute pe o parte (până apar bule), apoi întoarce 1 minut.';

  @override
  String get recipeStep_local_13_4 =>
      'Servește stivuiți cu fructe de pădure și un fir de sirop de arțar.';

  @override
  String get recipeTitle_local_14 => 'Wrap cu Pui';

  @override
  String get recipeCat_local_14 => 'Prânz';

  @override
  String get recipeIng_local_14_0 => 'Tortilla integrală';

  @override
  String get recipeIngQty_local_14_0 => '1 buc mare';

  @override
  String get recipeIng_local_14_1 => 'Piept de pui gătit';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Salată iceberg';

  @override
  String get recipeIngQty_local_14_2 => '2 frunze';

  @override
  String get recipeIng_local_14_3 => 'Roșii';

  @override
  String get recipeIngQty_local_14_3 => '½ buc';

  @override
  String get recipeIng_local_14_4 => 'Iaurt grecesc';

  @override
  String get recipeIngQty_local_14_4 => '2 linguri';

  @override
  String get recipeIng_local_14_5 => 'Muștar Dijon';

  @override
  String get recipeIngQty_local_14_5 => '1 linguriță';

  @override
  String get recipeIng_local_14_6 => 'Porumb boabe';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Amestecă iaurtul cu muștarul pentru dressing.';

  @override
  String get recipeStep_local_14_1 => 'Întinde dressingul pe tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Adaugă salata ruptă, puiul tăiat fâșii, roșiile feliate și porumbul.';

  @override
  String get recipeStep_local_14_3 =>
      'Rulează strâns tortilla, pliind mai întâi capetele.';

  @override
  String get recipeStep_local_14_4 => 'Taie diagonal în jumătate și servește.';

  @override
  String get recipeTitle_local_15 => 'Bol cu Quinoa';

  @override
  String get recipeCat_local_15 => 'Cină';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (uscată)';

  @override
  String get recipeIng_local_15_1 => 'Cartof dulce';

  @override
  String get recipeIngQty_local_15_1 => '1 buc mediu';

  @override
  String get recipeIng_local_15_2 => 'Spanac proaspăt';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Năut conservă';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Roșii uscate';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_15_5 => '1 lingură';

  @override
  String get recipeIng_local_15_6 => 'Lămâie';

  @override
  String get recipeIngQty_local_15_6 => '½ buc';

  @override
  String get recipeIng_local_15_7 => 'Semințe de dovleac';

  @override
  String get recipeIngQty_local_15_7 => '1 lingură';

  @override
  String get recipeStep_local_15_0 =>
      'Fierbe quinoa conform instrucțiunilor (de obicei 15 minute în apă dublu).';

  @override
  String get recipeStep_local_15_1 =>
      'Taie cartoful dulce cuburi și coace-l la 200°C timp de 15 minute cu puțin ulei.';

  @override
  String get recipeStep_local_15_2 =>
      'Încălzește năutul la tigaie cu un praf de boia.';

  @override
  String get recipeStep_local_15_3 =>
      'Aranjează în bol: quinoa, cartof dulce, spanac, năut, roșii uscate.';

  @override
  String get recipeStep_local_15_4 =>
      'Stropește cu ulei de măsline și zeamă de lămâie, presară semințe de dovleac.';

  @override
  String get profileBmi => 'IMC';

  @override
  String get profileBmiSubtitle => 'Indicele de Masă Corporală';

  @override
  String get profileBmiUnderweight => 'Subponderal';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Supraponderal';

  @override
  String get profileBmiObese => 'Obez';

  @override
  String get homeLongevityScore => 'Scorul de Longevitate';

  @override
  String homeBiologicalAge(int age) {
    return 'Corpul tău are $age ani';
  }

  @override
  String get homeLongevityMotivationHigh => 'Excelent! Continuă așa!';

  @override
  String get homeLongevityMotivationMedium => 'Progres bun, continuă!';

  @override
  String get homeLongevityMotivationLow => 'Fiecare pas contează!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Îți adaugi $years ani la viață';
  }

  @override
  String homeStreakDays(int count) {
    return '$count zile';
  }

  @override
  String get profileBadge200Meals => '200 de mese';

  @override
  String get profileBadge365Days => '365 de zile';

  @override
  String get profileBadgeHealthyBmi => 'IMC sănătos';

  @override
  String get wellnessAiGuidance => 'Ghid personalizat';

  @override
  String get aiGuidanceLowCalories =>
      'Nu ai mâncat suficient azi. Nu uita să-ți alimentezi corpul!';

  @override
  String get aiGuidanceHighCalories =>
      'Ai depășit puțin targetul. Mâine e o zi nouă!';

  @override
  String get aiGuidanceGoodCalories =>
      'Excelent! Ești pe drumul cel bun cu caloriile azi.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count zile consecutive! Obiceiurile tale construiesc longevitate.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Toate exercițiile completate! Scorul tău de longevitate crește.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Mai ai exerciții de făcut azi. Fiecare mișcare contează!';

  @override
  String get aiGuidanceHydration =>
      'Nu uita de apă! Hidratarea este cheia energiei.';

  @override
  String get aiGuidanceWalk =>
      'O plimbare de 15 min după masă reduce glicemia cu 30%.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Parolă';

  @override
  String get languageSelectionSubtitle => 'Poți schimba mai târziu din setări';

  @override
  String get offlineBanner => 'Fără conexiune la internet';

  @override
  String get onboardingDietaryTitle => 'Preferințe alimentare?';

  @override
  String get onboardingDietarySubtitle =>
      'Vom personaliza rețetele și sfaturile pentru tine';

  @override
  String get onboardingDietaryNone => 'Fără restricții';

  @override
  String get onboardingDietaryVegetarian => 'Vegetarian';

  @override
  String get onboardingDietaryVegan => 'Vegan';

  @override
  String get onboardingDietaryPescatarian => 'Pescatarian';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Obiectiv zilnic de apă';

  @override
  String get onboardingWaterSubtitle => 'Câte pahare de apă pe zi?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count pahare';
  }

  @override
  String get onboardingMealsTitle => 'Mese pe zi';

  @override
  String get onboardingMealsSubtitle => 'Câte mese mănânci de obicei?';

  @override
  String onboardingMealsCount(int count) {
    return '$count mese';
  }

  @override
  String get onboardingNotifTitle => 'Rămâi pe drumul cel bun';

  @override
  String get onboardingNotifSubtitle =>
      'Primește remindere blânde pentru mese, apă și exerciții';

  @override
  String get onboardingNotifEnable => 'Activează notificările';

  @override
  String get onboardingNotifSkip => 'Poate mai târziu';

  @override
  String get recipeTitle_local_16 => 'Sarmale';

  @override
  String get recipeCat_local_16 => 'Cină';

  @override
  String get recipeIng_local_16_0 => 'Varză murată';

  @override
  String get recipeIngQty_local_16_0 => '1 buc';

  @override
  String get recipeIng_local_16_1 => 'Carne tocată amestec';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Orez';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Ceapă';

  @override
  String get recipeIngQty_local_16_3 => '1 buc';

  @override
  String get recipeIng_local_16_4 => 'Bulion de roșii';

  @override
  String get recipeIngQty_local_16_4 => '2 linguri';

  @override
  String get recipeIng_local_16_5 => 'Cimbru uscat';

  @override
  String get recipeIngQty_local_16_5 => '1 linguriță';

  @override
  String get recipeIng_local_16_6 => 'Smântână';

  @override
  String get recipeIngQty_local_16_6 => '200 g';

  @override
  String get recipeStep_local_16_0 =>
      'Amestecă carnea tocată cu orezul fiert parțial, ceapa tocată, cimbru, sare și piper.';

  @override
  String get recipeStep_local_16_1 =>
      'Desparte frunzele de varză murată și pune câte o lingură de compoziție în fiecare.';

  @override
  String get recipeStep_local_16_2 =>
      'Rulează fiecare frunză și aranjează sarmalele în straturi într-o oală, adăugând bulion amestecat cu apă.';

  @override
  String get recipeStep_local_16_3 =>
      'Acoperă și gătește la foc mic 2 ore, verificând nivelul lichidului periodic.';

  @override
  String get recipeStep_local_16_4 =>
      'Servește fierbinți cu smântână deasupra.';

  @override
  String get recipeTitle_local_17 => 'Ciorbă de Burtă';

  @override
  String get recipeCat_local_17 => 'Prânz';

  @override
  String get recipeIng_local_17_0 => 'Burtă de vită';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Ceapă';

  @override
  String get recipeIngQty_local_17_1 => '1 buc';

  @override
  String get recipeIng_local_17_2 => 'Morcov';

  @override
  String get recipeIngQty_local_17_2 => '1 buc';

  @override
  String get recipeIng_local_17_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_17_3 => '4 căței';

  @override
  String get recipeIng_local_17_4 => 'Smântână';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Gălbenușuri de ou';

  @override
  String get recipeIngQty_local_17_5 => '2 buc';

  @override
  String get recipeIng_local_17_6 => 'Oțet';

  @override
  String get recipeIngQty_local_17_6 => '2 linguri';

  @override
  String get recipeIng_local_17_7 => 'Ardei iute';

  @override
  String get recipeIngQty_local_17_7 => 'după gust';

  @override
  String get recipeStep_local_17_0 =>
      'Fierbe burta curățată în apă cu sare 2-3 ore până se înmoaie.';

  @override
  String get recipeStep_local_17_1 => 'Taie burta fiartă în fâșii subțiri.';

  @override
  String get recipeStep_local_17_2 =>
      'Călește ceapa tăiată și morcovul ras, adaugă-le în zeama de burtă.';

  @override
  String get recipeStep_local_17_3 =>
      'Fierbe 15 minute, apoi adaugă fâșiile de burtă.';

  @override
  String get recipeStep_local_17_4 =>
      'Amestecă gălbenușurile cu smântâna și oțetul, temperează cu zeamă fierbinte, apoi toarnă în ciorbă.';

  @override
  String get recipeStep_local_17_5 =>
      'Servește fierbinte cu ardei iute și oțet suplimentar.';

  @override
  String get recipeTitle_local_18 => 'Ardei Umpluți';

  @override
  String get recipeCat_local_18 => 'Cină';

  @override
  String get recipeIng_local_18_0 => 'Ardei grași';

  @override
  String get recipeIngQty_local_18_0 => '4 buc';

  @override
  String get recipeIng_local_18_1 => 'Carne tocată porc și vită';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Orez';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Ceapă';

  @override
  String get recipeIngQty_local_18_3 => '1 buc';

  @override
  String get recipeIng_local_18_4 => 'Roșii conservă';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Smântână';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Pătrunjel proaspăt';

  @override
  String get recipeIngQty_local_18_6 => 'un mănunchi';

  @override
  String get recipeStep_local_18_0 => 'Golește ardeii de semințe și membrane.';

  @override
  String get recipeStep_local_18_1 =>
      'Amestecă carnea tocată cu orezul fiert, ceapa tăiată, pătrunjelul tocat, sare și piper.';

  @override
  String get recipeStep_local_18_2 =>
      'Umple fiecare ardei cu compoziția și aranjează-i în picioare într-o oală.';

  @override
  String get recipeStep_local_18_3 =>
      'Toarnă roșiile conservă peste ardei, adaugă apă la jumătate și fierbe la foc mic 45 minute.';

  @override
  String get recipeStep_local_18_4 => 'Servește cu smântână deasupra.';

  @override
  String get recipeTitle_local_19 => 'Energy Balls';

  @override
  String get recipeCat_local_19 => 'Gustare';

  @override
  String get recipeIng_local_19_0 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Unt de arahide';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Miere';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Ciocolată neagră chipsuri';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Semințe de chia';

  @override
  String get recipeIngQty_local_19_4 => '1 lingură';

  @override
  String get recipeIng_local_19_5 => 'Fulgi de cocos';

  @override
  String get recipeIngQty_local_19_5 => 'pentru tăvălit';

  @override
  String get recipeStep_local_19_0 =>
      'Amestecă ovăzul, untul de arahide, mierea, ciocolata și semințele de chia într-un bol.';

  @override
  String get recipeStep_local_19_1 =>
      'Pune amestecul la frigider 15 minute până se întărește.';

  @override
  String get recipeStep_local_19_2 => 'Formează biluțe cu mâinile umede.';

  @override
  String get recipeStep_local_19_3 =>
      'Tăvălește fiecare bilă în fulgi de cocos și pune la frigider minim 30 minute.';

  @override
  String get recipeTitle_local_20 => 'Bol Somon Teriyaki';

  @override
  String get recipeCat_local_20 => 'Cină';

  @override
  String get recipeIng_local_20_0 => 'File de somon';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Sos de soia';

  @override
  String get recipeIngQty_local_20_1 => '2 linguri';

  @override
  String get recipeIng_local_20_2 => 'Miere';

  @override
  String get recipeIngQty_local_20_2 => '1 lingură';

  @override
  String get recipeIng_local_20_3 => 'Ulei de susan';

  @override
  String get recipeIngQty_local_20_3 => '1 linguriță';

  @override
  String get recipeIng_local_20_4 => 'Broccoli la abur';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Orez jasmine';

  @override
  String get recipeIngQty_local_20_5 => '100 g uscat';

  @override
  String get recipeIng_local_20_6 => 'Semințe de susan';

  @override
  String get recipeIngQty_local_20_6 => '1 linguriță';

  @override
  String get recipeStep_local_20_0 =>
      'Amestecă sosul de soia, mierea și uleiul de susan pentru glazura teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Marinează somonul în jumătate din glazură 10 minute.';

  @override
  String get recipeStep_local_20_2 =>
      'Gătește orezul conform instrucțiunilor, aburește broccoli.';

  @override
  String get recipeStep_local_20_3 =>
      'Prăjește somonul la tigaie 3-4 minute pe fiecare parte, ungând cu restul glazurii.';

  @override
  String get recipeStep_local_20_4 =>
      'Servește în bol cu orez și broccoli, presărat cu semințe de susan.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Prânz';

  @override
  String get recipeIng_local_21_0 => 'Roșii coapte';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Castravete';

  @override
  String get recipeIngQty_local_21_1 => '1 buc';

  @override
  String get recipeIng_local_21_2 => 'Ardei gras roșu';

  @override
  String get recipeIngQty_local_21_2 => '1 buc';

  @override
  String get recipeIng_local_21_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_21_3 => '1 cățel';

  @override
  String get recipeIng_local_21_4 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_21_4 => '2 linguri';

  @override
  String get recipeIng_local_21_5 => 'Oțet de sherry';

  @override
  String get recipeIngQty_local_21_5 => '1 lingură';

  @override
  String get recipeStep_local_21_0 =>
      'Taie grosier roșiile, castravetele și ardeiul.';

  @override
  String get recipeStep_local_21_1 =>
      'Blendează toate legumele cu usturoiul, uleiul de măsline și oțetul până obții o cremă fină.';

  @override
  String get recipeStep_local_21_2 =>
      'Asezonează cu sare și piper, pune la frigider minim 1 oră.';

  @override
  String get recipeStep_local_21_3 =>
      'Servește rece cu un fir de ulei de măsline și cubulețe de castravete deasupra.';

  @override
  String get recipeTitle_local_22 => 'Stir-Fry cu Curcan';

  @override
  String get recipeCat_local_22 => 'Cină';

  @override
  String get recipeIng_local_22_0 => 'Piept de curcan';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Ardei grași amestecați';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Broccoli';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Sos de soia';

  @override
  String get recipeIngQty_local_22_3 => '2 linguri';

  @override
  String get recipeIng_local_22_4 => 'Ghimbir';

  @override
  String get recipeIngQty_local_22_4 => '1 linguriță ras';

  @override
  String get recipeIng_local_22_5 => 'Usturoi';

  @override
  String get recipeIngQty_local_22_5 => '2 căței';

  @override
  String get recipeIng_local_22_6 => 'Orez brun';

  @override
  String get recipeIngQty_local_22_6 => '100 g uscat';

  @override
  String get recipeStep_local_22_0 =>
      'Gătește orezul brun conform instrucțiunilor.';

  @override
  String get recipeStep_local_22_1 =>
      'Taie curcanul în fâșii, prăjește într-un wok fierbinte 3-4 minute.';

  @override
  String get recipeStep_local_22_2 =>
      'Adaugă ardeii feliați, broccoli, usturoiul tocat și ghimbirul ras, gătește 4 minute.';

  @override
  String get recipeStep_local_22_3 => 'Toarnă sosul de soia și amestecă bine.';

  @override
  String get recipeStep_local_22_4 => 'Servește stir-fry-ul peste orezul brun.';

  @override
  String get recipeTitle_local_23 => 'Omletă din Albușuri';

  @override
  String get recipeCat_local_23 => 'Mic dejun';

  @override
  String get recipeIng_local_23_0 => 'Albușuri de ou';

  @override
  String get recipeIngQty_local_23_0 => '5 buc';

  @override
  String get recipeIng_local_23_1 => 'Spanac proaspăt';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Ciuperci';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Brânză light';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Roșii cherry';

  @override
  String get recipeIngQty_local_23_4 => '4 buc';

  @override
  String get recipeIng_local_23_5 => 'Sare și piper';

  @override
  String get recipeIngQty_local_23_5 => 'după gust';

  @override
  String get recipeStep_local_23_0 =>
      'Bate albușurile cu sare și piper până sunt ușor spumoase.';

  @override
  String get recipeStep_local_23_1 =>
      'Călește ciupercile feliate și spanacul într-o tigaie antiadezivă 2 minute.';

  @override
  String get recipeStep_local_23_2 =>
      'Toarnă albușurile și gătește la foc mic până se prind aproape complet.';

  @override
  String get recipeStep_local_23_3 =>
      'Adaugă roșiile tăiate și brânza, pliază și servește imediat.';

  @override
  String get recipeTitle_local_24 => 'Cotlete de Miel cu Ierburi';

  @override
  String get recipeCat_local_24 => 'Cină';

  @override
  String get recipeIng_local_24_0 => 'Cotlete de miel';

  @override
  String get recipeIngQty_local_24_0 => '4 buc';

  @override
  String get recipeIng_local_24_1 => 'Rozmarin proaspăt';

  @override
  String get recipeIngQty_local_24_1 => '2 crenguțe';

  @override
  String get recipeIng_local_24_2 => 'Cimbru proaspăt';

  @override
  String get recipeIngQty_local_24_2 => '2 crenguțe';

  @override
  String get recipeIng_local_24_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_24_3 => '3 căței';

  @override
  String get recipeIng_local_24_4 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_24_4 => '2 linguri';

  @override
  String get recipeIng_local_24_5 => 'Lămâie';

  @override
  String get recipeIngQty_local_24_5 => '1 buc';

  @override
  String get recipeIng_local_24_6 => 'Cartof dulce';

  @override
  String get recipeIngQty_local_24_6 => '1 buc mediu';

  @override
  String get recipeIng_local_24_7 => 'Sare și piper';

  @override
  String get recipeIngQty_local_24_7 => 'după gust';

  @override
  String get recipeStep_local_24_0 =>
      'Freacă cotletele cu ulei de măsline, usturoi tocat, rozmarin și cimbru tocate, sare și piper.';

  @override
  String get recipeStep_local_24_1 =>
      'Lasă la marinat la temperatura camerei 20 minute.';

  @override
  String get recipeStep_local_24_2 =>
      'Între timp, taie cartoful dulce cuburi și coace la 200°C 20 minute.';

  @override
  String get recipeStep_local_24_3 =>
      'Încinge o tigaie din fontă la foc mare. Prăjește cotletele 3 minute pe parte pentru medium-rare.';

  @override
  String get recipeStep_local_24_4 =>
      'Lasă carnea să se odihnească 5 minute înainte de servire.';

  @override
  String get recipeStep_local_24_5 =>
      'Servește cu cartoful dulce copt și o stoarcere de lămâie.';

  @override
  String get recipeTitle_local_25 => 'Smoothie Banane cu Ovăz';

  @override
  String get recipeCat_local_25 => 'Mic dejun';

  @override
  String get recipeIng_local_25_0 => 'Banană coaptă';

  @override
  String get recipeIngQty_local_25_0 => '1 buc';

  @override
  String get recipeIng_local_25_1 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Lapte';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Scorțișoară';

  @override
  String get recipeIngQty_local_25_3 => '½ linguriță';

  @override
  String get recipeIng_local_25_4 => 'Miere';

  @override
  String get recipeIngQty_local_25_4 => '1 linguriță';

  @override
  String get recipeIng_local_25_5 => 'Cuburi de gheață';

  @override
  String get recipeIngQty_local_25_5 => '4 buc';

  @override
  String get recipeStep_local_25_0 =>
      'Pune banana, ovăzul, laptele, scorțișoara și mierea în blender.';

  @override
  String get recipeStep_local_25_1 =>
      'Adaugă cuburile de gheață și blendează la viteză mare 45 secunde până e cremos.';

  @override
  String get recipeStep_local_25_2 => 'Toarnă într-un pahar înalt.';

  @override
  String get recipeStep_local_25_3 =>
      'Presară un praf de scorțișoară deasupra și servește imediat.';

  @override
  String get recipeTitle_local_26 => 'Musaca';

  @override
  String get recipeCat_local_26 => 'Cină';

  @override
  String get recipeIng_local_26_0 => 'Cartofi';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Carne tocată de vită';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Ceapă';

  @override
  String get recipeIngQty_local_26_2 => '1 buc';

  @override
  String get recipeIng_local_26_3 => 'Ouă';

  @override
  String get recipeIngQty_local_26_3 => '3 buc';

  @override
  String get recipeIng_local_26_4 => 'Smântână';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Roșii conservă';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Unt';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Mărar proaspăt';

  @override
  String get recipeIngQty_local_26_7 => 'un mănunchi';

  @override
  String get recipeStep_local_26_0 =>
      'Curăță și taie cartofii felii subțiri, fierbe-i parțial 5 minute.';

  @override
  String get recipeStep_local_26_1 =>
      'Rumenește carnea tocată cu ceapa tăiată, adaugă roșiile conservă, asezonează și fierbe 10 minute.';

  @override
  String get recipeStep_local_26_2 =>
      'Unge o tavă cu unt, aranjează alternativ straturi de cartofi și sos de carne.';

  @override
  String get recipeStep_local_26_3 =>
      'Bate ouăle cu smântâna și toarnă peste ultimul strat.';

  @override
  String get recipeStep_local_26_4 =>
      'Coace la 180°C 35-40 minute până se rumenește deasupra.';

  @override
  String get recipeStep_local_26_5 =>
      'Lasă să se răcească 5 minute, ornează cu mărar proaspăt și servește.';

  @override
  String get recipeTitle_local_27 => 'Bol de Iaurt Grecesc';

  @override
  String get recipeCat_local_27 => 'Mic dejun';

  @override
  String get recipeIng_local_27_0 => 'Iaurt grecesc';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Miere';

  @override
  String get recipeIngQty_local_27_1 => '1 lingură';

  @override
  String get recipeIng_local_27_2 => 'Nuci';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Fructe de pădure proaspete';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Pune iaurtul într-un bol.';

  @override
  String get recipeStep_local_27_1 =>
      'Adaugă granola, nucile și fructele proaspete deasupra.';

  @override
  String get recipeStep_local_27_2 =>
      'Toarnă un fir de miere și servește imediat.';

  @override
  String get recipeTitle_local_28 => 'Bol Chicken Tikka';

  @override
  String get recipeCat_local_28 => 'Prânz';

  @override
  String get recipeIng_local_28_0 => 'Pulpă de pui';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Iaurt grecesc pentru marinadă';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Condimente tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 lingură';

  @override
  String get recipeIng_local_28_3 => 'Orez basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g uscat';

  @override
  String get recipeIng_local_28_4 => 'Castravete';

  @override
  String get recipeIngQty_local_28_4 => '½ buc';

  @override
  String get recipeIng_local_28_5 => 'Ceapă roșie';

  @override
  String get recipeIngQty_local_28_5 => '¼ buc';

  @override
  String get recipeIng_local_28_6 => 'Coriandru proaspăt';

  @override
  String get recipeIngQty_local_28_6 => 'un mănunchi';

  @override
  String get recipeStep_local_28_0 =>
      'Marinează puiul tăiat cuburi în iaurt și condimente tikka minim 30 minute.';

  @override
  String get recipeStep_local_28_1 =>
      'Gătește orezul basmati conform instrucțiunilor.';

  @override
  String get recipeStep_local_28_2 =>
      'Grătarește sau prăjește puiul marinat 6-8 minute până se rumenește.';

  @override
  String get recipeStep_local_28_3 =>
      'Taie castravetele și ceapa roșie cubulețe pentru o salată rapidă.';

  @override
  String get recipeStep_local_28_4 =>
      'Aranjează în bol orezul, puiul, salata și coriandru proaspăt.';

  @override
  String get recipeTitle_local_29 => 'Toast Caprese';

  @override
  String get recipeCat_local_29 => 'Mic dejun';

  @override
  String get recipeIng_local_29_0 => 'Pâine cu maia';

  @override
  String get recipeIngQty_local_29_0 => '2 felii';

  @override
  String get recipeIng_local_29_1 => 'Mozzarella proaspătă';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Roșii coapte';

  @override
  String get recipeIngQty_local_29_2 => '1 buc mare';

  @override
  String get recipeIng_local_29_3 => 'Busuioc proaspăt';

  @override
  String get recipeIngQty_local_29_3 => '4 frunze';

  @override
  String get recipeIng_local_29_4 => 'Glazură balsamică';

  @override
  String get recipeIngQty_local_29_4 => '1 lingură';

  @override
  String get recipeIng_local_29_5 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_29_5 => '1 linguriță';

  @override
  String get recipeStep_local_29_0 =>
      'Prăjește pâinea cu maia până e aurie și crocantă.';

  @override
  String get recipeStep_local_29_1 =>
      'Taie mozzarella și roșiile în felii uniforme.';

  @override
  String get recipeStep_local_29_2 =>
      'Aranjează pe toast roșia și mozzarella, adaugă frunze de busuioc.';

  @override
  String get recipeStep_local_29_3 =>
      'Stropește cu glazură balsamică și ulei de măsline, asezonează cu sare.';

  @override
  String get recipeTitle_local_30 => 'Tocitură';

  @override
  String get recipeCat_local_30 => 'Cină';

  @override
  String get recipeIng_local_30_0 => 'Spată de porc';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Cârnați afumați';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Sos de roșii';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Ardei gras roșu';

  @override
  String get recipeIngQty_local_30_3 => '1 buc';

  @override
  String get recipeIng_local_30_4 => 'Usturoi';

  @override
  String get recipeIngQty_local_30_4 => '4 căței';

  @override
  String get recipeIng_local_30_5 => 'Boia de ardei';

  @override
  String get recipeIngQty_local_30_5 => '1 lingură';

  @override
  String get recipeIng_local_30_6 => 'Ouă';

  @override
  String get recipeIngQty_local_30_6 => '2 buc';

  @override
  String get recipeIng_local_30_7 => 'Mămăligă';

  @override
  String get recipeIngQty_local_30_7 => 'pentru servire';

  @override
  String get recipeStep_local_30_0 =>
      'Taie porcul cuburi și rumenește-l într-o oală la foc mare.';

  @override
  String get recipeStep_local_30_1 =>
      'Adaugă cârnații feliați, ardeiul tăiat cuburi și usturoiul tocat, gătește 5 minute.';

  @override
  String get recipeStep_local_30_2 =>
      'Adaugă sosul de roșii și boia, completează cu apă și fierbe la foc mic 30 minute.';

  @override
  String get recipeStep_local_30_3 =>
      'În ultimele 5 minute, prăjește ouăle ochi într-o tigaie separată.';

  @override
  String get recipeStep_local_30_4 =>
      'Servește tocătura peste mămăligă, cu ouăle ochi deasupra.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl cu Fructe de Pădure';

  @override
  String get recipeCat_local_31 => 'Mic dejun';

  @override
  String get recipeIng_local_31_0 => 'Fructe de pădure congelate';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Banană congelată';

  @override
  String get recipeIngQty_local_31_1 => '1 buc';

  @override
  String get recipeIng_local_31_2 => 'Lapte de migdale';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Semințe de chia';

  @override
  String get recipeIngQty_local_31_4 => '1 linguriță';

  @override
  String get recipeIng_local_31_5 => 'Miere de albine';

  @override
  String get recipeIngQty_local_31_5 => '1 linguriță';

  @override
  String get recipeStep_local_31_0 =>
      'Blendează fructele de pădure congelate, banana și laptele de migdale până obții o cremă densă.';

  @override
  String get recipeStep_local_31_1 => 'Toarnă compoziția într-un bol larg.';

  @override
  String get recipeStep_local_31_2 =>
      'Decorează cu granola, semințe de chia și un fir de miere.';

  @override
  String get recipeStep_local_31_3 =>
      'Servește imediat pentru a păstra textura cremoasă.';

  @override
  String get recipeTitle_local_32 => 'Supă Cremă de Dovleac';

  @override
  String get recipeCat_local_32 => 'Prânz';

  @override
  String get recipeIng_local_32_0 => 'Dovleac plăcintar';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Ceapă';

  @override
  String get recipeIngQty_local_32_1 => '1 buc';

  @override
  String get recipeIng_local_32_2 => 'Usturoi';

  @override
  String get recipeIngQty_local_32_2 => '2 căței';

  @override
  String get recipeIng_local_32_3 => 'Bulion de legume';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Smântână de gătit';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_32_5 => '1 lingură';

  @override
  String get recipeIng_local_32_6 => 'Sare și piper';

  @override
  String get recipeIngQty_local_32_6 => 'după gust';

  @override
  String get recipeStep_local_32_0 =>
      'Curăță dovleacul și taie-l în cuburi. Taie ceapa și usturoiul mărunt.';

  @override
  String get recipeStep_local_32_1 =>
      'Călește ceapa și usturoiul în ulei de măsline 3 minute.';

  @override
  String get recipeStep_local_32_2 =>
      'Adaugă dovleacul și bulionul, lasă să fiarbă 20 minute până se înmoaie.';

  @override
  String get recipeStep_local_32_3 =>
      'Blendează totul cu un blender vertical, adaugă smântâna și condimentele.';

  @override
  String get recipeStep_local_32_4 =>
      'Servește fierbinte cu semințe de dovleac prăjite deasupra.';

  @override
  String get recipeTitle_local_33 => 'Bowl cu Quinoa și Avocado';

  @override
  String get recipeCat_local_33 => 'Prânz';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (uscată)';

  @override
  String get recipeIng_local_33_1 => 'Avocado';

  @override
  String get recipeIngQty_local_33_1 => '1 buc';

  @override
  String get recipeIng_local_33_2 => 'Roșii cherry';

  @override
  String get recipeIngQty_local_33_2 => '8 buc';

  @override
  String get recipeIng_local_33_3 => 'Porumb conservă';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Fasole neagră conservă';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Lime';

  @override
  String get recipeIngQty_local_33_5 => '½ buc';

  @override
  String get recipeIng_local_33_6 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_33_6 => '1 lingură';

  @override
  String get recipeStep_local_33_0 =>
      'Fierbe quinoa conform instrucțiunilor de pe pachet și las-o să se răcească.';

  @override
  String get recipeStep_local_33_1 =>
      'Taie avocado felii și roșiile cherry în jumătăți.';

  @override
  String get recipeStep_local_33_2 =>
      'Aranjează în bol: quinoa, avocado, roșii, porumb și fasole neagră.';

  @override
  String get recipeStep_local_33_3 =>
      'Stropește cu zeamă de lime și ulei de măsline, condimentează după gust.';

  @override
  String get recipeTitle_local_34 => 'Clătite Proteice cu Banană';

  @override
  String get recipeCat_local_34 => 'Mic dejun';

  @override
  String get recipeIng_local_34_0 => 'Banană coaptă';

  @override
  String get recipeIngQty_local_34_0 => '1 buc mare';

  @override
  String get recipeIng_local_34_1 => 'Ouă';

  @override
  String get recipeIngQty_local_34_1 => '2 buc';

  @override
  String get recipeIng_local_34_2 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Proteină whey';

  @override
  String get recipeIngQty_local_34_3 => '1 măsură (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Scorțișoară';

  @override
  String get recipeIngQty_local_34_4 => '½ linguriță';

  @override
  String get recipeIng_local_34_5 => 'Ulei de cocos';

  @override
  String get recipeIngQty_local_34_5 => 'pentru tigaie';

  @override
  String get recipeStep_local_34_0 =>
      'Zdrobește banana și amestecă-o cu ouăle, fulgii de ovăz, proteina și scorțișoara.';

  @override
  String get recipeStep_local_34_1 =>
      'Încinge o tigaie antiadezivă cu puțin ulei de cocos la foc mediu.';

  @override
  String get recipeStep_local_34_2 =>
      'Toarnă câte 2-3 linguri de aluat și gătește 2 minute pe fiecare parte.';

  @override
  String get recipeStep_local_34_3 =>
      'Servește cu fructe proaspete și un fir de miere sau sirop de arțar.';

  @override
  String get recipeTitle_local_35 => 'Wrap cu Hummus și Legume';

  @override
  String get recipeCat_local_35 => 'Prânz';

  @override
  String get recipeIng_local_35_0 => 'Tortilla integrală';

  @override
  String get recipeIngQty_local_35_0 => '1 buc mare';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 linguri';

  @override
  String get recipeIng_local_35_2 => 'Castravete';

  @override
  String get recipeIngQty_local_35_2 => '½ buc';

  @override
  String get recipeIng_local_35_3 => 'Morcov';

  @override
  String get recipeIngQty_local_35_3 => '1 buc';

  @override
  String get recipeIng_local_35_4 => 'Salată verde';

  @override
  String get recipeIngQty_local_35_4 => 'câteva frunze';

  @override
  String get recipeIng_local_35_5 => 'Roșii uscate';

  @override
  String get recipeIngQty_local_35_5 => '3 buc';

  @override
  String get recipeStep_local_35_0 => 'Întinde hummusul uniform pe tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Rade morcovul și taie castravetele julienne, toacă roșiile uscate.';

  @override
  String get recipeStep_local_35_2 =>
      'Aranjează legumele și frunzele de salată pe tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Rulează strâns, taie în jumătate pe diagonală și servește.';

  @override
  String get recipeTitle_local_36 => 'Salată Caesar cu Pui';

  @override
  String get recipeCat_local_36 => 'Prânz';

  @override
  String get recipeIng_local_36_0 => 'Piept de pui';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Salată romană';

  @override
  String get recipeIngQty_local_36_1 => '1 buc';

  @override
  String get recipeIng_local_36_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Crutoane integrale';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Iaurt grecesc';

  @override
  String get recipeIngQty_local_36_4 => '2 linguri';

  @override
  String get recipeIng_local_36_5 => 'Lămâie';

  @override
  String get recipeIngQty_local_36_5 => '½ buc';

  @override
  String get recipeIng_local_36_6 => 'Usturoi';

  @override
  String get recipeIngQty_local_36_6 => '1 cățel';

  @override
  String get recipeStep_local_36_0 =>
      'Grătarește pieptul de pui condimentat cu sare și piper, 5 minute pe fiecare parte.';

  @override
  String get recipeStep_local_36_1 =>
      'Prepară dressingul: amestecă iaurtul grecesc cu zeamă de lămâie, usturoi presat și parmezan ras.';

  @override
  String get recipeStep_local_36_2 =>
      'Rupe salata romană în bucăți și pune-o într-un bol mare.';

  @override
  String get recipeStep_local_36_3 =>
      'Taie puiul în fâșii, adaugă-l peste salată cu crutoanele.';

  @override
  String get recipeStep_local_36_4 =>
      'Toarnă dressingul, amestecă ușor și servește imediat.';

  @override
  String get recipeTitle_local_37 => 'Tartine cu Avocado și Ou';

  @override
  String get recipeCat_local_37 => 'Mic dejun';

  @override
  String get recipeIng_local_37_0 => 'Pâine cu semințe';

  @override
  String get recipeIngQty_local_37_0 => '2 felii';

  @override
  String get recipeIng_local_37_1 => 'Avocado copt';

  @override
  String get recipeIngQty_local_37_1 => '1 buc';

  @override
  String get recipeIng_local_37_2 => 'Ouă';

  @override
  String get recipeIngQty_local_37_2 => '2 buc';

  @override
  String get recipeIng_local_37_3 => 'Fulgi de chili';

  @override
  String get recipeIngQty_local_37_3 => 'un praf';

  @override
  String get recipeIng_local_37_4 => 'Sare și piper';

  @override
  String get recipeIngQty_local_37_4 => 'după gust';

  @override
  String get recipeStep_local_37_0 =>
      'Prăjește pâinea și pregătește ouăle poșate sau ochiuri.';

  @override
  String get recipeStep_local_37_1 =>
      'Zdrobește avocado pe pâinea prăjită, condimentează cu sare și piper.';

  @override
  String get recipeStep_local_37_2 =>
      'Pune ouăle deasupra, presară fulgi de chili și servește.';

  @override
  String get recipeTitle_local_38 => 'Curry de Linte Roșie';

  @override
  String get recipeCat_local_38 => 'Cină';

  @override
  String get recipeIng_local_38_0 => 'Linte roșie';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Lapte de cocos';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Ceapă';

  @override
  String get recipeIngQty_local_38_2 => '1 buc';

  @override
  String get recipeIng_local_38_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_38_3 => '3 căței';

  @override
  String get recipeIng_local_38_4 => 'Pastă de curry';

  @override
  String get recipeIngQty_local_38_4 => '2 linguri';

  @override
  String get recipeIng_local_38_5 => 'Spanac proaspăt';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Orez basmati';

  @override
  String get recipeIngQty_local_38_6 => 'pentru servire';

  @override
  String get recipeStep_local_38_0 =>
      'Călește ceapa și usturoiul tăiate mărunt în puțin ulei 3 minute.';

  @override
  String get recipeStep_local_38_1 =>
      'Adaugă pasta de curry și amestecă 1 minut.';

  @override
  String get recipeStep_local_38_2 =>
      'Adaugă lintea spălată, laptele de cocos și 200 ml apă. Fierbe 20 minute.';

  @override
  String get recipeStep_local_38_3 =>
      'Adaugă spanacul proaspăt, amestecă până se ofilește, potrivește de sare.';

  @override
  String get recipeStep_local_38_4 =>
      'Servește peste orez basmati fiert cu o felie de lime.';

  @override
  String get recipeTitle_local_39 => 'Bowl Poke cu Somon';

  @override
  String get recipeCat_local_39 => 'Cină';

  @override
  String get recipeIng_local_39_0 => 'Somon proaspăt (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Orez pentru sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (uscat)';

  @override
  String get recipeIng_local_39_2 => 'Avocado';

  @override
  String get recipeIngQty_local_39_2 => '½ buc';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Castravete';

  @override
  String get recipeIngQty_local_39_4 => '½ buc';

  @override
  String get recipeIng_local_39_5 => 'Sos de soia';

  @override
  String get recipeIngQty_local_39_5 => '2 linguri';

  @override
  String get recipeIng_local_39_6 => 'Semințe de susan';

  @override
  String get recipeIngQty_local_39_6 => '1 linguriță';

  @override
  String get recipeStep_local_39_0 =>
      'Fierbe orezul pentru sushi și lasă-l să se răcească. Condimentează cu puțin oțet de orez.';

  @override
  String get recipeStep_local_39_1 =>
      'Taie somonul proaspăt în cuburi de 2 cm și marinează-l 5 minute în sos de soia.';

  @override
  String get recipeStep_local_39_2 =>
      'Feliază avocado și castravetele subțire.';

  @override
  String get recipeStep_local_39_3 =>
      'Aranjează în bol: orez, somon marinat, avocado, castravete și edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Presară semințe de susan și stropește cu restul de sos de soia.';

  @override
  String get recipeTitle_local_40 => 'Budincă de Chia cu Mango';

  @override
  String get recipeCat_local_40 => 'Gustare';

  @override
  String get recipeIng_local_40_0 => 'Semințe de chia';

  @override
  String get recipeIngQty_local_40_0 => '3 linguri';

  @override
  String get recipeIng_local_40_1 => 'Lapte de cocos';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Mango copt';

  @override
  String get recipeIngQty_local_40_2 => '½ buc';

  @override
  String get recipeIng_local_40_3 => 'Miere de albine';

  @override
  String get recipeIngQty_local_40_3 => '1 linguriță';

  @override
  String get recipeIng_local_40_4 => 'Vanilie';

  @override
  String get recipeIngQty_local_40_4 => '½ linguriță extract';

  @override
  String get recipeStep_local_40_0 =>
      'Amestecă semințele de chia cu laptele de cocos, mierea și vanilia.';

  @override
  String get recipeStep_local_40_1 =>
      'Acoperă și pune la frigider minimum 4 ore sau peste noapte.';

  @override
  String get recipeStep_local_40_2 =>
      'Taie mango cubulețe și decorează budinca înainte de servire.';

  @override
  String get recipeTitle_local_41 => 'Paste Integrale cu Pesto de Busuioc';

  @override
  String get recipeCat_local_41 => 'Cină';

  @override
  String get recipeIng_local_41_0 => 'Paste integrale';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Busuioc proaspăt';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Nuci pin';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Ulei de măsline extravirgin';

  @override
  String get recipeIngQty_local_41_4 => '3 linguri';

  @override
  String get recipeIng_local_41_5 => 'Usturoi';

  @override
  String get recipeIngQty_local_41_5 => '1 cățel';

  @override
  String get recipeStep_local_41_0 =>
      'Fierbe pastele al dente conform instrucțiunilor de pe pachet.';

  @override
  String get recipeStep_local_41_1 =>
      'Prepară pesto: blendează busuiocul, nucile pin, parmezanul, usturoiul și uleiul.';

  @override
  String get recipeStep_local_41_2 =>
      'Scurge pastele, păstrând 2-3 linguri din apa de fierbere.';

  @override
  String get recipeStep_local_41_3 =>
      'Amestecă pastele cu pesto și apa de fierbere pentru o consistență cremoasă.';

  @override
  String get recipeTitle_local_42 => 'Bruschetă cu Roșii și Busuioc';

  @override
  String get recipeCat_local_42 => 'Gustare';

  @override
  String get recipeIng_local_42_0 => 'Baghetă rustică';

  @override
  String get recipeIngQty_local_42_0 => '½ buc';

  @override
  String get recipeIng_local_42_1 => 'Roșii coapte';

  @override
  String get recipeIngQty_local_42_1 => '3 buc mari';

  @override
  String get recipeIng_local_42_2 => 'Busuioc proaspăt';

  @override
  String get recipeIngQty_local_42_2 => 'câteva frunze';

  @override
  String get recipeIng_local_42_3 => 'Usturoi';

  @override
  String get recipeIngQty_local_42_3 => '1 cățel';

  @override
  String get recipeIng_local_42_4 => 'Ulei de măsline extravirgin';

  @override
  String get recipeIngQty_local_42_4 => '2 linguri';

  @override
  String get recipeIng_local_42_5 => 'Sare de mare';

  @override
  String get recipeIngQty_local_42_5 => 'un praf';

  @override
  String get recipeStep_local_42_0 =>
      'Taie bagheta în felii de 2 cm și prăjește-le la cuptor sau pe grătar.';

  @override
  String get recipeStep_local_42_1 =>
      'Taie roșiile cubulețe mici, amestecă cu busuioc tocat, ulei și sare.';

  @override
  String get recipeStep_local_42_2 =>
      'Freacă usturoiul pe fiecare felie de pâine prăjită.';

  @override
  String get recipeStep_local_42_3 =>
      'Pune amestecul de roșii deasupra și servește imediat.';

  @override
  String get recipeTitle_local_43 => 'Chili con Carne Sănătos';

  @override
  String get recipeCat_local_43 => 'Cină';

  @override
  String get recipeIng_local_43_0 => 'Carne tocată de vită (slabă)';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Fasole roșie conservă';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Roșii pasate';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Ceapă';

  @override
  String get recipeIngQty_local_43_3 => '1 buc';

  @override
  String get recipeIng_local_43_4 => 'Ardei gras roșu';

  @override
  String get recipeIngQty_local_43_4 => '1 buc';

  @override
  String get recipeIng_local_43_5 => 'Usturoi';

  @override
  String get recipeIngQty_local_43_5 => '3 căței';

  @override
  String get recipeIng_local_43_6 => 'Chimion';

  @override
  String get recipeIngQty_local_43_6 => '1 linguriță';

  @override
  String get recipeIng_local_43_7 => 'Boia afumată';

  @override
  String get recipeIngQty_local_43_7 => '1 linguriță';

  @override
  String get recipeStep_local_43_0 =>
      'Rumenește carnea tocată într-o oală mare la foc mare, apoi scoate excesul de grăsime.';

  @override
  String get recipeStep_local_43_1 =>
      'Călește ceapa, ardeiul și usturoiul 3-4 minute în aceeași oală.';

  @override
  String get recipeStep_local_43_2 =>
      'Adaugă carnea înapoi, roșiile pasate, chimionul și boia. Amestecă bine.';

  @override
  String get recipeStep_local_43_3 =>
      'Adaugă fasolea, completează cu 100 ml apă și lasă la fiert lent 25 minute.';

  @override
  String get recipeStep_local_43_4 =>
      'Potrivește de sare și servește cu iaurt grecesc sau avocado feliat.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats cu Mere și Scorțișoară';

  @override
  String get recipeCat_local_44 => 'Mic dejun';

  @override
  String get recipeIng_local_44_0 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Lapte de migdale';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Măr';

  @override
  String get recipeIngQty_local_44_2 => '1 buc';

  @override
  String get recipeIng_local_44_3 => 'Iaurt grecesc';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Scorțișoară';

  @override
  String get recipeIngQty_local_44_4 => '½ linguriță';

  @override
  String get recipeIng_local_44_5 => 'Miere';

  @override
  String get recipeIngQty_local_44_5 => '1 linguriță';

  @override
  String get recipeStep_local_44_0 =>
      'Amestecă fulgii de ovăz, laptele de migdale, iaurtul, scorțișoara și mierea într-un borcan.';

  @override
  String get recipeStep_local_44_1 =>
      'Acoperă și pune la frigider peste noapte (minim 6 ore).';

  @override
  String get recipeStep_local_44_2 =>
      'Dimineața, rade mărul deasupra sau taie-l cubulețe și presară scorțișoară extra.';

  @override
  String get recipeTitle_local_45 => 'Piept de Pui la Grătar cu Legume';

  @override
  String get recipeCat_local_45 => 'Cină';

  @override
  String get recipeIng_local_45_0 => 'Piept de pui';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Dovlecel';

  @override
  String get recipeIngQty_local_45_1 => '1 buc';

  @override
  String get recipeIng_local_45_2 => 'Ardei gras';

  @override
  String get recipeIngQty_local_45_2 => '1 buc';

  @override
  String get recipeIng_local_45_3 => 'Ciuperci champignon';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Ulei de măsline';

  @override
  String get recipeIngQty_local_45_4 => '2 linguri';

  @override
  String get recipeIng_local_45_5 => 'Rozmarin proaspăt';

  @override
  String get recipeIngQty_local_45_5 => '1 crenguță';

  @override
  String get recipeIng_local_45_6 => 'Sare și piper';

  @override
  String get recipeIngQty_local_45_6 => 'după gust';

  @override
  String get recipeStep_local_45_0 =>
      'Marinează pieptul de pui cu ulei, rozmarin, sare și piper 10 minute.';

  @override
  String get recipeStep_local_45_1 =>
      'Taie legumele în bucăți potrivite pentru grătar.';

  @override
  String get recipeStep_local_45_2 =>
      'Grătarește puiul 6 minute pe fiecare parte la foc mediu-mare.';

  @override
  String get recipeStep_local_45_3 =>
      'Grătarește legumele unse cu ulei 4-5 minute, întorcând ocazional.';

  @override
  String get recipeStep_local_45_4 =>
      'Servește puiul feliat alături de legumele la grătar.';

  @override
  String get recipeTitle_local_46 => 'Huevos Rancheros Sănătoși';

  @override
  String get recipeCat_local_46 => 'Mic dejun';

  @override
  String get recipeIng_local_46_0 => 'Ouă';

  @override
  String get recipeIngQty_local_46_0 => '3 buc';

  @override
  String get recipeIng_local_46_1 => 'Tortilla de porumb';

  @override
  String get recipeIngQty_local_46_1 => '2 buc';

  @override
  String get recipeIng_local_46_2 => 'Roșii pasate';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Fasole neagră conservă';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocado';

  @override
  String get recipeIngQty_local_46_4 => '½ buc';

  @override
  String get recipeIng_local_46_5 => 'Coriandru proaspăt';

  @override
  String get recipeIngQty_local_46_5 => 'câteva frunze';

  @override
  String get recipeIng_local_46_6 => 'Chimion';

  @override
  String get recipeIngQty_local_46_6 => '½ linguriță';

  @override
  String get recipeStep_local_46_0 =>
      'Încălzește roșiile pasate cu chimionul și fasolea într-o tigaie la foc mediu.';

  @override
  String get recipeStep_local_46_1 =>
      'Fă 3 adâncituri în sos și sparge câte un ou în fiecare.';

  @override
  String get recipeStep_local_46_2 =>
      'Acoperă și gătește 5-7 minute până se coagulează ouăle.';

  @override
  String get recipeStep_local_46_3 =>
      'Încălzește tortillele de porumb pe grătar sau în tigaie uscată.';

  @override
  String get recipeStep_local_46_4 =>
      'Servește ouăle cu sos peste tortille, cu avocado feliat și coriandru.';

  @override
  String get recipeTitle_local_47 => 'Salată de Ton cu Fasole';

  @override
  String get recipeCat_local_47 => 'Prânz';

  @override
  String get recipeIng_local_47_0 => 'Ton în apă (conservă)';

  @override
  String get recipeIngQty_local_47_0 => '1 cutie (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Fasole albă conservă';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Ceapă roșie';

  @override
  String get recipeIngQty_local_47_2 => '½ buc';

  @override
  String get recipeIng_local_47_3 => 'Roșii';

  @override
  String get recipeIngQty_local_47_3 => '2 buc';

  @override
  String get recipeIng_local_47_4 => 'Pătrunjel proaspăt';

  @override
  String get recipeIngQty_local_47_4 => '2 linguri tocat';

  @override
  String get recipeIng_local_47_5 => 'Ulei de măsline și lămâie';

  @override
  String get recipeIngQty_local_47_5 => 'câte 1 lingură';

  @override
  String get recipeStep_local_47_0 =>
      'Scurge tonul și fasolea, pune-le într-un bol mare.';

  @override
  String get recipeStep_local_47_1 =>
      'Taie ceapa roșie felii subțiri și roșiile cubulețe.';

  @override
  String get recipeStep_local_47_2 =>
      'Combină totul, adaugă pătrunjelul, uleiul și zeama de lămâie.';

  @override
  String get recipeStep_local_47_3 =>
      'Amestecă ușor, condimentează cu sare și piper și servește.';

  @override
  String get recipeTitle_local_48 => 'Falafel la Cuptor cu Sos Tahini';

  @override
  String get recipeCat_local_48 => 'Cină';

  @override
  String get recipeIng_local_48_0 => 'Năut conservă';

  @override
  String get recipeIngQty_local_48_0 => '400 g (scurs)';

  @override
  String get recipeIng_local_48_1 => 'Ceapă';

  @override
  String get recipeIngQty_local_48_1 => '½ buc';

  @override
  String get recipeIng_local_48_2 => 'Usturoi';

  @override
  String get recipeIngQty_local_48_2 => '2 căței';

  @override
  String get recipeIng_local_48_3 => 'Pătrunjel proaspăt';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Chimion';

  @override
  String get recipeIngQty_local_48_4 => '1 linguriță';

  @override
  String get recipeIng_local_48_5 => 'Făină de năut';

  @override
  String get recipeIngQty_local_48_5 => '2 linguri';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 linguri';

  @override
  String get recipeStep_local_48_0 =>
      'Preîncălzește cuptorul la 200°C. Pune năutul, ceapa, usturoiul, pătrunjelul și chimionul în blender.';

  @override
  String get recipeStep_local_48_1 =>
      'Blendează până obții o pastă grunjoasă, adaugă făina de năut și amestecă.';

  @override
  String get recipeStep_local_48_2 =>
      'Formează bile de mărimea unei nuci și așază-le pe tavă cu hârtie de copt.';

  @override
  String get recipeStep_local_48_3 =>
      'Coace 25 minute, întorcând la jumătate, până sunt aurii.';

  @override
  String get recipeStep_local_48_4 =>
      'Prepară sosul tahini cu apă și lămâie, servește alături de falafel.';

  @override
  String get recipeTitle_local_49 => 'Granola Făcută în Casă';

  @override
  String get recipeCat_local_49 => 'Gustare';

  @override
  String get recipeIng_local_49_0 => 'Fulgi de ovăz';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Miere de albine';

  @override
  String get recipeIngQty_local_49_1 => '3 linguri';

  @override
  String get recipeIng_local_49_2 => 'Ulei de cocos';

  @override
  String get recipeIngQty_local_49_2 => '2 linguri';

  @override
  String get recipeIng_local_49_3 => 'Migdale';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Semințe de floarea soarelui';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Stafide';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Preîncălzește cuptorul la 160°C. Amestecă fulgii de ovăz cu migdalele tocate și semințele.';

  @override
  String get recipeStep_local_49_1 =>
      'Încălzește mierea cu uleiul de cocos și toarnă peste amestecul uscat.';

  @override
  String get recipeStep_local_49_2 =>
      'Întinde uniform pe o tavă de copt și coace 20 minute, amestecând la jumătate.';

  @override
  String get recipeStep_local_49_3 =>
      'Lasă să se răcească complet, adaugă stafidele și depozitează în borcan ermetic.';

  @override
  String get recipeTitle_local_50 => 'Risotto cu Ciuperci';

  @override
  String get recipeCat_local_50 => 'Cină';

  @override
  String get recipeIng_local_50_0 => 'Orez arborio';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Ciuperci champignon';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Ceapă';

  @override
  String get recipeIngQty_local_50_2 => '1 buc';

  @override
  String get recipeIng_local_50_3 => 'Vin alb sec';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Bulion de legume';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (cald)';

  @override
  String get recipeIng_local_50_5 => 'Parmezan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Unt';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Călește ceapa tăiată mărunt în unt 3 minute. Adaugă ciupercile feliate și gătește 5 minute.';

  @override
  String get recipeStep_local_50_1 =>
      'Adaugă orezul arborio și prăjește 2 minute amestecând continuu.';

  @override
  String get recipeStep_local_50_2 =>
      'Toarnă vinul alb și amestecă până se absoarbe complet.';

  @override
  String get recipeStep_local_50_3 =>
      'Adaugă bulionul cald câte un polonic, amestecând des, timp de 18-20 minute.';

  @override
  String get recipeStep_local_50_4 =>
      'Ia oala de pe foc, adaugă parmezanul ras, amestecă și servește imediat.';

  @override
  String get socialFollowers => 'Urmăritori';

  @override
  String get socialFollowing => 'Urmărești';

  @override
  String get socialStreak => 'Serie';

  @override
  String get socialFollow => 'Urmărește';

  @override
  String get socialUnfollow => 'Nu mai urmări';

  @override
  String get socialUserRecipes => 'Rețetele utilizatorului';

  @override
  String get socialCommunity => 'Comunitate';

  @override
  String get socialMyRecipes => 'Rețetele mele';

  @override
  String get socialSearchUsers => 'Caută utilizatori';

  @override
  String get socialSearchHint => 'Caută după nume...';

  @override
  String get socialNoUsers => 'Niciun utilizator găsit';

  @override
  String get socialFollowersList => 'Urmăritori';

  @override
  String get socialFollowingList => 'Urmărești';

  @override
  String get socialNoFollowers => 'Niciun urmăritor încă';

  @override
  String get socialNoFollowing => 'Nu urmărești pe nimeni';

  @override
  String get socialPublicRecipe => 'Rețetă publică';

  @override
  String get socialPublicRecipeDesc => 'Vizibilă pentru comunitate';

  @override
  String get socialCommunityRecipes => 'Rețete din comunitate';

  @override
  String get socialNoCommunityRecipes => 'Nicio rețetă din comunitate încă';

  @override
  String get socialComingSoon => 'Rețete din comunitate - în curând';

  @override
  String get socialComingSoonDesc =>
      'Împărtășește și descoperă rețete de la comunitatea Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count urmăritori';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count urmăriți';
  }

  @override
  String get notifSettingsTitle => 'Setări notificări';

  @override
  String get notifMealReminders => 'Remindere mese';

  @override
  String get notifMealRemindersDesc =>
      'Primește notificări la orele meselor tale';

  @override
  String get notifWaterReminders => 'Remindere apă';

  @override
  String get notifWaterRemindersDesc =>
      'Un reminder la fiecare 2 ore să bei apă';

  @override
  String get notifDailySummary => 'Sumar zilnic';

  @override
  String get notifDailySummaryDesc => 'Primește un sumar la ora 20:00';

  @override
  String get notifBreakfastTime => 'Ora mic dejun';

  @override
  String get notifLunchTime => 'Ora prânz';

  @override
  String get notifDinnerTime => 'Ora cină';

  @override
  String get notifSnackTime => 'Ora gustare';

  @override
  String get notifMealReminderTitle => 'E timpul pentru masă!';

  @override
  String get notifMealReminderBody => 'Nu uita să îți loghezi masa.';

  @override
  String get notifWaterReminderTitle => 'Bea apă!';

  @override
  String get notifWaterReminderBody => 'Un pahar de apă te ține în formă.';

  @override
  String get notifDailySummaryTitle => 'Sumarul tău de azi';

  @override
  String get notifDailySummaryBody => 'Verifică progresul de azi în Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Realizare deblocată!';

  @override
  String get achievementFirstMeal => 'Prima masă loggată';

  @override
  String get achievementStreak7 => '7 zile consecutive';

  @override
  String get achievementStreak30 => '30 zile consecutive';

  @override
  String get achievementMeals100 => '100 de mese loggate';

  @override
  String get achievementFirstRecipe => 'Prima rețetă creată';

  @override
  String get achievementFirstFollow => 'Primul prieten urmărit';

  @override
  String get achievementWellnessComplete => 'Wellness complet';

  @override
  String get achievementWeightGoal => 'Obiectiv de greutate atins';

  @override
  String get reportsTitle => 'Rapoarte';

  @override
  String get reportsWeekly => 'Săptămânal';

  @override
  String get reportsMonthly => 'Lunar';

  @override
  String get reportsAverageCalories => 'Media caloriilor';

  @override
  String get reportsTotalMeals => 'Mese loggate';

  @override
  String get reportsDaysLogged => 'Zile loggate';

  @override
  String get reportsBestDay => 'Cea mai bună zi';

  @override
  String get reportsCaloriesPerDay => 'Calorii / zi';

  @override
  String get reportsMacroBreakdown => 'Macro-nutrienți';

  @override
  String get reportsVsPreviousWeek => 'vs. săptămâna trecută';

  @override
  String get reportsVsPreviousMonth => 'vs. luna trecută';

  @override
  String get reportsNoData => 'Nu sunt date suficiente';

  @override
  String get reportsViewReports => 'Vezi rapoarte';

  @override
  String get reportsInsights => 'Observații';

  @override
  String get insightWeekendMore => 'Mănânci mai mult în weekend';

  @override
  String get insightProteinLow => 'Aportul de proteine este sub țintă';

  @override
  String get insightGreatConsistency => 'Consistență excelentă!';

  @override
  String get insightCaloriesOnTarget => 'Calorii pe țintă -- continuă tot așa!';

  @override
  String get insightCaloriesOver => 'Depășești ușor ținta de calorii zilnice';

  @override
  String get insightFatHigh => 'Consumul de grăsimi este peste țintă';

  @override
  String get insightImprovingTrend =>
      'Tendință în ameliorare față de perioada anterioară';

  @override
  String get insightLowLogging => 'Încearcă să loghezi mesele mai constant';

  @override
  String get wellnessStreakExplanation =>
      'Zile consecutive în care ai logat mese';

  @override
  String get wellnessStreakTip =>
      'Loghează mese zilnic pentru a construi seria';

  @override
  String get wellnessExerciseExplanation =>
      'Exerciții de wellness completate azi';

  @override
  String get wellnessExerciseTip =>
      'Completează toate exercițiile zilnice pentru punctaj maxim';

  @override
  String get wellnessNutritionExplanation =>
      'Cât de aproape ești de ținta de calorii';

  @override
  String get wellnessNutritionTip =>
      'Menține-te între 90-110% din ținta zilnică';

  @override
  String get wellnessConsistencyExplanation =>
      'Consistența urmăririi pe termen lung';

  @override
  String get wellnessConsistencyTip =>
      'Cu cât seria e mai lungă, cu atât crește scorul';

  @override
  String get wellnessWhatIsLongevity => 'Ce este Scorul de Longevitate?';

  @override
  String get wellnessTapToLearnMore => 'Apasă pentru a afla mai multe';

  @override
  String get wellnessInfoWellnessTitle => 'Angajament pentru wellness';

  @override
  String get wellnessInfoWellnessDesc =>
      'Scorul de Longevitate reflectă cât de constant urmărești mesele, completezi exerciții și te menții pe țintă cu nutriția. Este nota ta zilnică de wellness.';

  @override
  String get wellnessInfoBioAgeTitle => 'Vârsta biologică';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Pe baza scorului tău, estimăm o vârstă biologică mai tânără decât vârsta reală. Scor mai mare = mai mulți ani scăzuți.';

  @override
  String get wellnessInfoBreakdownTitle => 'Defalcarea categoriilor';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutriție (20p) + Hidratare (10p) + Mișcare (20p) + Somn (20p) + Recuperare (10p) + Consistență (20p) = 100 puncte. Media ultimelor 7 zile.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years ani';
  }

  @override
  String get wellnessScoreHydration => 'Hidratare';

  @override
  String get wellnessScoreMovement => 'Mișcare';

  @override
  String get wellnessScoreRecovery => 'Recuperare';

  @override
  String get wellnessHydrationExplanation =>
      'Consumul zilnic de apă vs targetul tău';

  @override
  String get wellnessHydrationTip => 'Bea minim 8 pahare de apă pe zi';

  @override
  String get wellnessMovementExplanation =>
      'Pași din Apple Health + exerciții completate';

  @override
  String get wellnessMovementExplanationNoHK => 'Exerciții completate azi';

  @override
  String get wellnessMovementTip =>
      'Țintește 8.000 de pași și completează toate exercițiile';

  @override
  String get wellnessRecoveryExplanation =>
      'Puls de odihnă + HRV de pe Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Somnul bun și gestionarea stresului îmbunătățesc recuperarea';

  @override
  String get wellnessConnectAppleHealth => 'Conectează Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Obține pași, somn, ritm cardiac și HRV pentru un scor de longevitate mai precis';

  @override
  String get wellnessBuildingScore => 'Se construiește scorul tău';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days din 7 zile înregistrate. Continuă să loghezi pentru a debloca scorul de longevitate!';
  }

  @override
  String get dayMon => 'L';

  @override
  String get dayTue => 'M';

  @override
  String get dayWed => 'M';

  @override
  String get dayThu => 'J';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get proverbEdimusUtVivamus =>
      'Mâncăm ca să trăim, nu trăim ca să mâncăm';

  @override
  String get proverbValetudobonum => 'Sănătatea e cel mai mare bun';

  @override
  String get proverbNaturaNonFacit =>
      'Natura nu face salturi, progresul e gradual';

  @override
  String get proverbViresAcquirit => 'Câștigă putere pe măsură ce înaintează';

  @override
  String get proverbAnimaSana => 'Un suflet sănătos într-un corp sănătos';

  @override
  String get proverbQuiBeneBibit => 'Cine bea bine, doarme bine';

  @override
  String get proverbMediceCura => 'Doctore, vindecă-te pe tine însuți';

  @override
  String get proverbNonEstVivere => 'A trăi nu e viață, ci a fi sănătos';

  @override
  String get proverbSanusPerAquam => 'Sănătate prin apă';

  @override
  String get proverbSimiliaSimilibus =>
      'Asemănătorul se vindecă prin asemănător';

  @override
  String get proverbVitaBrevis => 'Viața e scurtă, arta e lungă';

  @override
  String get proverbMensAgitat => 'Mintea pune în mișcare materia';

  @override
  String get proverbLaborOmniaVincit => 'Munca învinge totul';

  @override
  String get proverbCitiusAltiusFortius => 'Mai rapid, mai sus, mai puternic';

  @override
  String get proverbCibusEstMedicina => 'Lasă mâncarea să-ți fie medicament';

  @override
  String get proverbVincitQuiPatitur => 'Învinge cel care rabdă';

  @override
  String get proverbTempusFugit => 'Timpul zboară, fă mișcare azi';

  @override
  String get proverbCarpeDiem => 'Profită de ziua de azi';

  @override
  String get profileChangeName => 'Schimbă numele';

  @override
  String get profileYourName => 'Numele tău';

  @override
  String get profileGoalLabel => 'Obiectiv';

  @override
  String get profileGoalQuestion => 'Care e obiectivul tău?';

  @override
  String get profilePlanRecalculate => 'Planul tău se va recalcula automat';

  @override
  String get profileAlreadyThere => 'Ești deja acolo!';

  @override
  String get profileEstimateMonth => '~1 lună';

  @override
  String profileEstimateMonths(int count) {
    return '~$count luni';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Greutatea ta actuală: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Greutatea dorită (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Estimare: $estimate';
  }

  @override
  String get profileNewPlan => 'Noul tău plan';

  @override
  String get profileKcalPerDay => 'kcal / zi';

  @override
  String get profileTips => 'Sfaturi';

  @override
  String get profileConfirmGoal => 'Confirmă obiectivul';

  @override
  String get goalDescSlabesc =>
      'Deficit caloric de ~500 kcal/zi. Focus pe proteine mari pentru a păstra masa musculară.';

  @override
  String get goalDescMentin =>
      'Calorii la nivel TDEE. Echilibru între macro-nutrienți pentru stabilitate.';

  @override
  String get goalDescMasa =>
      'Surplus caloric de ~300 kcal/zi. Proteine ridicate + antrenament de forță.';

  @override
  String get goalDescRemodelare =>
      'Calorii la nivel TDEE cu proteine mari. Înlocuiești grăsimea cu mușchi.';

  @override
  String get goalDescLongevitate =>
      'Ușor deficit caloric (~200 kcal). Dietă anti-inflamatorie, bogată în nutrienți.';

  @override
  String get goalDescPerformanta =>
      'Surplus caloric de ~400 kcal/zi. Carbohidrați mari pentru energie și recuperare.';

  @override
  String get goalTipSlabesc1 => 'Mese mici și dese';

  @override
  String get goalTipSlabesc2 => 'Proteine la fiecare masă';

  @override
  String get goalTipSlabesc3 => 'Hidratare 2-3L/zi';

  @override
  String get goalTipMentin1 => 'Consistență zilnică';

  @override
  String get goalTipMentin2 => 'Varietate în alimentație';

  @override
  String get goalTipMentin3 => 'Sport moderat';

  @override
  String get goalTipMasa1 => 'Post-workout: proteine + carbs';

  @override
  String get goalTipMasa2 => 'Somn 7-8h pentru recuperare';

  @override
  String get goalTipMasa3 => 'Antrenament progresiv';

  @override
  String get goalTipRemodelare1 => 'Antrenament de forță 4x/săpt';

  @override
  String get goalTipRemodelare2 => 'Proteine 2g/kg corp';

  @override
  String get goalTipRemodelare3 => 'Răbdare — durează 3-6 luni';

  @override
  String get goalTipLongevitate1 => 'Legume colorate zilnic';

  @override
  String get goalTipLongevitate2 => 'Pește gras 2x/săpt';

  @override
  String get goalTipLongevitate3 => 'Mers pe jos 30 min/zi';

  @override
  String get goalTipPerformanta1 => 'Carbs înainte de antrenament';

  @override
  String get goalTipPerformanta2 => 'Recuperare activă';

  @override
  String get goalTipPerformanta3 => 'Periodizare nutrițională';

  @override
  String get authPasswordNeedsUppercase =>
      'Parola trebuie să conțină cel puțin o literă mare';

  @override
  String get authPasswordNeedsNumber =>
      'Parola trebuie să conțină cel puțin o cifră';

  @override
  String get authPasswordNeedsSpecial =>
      'Parola trebuie să conțină cel puțin un caracter special';

  @override
  String get authSignInWithApple => 'Continuă cu Apple';

  @override
  String get authSignInWithGoogle => 'Continuă cu Google';

  @override
  String get authOrDivider => 'sau';

  @override
  String get authLegalNotice =>
      'Prin autentificare, ești de acord cu Politica de Confidențialitate și Termenii de Utilizare.';

  @override
  String get profilePrivacyPolicy => 'Politica de confidențialitate';

  @override
  String get profileDeleteAccount => 'Șterge contul';

  @override
  String get profileDeleteAccountTitle => 'Ștergi contul?';

  @override
  String get profileDeleteAccountConfirm =>
      'Această acțiune va șterge permanent contul tău și toate datele asociate. Nu poate fi anulată.';

  @override
  String get profileDeleteAccountAction => 'Șterge';

  @override
  String get privacyPolicyTitle => 'Politica de Confidențialitate';

  @override
  String get privacyLastUpdated => 'Ultima actualizare: Martie 2026';

  @override
  String get privacySection1Title => '1. Informații colectate';

  @override
  String get privacySection1Body =>
      'Colectăm informațiile pe care le furnizezi: nume, email, vârstă, greutate, înălțime, sex, obiective alimentare și poze cu mese. De asemenea, colectăm date Apple Health (pași, ritm cardiac, HRV) dacă acorzi permisiunea. Pozele cu mese sunt analizate de AI pentru a estima conținutul nutrițional și nu sunt stocate permanent pe serverele noastre.';

  @override
  String get privacySection2Title => '2. Cum folosim informațiile';

  @override
  String get privacySection2Body =>
      'Datele tale sunt folosite pentru: calculul obiectivelor personalizate de calorii și macronutrienți, urmărirea progresului nutrițional și wellness, calculul scorului de longevitate și oferirea de informații alimentare bazate pe AI. Nu vindem datele tale personale terților.';

  @override
  String get privacySection3Title => '3. Stocarea și securitatea datelor';

  @override
  String get privacySection3Body =>
      'Datele sunt stocate securizat pe infrastructura cloud Supabase cu politici de securitate la nivel de rând. Toate transmisiile de date sunt criptate prin HTTPS/TLS. Fiecare utilizator poate accesa doar propriile date.';

  @override
  String get privacySection4Title => '4. Integrarea Apple Health';

  @override
  String get privacySection4Body =>
      'Dacă conectezi Apple Health, citim pașii, somnul, ritmul cardiac de odihnă, HRV-ul și energia activă. Aceste date sunt folosite exclusiv pentru calculul scorurilor de longevitate, somn și mișcare. Nu împărtășim datele Apple Health cu terți.';

  @override
  String get privacySection5Title => '5. Drepturile tale';

  @override
  String get privacySection5Body =>
      'Poți șterge contul și toate datele asociate oricând din setările aplicației. Poți revoca permisiunile Apple Health din Setările iOS. Poți exporta sau solicita o copie a datelor tale contactându-ne.';

  @override
  String get privacySection6Title => '6. Păstrarea datelor';

  @override
  String get privacySection6Body =>
      'Datele tale sunt păstrate atâta timp cât contul este activ. Când ștergi contul, toate datele personale sunt eliminate permanent din sistemele noastre în 30 de zile.';

  @override
  String get privacyContact =>
      'Întrebări? Contactează-ne la: support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Somn';

  @override
  String get wellnessSleepExplanation =>
      'Durata și calitatea somnului din ultima noapte';

  @override
  String get wellnessSleepTip =>
      'Țintește 7-9 ore de somn pentru recuperare optimă';

  @override
  String get sleepTrackingTitle => 'Somn';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Nu avem date despre somnul tău';

  @override
  String get sleepLogManually => 'Loghează somnul';

  @override
  String get sleepFromAppleWatch => 'De pe Apple Watch';

  @override
  String get sleepDebtTitle => 'Deficit de somn';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h restante';
  }

  @override
  String get sleepNoDebt => 'Felicitări! Fără deficit de somn';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Recuperare în ~$nights nopți';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Media pe 7 zile: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Zona optimă: 7-9 ore';

  @override
  String get sleepDialogTitle => 'Câte ore ai dormit azi-noapte?';

  @override
  String get sleepDialogSubtitle =>
      'Nu-ți face griji, e un pas spre îmbunătățire!';

  @override
  String get sleepDialogSave => 'Salvează';

  @override
  String get sleepDialogCancel => 'Anulează';

  @override
  String sleepDialogHours(String hours) {
    return '$hours ore';
  }

  @override
  String get sleepQualityGreat => 'Somn excelent!';

  @override
  String get sleepQualityGood => 'Bine dormit!';

  @override
  String get sleepQualityFair => 'Poți mai bine';

  @override
  String get sleepQualityPoor => 'Ai nevoie de mai mult somn';

  @override
  String get sleepTipBedtime => 'Culcă-te la aceeași oră zilnic';

  @override
  String get sleepTipNoPhone => 'Fără telefon cu 30 min înainte de somn';

  @override
  String get sleepTipTemperature => 'Temperatura camerei: 18-20°C';

  @override
  String get sleepSaved => 'Somn salvat cu succes!';

  @override
  String get privacySleepData =>
      'Dacă conectezi Apple Health, citim și datele despre somn pentru a calcula scorul de recuperare și deficitul de somn.';

  @override
  String get paywallTitle => 'Deblochează potențialul maxim';

  @override
  String get paywallSubtitle => 'Acces la toate funcțiile premium';

  @override
  String get levelBeginner => 'Începător';

  @override
  String get levelWarrior => 'Războinic';

  @override
  String get levelChampion => 'Campion';

  @override
  String get levelLegend => 'Legendă';

  @override
  String levelUp(String level) {
    return 'Ai avansat la nivel $level!';
  }

  @override
  String get dailyMissions => 'Misiunile zilei';

  @override
  String missionScanMeals(int count) {
    return 'Scanează $count mese';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Bea $count pahare de apă';
  }

  @override
  String get missionStayUnder => 'Rămâi sub limita de calorii';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Vreau să slăbesc';

  @override
  String get onboardingGoalMuscle => 'Vreau masă musculară';

  @override
  String get onboardingGoalMaintain => 'Vreau să mă mențin';

  @override
  String get onboardingAboutTitle => 'Câteva detalii despre tine';

  @override
  String get onboardingPlanReady => 'Planul tău e gata!';

  @override
  String get onboardingStartNow => 'Începe acum';

  @override
  String get scanLimitReached => 'Ai atins limita de scanări gratuite';

  @override
  String get scanLimitDialogTitle => 'Scanări gratuite epuizate';

  @override
  String get scanLimitDialogBody =>
      'Ai folosit cele 2 scanări AI gratuite de azi. Revino mâine sau activează Calora Pro pentru scanări nelimitate.';

  @override
  String get scanLimitActivatePro => 'Activează Calora Pro';

  @override
  String scanBadgeFree(int used, int max) {
    return '$used/$max scanări azi';
  }

  @override
  String scansRemaining(int count) {
    return '$count scanări rămase';
  }

  @override
  String get scansUnlimited => 'Scanări nelimitate';

  @override
  String get onboardingGoalStepTitle => 'Alege obiectivul';

  @override
  String get onboardingGoalStepSubtitle => 'Ce vrei să atingi cu Calora?';

  @override
  String get onboardingGoalSlabireTitle => 'Slăbire';

  @override
  String get onboardingGoalSlabireDesc =>
      'Pierde în greutate sănătos, fără dietă drastică.';

  @override
  String get onboardingGoalMasaTitle => 'Masă musculară';

  @override
  String get onboardingGoalMasaDesc =>
      'Crește masa musculară cu surplus controlat.';

  @override
  String get onboardingGoalMentinTitle => 'Menținere';

  @override
  String get onboardingGoalMentinDesc =>
      'Menține-ți greutatea și stilul de viață echilibrat.';

  @override
  String get onboardingAboutYouTitle => 'Despre tine';

  @override
  String get onboardingActivityLevelLabel => 'Nivel de activitate';

  @override
  String get onboardingAgeSuffix => 'ani';

  @override
  String get onboardingPlanSubtitle => 'Iată ce am calculat pentru tine';

  @override
  String get onboardingDailyMacros => 'Macronutrienți zilnici';

  @override
  String get onboardingLongevityScore => 'Longevity Score';

  @override
  String get onboardingStartingPoint => 'Punct de start';

  @override
  String get onboardingMotivation => 'Fiecare zi contează. Hai să începem!';

  @override
  String get paywallFeatureScans => 'Scanări AI nelimitate';

  @override
  String get paywallFeatureCoach => 'AI Coach personal';

  @override
  String get paywallFeatureWorkout => 'Workout plans complete';

  @override
  String get paywallFeatureRecipes => 'Rețete premium';

  @override
  String get paywallFeatureExport => 'Export date PDF';

  @override
  String get paywallFeatureBadge => 'Badge Premium exclusiv';

  @override
  String paywallMonthlyPrice(String price) {
    return '$price/lună';
  }

  @override
  String paywallMonthlyDisclaimer(String price) {
    return 'Abonamentul se reînnoiește automat cu $price/lună dacă nu dezactivezi auto-reînnoirea cu cel puțin 24 h înainte de expirare. Gestionează în Setări → ID Apple → Abonamente.';
  }

  @override
  String get paywallStartFreeTrial => 'Începe 7 zile GRATUIT';

  @override
  String get paywallRestorePurchase => 'Restaurează achiziția';

  @override
  String get paywallStoreSoon => 'Magazinul va fi disponibil în curând!';

  @override
  String get paywallNoPurchaseFound =>
      'Nu am găsit nicio achiziție anterioară.';

  @override
  String get paywallRestoreError => 'Eroare la restaurarea achiziției.';

  @override
  String get streakLostTitle => 'Streak pierdut...';

  @override
  String streakLostSubtitle(int days) {
    return 'Ai ținut $days zile consecutive — asta e extraordinar!';
  }

  @override
  String streakLostRecord(int days) {
    return 'Recordul tău de $days zile rămâne pentru totdeauna';
  }

  @override
  String get streakLostRestart => 'Reîncepe azi';

  @override
  String streakLostBuyFreeze(int xp) {
    return 'Cumpără Streak Freeze ($xp XP)';
  }

  @override
  String get streakLostMotivation =>
      'Chiar și campionii au zile proaste. Important e să revii.';

  @override
  String get streakProgress => 'Progres streak';

  @override
  String streakDaysLabel(int current, int total) {
    return '$current / $total zile';
  }

  @override
  String get streakConsecutiveDays => 'zile consecutiv';

  @override
  String get emptyMealsTitle => 'Cum a fost micul tău dejun?';

  @override
  String get emptyMealsSubtitle =>
      'Scanează prima masă și descoperă nutrienții';

  @override
  String get emptyMealsButton => 'Scanează acum';

  @override
  String get emptyMealsFooter => 'Durează sub 30 de secunde';

  @override
  String emptyFirstDayTitle(String name) {
    return 'Bun venit, $name!';
  }

  @override
  String get emptyFirstDaySubtitle => 'Ești la 1 pas de primul tău badge';

  @override
  String get emptyFirstDayButton => 'Fă prima scanare';

  @override
  String get emptyNoRecipeTitle => 'Nicio rețetă găsită';

  @override
  String get emptyNoRecipeSubtitle =>
      'Încearcă să schimbi filtrul sau caută altceva';

  @override
  String get emptyNoRecipeButton => 'Șterge filtrele';

  @override
  String get emptyWellnessTitle => 'Longevity Score-ul tău se construiește...';

  @override
  String get emptyWellnessSubtitle =>
      'Loghează 7 zile consecutive pentru date complete';

  @override
  String get emptyWellnessFooter => 'Continuă să scanezi mesele zilnic';

  @override
  String get emptyNoFriendsTitle => 'Fii primul din cercul tău!';

  @override
  String get emptyNoFriendsSubtitle => 'Invită prieteni pentru a te compara';

  @override
  String get emptyNoFriendsButton => 'Invită prieteni';

  @override
  String get emptyNoBadgesTitle => 'Începe colecția de badge-uri!';

  @override
  String get emptyNoBadgesSubtitle => 'Loghează prima masă pentru primul badge';

  @override
  String get emptyNoBadgesButton => 'Fă prima scanare';

  @override
  String get emptyNoWeightTitle => 'Adaugă prima măsurătoare';

  @override
  String get emptyNoWeightSubtitle =>
      'Urmărește progresul corpului tău în timp';

  @override
  String get emptyNoWeightButton => '+ Adaugă greutate';

  @override
  String get emptyNoWorkoutTitle => 'Primul antrenament te așteaptă';

  @override
  String get emptyNoWorkoutSubtitle => 'Alege un plan bazat pe obiectivul tău';

  @override
  String get emptyNoWorkoutButton => 'Alege Plan Workout';

  @override
  String get voiceLoggingTitle => 'Voice Logging';

  @override
  String get voiceDescribeFood => 'Descrie ce ai mâncat';

  @override
  String get voicePressAndSpeak => 'Apasă și vorbește';

  @override
  String get voiceExample =>
      'Ex: \"Am mâncat o salată cu pui și un pahar de suc\"';

  @override
  String get voiceListening => 'Te ascult...';

  @override
  String get voiceStop => 'Oprește';

  @override
  String get voiceAnalyzing => 'Analizez...';

  @override
  String voiceHealthScore(int score) {
    return 'Scor sănătate: $score/10';
  }

  @override
  String voiceAddCalories(int calories) {
    return 'Adaugă $calories kcal';
  }

  @override
  String get voiceRetry => 'Reîncearcă';

  @override
  String voiceMealAdded(String name, int calories) {
    return '$name adăugat — $calories kcal';
  }

  @override
  String voiceSaveError(String error) {
    return 'Eroare la salvare: $error';
  }

  @override
  String get voiceNotUnderstood =>
      'Nu am înțeles — încearcă din nou sau scanează';

  @override
  String get voiceSpeechUnavailable =>
      'Speech recognition nu este disponibil pe acest dispozitiv';

  @override
  String get voiceAnalysisError => 'Eroare la analiză — verifică conexiunea';

  @override
  String get aiCoachTitle => 'AI Coach';

  @override
  String get aiCoachEmptyTitle => 'Coach-ul tău personal';

  @override
  String get aiCoachEmptySubtitle =>
      'Întreabă orice despre nutriție\nși primește sfaturi personalizate';

  @override
  String get aiCoachHint => 'Întreabă-l pe Coach...';

  @override
  String get aiCoachSuggestion1 => 'Ce să mănânc la cină?';

  @override
  String get aiCoachSuggestion2 => 'Cum pot mânca mai sănătos?';

  @override
  String get aiCoachSuggestion3 => 'Analizează-mi săptămâna';

  @override
  String get aiCoachError =>
      'Ne pare rău, a apărut o eroare. Încearcă din nou.';

  @override
  String get aiCoachNoResponse =>
      'Nu am putut genera un răspuns. Încearcă din nou.';

  @override
  String get aiCoachPremiumTitle => 'Funcție Premium';

  @override
  String get aiCoachPremiumSubtitle =>
      'Deblochează AI Coach pentru\nsfaturi personalizate nelimitate';

  @override
  String get aiCoachPremiumCTA => 'Vezi planuri';

  @override
  String workoutError(String error) {
    return 'Eroare: $error';
  }

  @override
  String get workoutProfileUnavailable => 'Profil indisponibil';

  @override
  String workoutDaysPerWeek(int count) {
    return '$count zile / săptămână';
  }

  @override
  String workoutDayTab(int number) {
    return 'Ziua $number';
  }

  @override
  String workoutExercisesCount(int count) {
    return '$count exerciții';
  }

  @override
  String workoutRestSeconds(int seconds) {
    return '${seconds}s pauză';
  }

  @override
  String get workoutComplete => 'Antrenament complet!';

  @override
  String get workoutCongrats => 'Felicitări! Ai terminat toate exercițiile.';

  @override
  String get workoutPremiumTitle =>
      'Deblochează planuri de antrenament personalizate';

  @override
  String get workoutPremiumSubtitle => 'Apasă pentru a vedea opțiunile';

  @override
  String get homeDailyMissions => 'Misiuni zilnice';

  @override
  String get homeInsightsAvailable => 'Insights săptămânale disponibile';

  @override
  String homeLevel(String name) {
    return 'Level: $name';
  }

  @override
  String goalGradientStreakWarningEvening(int days) {
    return 'O masă și streak-ul tău de $days zile e în siguranță!';
  }

  @override
  String goalGradientStreakWarning(int days) {
    return 'Loghează azi pentru a continua streak-ul de $days zile!';
  }

  @override
  String get goalGradientTargetPerfect => 'Target atins perfect! Zi excelentă!';

  @override
  String goalGradientOverCalories(int count) {
    return 'Ai depășit cu $count kcal — mâine e o nouă zi';
  }

  @override
  String goalGradientAlmostLimit(int count) {
    return 'Aproape de limită — $count kcal rămase';
  }

  @override
  String goalGradientAlmostDone(int count) {
    return 'Aproape! Doar $count kcal rămase — fii atent la cină';
  }

  @override
  String goalGradientHalfway(int count) {
    return 'Pe jumătate! $count kcal mai poți consuma azi';
  }

  @override
  String goalGradientGoingWell(int count) {
    return 'Merge bine! Ai $count kcal rămase — gândește-te la prânz';
  }

  @override
  String goalGradientGoodDay(int count) {
    return 'Zi bună! Ai $count kcal disponibile pentru azi';
  }

  @override
  String goalGradientProtein100(int count) {
    return 'Mai ai ${count}g proteine — echivalent cu două piepturi de pui';
  }

  @override
  String goalGradientProtein60(int count) {
    return 'Mai ai ${count}g proteine — echivalent cu un piept de pui';
  }

  @override
  String goalGradientProtein30(int count) {
    return 'Mai ai ${count}g proteine — echivalent cu o cutie de ton';
  }

  @override
  String goalGradientProteinSmall(int count) {
    return 'Mai ai ${count}g proteine — echivalent cu un ou fiert';
  }

  @override
  String goalGradientWaterRemaining(int count) {
    return '$count pahare rămase pentru hidratare perfectă';
  }

  @override
  String get goalGradientWaterComplete => 'Hidratare perfectă azi!';

  @override
  String get goalGradientAllMissions =>
      'Zi Perfectă! Toate misiunile completate!';

  @override
  String goalGradientAlmostPerfect(int completed, int total) {
    return '$completed/$total misiuni completate — una mai și ai Perfect Day!';
  }

  @override
  String get missionScan2Meals => 'Scanează 2 mese';

  @override
  String get missionHitProtein => 'Atinge target proteine';

  @override
  String get missionStayUnderCal => 'Rămâi sub target calorii';

  @override
  String get missionBreakfastEarly => 'Mic dejun înainte de 9:00';

  @override
  String get missionDinnerEarly => 'Cină înainte de 20:00';

  @override
  String get missionLogAll3 => 'Loghează toate 3 mesele';

  @override
  String get missionDrink8Water => 'Bea 8 pahare de apă';

  @override
  String get missionWaterEarly => 'Apă înainte de 9:00';

  @override
  String get missionPerfectHydration => 'Hidratare perfectă';

  @override
  String get missionCompleteWorkout => 'Completează un antrenament';

  @override
  String get missionMaintainStreak => 'Menține streak-ul';

  @override
  String get missionOpenApp3 => 'Deschide app de 3 ori';

  @override
  String get missionScanNewFood => 'Scanează un aliment nou';

  @override
  String get missionViewReport => 'Vezi raportul zilnic';

  @override
  String get missionTryRecipe => 'Încearcă o rețetă';

  @override
  String get missionCheckLongevity => 'Verifică scorul longevitate';

  @override
  String get commentsTitle => 'Comentarii';

  @override
  String get commentsEmpty => 'Fii primul care comentează!';

  @override
  String get commentsAddHint => 'Adaugă un comentariu...';

  @override
  String get commentsDeleteTitle => 'Șterge comentariu';

  @override
  String get commentsDeleteConfirm =>
      'Ești sigur că vrei să ștergi acest comentariu?';

  @override
  String get activityTitle => 'Activitate';

  @override
  String get activityEmpty => 'Nicio activitate încă';

  @override
  String get activityLiked => 'a apreciat rețeta ta';

  @override
  String get activityCommented => 'a comentat la';

  @override
  String get activityFollowed => 'a început să te urmărească';

  @override
  String get activityNewRecipe => 'a distribuit o rețetă nouă';

  @override
  String get savedRecipes => 'Rețete salvate';

  @override
  String get recipeSaved => 'Rețetă salvată!';

  @override
  String get recipeUnsaved => 'Rețetă eliminată din salvate';

  @override
  String get blockUser => 'Blochează utilizatorul';

  @override
  String get blockUserConfirm =>
      'Ești sigur că vrei să blochezi acest utilizator? Nu vei mai vedea conținutul său.';

  @override
  String get blockUserDone => 'Utilizator blocat';

  @override
  String get unblockUser => 'Deblochează utilizatorul';

  @override
  String get reportUser => 'Raportează utilizatorul';

  @override
  String get reportContent => 'Raportează';

  @override
  String get reportReason => 'De ce raportezi acest conținut?';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonInappropriate => 'Conținut inadecvat';

  @override
  String get reportReasonHarassment => 'Hărțuire';

  @override
  String get reportReasonOther => 'Altele';

  @override
  String get reportSent => 'Raport trimis. Mulțumim!';

  @override
  String get reportReasonHateSpeech => 'Discurs de ură';

  @override
  String get reportMessageTitle => 'Raportează mesaj';

  @override
  String get reportUserTitle => 'Raportează utilizatorul';

  @override
  String get reportDetailsLabel => 'Detalii (opțional)';

  @override
  String get reportDetailsHint => 'Spune-ne ce s-a întâmplat...';

  @override
  String get chatBlockedBanner => 'Ai blocat acest utilizator.';

  @override
  String get chatBlockConfirmTitle => 'Blochează utilizatorul?';

  @override
  String get chatBlockConfirmBody =>
      'Nu vei mai vedea mesajele sale. Îl poți debloca din profilul său.';

  @override
  String get chatBlockSuccess => 'Utilizator blocat.';

  @override
  String get tosTitle => 'Termeni și Condiții';

  @override
  String get authAcceptTerms =>
      'Accept Termenii și Politica de Confidențialitate';

  @override
  String get authAcceptTermsRequired =>
      'Trebuie să accepți termenii pentru a continua.';

  @override
  String get settingsTerms => 'Termeni și condiții';

  @override
  String get deleteComment => 'Șterge';

  @override
  String get reportComment => 'Raportează';

  @override
  String get commonConfirm => 'Confirmă';

  @override
  String get justNow => 'acum';

  @override
  String minutesAgo(int count) {
    return 'acum ${count}m';
  }

  @override
  String hoursAgo(int count) {
    return 'acum ${count}h';
  }

  @override
  String daysAgo(int count) {
    return 'acum ${count}z';
  }

  @override
  String get gymWorkouts => 'Antrenamente';

  @override
  String get gymNewWorkout => 'Antrenament Nou';

  @override
  String get gymFromTemplate => 'Din Șablon';

  @override
  String get gymDiscoverPrograms => 'Descoperă Programe';

  @override
  String get gymWorkoutHistory => 'Istoric Antrenamente';

  @override
  String gymWorkoutCount(Object count) {
    return '$count antrenamente';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days zile consecutiv';
  }

  @override
  String get gymFinish => 'Termină';

  @override
  String get gymDiscard => 'Renunță';

  @override
  String get gymDiscardTitle => 'Renunți la antrenament?';

  @override
  String get gymDiscardMessage =>
      'Tot progresul din acest antrenament va fi pierdut.';

  @override
  String get gymContinue => 'Continuă';

  @override
  String get gymWorkoutSummary => 'Rezumat antrenament';

  @override
  String get gymDuration => 'Durată';

  @override
  String get gymTotalVolume => 'Volum total';

  @override
  String get gymCompletedSets => 'Seturi completate';

  @override
  String get gymRecords => 'Recorduri';

  @override
  String get gymSave => 'Salvează';

  @override
  String get gymContinueWorkout => 'Continuă antrenamentul';

  @override
  String get gymAddExercise => 'Adaugă Exercițiu';

  @override
  String get gymAddExercises => 'Adaugă exerciții pentru a începe';

  @override
  String get gymAddSet => 'Adaugă set';

  @override
  String get gymAddNote => 'Adaugă notă';

  @override
  String get gymDeleteExercise => 'Șterge exercițiu';

  @override
  String get gymTapToComplete => 'Apasă pentru a completa';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Anterior: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Completează Set';

  @override
  String get gymWeight => 'GREUTATE (KG)';

  @override
  String get gymReps => 'REPETĂRI';

  @override
  String get gymSets => 'SETURI';

  @override
  String get gymWorkoutName => 'Numele antrenamentului';

  @override
  String gymPersonalRecords(Object count) {
    return '$count recorduri personale doborâte!';
  }

  @override
  String get gymRestTimer => 'Pauză';

  @override
  String get gymSkip => 'Sari';

  @override
  String get gymSet => 'SET';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'REP';

  @override
  String get pickerTitle => 'Alege Exerciții';

  @override
  String get pickerReset => 'Resetează';

  @override
  String get pickerSearch => 'Caută exerciții...';

  @override
  String get pickerAdd => 'Adaugă';

  @override
  String pickerSelected(Object count) {
    return '$count exerciții selectate';
  }

  @override
  String get pickerAll => 'Toate';

  @override
  String get pickerChest => 'Piept';

  @override
  String get pickerBack => 'Spate';

  @override
  String get pickerShoulders => 'Umeri';

  @override
  String get pickerBiceps => 'Biceps';

  @override
  String get pickerTriceps => 'Triceps';

  @override
  String get pickerLegs => 'Picioare';

  @override
  String get pickerCore => 'Abdomen';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Full Body';

  @override
  String get pickerNoResults => 'Niciun exercițiu găsit';

  @override
  String get pickerTryAnother => 'Încearcă un alt termen sau creează unul nou';

  @override
  String get pickerCreateExercise => 'Creează Exercițiu';

  @override
  String get pickerExerciseName => 'Nume exercițiu';

  @override
  String get pickerMuscleGroup => 'Grup muscular';

  @override
  String get pickerEquipment => 'Echipament';

  @override
  String get pickerCreate => 'Creează';

  @override
  String get pickerBarbell => 'Bară';

  @override
  String get pickerDumbbell => 'Gantere';

  @override
  String get pickerMachine => 'Aparat';

  @override
  String get pickerCable => 'Cablu';

  @override
  String get pickerBodyweight => 'Corp';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Bandă';

  @override
  String get leaderboardTitle => 'Clasament';

  @override
  String get leaderboardLongevity => 'Longevitate';

  @override
  String get leaderboardStreak => 'Serie';

  @override
  String get leaderboardExercises => 'Exerciții';

  @override
  String get leaderboardFriends => 'Prieteni';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Grupuri';

  @override
  String get leaderboardPts => 'pct';

  @override
  String get leaderboardDays => 'zile';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Invită prieteni pentru a concura!';

  @override
  String get leaderboardEmptySubtitle =>
      'Trimite invitații și provocări prietenilor\npentru a urca în clasament.';

  @override
  String get leaderboardInviteFriends => 'Invită Prieteni';

  @override
  String get leaderboardError => 'Eroare la încărcarea clasamentului';

  @override
  String get groupsTitle => 'Grupuri';

  @override
  String get groupsCode => 'Cod';

  @override
  String get groupsCreateTitle => 'Creează Grup Nou';

  @override
  String get groupsCreateSubtitle => 'Invită prieteni și concurează împreună.';

  @override
  String get groupsName => 'Nume grup';

  @override
  String get groupsNameHint => 'ex. Echipa Fitness';

  @override
  String get groupsDescription => 'Descriere (opțional)';

  @override
  String get groupsDescriptionHint => 'ex. Provocări săptămânale';

  @override
  String get groupsCreate => 'Creează';

  @override
  String get groupsJoinTitle => 'Alătură-te unui Grup';

  @override
  String get groupsJoinSubtitle =>
      'Introdu codul de invitație de la un prieten.';

  @override
  String get groupsInviteCode => 'Cod invitație';

  @override
  String get groupsInviteCodeHint => 'ex. ABC12345';

  @override
  String get groupsJoin => 'Alătură-te';

  @override
  String get groupsError => 'Eroare la încărcarea grupurilor';

  @override
  String groupsMembers(Object count) {
    return '$count membri';
  }

  @override
  String get groupsLeaveTitle => 'Părăsește Grupul';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Sigur dorești să părăsești \"$name\"?\nPoți reveni oricând cu codul de invitație.';
  }

  @override
  String get groupsCancel => 'Anulează';

  @override
  String get groupsLeave => 'Părăsește';

  @override
  String get groupsDetails => 'Detalii Grup';

  @override
  String get groupsCopied => 'Cod copiat!';

  @override
  String get groupsNoMembers => 'Niciun membru';

  @override
  String get groupsInviteMembers => 'Invită prieteni cu codul de invitație.';

  @override
  String get groupsNoResults => 'Niciun rezultat încă';

  @override
  String get groupsLeaderboardWillAppear =>
      'Clasamentul grupului va apărea aici.';

  @override
  String get groupsCreator => 'Creator';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Provocare';

  @override
  String get challengeSteps => 'Pași';

  @override
  String get challengeCalories => 'Calorii';

  @override
  String get challengeExercises => 'Exerciții';

  @override
  String get challengeWater => 'Apă';

  @override
  String get challengeLeaderboard => 'Clasament Provocare';

  @override
  String challengeParticipants(Object count) {
    return '$count participanți';
  }

  @override
  String get challengeError => 'Eroare la încărcare';

  @override
  String get challengeNotFound => 'Provocare negăsită';

  @override
  String get challengeNoParticipants => 'Niciun participant încă';

  @override
  String get challengeCompleted => 'Completat';

  @override
  String get challengeLastDay => 'Ultima zi';

  @override
  String get challengeOneDay => '1 zi rămasă';

  @override
  String challengeDaysLeft(Object days) {
    return '$days zile rămase';
  }

  @override
  String get challengeNewChallenge => 'Provocare Nouă';

  @override
  String get challengeNoActive => 'Nicio provocare activă';

  @override
  String get challengeCreateMotivation =>
      'Creează o provocare pentru a motiva echipa.';

  @override
  String get challengeYourProgress => 'Progresul Tău';

  @override
  String get calorieRemaining => 'rămase';

  @override
  String calorieOf(Object target) {
    return 'din $target kcal';
  }

  @override
  String get paywallTerms => 'Termeni';

  @override
  String get paywallPrivacy => 'Confidențialitate';

  @override
  String get exerciseCompleted => 'Exercițiu completat!';

  @override
  String get homeLeaderboardTitle => 'Clasament & Provocări';

  @override
  String get homeLeaderboardSubtitle => 'Concurează cu prietenii tăi';

  @override
  String get challengeDefault => 'Provocare';

  @override
  String get challengeFinished => 'Terminat';

  @override
  String get challengeLoadError => 'Eroare la încărcarea provocării';

  @override
  String get challengeParticipantsError =>
      'Eroare la încărcarea participanților';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% completat';
  }

  @override
  String get challengeStreak => 'Serie';

  @override
  String get challengeWorkouts => 'Antrenamente';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Anulează';

  @override
  String get groupDetailChallenges => 'Provocări';

  @override
  String get groupDetailChallengesError => 'Eroare la încărcarea provocărilor';

  @override
  String get groupDetailCodeCopied => 'Cod copiat!';

  @override
  String get groupDetailCompleted => 'Completat';

  @override
  String get groupDetailCreateChallengeHint =>
      'Creează o provocare pentru a motiva echipa.';

  @override
  String get groupDetailCreator => 'Creator';

  @override
  String get groupDetailInvite => 'Invită';

  @override
  String get groupDetailInviteHint => 'Invită prieteni cu codul de invitație.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Din $date';
  }

  @override
  String get groupDetailLeaderboard => 'Clasament';

  @override
  String get groupDetailLeaderboardEmpty =>
      'Clasamentul grupului va apărea aici.';

  @override
  String get groupDetailLeave => 'Părăsește';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Sigur dorești să părăsești \"$name\"?\nPoți reveni oricând cu codul de invitație.';
  }

  @override
  String get groupDetailLeaveTitle => 'Părăsește Grupul';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count membri';
  }

  @override
  String get groupDetailMembers => 'Membri';

  @override
  String get groupDetailMembersError => 'Eroare la încărcarea membrilor';

  @override
  String get groupDetailNewChallenge => 'Provocare Nouă';

  @override
  String get groupDetailNoChallenges => 'Nicio provocare activă';

  @override
  String get groupDetailNoMembers => 'Niciun membru';

  @override
  String get groupDetailNoResults => 'Niciun rezultat încă';

  @override
  String get groupDetailTitle => 'Detalii Grup';

  @override
  String get groupsCodeHint => 'ex. ABC12345';

  @override
  String get groupsCodeLabel => 'Cod invitație';

  @override
  String get groupsCreateGroup => 'Creează';

  @override
  String get groupsCreateNew => 'Grup Nou';

  @override
  String get groupsDescriptionLabel => 'Descriere (opțional)';

  @override
  String get groupsEmptySubtitle =>
      'Creează un grup sau alătură-te unuia cu un cod.';

  @override
  String get groupsEmptyTitle => 'Niciun grup încă';

  @override
  String get groupsHaveCode => 'Ai un cod?';

  @override
  String groupsMemberCount(Object count) {
    return '$count membri';
  }

  @override
  String get groupsNameLabel => 'Nume grup';

  @override
  String get groupsNewGroup => 'Grup Nou';

  @override
  String get gymActiveProgram => 'Program Activ';

  @override
  String get gymActiveWorkout => 'Antrenament Activ';

  @override
  String get gymChooseTemplate => 'Alege Șablon';

  @override
  String gymDaysAgo(Object days) {
    return 'acum ${days}z';
  }

  @override
  String get gymEmptySubtitle =>
      'Începe primul antrenament pentru a urmări progresul.';

  @override
  String get gymEmptyTitle => 'Niciun antrenament încă';

  @override
  String get gymMyTemplates => 'Șabloanele Mele';

  @override
  String get gymNameWorkout => 'Numește antrenamentul';

  @override
  String get gymNoTemplates => 'Niciun șablon salvat';

  @override
  String get gymStartNow => 'Începe Acum';

  @override
  String get gymStartWorkout => 'Începe Antrenamentul';

  @override
  String get gymToday => 'azi';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'acum ${weeks}s';
  }

  @override
  String get gymYesterday => 'ieri';

  @override
  String get leaderboardInviteSubtitle =>
      'Trimite invitații și provocări prietenilor\npentru a urca în clasament.';

  @override
  String get leaderboardInviteTitle => 'Invită prieteni pentru a concura!';

  @override
  String get paywallAppStoreRating => '4.8 pe App Store';

  @override
  String get quoteText_mens_sana => 'O minte sănătoasă într-un corp sănătos';

  @override
  String get quoteSub_mens_sana => 'Fundamentul unei vieți bune';

  @override
  String get quoteText_carpe_diem => 'Trăiește ziua de azi, nu amâna pe mâine';

  @override
  String get quoteSub_carpe_diem => 'Profită de fiecare moment';

  @override
  String get quoteText_per_aspera => 'Prin greutăți ajungi la stele';

  @override
  String get quoteSub_per_aspera => 'Provocările te fac mai puternic';

  @override
  String get quoteText_veni_vidi_vici => 'Am venit, am văzut, am învins';

  @override
  String get quoteSub_veni_vidi_vici => 'Victoria aparține celor hotărâți';

  @override
  String get quoteText_cibus_est_medicina => 'Fă din mâncare medicamentul tău';

  @override
  String get quoteSub_cibus_est_medicina =>
      'Și nu vei avea nevoie de medicamente';

  @override
  String get quoteText_obstacles => 'Obstacolul din cale devine calea';

  @override
  String get quoteSub_obstacles => 'Impedimentul acțiunii avansează acțiunea';

  @override
  String get quoteText_suffer_discipline =>
      'Alege-ți suferința: disciplina sau regretul';

  @override
  String get quoteSub_suffer_discipline =>
      'Disciplina cântărește grame, regretul cântărește tone';

  @override
  String get quoteText_socrates_shame => 'Ce rușine să îmbătrânești';

  @override
  String get quoteSub_socrates_shame =>
      'Fără să vezi ce poate deveni corpul tău';

  @override
  String get quoteText_seneca_body => 'Nu e scurt timpul pe care îl avem';

  @override
  String get quoteSub_seneca_body => 'Ci mult cel pe care îl irosim';

  @override
  String get quoteText_aristotle_habit =>
      'Noi suntem ceea ce facem în mod repetat';

  @override
  String get quoteSub_aristotle_habit => 'Excelența nu e un act, ci un obicei';

  @override
  String get quoteText_ali_impossible => 'Imposibilul e doar o părere';

  @override
  String get quoteSub_ali_impossible => 'E o provocare care te face să crești';

  @override
  String get quoteText_schwarzenegger => 'Ultima repetare, unde crești';

  @override
  String get quoteSub_schwarzenegger =>
      'Cele mai grele repetări sunt cele care contează';

  @override
  String get quoteText_jordan_fail =>
      'Am ratat de peste 9.000 de ori în carieră';

  @override
  String get quoteSub_jordan_fail => 'De aceea am reușit';

  @override
  String get quoteText_nike => 'Corpul tău poate aproape orice';

  @override
  String get quoteSub_nike => 'Pe mintea ta trebuie s-o convingi';

  @override
  String get quoteText_bruce_lee =>
      'Nu mă tem de cel care a exersat 10.000 de lovituri';

  @override
  String get quoteSub_bruce_lee =>
      'Mă tem de cel care a exersat o lovitură de 10.000 de ori';

  @override
  String get quoteText_gutta_cavat => 'Picătura de apă sparge piatra';

  @override
  String get quoteSub_gutta_cavat => 'Nu prin forță, ci prin perseverență';

  @override
  String get quoteText_labor_omnia_vincit =>
      'Munca stăruitoare învinge orice obstacol';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Efortul constant depășește orice barieră';

  @override
  String get quoteText_consistency => 'Nu contează cât de încet mergi';

  @override
  String get quoteSub_consistency => 'Atâta timp cât nu te oprești';

  @override
  String get quoteText_mandela => 'Totul pare imposibil';

  @override
  String get quoteSub_mandela => 'Până când e făcut';

  @override
  String get quoteText_churchill => 'Succesul nu e final, eșecul nu e fatal';

  @override
  String get quoteSub_churchill => 'Contează doar curajul de a continua';

  @override
  String get quoteText_da_vinci => 'Simplitatea e forma supremă a sofisticării';

  @override
  String get quoteSub_da_vinci => 'Mănâncă simplu, trăiește bine';

  @override
  String get quoteText_gandhi_health => 'Sănătatea e adevărata bogăție';

  @override
  String get quoteSub_gandhi_health => 'Nu bucățile de aur și argint';

  @override
  String get quoteText_water_life => 'Apa e forța motrice a întregii naturi';

  @override
  String get quoteSub_water_life =>
      'Fiecare pahar te aduce mai aproape de echilibru';

  @override
  String get quoteText_sleep_power => 'Somnul e cel mai bun medicament';

  @override
  String get quoteSub_sleep_power => 'Un corp odihnit e un corp puternic';

  @override
  String get quoteText_beginning => 'Începutul e jumătate din tot';

  @override
  String get quoteSub_beginning =>
      'Cel mai greu pas e primul — l-ai făcut deja';

  @override
  String get workoutTitle => 'Antrenează-te';

  @override
  String get workoutSelectProgram => 'Selectează programul';

  @override
  String get workoutContinueWhereLeft => 'Continuă de unde ai rămas';

  @override
  String get workoutExercisesIncluded => 'Exerciții incluse';

  @override
  String get workoutStartWorkout => 'Începe antrenamentul';

  @override
  String get workoutCustomize => 'Personalizează';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min estimat';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count exerciții';
  }

  @override
  String get workoutPause => 'Pauză';

  @override
  String get workoutSkipRest => 'Sari pauza';

  @override
  String get workoutFinishBtn => 'Termină';

  @override
  String get workoutCompleteTitle => 'Antrenament complet!';

  @override
  String get workoutExercises => 'Exerciții';

  @override
  String get workoutSets => 'Seturi';

  @override
  String get workoutVolume => 'Volum';

  @override
  String get workoutCalories => 'Calorii';

  @override
  String get workoutSave => 'Salvează antrenamentul';

  @override
  String get workoutReview => 'Revizuiește';

  @override
  String get workoutAddSet => 'Adaugă set';

  @override
  String get workoutSetLabel => 'SET';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'REP';

  @override
  String get workoutDurationLabel => 'DURATĂ';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Seturi necompletate';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Ai $count seturi rămase. Termini totuși?';
  }

  @override
  String get workoutCancel => 'Anulează';

  @override
  String get workoutDiscardTitle => 'Renunți la antrenament?';

  @override
  String get workoutDiscardMessage => 'Tot progresul va fi pierdut.';

  @override
  String get workoutContinue => 'Continuă';

  @override
  String get workoutDiscard => 'Renunță';

  @override
  String get workoutChooseFirst => 'Alege primul antrenament';

  @override
  String workoutMinutes(int min) {
    return '$min minute';
  }

  @override
  String get workoutChest => 'Piept';

  @override
  String get workoutBack => 'Spate';

  @override
  String get workoutLegs => 'Picioare';

  @override
  String get workoutShoulders => 'Umeri';

  @override
  String get workoutArms => 'Brațe';

  @override
  String get workoutFullBody => 'Full Body';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Custom';

  @override
  String get workoutHome => 'Acasă';

  @override
  String get workoutCreateYour => 'Creează tu';

  @override
  String workoutWorkoutName(String name) {
    return 'Antrenament $name';
  }

  @override
  String get authErrorInvalidCredentials => 'Email sau parolă incorectă';

  @override
  String get authErrorEmailExists => 'Acest email este deja înregistrat';

  @override
  String get authErrorEmailNotConfirmed =>
      'Confirmă emailul pentru a te autentifica';

  @override
  String get authErrorNetwork => 'Verifică conexiunea la internet';

  @override
  String get authErrorGeneric => 'A apărut o eroare. Încearcă din nou.';

  @override
  String get weightErrorSave =>
      'Nu s-a putut salva greutatea. Încearcă din nou.';

  @override
  String get workoutPickExercises => 'Alege exercițiile';

  @override
  String get workoutBuildYours => 'Creează tu';

  @override
  String get scanFoodVoiceHint => 'Descrie ce ai mâncat cu vocea';

  @override
  String get mealSuggestionYes => 'Da, adaugă';

  @override
  String get mealSuggestionNo => 'Nu, altceva';

  @override
  String get barcodeScanlabel => 'Scanează eticheta';

  @override
  String servingsLabel(int count) {
    return '$count porții';
  }

  @override
  String get monthlySnapshotPageTitle => 'Raport Lunar';

  @override
  String get authRequiredBody => 'Trebuie să fii autentificat.';

  @override
  String get notifTestSent => 'Notificare trimisă!';

  @override
  String get commonBack => 'Înapoi';

  @override
  String get monthlySnapshotLoading => 'Generăm raportul tău...';

  @override
  String get monthlySnapshotError => 'Nu am putut genera raportul.';

  @override
  String get monthlySnapshotNoData =>
      'Nu există date suficiente pentru raport.';

  @override
  String get convDeleteTitle => 'Șterge conversația';

  @override
  String get convDeleteBody =>
      'Ești sigur că vrei să ștergi această conversație?';

  @override
  String get commonRefresh => 'Reîmprospătează';

  @override
  String get commonPasswordShow => 'Arată parola';

  @override
  String get commonPasswordHide => 'Ascunde parola';

  @override
  String get recipeLike => 'Apreciază rețeta';

  @override
  String get recipeBookmark => 'Salvează rețeta';

  @override
  String get convNewMessage => 'Mesaj nou';

  @override
  String get messagesTitle => 'Mesaje';

  @override
  String get messagesLoadError => 'Eroare la încărcare';

  @override
  String get messagesEmpty => 'Nicio conversație';

  @override
  String get messagesEmptyHint => 'Trimite un mesaj cuiva pentru a începe';

  @override
  String get commonFindPeople => 'Caută utilizatori';

  @override
  String get timeNow => 'acum';

  @override
  String get commonUser => 'Utilizator';

  @override
  String get chatMessageHint => 'Scrie un mesaj...';

  @override
  String get onboardingAgeSubtitle =>
      'Vârsta influențează metabolismul tău zilnic.';

  @override
  String get onboardingHeightTitle => 'Înălțimea ta';

  @override
  String get onboardingHeightSubtitle =>
      'Necesarul caloric depinde și de înălțimea ta.';

  @override
  String get onboardingWeightTitle => 'Greutatea ta';

  @override
  String get onboardingWeightSubtitle =>
      'Vom ajusta planul pe măsură ce progresezi.';

  @override
  String get dateToday => 'Astăzi';

  @override
  String get dateYesterday => 'Ieri';

  @override
  String get notifPermTitle => 'Rămâi motivat(ă)';

  @override
  String get notifPermSubtitle =>
      'Trimite-ți remindere prietenoase pentru a-ți atinge obiectivul zilnic.';

  @override
  String get notifPermActivate => 'Activează notificările';

  @override
  String get notifPermSkip => 'Nu acum';

  @override
  String get notifPreview1Title => 'Nu uita de prânz!';

  @override
  String get notifPreview1Body => 'E momentul perfect să loghezi masa.';

  @override
  String get notifPreview2Title => 'Streak-ul tău contează!';

  @override
  String get notifPreview2Body =>
      '5 zile consecutive — ești pe drumul cel bun.';

  @override
  String get notifPreview3Title => 'Ai băut suficientă apă?';

  @override
  String get notifPreview3Body => 'Hidratarea îți susține metabolismul.';

  @override
  String get addFoodTitle => 'Adaugă alimente';

  @override
  String get addFoodSubtitle => 'Alege cum vrei să loghezi';

  @override
  String get addFoodScan => 'Scanează mâncarea';

  @override
  String get addFoodScanSub => 'Detectare automată cu AI';

  @override
  String get addFoodBarcode => 'Cod de bare';

  @override
  String get addFoodBarcodeSub => 'Scanează codul produsului';

  @override
  String get addFoodLabel => 'Etichetă nutrițională';

  @override
  String get addFoodLabelSub => 'Fotografiază eticheta';

  @override
  String get addFoodManual => 'Adaugă manual';

  @override
  String get addFoodManualSub => 'Introdu valorile nutriționale';

  @override
  String get addFoodVoice => 'Voice Logging';

  @override
  String get addFoodVoiceSub => 'Descrie ce ai mâncat cu vocea';

  @override
  String get addFoodFridge => 'Scanează frigiderul';

  @override
  String get addFoodFridgeSub => 'Descoperă rețete din ingrediente';

  @override
  String get sourcesTitle => 'Surse științifice';

  @override
  String get sourcesCategoryCalories => 'Calorii & Metabolism';

  @override
  String get sourcesCategoryMacros => 'Macronutrienți';

  @override
  String get sourcesCategoryBmi => 'Indicele de Masă Corporală';

  @override
  String get sourcesCategoryLongevity => 'Scor de Longevitate';

  @override
  String get sourcesCaloriesDesc =>
      'Ecuația standard pentru calculul ratei metabolice bazale (RMB), utilizată de Calora Ai pentru estimarea necesarului caloric zilnic.';

  @override
  String get sourcesMacrosDesc =>
      'Intervalele AMDR stabilite de Institute of Medicine, utilizate pentru calculul țintelor de proteine, carbohidrați și grăsimi.';

  @override
  String get sourcesBmiDesc =>
      'Clasificarea IMC utilizată de Organizația Mondială a Sănătății pentru categoriile subponderal, normal, supraponderal și obezitate.';

  @override
  String get sourcesLongevityTitle => 'Disclaimer — Indicator estimativ';

  @override
  String get sourcesLongevityDesc =>
      'Scorul de longevitate afișat în Calora Ai este un indicator estimativ calculat pe baza IMC, activității fizice și obiectivelor nutriționale. Nu reprezintă un diagnostic medical și nu înlocuiește consultul unui medic specialist.';

  @override
  String get planCitationsHeading => 'Baze științifice';

  @override
  String get planCitationCalories =>
      '• Calorii: ecuația Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutrienți: intervalele AMDR (NIH)';

  @override
  String get planCitationBmi => '• IMC: clasificarea OMS (WHO)';

  @override
  String get planCitationLongevityDisclaimer =>
      'Scorul de longevitate este un indicator estimativ, nu un diagnostic medical. Consultați un medic pentru sfaturi personalizate.';

  @override
  String get planCitationViewAll => 'Vezi toate sursele →';

  @override
  String get restorePurchasesTitle => 'Restaurează Achizițiile';

  @override
  String get restoreSuccess => 'Achiziții restaurate cu succes!';

  @override
  String get restoreNoneFound => 'Nu s-au găsit achiziții anterioare.';
}
