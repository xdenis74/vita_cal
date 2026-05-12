// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTagline => 'Jedz dobrze. Żyj długo.';

  @override
  String get navHome => 'Główna';

  @override
  String get navRecipes => 'Przepisy';

  @override
  String get navWellness => 'Zdrowie';

  @override
  String get navProfile => 'Profil';

  @override
  String get authTagline => 'Jedz dobrze. Żyj długo.';

  @override
  String get authEmailHint => 'Wpisz swój adres e-mail';

  @override
  String get authEmailInvalid => 'Nieprawidłowy adres e-mail';

  @override
  String get authPasswordHint => 'Wpisz hasło';

  @override
  String get authPasswordMinLength => 'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get authSignIn => 'Zaloguj się';

  @override
  String get authSignUp => 'Utwórz konto';

  @override
  String get authNoAccount => 'Nie masz konta? Utwórz je';

  @override
  String get authHasAccount => 'Masz już konto? Zaloguj się';

  @override
  String get onboardingWelcomeTitle => 'Jedz dobrze. Żyj długo.';

  @override
  String get onboardingStartJourney => 'Rozpocznij podróż';

  @override
  String get onboardingTellUsAboutYou => 'Opowiedz nam o sobie';

  @override
  String get onboardingPersonalizeDesc =>
      'Potrzebujemy kilku informacji, aby spersonalizować Twój plan.';

  @override
  String get onboardingFirstName => 'Imię';

  @override
  String get onboardingFirstNameHint => 'Jak masz na imię?';

  @override
  String get onboardingSex => 'Płeć';

  @override
  String get onboardingSexMale => 'Mężczyzna';

  @override
  String get onboardingSexFemale => 'Kobieta';

  @override
  String get onboardingAge => 'Wiek';

  @override
  String get onboardingWeightKg => 'Waga (kg)';

  @override
  String get onboardingHeightCm => 'Wzrost (cm)';

  @override
  String get onboardingContinue => 'Dalej';

  @override
  String get onboardingGoalTitle => 'Jaki jest Twój cel?';

  @override
  String get onboardingActivityTitle => 'Jak bardzo jesteś aktywny/a?';

  @override
  String get onboardingDailyPlan => 'Twój dzienny plan';

  @override
  String get onboardingKcalPerDay => 'kcal / dzień';

  @override
  String get onboardingProtein => 'Białko';

  @override
  String get onboardingCarbs => 'Węglowodany';

  @override
  String get onboardingFat => 'Tłuszcze';

  @override
  String get onboardingLetsStart => 'Zaczynajmy!';

  @override
  String get goalLoseWeight => 'Schudnąć';

  @override
  String get goalMaintain => 'Utrzymać wagę';

  @override
  String get goalMuscle => 'Zbudować mięśnie';

  @override
  String get goalRemodel => 'Rekompozycja ciała';

  @override
  String get goalLongevity => 'Długowieczność';

  @override
  String get goalPerformance => 'Wydajność';

  @override
  String get activitySedentary => 'Siedzący';

  @override
  String get activitySedentaryDesc => 'Biuro, samochód, kanapa. Przyznaję.';

  @override
  String get activityLightlyActive => 'Lekko aktywny';

  @override
  String get activityLightlyActiveDesc =>
      'Krótkie spacery, lekka codzienna aktywność.';

  @override
  String get activityModeratelyActive => 'Umiarkowanie aktywny';

  @override
  String get activityModeratelyActiveDesc => 'Ćwiczenia 3–5 razy w tygodniu.';

  @override
  String get activityVeryActive => 'Bardzo aktywny';

  @override
  String get activityVeryActiveDesc => 'Intensywne treningi niemal codziennie.';

  @override
  String get activityAthlete => 'Sportowiec';

  @override
  String get activityAthleteDesc => 'Codzienny trening sportowy.';

  @override
  String get greetingMorning => 'Dzień dobry';

  @override
  String get greetingAfternoon => 'Miłego popołudnia';

  @override
  String get greetingEvening => 'Dobry wieczór';

  @override
  String get mealTypeBreakfast => 'Śniadanie';

  @override
  String get mealTypeLunch => 'Obiad';

  @override
  String get mealTypeDinner => 'Kolacja';

  @override
  String get mealTypeSnack => 'Przekąska';

  @override
  String get homeCaloriesConsumed => 'kcal spożyte';

  @override
  String homeRemainingCalories(int count) {
    return 'pozostało $count';
  }

  @override
  String get homeTodaysMeals => 'Dzisiejsze posiłki';

  @override
  String get homeAdd => 'Dodaj';

  @override
  String get homePhotographFirstMeal => 'Sfotografuj swój pierwszy posiłek';

  @override
  String get homeScanFood => 'Zeskanuj jedzenie';

  @override
  String get homeDeleteMealTitle => 'Usunąć posiłek?';

  @override
  String get homeDeleteMealConfirm => 'Tej operacji nie można cofnąć.';

  @override
  String get homeLoadingMealsError => 'Błąd ładowania posiłków.';

  @override
  String get waterTitle => 'Woda';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target szklanek';
  }

  @override
  String get macroProtein => 'Białko';

  @override
  String get macroCarbs => 'Węglowodany';

  @override
  String get macroFat => 'Tłuszcze';

  @override
  String get cameraAddMeal => 'Dodaj posiłek';

  @override
  String get cameraPhotoOrGallery =>
      'Zrób zdjęcie lub wybierz obraz swojego jedzenia';

  @override
  String get cameraPhotograph => 'Zrób zdjęcie';

  @override
  String get cameraOpenCamera => 'Otwórz aparat';

  @override
  String get cameraChooseGallery => 'Wybierz z galerii';

  @override
  String get cameraSelectExisting => 'Wybierz istniejące zdjęcie';

  @override
  String get cameraAnalyzing => 'Calora Ai analizuje...';

  @override
  String get cameraIdentifying => 'Rozpoznawanie produktów...';

  @override
  String get cameraCalculating => 'Obliczanie wartości odżywczych...';

  @override
  String get cameraAnalysisError => 'Błąd analizy:';

  @override
  String get analysisKilocalories => 'kilokalorie';

  @override
  String get analysisProtein => 'Białko';

  @override
  String get analysisCarbs => 'Węglowodany';

  @override
  String get analysisFat => 'Tłuszcze';

  @override
  String get analysisTipTitle => 'Wskazówka Calora Ai';

  @override
  String get analysisMealType => 'Typ posiłku';

  @override
  String get analysisAddToJournal => 'Dodaj do dziennika';

  @override
  String get analysisMealAdded => 'Posiłek dodany pomyślnie!';

  @override
  String get analysisModify => 'Edytuj';

  @override
  String get analysisRetakePhoto => 'Zrób zdjęcie ponownie';

  @override
  String get analysisUserNotAuth => 'Użytkownik niezalogowany';

  @override
  String get recipesTitle => 'Przepisy';

  @override
  String get recipesSearchPlaceholder => 'Szukaj przepisów...';

  @override
  String get recipesCategoryAll => 'Wszystkie';

  @override
  String get recipesCategoryBreakfast => 'Śniadanie';

  @override
  String get recipesCategoryLunch => 'Obiad';

  @override
  String get recipesCategoryDinner => 'Kolacja';

  @override
  String get recipesCategorySnack => 'Przekąska';

  @override
  String get recipesCategoryQuick => 'Szybkie';

  @override
  String get recipesCategoryVegetarian => 'Wegetariańskie';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Nie znaleziono przepisów';

  @override
  String get recipeNutritionPerServing => 'Wartość odżywcza na porcję';

  @override
  String get recipeIngredients => 'Składniki';

  @override
  String get recipePreparationSteps => 'Kroki przygotowania';

  @override
  String get recipeServing => 'porcja';

  @override
  String get recipeServings => 'porcji';

  @override
  String get recipeAddToJournalToday => 'Dodaj do dzisiejszego dziennika';

  @override
  String get recipeAddedToJournal => 'Dodano do dzisiejszego dziennika!';

  @override
  String get recipeMustBeAuth => 'Musisz być zalogowany/a';

  @override
  String get recipeAddedFromCollection =>
      'Przepis dodany z kolekcji Calora Ai.';

  @override
  String get addRecipeTitle => 'Dodaj przepis';

  @override
  String get addRecipeQuote => 'Nie tylko dla siebie się rodzimy';

  @override
  String get addRecipeRecipeName => 'Tytuł';

  @override
  String get addRecipeRecipeNameHint => 'Nazwa przepisu';

  @override
  String get addRecipePhoto => 'Zdjęcie';

  @override
  String get addRecipeChoosePhoto => 'Wybierz zdjęcie';

  @override
  String get addRecipeChangePhoto => 'Zmień zdjęcie';

  @override
  String get addRecipeIngredients => 'Składniki';

  @override
  String get addRecipeIngredient => 'Składnik';

  @override
  String get addRecipeQuantity => 'Ilość';

  @override
  String get addRecipeAddIngredient => 'Dodaj składnik';

  @override
  String get addRecipeSteps => 'Kroki przygotowania';

  @override
  String get addRecipeDescribeStep => 'Opisz krok...';

  @override
  String get addRecipeAddStep => 'Dodaj krok';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Czas przygotowania (min)';

  @override
  String get addRecipeServingsCount => 'Porcje';

  @override
  String get addRecipeCaloriesPerServing => 'Kalorie na porcję';

  @override
  String get addRecipeMacrosPerServing => 'Makroskładniki na porcję';

  @override
  String get addRecipeProteinG => 'Białko (g)';

  @override
  String get addRecipeCarbsG => 'Węglowodany (g)';

  @override
  String get addRecipeFatG => 'Tłuszcze (g)';

  @override
  String get addRecipeCategory => 'Kategoria';

  @override
  String get addRecipeSave => 'Zapisz przepis';

  @override
  String get addRecipeSuccess => 'Przepis dodany pomyślnie!';

  @override
  String get addRecipeError => 'Błąd zapisu. Spróbuj ponownie.';

  @override
  String get addRecipeAtLeastOneIngredient =>
      'Dodaj co najmniej jeden składnik.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Dodaj co najmniej jeden krok przygotowania.';

  @override
  String get addRecipeEnterTitle => 'Wpisz tytuł';

  @override
  String get addRecipeRequired => 'Wymagane';

  @override
  String get wellnessExercisesForYou => 'Ćwiczenia dla Ciebie';

  @override
  String get wellnessLongevityTips => 'Wskazówki na długie życie';

  @override
  String get wellnessLongevityScore => 'Twój wynik długowieczności';

  @override
  String get wellnessLongevityScoreDesc =>
      'Obliczono na podstawie serii dni, przestrzegania kalorii i ćwiczeń';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count dni z rzędu';
  }

  @override
  String get wellnessBodyRemodeling => 'Rekompozycja ciała';

  @override
  String get wellnessRecommendedExercises => 'Polecane ćwiczenia';

  @override
  String get wellnessRomeNotBuilt => 'Nie od razu Kraków zbudowano';

  @override
  String get exerciseStretchingName => 'Poranna rozciągka';

  @override
  String get exerciseStretchingDesc =>
      '10 minut rozciągania dla elastyczności i energii.';

  @override
  String get exerciseSquatsName => 'Przysiady';

  @override
  String get exerciseSquatsDesc =>
      '3 serie × 15 powtórzeń. Fundament silnego ciała.';

  @override
  String get exerciseGluteBridgeName => 'Mostek pośladkowy';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 serie × 20 powtórzeń. Doskonały do rekompozycji ciała.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 sekund. Silny korpus = elegancka postawa.';

  @override
  String get exercisePostMealWalkName => 'Spacer po posiłku';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minut lekkiego spaceru. Obniża cukier we krwi o 30%.';

  @override
  String get exerciseBreathingName => 'Oddychanie 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Wdech 4 s, zatrzymaj 7 s, wydech 8 s. Redukuje stres.';

  @override
  String get tipHydrationTitle => 'Poranne nawadnianie';

  @override
  String get tipHydrationDesc => 'Szklanka wody rano pobudza metabolizm.';

  @override
  String get tipHarvardPlateTitle => 'Talerz Harvarda';

  @override
  String get tipHarvardPlateDesc => '½ warzywa, ¼ białko, ¼ pełne ziarna.';

  @override
  String get tipPostMealWalkTitle => 'Spacer po posiłku';

  @override
  String get tipPostMealWalkDesc =>
      '15 minut spaceru obniża cukier we krwi o 30%.';

  @override
  String get tipSleepTitle => 'Sen 7–8 godzin';

  @override
  String get tipSleepDesc => 'Dobry sen jest fundamentem zdrowia.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Tłuste ryby 2–3 razy w tygodniu.';

  @override
  String get tipStressTitle => 'Stres i kortyzol';

  @override
  String get tipStressDesc =>
      'Medytacja obniża poziom kortyzolu i stanów zapalnych.';

  @override
  String get tipEatRainbowTitle => 'Jedz tęczę';

  @override
  String get tipEatRainbowDesc => 'Im bardziej kolorowe talerze, tym zdrowiej.';

  @override
  String get tipMuscleTitle => 'Mięśnie = długowieczność';

  @override
  String get tipMuscleDesc =>
      'Masa mięśniowa to najlepszy wskaźnik długowieczności.';

  @override
  String get tipSocialTitle => 'Relacje społeczne';

  @override
  String get tipSocialDesc => 'Zdrowe relacje społeczne wydłużają życie.';

  @override
  String get tipHydrationStudy =>
      'Odpowiednie nawodnienie jest niezbędne dla metabolizmu, regulacji temperatury ciała i funkcji organów. Nawet łagodne odwodnienie może zaburzyć wydajność poznawczą i fizyczną.';

  @override
  String get tipHarvardPlateStudy =>
      'Dieta bogata w warzywa (pół talerza), pełne ziarna i chude białko zmniejsza ryzyko chorób przewlekłych o 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Zaledwie 2-5 minut lekkiego spaceru po posiłkach znacząco zmniejsza skoki glukozy we krwi.';

  @override
  String get tipSleepStudy =>
      'Metaanaliza 1,3 miliona uczestników: 7-8 godzin snu wiąże się z najniższym ryzykiem śmiertelności.';

  @override
  String get tipOmega3Study =>
      'Regularne spożywanie kwasów omega-3 z ryb zmniejsza śmiertelność sercowo-naczyniową o 8%.';

  @override
  String get tipStressStudy =>
      'Przegląd systematyczny wykazuje, że medytacja uważności znacząco obniża poziom kortyzolu.';

  @override
  String get tipEatRainbowStudy =>
      'Spożywanie 5 zróżnicowanych porcji owoców i warzyw dziennie wiązało się z 13% niższą ogólną śmiertelnością.';

  @override
  String get tipMuscleStudy =>
      'Siła uścisku jest silniejszym predyktorem śmiertelności niż ciśnienie skurczowe.';

  @override
  String get tipSocialStudy =>
      'Metaanaliza 308 849 uczestników: silne relacje społeczne zwiększają szanse przeżycia o 50%.';

  @override
  String get wellnessTapToReadStudy => 'Dotknij, aby przeczytać badanie';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Badanie: $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Przeczytaj pełne badanie';

  @override
  String get profileActiveDays => 'Aktywne dni';

  @override
  String get profileMealsLogged => 'Zapisane posiłki';

  @override
  String get profileAverageCalories => 'Śr. kalorie';

  @override
  String get profileAchievements => 'Osiągnięcia';

  @override
  String get profileBadgeFirstStep => 'Pierwszy krok';

  @override
  String get profileBadge7Days => '7 dni z rzędu';

  @override
  String get profileBadge30Days => '30 dni';

  @override
  String get profileBadge50Meals => '50 zapisanych posiłków';

  @override
  String get profileBadgeFirstRecipe => 'Pierwszy przepis';

  @override
  String get profileBadge100Days => '100 dni';

  @override
  String get profileYourWeight => 'Twoja waga';

  @override
  String get profileNoRecordYet => 'Brak wpisów';

  @override
  String get profileAddWeight => 'Dodaj wagę';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Zapisz';

  @override
  String get profileWeeklyCalories => 'Tygodniowe kalorie';

  @override
  String get profileSettings => 'Ustawienia';

  @override
  String get profileDarkMode => 'Tryb ciemny';

  @override
  String get profileDarkModeAutomatic => 'Zmienia się automatycznie z systemem';

  @override
  String get profileNotifications => 'Powiadomienia';

  @override
  String get profileUnits => 'Jednostki';

  @override
  String get profileMetric => 'Metryczne';

  @override
  String get profileSignOut => 'Wyloguj się';

  @override
  String get profileLanguage => 'Język';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get commonError => 'Błąd';

  @override
  String get commonSave => 'Zapisz';

  @override
  String get commonMeal => 'Posiłek';

  @override
  String get commonExcellentChoice => 'Doskonały wybór!';

  @override
  String get proverbMensSana => 'W zdrowym ciele zdrowy duch';

  @override
  String get proverbNullaDies => 'Żaden dzień bez postępu';

  @override
  String get proverbGuttaCavat =>
      'Kropla drąży skałę, wytrwałość wygrywa z intensywnością';

  @override
  String get proverbFestinaLente =>
      'Śpiesz się powoli, wyniki przychodzą stopniowo';

  @override
  String get proverbFaberEst => 'Każdy jest kowalem własnego losu';

  @override
  String get proverbPerAspera => 'Przez trudy do gwiazd';

  @override
  String get proverbInMedio => 'Cnota leży w równowadze';

  @override
  String get proverbOmulSfinteste => 'Nadajesz wartość swoim nawykom';

  @override
  String get proverbGrijaDeAzi =>
      'Dzisiejsza troska zapobiega jutrzejszej szkodzie';

  @override
  String get proverbCineSeScola => 'Kto rano wstaje, temu Pan Bóg daje';

  @override
  String get proverbPicaturaMica => 'Mała kropla drąży wielki kamień';

  @override
  String get cameraAddFood => 'Dodaj jedzenie';

  @override
  String get cameraAddFoodDesc => 'Wybierz sposób dodania';

  @override
  String get cameraScanFood => 'Skanuj jedzenie';

  @override
  String get cameraScanFoodDesc => 'Zrób zdjęcie lub wybierz z galerii';

  @override
  String get cameraScanBarcode => 'Kod kreskowy';

  @override
  String get cameraScanBarcodeDesc => 'Zeskanuj kod kreskowy produktu';

  @override
  String get cameraScanLabel => 'Etykieta odżywcza';

  @override
  String get cameraScanLabelDesc => 'Zrób zdjęcie etykiety';

  @override
  String get cameraManualEntry => 'Wpis ręczny';

  @override
  String get cameraManualEntryDesc => 'Wpisz wartości odżywcze';

  @override
  String get cameraScanFridge => 'Skanuj lodówkę';

  @override
  String get cameraScanFridgeDesc => 'Odkryj przepisy ze składników';

  @override
  String get manualEntryTitle => 'Dodaj ręcznie';

  @override
  String get manualEntryFoodName => 'Nazwa produktu';

  @override
  String get manualEntryFoodNameHint => 'np. Pierś z kurczaka';

  @override
  String get manualEntryEstimate => 'Oszacuj z AI';

  @override
  String get manualEntryEstimating => 'Szacowanie wartości...';

  @override
  String get manualEntryEstimated => 'Wartości oszacowane przez AI';

  @override
  String get manualEntryOrManual => 'lub wypełnij ręcznie';

  @override
  String get manualEntryCalories => 'Kalorie (kcal)';

  @override
  String get manualEntryProtein => 'Białko (g)';

  @override
  String get manualEntryCarbs => 'Węglowodany (g)';

  @override
  String get manualEntryFat => 'Tłuszcze (g)';

  @override
  String get manualEntryQuantity => 'Ilość';

  @override
  String get manualEntryQuantityHint => 'np. 200g, 1 sztuka';

  @override
  String get manualEntryAdd => 'Dodaj do dziennika';

  @override
  String get manualEntrySuccess => 'Jedzenie dodane pomyślnie!';

  @override
  String get manualEntryRequiredField => 'Pole wymagane';

  @override
  String get manualEntryInvalidNumber => 'Podaj prawidłową liczbę';

  @override
  String get manualEntryNegativeError => 'Nie może być ujemne';

  @override
  String get manualEntryHighCalorieWarning => 'Powyżej 2000 kcal na posiłek';

  @override
  String get wellnessScoreStreak => 'Seria';

  @override
  String get wellnessScoreExercises => 'Ćwiczenia';

  @override
  String get wellnessScoreNutrition => 'Żywienie';

  @override
  String get wellnessScoreConsistency => 'Regularność';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points punktów';
  }

  @override
  String get wellnessProfileError => 'Błąd ładowania profilu.';

  @override
  String get barcodeTitle => 'Skanuj kod kreskowy';

  @override
  String get barcodePointCamera => 'Skieruj aparat na kod kreskowy';

  @override
  String get barcodeProductNotFound => 'Nie znaleziono produktu';

  @override
  String get barcodeProductNotFoundDesc =>
      'Ten produkt nie znajduje się w bazie danych';

  @override
  String get barcodeTryAgain => 'Spróbuj ponownie';

  @override
  String get barcodeAddToJournal => 'Dodaj do dziennika';

  @override
  String get barcodeNutritionPer100g => 'Wartości odżywcze na 100g';

  @override
  String get barcodeServingSize => 'Wielkość porcji';

  @override
  String get barcodeNoNutrition =>
      'Informacje o wartościach odżywczych niedostępne';

  @override
  String get barcodeProductAdded => 'Produkt dodany pomyślnie!';

  @override
  String get barcodeServings => 'Porcje';

  @override
  String get labelScanTitle => 'Skanuj etykietę';

  @override
  String get labelScanDesc => 'Zrób zdjęcie etykiety odżywczej';

  @override
  String get labelAnalyzing => 'Odczytywanie etykiety odżywczej...';

  @override
  String get fridgeScanTitle => 'Skanuj lodówkę';

  @override
  String get fridgeScanDesc => 'Zrób zdjęcie zawartości lodówki';

  @override
  String get fridgeAnalyzing => 'Analizowanie zawartości lodówki...';

  @override
  String get fridgeIdentifying => 'Identyfikowanie składników...';

  @override
  String get fridgeFindingRecipes => 'Szukanie pasujących przepisów...';

  @override
  String get fridgeIngredientsFound => 'Znalezione składniki';

  @override
  String get fridgeSuggestedRecipes => 'Proponowane przepisy';

  @override
  String get fridgeNoRecipesFound => 'Nie znaleziono pasujących przepisów';

  @override
  String get fridgeCookThis => 'Ugotuj to';

  @override
  String fridgeServings(int count) {
    return '$count porcji';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Wybierz język';

  @override
  String get languageSelectionContinue => 'Dalej';

  @override
  String get recipeCatBreakfast => 'Śniadanie';

  @override
  String get recipeCatLunch => 'Obiad';

  @override
  String get recipeCatDinner => 'Kolacja';

  @override
  String get recipeCatSnack => 'Przekąska';

  @override
  String get recipeByAuthor => 'autor';

  @override
  String get recipeDetailError => 'Błąd';

  @override
  String get recipeTitle_local_1 => 'Omlet z Warzywami';

  @override
  String get recipeCat_local_1 => 'Śniadanie';

  @override
  String get recipeIng_local_1_0 => 'Jajka';

  @override
  String get recipeIngQty_local_1_0 => '3 szt';

  @override
  String get recipeIng_local_1_1 => 'Czerwona papryka';

  @override
  String get recipeIngQty_local_1_1 => '½ szt';

  @override
  String get recipeIng_local_1_2 => 'Pomidorki koktajlowe';

  @override
  String get recipeIngQty_local_1_2 => '5 szt';

  @override
  String get recipeIng_local_1_3 => 'Szczypiorek';

  @override
  String get recipeIngQty_local_1_3 => '2 łodygi';

  @override
  String get recipeIng_local_1_4 => 'Ser feta';

  @override
  String get recipeIngQty_local_1_4 => '30g';

  @override
  String get recipeIng_local_1_5 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_1_5 => '1 łyżka';

  @override
  String get recipeIng_local_1_6 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_1_6 => 'do smaku';

  @override
  String get recipeStep_local_1_0 =>
      'Roztrzep jajka w misce ze szczyptą soli i pieprzu.';

  @override
  String get recipeStep_local_1_1 =>
      'Pokrój paprykę i pomidorki w drobną kostkę, szczypiorek w cienkie krążki.';

  @override
  String get recipeStep_local_1_2 =>
      'Rozgrzej oliwę na patelni nieprzywierającej na średnim ogniu.';

  @override
  String get recipeStep_local_1_3 =>
      'Wlej roztrzepane jajka i pozwól im się ściąć przez 1-2 minuty.';

  @override
  String get recipeStep_local_1_4 =>
      'Dodaj warzywa i pokruszoną fetę, złóż omlet i smaż jeszcze 2 minuty.';

  @override
  String get recipeTitle_local_2 => 'Grillowany Filet z Kurczaka';

  @override
  String get recipeCat_local_2 => 'Obiad';

  @override
  String get recipeIng_local_2_0 => 'Filet z kurczaka';

  @override
  String get recipeIngQty_local_2_0 => '200g';

  @override
  String get recipeIng_local_2_1 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_2_1 => '1 łyżka';

  @override
  String get recipeIng_local_2_2 => 'Czosnek';

  @override
  String get recipeIngQty_local_2_2 => '2 ząbki';

  @override
  String get recipeIng_local_2_3 => 'Cytryna';

  @override
  String get recipeIngQty_local_2_3 => '½ szt';

  @override
  String get recipeIng_local_2_4 => 'Suszone oregano';

  @override
  String get recipeIngQty_local_2_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_2_5 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_2_5 => 'do smaku';

  @override
  String get recipeIng_local_2_6 => 'Mix sałat';

  @override
  String get recipeIngQty_local_2_6 => 'do podania';

  @override
  String get recipeStep_local_2_0 =>
      'Zamarynuj filet z kurczaka w oliwie, wyciśniętym czosnku, soku z cytryny, oregano, soli i pieprzu na 10 minut.';

  @override
  String get recipeStep_local_2_1 =>
      'Rozgrzej grill lub patelnię grillową na dużym ogniu.';

  @override
  String get recipeStep_local_2_2 =>
      'Smaż kurczaka 5-6 minut z każdej strony, aż pojawią się złote paski.';

  @override
  String get recipeStep_local_2_3 =>
      'Pozwól mięsu odpocząć 3 minuty przed krojeniem.';

  @override
  String get recipeStep_local_2_4 =>
      'Podawaj pokrojony na łóżku z sałatek z ćwiartką cytryny.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Śniadanie';

  @override
  String get recipeIng_local_3_0 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_3_0 => '60g';

  @override
  String get recipeIng_local_3_1 => 'Mleko migdałowe';

  @override
  String get recipeIngQty_local_3_1 => '150ml';

  @override
  String get recipeIng_local_3_2 => 'Jogurt grecki';

  @override
  String get recipeIngQty_local_3_2 => '50g';

  @override
  String get recipeIng_local_3_3 => 'Nasiona chia';

  @override
  String get recipeIngQty_local_3_3 => '1 łyżka';

  @override
  String get recipeIng_local_3_4 => 'Miód';

  @override
  String get recipeIngQty_local_3_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_3_5 => 'Owoce leśne';

  @override
  String get recipeIngQty_local_3_5 => '50g';

  @override
  String get recipeIng_local_3_6 => 'Banan';

  @override
  String get recipeIngQty_local_3_6 => '½ szt';

  @override
  String get recipeStep_local_3_0 =>
      'Wymieszaj płatki owsiane, mleko migdałowe, jogurt i nasiona chia w słoiku.';

  @override
  String get recipeStep_local_3_1 => 'Dodaj miód i dobrze wymieszaj.';

  @override
  String get recipeStep_local_3_2 =>
      'Przykryj i wstaw do lodówki na noc (minimum 6 godzin).';

  @override
  String get recipeStep_local_3_3 => 'Rano dodaj plastry banana i owoce leśne.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Śniadanie';

  @override
  String get recipeIng_local_4_0 => 'Mrożony banan';

  @override
  String get recipeIngQty_local_4_0 => '1 szt';

  @override
  String get recipeIng_local_4_1 => 'Mrożone owoce leśne';

  @override
  String get recipeIngQty_local_4_1 => '100g';

  @override
  String get recipeIng_local_4_2 => 'Mleko kokosowe';

  @override
  String get recipeIngQty_local_4_2 => '80ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30g';

  @override
  String get recipeIng_local_4_4 => 'Siemię lniane';

  @override
  String get recipeIngQty_local_4_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ szt';

  @override
  String get recipeStep_local_4_0 =>
      'Zblenduj mrożonego banana, owoce leśne i mleko kokosowe na gęsty krem.';

  @override
  String get recipeStep_local_4_1 => 'Przelej do miski.';

  @override
  String get recipeStep_local_4_2 =>
      'Udekoruj granolą, plasterkami kiwi i siemieniem lnianym.';

  @override
  String get recipeTitle_local_5 => 'Avocado Toast';

  @override
  String get recipeCat_local_5 => 'Śniadanie';

  @override
  String get recipeIng_local_5_0 => 'Chleb pełnoziarnisty';

  @override
  String get recipeIngQty_local_5_0 => '2 kromki';

  @override
  String get recipeIng_local_5_1 => 'Dojrzałe awokado';

  @override
  String get recipeIngQty_local_5_1 => '1 szt';

  @override
  String get recipeIng_local_5_2 => 'Cytryna';

  @override
  String get recipeIngQty_local_5_2 => 'kilka kropli';

  @override
  String get recipeIng_local_5_3 => 'Pomidorki koktajlowe';

  @override
  String get recipeIngQty_local_5_3 => '4 szt';

  @override
  String get recipeIng_local_5_4 => 'Płatki chili';

  @override
  String get recipeIngQty_local_5_4 => 'opcjonalnie';

  @override
  String get recipeIng_local_5_5 => 'Sól morska';

  @override
  String get recipeIngQty_local_5_5 => 'szczypta';

  @override
  String get recipeStep_local_5_0 =>
      'Opiecz kromki chleba pełnoziarnistego do chrupkości.';

  @override
  String get recipeStep_local_5_1 =>
      'Obierz awokado i rozgnieć widelcem, dodaj sok z cytryny i sól.';

  @override
  String get recipeStep_local_5_2 =>
      'Rozsmaruj pastę z awokado na opieczonom chlebie.';

  @override
  String get recipeStep_local_5_3 =>
      'Udekoruj pomidorkami przekrojonymi na pół i płatkami chili.';

  @override
  String get recipeTitle_local_6 => 'Sałatka Grecka';

  @override
  String get recipeCat_local_6 => 'Obiad';

  @override
  String get recipeIng_local_6_0 => 'Ogórek';

  @override
  String get recipeIngQty_local_6_0 => '1 szt';

  @override
  String get recipeIng_local_6_1 => 'Pomidory';

  @override
  String get recipeIngQty_local_6_1 => '2 szt';

  @override
  String get recipeIng_local_6_2 => 'Zielona papryka';

  @override
  String get recipeIngQty_local_6_2 => '1 szt';

  @override
  String get recipeIng_local_6_3 => 'Czerwona cebula';

  @override
  String get recipeIngQty_local_6_3 => '½ szt';

  @override
  String get recipeIng_local_6_4 => 'Oliwki Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50g';

  @override
  String get recipeIng_local_6_5 => 'Ser feta';

  @override
  String get recipeIngQty_local_6_5 => '80g';

  @override
  String get recipeIng_local_6_6 => 'Oliwa z oliwek extra virgin';

  @override
  String get recipeIngQty_local_6_6 => '2 łyżki';

  @override
  String get recipeIng_local_6_7 => 'Suszone oregano';

  @override
  String get recipeIngQty_local_6_7 => '½ łyżeczki';

  @override
  String get recipeStep_local_6_0 =>
      'Pokrój ogórek, pomidory i paprykę na duże kawałki.';

  @override
  String get recipeStep_local_6_1 =>
      'Pokrój czerwoną cebulę w cienkie półksiężyce.';

  @override
  String get recipeStep_local_6_2 =>
      'Połącz warzywa w dużej misce, dodaj oliwki.';

  @override
  String get recipeStep_local_6_3 =>
      'Ułóż fetę na wierzchu (w całości lub pokruszoną).';

  @override
  String get recipeStep_local_6_4 => 'Polej oliwą i posyp oregano.';

  @override
  String get recipeTitle_local_7 => 'Makaron z Tuńczykiem';

  @override
  String get recipeCat_local_7 => 'Kolacja';

  @override
  String get recipeIng_local_7_0 => 'Penne pełnoziarniste';

  @override
  String get recipeIngQty_local_7_0 => '100g';

  @override
  String get recipeIng_local_7_1 => 'Tuńczyk w wodzie (puszka)';

  @override
  String get recipeIngQty_local_7_1 => '1 puszka';

  @override
  String get recipeIng_local_7_2 => 'Pomidorki koktajlowe';

  @override
  String get recipeIngQty_local_7_2 => '8 szt';

  @override
  String get recipeIng_local_7_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_7_3 => '2 ząbki';

  @override
  String get recipeIng_local_7_4 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_7_4 => '1 łyżka';

  @override
  String get recipeIng_local_7_5 => 'Świeża bazylia';

  @override
  String get recipeIngQty_local_7_5 => 'kilka listków';

  @override
  String get recipeIng_local_7_6 => 'Parmezan';

  @override
  String get recipeIngQty_local_7_6 => '15g';

  @override
  String get recipeStep_local_7_0 =>
      'Ugotuj makaron zgodnie z instrukcją na opakowaniu.';

  @override
  String get recipeStep_local_7_1 =>
      'Odcedź i zachowaj 50 ml wody z gotowania.';

  @override
  String get recipeStep_local_7_2 =>
      'Na dużej patelni podsmaż czosnek na oliwie przez 30 sekund.';

  @override
  String get recipeStep_local_7_3 =>
      'Dodaj pomidorki przekrojone na pół i smaż 3-4 minuty.';

  @override
  String get recipeStep_local_7_4 =>
      'Dodaj odcedzonego tuńczyka i ugotowany makaron plus odrobinę wody z gotowania.';

  @override
  String get recipeTitle_local_8 => 'Krem z Pomidorów';

  @override
  String get recipeCat_local_8 => 'Obiad';

  @override
  String get recipeIng_local_8_0 => 'Pomidory z puszki';

  @override
  String get recipeIngQty_local_8_0 => '400g';

  @override
  String get recipeIng_local_8_1 => 'Cebula';

  @override
  String get recipeIngQty_local_8_1 => '1 szt';

  @override
  String get recipeIng_local_8_2 => 'Czosnek';

  @override
  String get recipeIngQty_local_8_2 => '3 ząbki';

  @override
  String get recipeIng_local_8_3 => 'Bulion warzywny';

  @override
  String get recipeIngQty_local_8_3 => '200ml';

  @override
  String get recipeIng_local_8_4 => 'Śmietanka do gotowania';

  @override
  String get recipeIngQty_local_8_4 => '50ml';

  @override
  String get recipeIng_local_8_5 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_8_5 => '1 łyżka';

  @override
  String get recipeIng_local_8_6 => 'Suszona bazylia';

  @override
  String get recipeIngQty_local_8_6 => '1 łyżeczka';

  @override
  String get recipeIng_local_8_7 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_8_7 => 'do smaku';

  @override
  String get recipeStep_local_8_0 =>
      'Podsmaż pokrojoną cebulę i czosnek na oliwie przez 3-4 minuty.';

  @override
  String get recipeStep_local_8_1 =>
      'Dodaj pomidory z puszki, bulion i bazylię.';

  @override
  String get recipeStep_local_8_2 => 'Gotuj na wolnym ogniu 15 minut.';

  @override
  String get recipeStep_local_8_3 =>
      'Zblenduj wszystko blenderem ręcznym na gładki krem.';

  @override
  String get recipeStep_local_8_4 =>
      'Dodaj śmietankę, wymieszaj i dopraw solą i pieprzem.';

  @override
  String get recipeTitle_local_9 => 'Łosoś z Grilla';

  @override
  String get recipeCat_local_9 => 'Kolacja';

  @override
  String get recipeIng_local_9_0 => 'Filet z łososia';

  @override
  String get recipeIngQty_local_9_0 => '180g';

  @override
  String get recipeIng_local_9_1 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_9_1 => '1 łyżka';

  @override
  String get recipeIng_local_9_2 => 'Cytryna';

  @override
  String get recipeIngQty_local_9_2 => '1 szt';

  @override
  String get recipeIng_local_9_3 => 'Świeży koperek';

  @override
  String get recipeIngQty_local_9_3 => '2 łyżki';

  @override
  String get recipeIng_local_9_4 => 'Szparagi';

  @override
  String get recipeIngQty_local_9_4 => '100g';

  @override
  String get recipeIng_local_9_5 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_9_5 => 'do smaku';

  @override
  String get recipeStep_local_9_0 =>
      'Przypraw filet z łososia solą, pieprzem i sokiem z cytryny.';

  @override
  String get recipeStep_local_9_1 => 'Rozgrzej grill na dużym ogniu.';

  @override
  String get recipeStep_local_9_2 => 'Posmaruj łososia oliwą.';

  @override
  String get recipeStep_local_9_3 =>
      'Grilluj łososia skórą do dołu przez 4 minuty, obróć i grilluj jeszcze 3 minuty.';

  @override
  String get recipeStep_local_9_4 =>
      'W międzyczasie grilluj szparagi posmarowane oliwą 3-4 minuty.';

  @override
  String get recipeTitle_local_10 => 'Sałatka Cezar';

  @override
  String get recipeCat_local_10 => 'Obiad';

  @override
  String get recipeIng_local_10_0 => 'Sałata rzymska';

  @override
  String get recipeIngQty_local_10_0 => '1 duża';

  @override
  String get recipeIng_local_10_1 => 'Grillowany filet z kurczaka';

  @override
  String get recipeIngQty_local_10_1 => '120g';

  @override
  String get recipeIng_local_10_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_10_2 => '30g';

  @override
  String get recipeIng_local_10_3 => 'Grzanki';

  @override
  String get recipeIngQty_local_10_3 => '30g';

  @override
  String get recipeIng_local_10_4 => 'Sos Cezar';

  @override
  String get recipeIngQty_local_10_4 => '2 łyżki';

  @override
  String get recipeIng_local_10_5 => 'Cytryna';

  @override
  String get recipeIngQty_local_10_5 => 'kilka kropli';

  @override
  String get recipeStep_local_10_0 =>
      'Umyj i porwij liście sałaty rzymskiej na duże kawałki.';

  @override
  String get recipeStep_local_10_1 =>
      'Pokrój ugotowany filet z kurczaka w cienkie paski.';

  @override
  String get recipeStep_local_10_2 => 'Wymieszaj sałatę z sosem Cezar.';

  @override
  String get recipeStep_local_10_3 =>
      'Na wierzch ułóż kurczaka, grzanki i tarty parmezan.';

  @override
  String get recipeStep_local_10_4 =>
      'Skrop kilkoma kroplami cytryny i podawaj natychmiast.';

  @override
  String get recipeTitle_local_11 => 'Polenta z Serem';

  @override
  String get recipeCat_local_11 => 'Kolacja';

  @override
  String get recipeIng_local_11_0 => 'Mąka kukurydziana';

  @override
  String get recipeIngQty_local_11_0 => '100g';

  @override
  String get recipeIng_local_11_1 => 'Woda';

  @override
  String get recipeIngQty_local_11_1 => '400ml';

  @override
  String get recipeIng_local_11_2 => 'Ser telemea';

  @override
  String get recipeIngQty_local_11_2 => '80g';

  @override
  String get recipeIng_local_11_3 => 'Śmietana';

  @override
  String get recipeIngQty_local_11_3 => '50g';

  @override
  String get recipeIng_local_11_4 => 'Masło';

  @override
  String get recipeIngQty_local_11_4 => '15g';

  @override
  String get recipeIng_local_11_5 => 'Sól';

  @override
  String get recipeIngQty_local_11_5 => '½ łyżeczki';

  @override
  String get recipeStep_local_11_0 => 'Zagotuj osoloną wodę w garnku.';

  @override
  String get recipeStep_local_11_1 =>
      'Gdy się zagotuje, stopniowo wsypuj mąkę kukurydzianą, ciągle mieszając.';

  @override
  String get recipeStep_local_11_2 =>
      'Gotuj na małym ogniu 20 minut, od czasu do czasu mieszając.';

  @override
  String get recipeStep_local_11_3 =>
      'Podawaj gorącą polentę z pokruszonym serem telemea, śmietaną i kawałkiem masła na wierzchu.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Obiad';

  @override
  String get recipeIng_local_12_0 => 'Brązowy ryż';

  @override
  String get recipeIngQty_local_12_0 => '80g (suchy)';

  @override
  String get recipeIng_local_12_1 => 'Ciecierzyca z puszki';

  @override
  String get recipeIngQty_local_12_1 => '100g';

  @override
  String get recipeIng_local_12_2 => 'Awokado';

  @override
  String get recipeIngQty_local_12_2 => '½ szt';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50g';

  @override
  String get recipeIng_local_12_4 => 'Marchewka';

  @override
  String get recipeIngQty_local_12_4 => '1 szt';

  @override
  String get recipeIng_local_12_5 => 'Czerwona kapusta';

  @override
  String get recipeIngQty_local_12_5 => '50g';

  @override
  String get recipeIng_local_12_6 => 'Sos tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 łyżki';

  @override
  String get recipeIng_local_12_7 => 'Sezam';

  @override
  String get recipeIngQty_local_12_7 => '1 łyżeczka';

  @override
  String get recipeStep_local_12_0 =>
      'Ugotuj brązowy ryż zgodnie z instrukcją na opakowaniu.';

  @override
  String get recipeStep_local_12_1 =>
      'Zetrzyj marchewkę i pokrój czerwoną kapustę w cienkie paski.';

  @override
  String get recipeStep_local_12_2 => 'Pokrój awokado w plastry.';

  @override
  String get recipeStep_local_12_3 =>
      'Podgrzej ciecierzycę na patelni ze szczyptą papryki i soli przez 3 minuty.';

  @override
  String get recipeStep_local_12_4 =>
      'Ułóż wszystko w misce: ryż, ciecierzyca, awokado, edamame, marchewka, kapusta.';

  @override
  String get recipeTitle_local_13 => 'Naleśniki Proteinowe';

  @override
  String get recipeCat_local_13 => 'Śniadanie';

  @override
  String get recipeIng_local_13_0 => 'Dojrzały banan';

  @override
  String get recipeIngQty_local_13_0 => '1 szt';

  @override
  String get recipeIng_local_13_1 => 'Jajka';

  @override
  String get recipeIngQty_local_13_1 => '2 szt';

  @override
  String get recipeIng_local_13_2 => 'Białko serwatkowe waniliowe';

  @override
  String get recipeIngQty_local_13_2 => '30g';

  @override
  String get recipeIng_local_13_3 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_13_3 => '30g';

  @override
  String get recipeIng_local_13_4 => 'Soda oczyszczona';

  @override
  String get recipeIngQty_local_13_4 => 'szczypta';

  @override
  String get recipeIng_local_13_5 => 'Owoce leśne';

  @override
  String get recipeIngQty_local_13_5 => 'na wierzch';

  @override
  String get recipeIng_local_13_6 => 'Syrop klonowy';

  @override
  String get recipeIngQty_local_13_6 => '1 łyżeczka';

  @override
  String get recipeStep_local_13_0 =>
      'Zblenduj banana, jajka, białko, płatki owsiane i sodę na gładkie ciasto.';

  @override
  String get recipeStep_local_13_1 =>
      'Rozgrzej patelnię nieprzywierającą na średnio-niskim ogniu.';

  @override
  String get recipeStep_local_13_2 =>
      'Nakładaj po około 2 łyżki ciasta na każdego naleśnika.';

  @override
  String get recipeStep_local_13_3 =>
      'Smaż 2 minuty z jednej strony (aż pojawią się bąbelki), obróć na 1 minutę.';

  @override
  String get recipeStep_local_13_4 =>
      'Podawaj ułożone w stos z owocami leśnymi i odrobiną syropu klonowego.';

  @override
  String get recipeTitle_local_14 => 'Wrap z Kurczakiem';

  @override
  String get recipeCat_local_14 => 'Obiad';

  @override
  String get recipeIng_local_14_0 => 'Tortilla pełnoziarnista';

  @override
  String get recipeIngQty_local_14_0 => '1 duża';

  @override
  String get recipeIng_local_14_1 => 'Gotowany filet z kurczaka';

  @override
  String get recipeIngQty_local_14_1 => '120g';

  @override
  String get recipeIng_local_14_2 => 'Sałata lodowa';

  @override
  String get recipeIngQty_local_14_2 => '2 liście';

  @override
  String get recipeIng_local_14_3 => 'Pomidor';

  @override
  String get recipeIngQty_local_14_3 => '½ szt';

  @override
  String get recipeIng_local_14_4 => 'Jogurt grecki';

  @override
  String get recipeIngQty_local_14_4 => '2 łyżki';

  @override
  String get recipeIng_local_14_5 => 'Musztarda Dijon';

  @override
  String get recipeIngQty_local_14_5 => '1 łyżeczka';

  @override
  String get recipeIng_local_14_6 => 'Kukurydza konserwowa';

  @override
  String get recipeIngQty_local_14_6 => '30g';

  @override
  String get recipeStep_local_14_0 =>
      'Wymieszaj jogurt z musztardą na dressing.';

  @override
  String get recipeStep_local_14_1 => 'Rozsmaruj dressing na tortilli.';

  @override
  String get recipeStep_local_14_2 =>
      'Dodaj porwaną sałatę, pokrojonego kurczaka, pokrojone pomidory i kukurydzę.';

  @override
  String get recipeStep_local_14_3 =>
      'Zwiń tortillę ciasno, najpierw zaginając boki.';

  @override
  String get recipeStep_local_14_4 =>
      'Przekrój po przekątnej na pół i podawaj.';

  @override
  String get recipeTitle_local_15 => 'Bowl z Quinoa';

  @override
  String get recipeCat_local_15 => 'Kolacja';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80g (sucha)';

  @override
  String get recipeIng_local_15_1 => 'Batat';

  @override
  String get recipeIngQty_local_15_1 => '1 średni';

  @override
  String get recipeIng_local_15_2 => 'Świeży szpinak';

  @override
  String get recipeIngQty_local_15_2 => '50g';

  @override
  String get recipeIng_local_15_3 => 'Ciecierzyca z puszki';

  @override
  String get recipeIngQty_local_15_3 => '80g';

  @override
  String get recipeIng_local_15_4 => 'Suszone pomidory';

  @override
  String get recipeIngQty_local_15_4 => '30g';

  @override
  String get recipeIng_local_15_5 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_15_5 => '1 łyżka';

  @override
  String get recipeIng_local_15_6 => 'Cytryna';

  @override
  String get recipeIngQty_local_15_6 => '½ szt';

  @override
  String get recipeIng_local_15_7 => 'Pestki dyni';

  @override
  String get recipeIngQty_local_15_7 => '1 łyżka';

  @override
  String get recipeStep_local_15_0 =>
      'Ugotuj quinoę zgodnie z instrukcją (zazwyczaj 15 minut w podwójnej ilości wody).';

  @override
  String get recipeStep_local_15_1 =>
      'Pokrój batata w kostkę i piecz w 200°C przez 15 minut z odrobiną oliwy.';

  @override
  String get recipeStep_local_15_2 =>
      'Podgrzej ciecierzycę na patelni ze szczyptą papryki.';

  @override
  String get recipeStep_local_15_3 =>
      'Ułóż w misce: quinoa, batat, szpinak, ciecierzyca, suszone pomidory.';

  @override
  String get recipeStep_local_15_4 =>
      'Polej oliwą i sokiem z cytryny, posyp pestkami dyni.';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'Wskaźnik masy ciała';

  @override
  String get profileBmiUnderweight => 'Niedowaga';

  @override
  String get profileBmiNormal => 'Prawidłowe';

  @override
  String get profileBmiOverweight => 'Nadwaga';

  @override
  String get profileBmiObese => 'Otyłość';

  @override
  String get homeLongevityScore => 'Wynik długowieczności';

  @override
  String homeBiologicalAge(int age) {
    return 'Twoje ciało ma $age lat';
  }

  @override
  String get homeLongevityMotivationHigh => 'Doskonale! Tak trzymaj!';

  @override
  String get homeLongevityMotivationMedium => 'Dobry postęp, tak trzymaj!';

  @override
  String get homeLongevityMotivationLow => 'Każdy krok się liczy!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Dodajesz $years lat do swojego życia';
  }

  @override
  String homeStreakDays(int count) {
    return '$count dni';
  }

  @override
  String get profileBadge200Meals => '200 posiłków';

  @override
  String get profileBadge365Days => '365 dni';

  @override
  String get profileBadgeHealthyBmi => 'Zdrowe BMI';

  @override
  String get wellnessAiGuidance => 'Spersonalizowane wskazówki';

  @override
  String get aiGuidanceLowCalories =>
      'Nie zjadłeś/aś dziś wystarczająco. Nie zapomnij nakarmić swojego ciała!';

  @override
  String get aiGuidanceHighCalories =>
      'Trochę przekroczyłeś/aś cel. Jutro jest nowy dzień!';

  @override
  String get aiGuidanceGoodCalories =>
      'Doskonale! Jesteś dziś na dobrej drodze z kaloriami.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count dni z rzędu! Twoje nawyki budują długowieczność.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Wszystkie ćwiczenia ukończone! Twój wynik długowieczności rośnie.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Masz jeszcze ćwiczenia do zrobienia dziś. Każdy ruch się liczy!';

  @override
  String get aiGuidanceHydration =>
      'Nie zapomnij o wodzie! Nawodnienie to klucz do energii.';

  @override
  String get aiGuidanceWalk =>
      '15-minutowy spacer po jedzeniu obniża poziom cukru we krwi o 30%.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Hasło';

  @override
  String get languageSelectionSubtitle =>
      'Możesz to zmienić później w ustawieniach';

  @override
  String get offlineBanner => 'Brak połączenia z internetem';

  @override
  String get onboardingDietaryTitle => 'Preferencje żywieniowe?';

  @override
  String get onboardingDietarySubtitle =>
      'Dostosujemy przepisy i wskazówki dla Ciebie';

  @override
  String get onboardingDietaryNone => 'Bez ograniczeń';

  @override
  String get onboardingDietaryVegetarian => 'Wegetarianin';

  @override
  String get onboardingDietaryVegan => 'Weganin';

  @override
  String get onboardingDietaryPescatarian => 'Peskatarianin';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Dzienny cel wodny';

  @override
  String get onboardingWaterSubtitle => 'Ile szklanek wody dziennie?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count szklanek';
  }

  @override
  String get onboardingMealsTitle => 'Posiłki dziennie';

  @override
  String get onboardingMealsSubtitle => 'Ile posiłków zazwyczaj jesz?';

  @override
  String onboardingMealsCount(int count) {
    return '$count posiłków';
  }

  @override
  String get onboardingNotifTitle => 'Nie zwalniaj';

  @override
  String get onboardingNotifSubtitle =>
      'Otrzymuj delikatne przypomnienia o posiłkach, wodzie i ćwiczeniach';

  @override
  String get onboardingNotifEnable => 'Włącz powiadomienia';

  @override
  String get onboardingNotifSkip => 'Może później';

  @override
  String get recipeTitle_local_16 => 'Gołąbki (Kwaśna Kapusta)';

  @override
  String get recipeCat_local_16 => 'Kolacja';

  @override
  String get recipeIng_local_16_0 => 'Liście kiszonej kapusty';

  @override
  String get recipeIngQty_local_16_0 => '8 szt';

  @override
  String get recipeIng_local_16_1 => 'Mięso mielone mieszane';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Ryż';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Cebula';

  @override
  String get recipeIngQty_local_16_3 => '1 szt';

  @override
  String get recipeIng_local_16_4 => 'Koncentrat pomidorowy';

  @override
  String get recipeIngQty_local_16_4 => '2 łyżki';

  @override
  String get recipeIng_local_16_5 => 'Śmietana';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_16_6 => 'do smaku';

  @override
  String get recipeStep_local_16_0 =>
      'Przygotuj farsz mieszając mięso mielone z ugotowanym ryżem, drobno pokrojoną cebulą, solą i pieprzem.';

  @override
  String get recipeStep_local_16_1 =>
      'Na każdy liść kapusty nałóż łyżkę farszu i zwiń ciasno, podwijając końce.';

  @override
  String get recipeStep_local_16_2 =>
      'Ułóż gołąbki w ciężkim garnku, pomiędzy warstwami dodając koncentrat pomidorowy rozpuszczony w wodzie.';

  @override
  String get recipeStep_local_16_3 =>
      'Przykryj i gotuj na wolnym ogniu przez 2 godziny, okresowo sprawdzając poziom płynu.';

  @override
  String get recipeStep_local_16_4 => 'Podawaj gorące ze śmietaną na wierzchu.';

  @override
  String get recipeTitle_local_17 => 'Flaczki (Zupa z Flaków)';

  @override
  String get recipeCat_local_17 => 'Obiad';

  @override
  String get recipeIng_local_17_0 => 'Flaki wołowe';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Cebula';

  @override
  String get recipeIngQty_local_17_1 => '1 szt';

  @override
  String get recipeIng_local_17_2 => 'Marchewka';

  @override
  String get recipeIngQty_local_17_2 => '1 szt';

  @override
  String get recipeIng_local_17_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_17_3 => '4 ząbki';

  @override
  String get recipeIng_local_17_4 => 'Śmietana';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Żółtka jajek';

  @override
  String get recipeIngQty_local_17_5 => '2 szt';

  @override
  String get recipeIng_local_17_6 => 'Ocet';

  @override
  String get recipeIngQty_local_17_6 => '2 łyżki';

  @override
  String get recipeIng_local_17_7 => 'Papryczki ostre';

  @override
  String get recipeIngQty_local_17_7 => 'do smaku';

  @override
  String get recipeStep_local_17_0 =>
      'Ugotuj oczyszczone flaki w osolonej wodzie przez 2-3 godziny do miękkości.';

  @override
  String get recipeStep_local_17_1 => 'Pokrój ugotowane flaki w cienkie paski.';

  @override
  String get recipeStep_local_17_2 =>
      'Podsmaż pokrojoną cebulę i startą marchewkę, dodaj do bulionu z flaków.';

  @override
  String get recipeStep_local_17_3 =>
      'Gotuj 15 minut, następnie dodaj paski flaków.';

  @override
  String get recipeStep_local_17_4 =>
      'Wymieszaj żółtka ze śmietaną i octem, zahartuj gorącym bulionem, a następnie wlej do zupy.';

  @override
  String get recipeStep_local_17_5 =>
      'Podawaj gorącą z ostrymi papryczkami i dodatkowym octem do smaku.';

  @override
  String get recipeTitle_local_18 => 'Papryka Faszerowana';

  @override
  String get recipeCat_local_18 => 'Kolacja';

  @override
  String get recipeIng_local_18_0 => 'Papryka';

  @override
  String get recipeIngQty_local_18_0 => '4 szt';

  @override
  String get recipeIng_local_18_1 => 'Mięso mielone wieprzowo-wołowe';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Ryż';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Cebula';

  @override
  String get recipeIngQty_local_18_3 => '1 szt';

  @override
  String get recipeIng_local_18_4 => 'Pomidory z puszki';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Śmietana';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Świeża pietruszka';

  @override
  String get recipeIngQty_local_18_6 => 'garść';

  @override
  String get recipeStep_local_18_0 =>
      'Wydrąż paprykę, usuwając nasiona i błonki.';

  @override
  String get recipeStep_local_18_1 =>
      'Wymieszaj mięso mielone z ugotowanym ryżem, pokrojoną cebulą, posiekaną pietruszką, solą i pieprzem.';

  @override
  String get recipeStep_local_18_2 =>
      'Napełnij każdą paprykę farszem i ustaw pionowo w garnku.';

  @override
  String get recipeStep_local_18_3 =>
      'Polej paprykę pomidorami z puszki, dolej wody do połowy wysokości i gotuj na wolnym ogniu 45 minut.';

  @override
  String get recipeStep_local_18_4 => 'Podawaj ze śmietaną na wierzchu.';

  @override
  String get recipeTitle_local_19 => 'Kulki Energetyczne';

  @override
  String get recipeCat_local_19 => 'Przekąska';

  @override
  String get recipeIng_local_19_0 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Masło orzechowe';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Miód';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Chipsy z ciemnej czekolady';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Nasiona chia';

  @override
  String get recipeIngQty_local_19_4 => '1 łyżka';

  @override
  String get recipeIng_local_19_5 => 'Wiórki kokosowe';

  @override
  String get recipeIngQty_local_19_5 => 'do obtaczania';

  @override
  String get recipeStep_local_19_0 =>
      'Wymieszaj płatki owsiane, masło orzechowe, miód, chipsy czekoladowe i nasiona chia w misce.';

  @override
  String get recipeStep_local_19_1 =>
      'Schłodź mieszankę w lodówce na 15 minut, aż stwardnieje.';

  @override
  String get recipeStep_local_19_2 =>
      'Formuj kulki wielkości kęsa mokrymi dłońmi.';

  @override
  String get recipeStep_local_19_3 =>
      'Obtocz każdą kulkę w wiórkach kokosowych i schłodź w lodówce na co najmniej 30 minut.';

  @override
  String get recipeTitle_local_20 => 'Bowl z Łososiem Teriyaki';

  @override
  String get recipeCat_local_20 => 'Kolacja';

  @override
  String get recipeIng_local_20_0 => 'Filet z łososia';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Sos sojowy';

  @override
  String get recipeIngQty_local_20_1 => '2 łyżki';

  @override
  String get recipeIng_local_20_2 => 'Miód';

  @override
  String get recipeIngQty_local_20_2 => '1 łyżka';

  @override
  String get recipeIng_local_20_3 => 'Olej sezamowy';

  @override
  String get recipeIngQty_local_20_3 => '1 łyżeczka';

  @override
  String get recipeIng_local_20_4 => 'Brokuły gotowane na parze';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Ryż jaśminowy';

  @override
  String get recipeIngQty_local_20_5 => '100 g suchy';

  @override
  String get recipeIng_local_20_6 => 'Sezam';

  @override
  String get recipeIngQty_local_20_6 => '1 łyżeczka';

  @override
  String get recipeStep_local_20_0 =>
      'Wymieszaj sos sojowy, miód i olej sezamowy na glazurę teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Zamarynuj łososia w połowie glazury na 10 minut.';

  @override
  String get recipeStep_local_20_2 =>
      'Ugotuj ryż zgodnie z instrukcją na opakowaniu, brokuły ugotuj na parze.';

  @override
  String get recipeStep_local_20_3 =>
      'Podsmaż łososia na patelni 3-4 minuty z każdej strony, smarując resztą glazury.';

  @override
  String get recipeStep_local_20_4 =>
      'Podawaj w misce z ryżem i brokułami, posypane sezamem.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Obiad';

  @override
  String get recipeIng_local_21_0 => 'Dojrzałe pomidory';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Ogórek';

  @override
  String get recipeIngQty_local_21_1 => '1 szt';

  @override
  String get recipeIng_local_21_2 => 'Czerwona papryka';

  @override
  String get recipeIngQty_local_21_2 => '1 szt';

  @override
  String get recipeIng_local_21_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_21_3 => '1 ząbek';

  @override
  String get recipeIng_local_21_4 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_21_4 => '2 łyżki';

  @override
  String get recipeIng_local_21_5 => 'Ocet sherry';

  @override
  String get recipeIngQty_local_21_5 => '1 łyżka';

  @override
  String get recipeStep_local_21_0 =>
      'Grubo pokrój pomidory, ogórek i paprykę.';

  @override
  String get recipeStep_local_21_1 =>
      'Zblenduj wszystkie warzywa z czosnkiem, oliwą i octem na gładką masę.';

  @override
  String get recipeStep_local_21_2 =>
      'Dopraw solą i pieprzem, schłodź w lodówce na co najmniej 1 godzinę.';

  @override
  String get recipeStep_local_21_3 =>
      'Podawaj na zimno z odrobiną oliwy i pokrojonym ogórkiem na wierzchu.';

  @override
  String get recipeTitle_local_22 => 'Smażony Indyk z Warzywami';

  @override
  String get recipeCat_local_22 => 'Kolacja';

  @override
  String get recipeIng_local_22_0 => 'Pierś z indyka';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Mieszanka papryki';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Różyczki brokuła';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Sos sojowy';

  @override
  String get recipeIngQty_local_22_3 => '2 łyżki';

  @override
  String get recipeIng_local_22_4 => 'Imbir';

  @override
  String get recipeIngQty_local_22_4 => '1 łyżeczka startego';

  @override
  String get recipeIng_local_22_5 => 'Czosnek';

  @override
  String get recipeIngQty_local_22_5 => '2 ząbki';

  @override
  String get recipeIng_local_22_6 => 'Brązowy ryż';

  @override
  String get recipeIngQty_local_22_6 => '100 g suchy';

  @override
  String get recipeStep_local_22_0 =>
      'Ugotuj brązowy ryż zgodnie z instrukcją na opakowaniu.';

  @override
  String get recipeStep_local_22_1 =>
      'Pokrój indyka w paski, smaż na rozgrzanym woku 3-4 minuty.';

  @override
  String get recipeStep_local_22_2 =>
      'Dodaj pokrojoną paprykę, brokuły, posiekany czosnek i starty imbir, smaż 4 minuty.';

  @override
  String get recipeStep_local_22_3 =>
      'Polej sosem sojowym i wymieszaj, aby równomiernie pokryć.';

  @override
  String get recipeStep_local_22_4 => 'Podawaj na brązowym ryżu.';

  @override
  String get recipeTitle_local_23 => 'Omlet z Białek';

  @override
  String get recipeCat_local_23 => 'Śniadanie';

  @override
  String get recipeIng_local_23_0 => 'Białka jajek';

  @override
  String get recipeIngQty_local_23_0 => '5 szt';

  @override
  String get recipeIng_local_23_1 => 'Świeży szpinak';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Pieczarki';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Ser niskotłuszczowy';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Pomidorki koktajlowe';

  @override
  String get recipeIngQty_local_23_4 => '4 szt';

  @override
  String get recipeIng_local_23_5 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_23_5 => 'do smaku';

  @override
  String get recipeStep_local_23_0 =>
      'Ubij białka z solą i pieprzem do lekkiej piany.';

  @override
  String get recipeStep_local_23_1 =>
      'Podsmaż pokrojone pieczarki i szpinak na patelni nieprzywierającej przez 2 minuty.';

  @override
  String get recipeStep_local_23_2 =>
      'Wlej białka i smaż na średnio-niskim ogniu, aż prawie się zetną.';

  @override
  String get recipeStep_local_23_3 =>
      'Dodaj przekrojone pomidorki i ser, złóż i podawaj natychmiast.';

  @override
  String get recipeTitle_local_24 => 'Kotlety Jagnięce z Ziołami';

  @override
  String get recipeCat_local_24 => 'Kolacja';

  @override
  String get recipeIng_local_24_0 => 'Kotlety jagnięce';

  @override
  String get recipeIngQty_local_24_0 => '4 szt';

  @override
  String get recipeIng_local_24_1 => 'Świeży rozmaryn';

  @override
  String get recipeIngQty_local_24_1 => '2 gałązki';

  @override
  String get recipeIng_local_24_2 => 'Świeży tymianek';

  @override
  String get recipeIngQty_local_24_2 => '2 gałązki';

  @override
  String get recipeIng_local_24_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_24_3 => '3 ząbki';

  @override
  String get recipeIng_local_24_4 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_24_4 => '2 łyżki';

  @override
  String get recipeIng_local_24_5 => 'Cytryna';

  @override
  String get recipeIngQty_local_24_5 => '1 szt';

  @override
  String get recipeIng_local_24_6 => 'Batat';

  @override
  String get recipeIngQty_local_24_6 => '1 średni';

  @override
  String get recipeIng_local_24_7 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_24_7 => 'do smaku';

  @override
  String get recipeStep_local_24_0 =>
      'Natrzyj kotlety jagnięce oliwą, posiekanym czosnkiem, rozmarynyn i tymiankiem, solą i pieprzem.';

  @override
  String get recipeStep_local_24_1 =>
      'Pozostaw do zamarynowania w temperaturze pokojowej przez 20 minut.';

  @override
  String get recipeStep_local_24_2 =>
      'W międzyczasie pokrój batata w kostkę i piecz w 200°C przez 20 minut.';

  @override
  String get recipeStep_local_24_3 =>
      'Rozgrzej żeliwną patelnię na dużym ogniu. Smaż kotlety 3 minuty z każdej strony na medium-rare.';

  @override
  String get recipeStep_local_24_4 =>
      'Pozwól mięsu odpocząć 5 minut przed podaniem.';

  @override
  String get recipeStep_local_24_5 =>
      'Podawaj z pieczonym batatem i sokiem z cytryny.';

  @override
  String get recipeTitle_local_25 => 'Koktajl Bananowo-Owsiany';

  @override
  String get recipeCat_local_25 => 'Śniadanie';

  @override
  String get recipeIng_local_25_0 => 'Dojrzały banan';

  @override
  String get recipeIngQty_local_25_0 => '1 szt';

  @override
  String get recipeIng_local_25_1 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Mleko';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Cynamon';

  @override
  String get recipeIngQty_local_25_3 => '½ łyżeczki';

  @override
  String get recipeIng_local_25_4 => 'Miód';

  @override
  String get recipeIngQty_local_25_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_25_5 => 'Kostki lodu';

  @override
  String get recipeIngQty_local_25_5 => '4 szt';

  @override
  String get recipeStep_local_25_0 =>
      'Wrzuć banana, płatki owsiane, mleko, cynamon i miód do blendera.';

  @override
  String get recipeStep_local_25_1 =>
      'Dodaj kostki lodu i blenduj na najwyższych obrotach przez 45 sekund do gładkości.';

  @override
  String get recipeStep_local_25_2 => 'Przelej do wysokiej szklanki.';

  @override
  String get recipeStep_local_25_3 => 'Posyp cynamonem i podawaj natychmiast.';

  @override
  String get recipeTitle_local_26 => 'Musaka (Musaka Rumuńska)';

  @override
  String get recipeCat_local_26 => 'Kolacja';

  @override
  String get recipeIng_local_26_0 => 'Ziemniaki';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Mięso mielone wołowe';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Cebula';

  @override
  String get recipeIngQty_local_26_2 => '1 szt';

  @override
  String get recipeIng_local_26_3 => 'Jajka';

  @override
  String get recipeIngQty_local_26_3 => '3 szt';

  @override
  String get recipeIng_local_26_4 => 'Śmietana';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Pomidory z puszki';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Masło';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Świeży koperek';

  @override
  String get recipeIngQty_local_26_7 => 'garść';

  @override
  String get recipeStep_local_26_0 =>
      'Obierz i pokrój ziemniaki w cienkie plastry, przygotuj w lekko wrzącej wodzie przez 5 minut.';

  @override
  String get recipeStep_local_26_1 =>
      'Zrumień mięso mielone z pokrojoną cebulą, dodaj pomidory z puszki, dopraw i gotuj 10 minut.';

  @override
  String get recipeStep_local_26_2 =>
      'Posmaruj naczynie do zapiekania masłem, ułóż naprzemiennie warstwy ziemniaków i sosu mięsnego.';

  @override
  String get recipeStep_local_26_3 =>
      'Ubij jajka ze śmietaną i polej górną warstwę.';

  @override
  String get recipeStep_local_26_4 =>
      'Piecz w 180°C przez 35-40 minut, aż wierzch się zezłoci.';

  @override
  String get recipeStep_local_26_5 =>
      'Pozwól odpocząć 5 minut, udekoruj świeżym koperkiem i podawaj.';

  @override
  String get recipeTitle_local_27 => 'Miska Jogurtu Greckiego';

  @override
  String get recipeCat_local_27 => 'Śniadanie';

  @override
  String get recipeIng_local_27_0 => 'Jogurt grecki';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Miód';

  @override
  String get recipeIngQty_local_27_1 => '1 łyżka';

  @override
  String get recipeIng_local_27_2 => 'Orzechy włoskie';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Świeże owoce leśne';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Nałóż jogurt do miski.';

  @override
  String get recipeStep_local_27_1 =>
      'Udekoruj granolą, orzechami włoskimi i świeżymi owocami leśnymi.';

  @override
  String get recipeStep_local_27_2 => 'Polej miodem i podawaj natychmiast.';

  @override
  String get recipeTitle_local_28 => 'Bowl z Kurczakiem Tikka';

  @override
  String get recipeCat_local_28 => 'Obiad';

  @override
  String get recipeIng_local_28_0 => 'Udko z kurczaka';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Marynata z jogurtu greckiego';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Przyprawa tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 łyżka';

  @override
  String get recipeIng_local_28_3 => 'Ryż basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g suchy';

  @override
  String get recipeIng_local_28_4 => 'Ogórek';

  @override
  String get recipeIngQty_local_28_4 => '½ szt';

  @override
  String get recipeIng_local_28_5 => 'Czerwona cebula';

  @override
  String get recipeIngQty_local_28_5 => '¼ szt';

  @override
  String get recipeIng_local_28_6 => 'Świeża kolendra';

  @override
  String get recipeIngQty_local_28_6 => 'garść';

  @override
  String get recipeStep_local_28_0 =>
      'Zamarynuj pokrojonego kurczaka w jogurcie i przyprawie tikka na co najmniej 30 minut.';

  @override
  String get recipeStep_local_28_1 =>
      'Ugotuj ryż basmati zgodnie z instrukcją na opakowaniu.';

  @override
  String get recipeStep_local_28_2 =>
      'Grilluj lub smaż zamarynowanego kurczaka 6-8 minut, aż się przypali.';

  @override
  String get recipeStep_local_28_3 =>
      'Pokrój ogórek i czerwoną cebulę na szybką sałatkę.';

  @override
  String get recipeStep_local_28_4 =>
      'Ułóż w misce ryż, kurczaka, sałatkę i świeżą kolendrę.';

  @override
  String get recipeTitle_local_29 => 'Tost Caprese';

  @override
  String get recipeCat_local_29 => 'Śniadanie';

  @override
  String get recipeIng_local_29_0 => 'Chleb na zakwasie';

  @override
  String get recipeIngQty_local_29_0 => '2 kromki';

  @override
  String get recipeIng_local_29_1 => 'Świeża mozzarella';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Dojrzałe pomidory';

  @override
  String get recipeIngQty_local_29_2 => '1 duży';

  @override
  String get recipeIng_local_29_3 => 'Świeża bazylia';

  @override
  String get recipeIngQty_local_29_3 => '4 listki';

  @override
  String get recipeIng_local_29_4 => 'Glaze balsamiczny';

  @override
  String get recipeIngQty_local_29_4 => '1 łyżka';

  @override
  String get recipeIng_local_29_5 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_29_5 => '1 łyżeczka';

  @override
  String get recipeStep_local_29_0 =>
      'Opiecz chleb na zakwasie do złotego koloru i chrupkości.';

  @override
  String get recipeStep_local_29_1 =>
      'Pokrój mozzarellę i pomidory w równe plastry.';

  @override
  String get recipeStep_local_29_2 =>
      'Ułóż pomidory i mozzarellę na toście, dodaj listki bazylii.';

  @override
  String get recipeStep_local_29_3 =>
      'Skrop glaze balsamicznym i oliwą, dopraw solą.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Gulasz Wieprzowy po Rumuńsku)';

  @override
  String get recipeCat_local_30 => 'Kolacja';

  @override
  String get recipeIng_local_30_0 => 'Łopatka wieprzowa';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Kiełbasa wędzona';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Sos pomidorowy';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Czerwona papryka';

  @override
  String get recipeIngQty_local_30_3 => '1 szt';

  @override
  String get recipeIng_local_30_4 => 'Czosnek';

  @override
  String get recipeIngQty_local_30_4 => '4 ząbki';

  @override
  String get recipeIng_local_30_5 => 'Papryka mielona';

  @override
  String get recipeIngQty_local_30_5 => '1 łyżka';

  @override
  String get recipeIng_local_30_6 => 'Jajka';

  @override
  String get recipeIngQty_local_30_6 => '2 szt';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'do podania';

  @override
  String get recipeStep_local_30_0 =>
      'Pokrój wieprzowinę w kostkę i zrumień w ciężkim garnku na dużym ogniu.';

  @override
  String get recipeStep_local_30_1 =>
      'Dodaj pokrojoną kiełbasę, pokrojoną paprykę i posiekany czosnek, smaż 5 minut.';

  @override
  String get recipeStep_local_30_2 =>
      'Dodaj sos pomidorowy i paprykę mieloną, dolej wody i gotuj na wolnym ogniu 30 minut.';

  @override
  String get recipeStep_local_30_3 =>
      'W ostatnich 5 minutach usmaż jajka sadzone na osobnej patelni.';

  @override
  String get recipeStep_local_30_4 =>
      'Podawaj gulasz na polencie z jajkiem sadzonym na wierzchu.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl z Owocami Leśnymi';

  @override
  String get recipeCat_local_31 => 'Śniadanie';

  @override
  String get recipeIng_local_31_0 => 'Mrożone owoce leśne';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Mrożony banan';

  @override
  String get recipeIngQty_local_31_1 => '1 szt.';

  @override
  String get recipeIng_local_31_2 => 'Mleko migdałowe';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Nasiona chia';

  @override
  String get recipeIngQty_local_31_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_31_5 => 'Miód';

  @override
  String get recipeIngQty_local_31_5 => '1 łyżeczka';

  @override
  String get recipeStep_local_31_0 =>
      'Zblenduj mrożone owoce, banana i mleko na gęsty krem.';

  @override
  String get recipeStep_local_31_1 => 'Przelej do szerokiej miseczki.';

  @override
  String get recipeStep_local_31_2 =>
      'Udekoruj granolą, nasionami chia i miodem.';

  @override
  String get recipeStep_local_31_3 => 'Podawaj natychmiast.';

  @override
  String get recipeTitle_local_32 => 'Krem z Dyni';

  @override
  String get recipeCat_local_32 => 'Obiad';

  @override
  String get recipeIng_local_32_0 => 'Dynia';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Cebula';

  @override
  String get recipeIngQty_local_32_1 => '1 szt.';

  @override
  String get recipeIng_local_32_2 => 'Czosnek';

  @override
  String get recipeIngQty_local_32_2 => '2 ząbki';

  @override
  String get recipeIng_local_32_3 => 'Bulion warzywny';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Śmietanka';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_32_5 => '1 łyżka';

  @override
  String get recipeIng_local_32_6 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_32_6 => 'do smaku';

  @override
  String get recipeStep_local_32_0 =>
      'Obierz i pokrój dynię. Posiekaj cebulę i czosnek.';

  @override
  String get recipeStep_local_32_1 =>
      'Podsmaż cebulę i czosnek na oliwie 3 min.';

  @override
  String get recipeStep_local_32_2 => 'Dodaj dynię i bulion, gotuj 20 min.';

  @override
  String get recipeStep_local_32_3 => 'Zblenduj, dodaj śmietankę i przyprawy.';

  @override
  String get recipeStep_local_32_4 =>
      'Podawaj gorące z prażonymi pestkami dyni.';

  @override
  String get recipeTitle_local_33 => 'Bowl z Quinoa i Awokado';

  @override
  String get recipeCat_local_33 => 'Obiad';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (suchy)';

  @override
  String get recipeIng_local_33_1 => 'Awokado';

  @override
  String get recipeIngQty_local_33_1 => '1 szt.';

  @override
  String get recipeIng_local_33_2 => 'Pomidorki koktajlowe';

  @override
  String get recipeIngQty_local_33_2 => '8 szt.';

  @override
  String get recipeIng_local_33_3 => 'Kukurydza z puszki';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Czarna fasola z puszki';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Limonka';

  @override
  String get recipeIngQty_local_33_5 => '½ szt.';

  @override
  String get recipeIng_local_33_6 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_33_6 => '1 łyżka';

  @override
  String get recipeStep_local_33_0 => 'Ugotuj quinoa i ostudź.';

  @override
  String get recipeStep_local_33_1 => 'Pokrój awokado i pomidorki.';

  @override
  String get recipeStep_local_33_2 =>
      'Ułóż w miseczce: quinoa, awokado, pomidory, kukurydza i fasola.';

  @override
  String get recipeStep_local_33_3 => 'Polej limonką i oliwą, dopraw do smaku.';

  @override
  String get recipeTitle_local_34 => 'Naleśniki Proteinowe z Bananem';

  @override
  String get recipeCat_local_34 => 'Śniadanie';

  @override
  String get recipeIng_local_34_0 => 'Dojrzały banan';

  @override
  String get recipeIngQty_local_34_0 => '1 duży';

  @override
  String get recipeIng_local_34_1 => 'Jajka';

  @override
  String get recipeIngQty_local_34_1 => '2 szt.';

  @override
  String get recipeIng_local_34_2 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Białko serwatkowe';

  @override
  String get recipeIngQty_local_34_3 => '1 miarka (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Cynamon';

  @override
  String get recipeIngQty_local_34_4 => '½ łyżeczka';

  @override
  String get recipeIng_local_34_5 => 'Olej kokosowy';

  @override
  String get recipeIngQty_local_34_5 => 'do smażenia';

  @override
  String get recipeStep_local_34_0 =>
      'Rozgnieć banana i wymieszaj z jajkami, płatkami, białkiem i cynamonem.';

  @override
  String get recipeStep_local_34_1 =>
      'Rozgrzej patelnię z olejem kokosowym na średnim ogniu.';

  @override
  String get recipeStep_local_34_2 =>
      'Nakładaj po 2-3 łyżki ciasta, smaż 2 min z każdej strony.';

  @override
  String get recipeStep_local_34_3 =>
      'Podawaj z owocami i miodem lub syropem klonowym.';

  @override
  String get recipeTitle_local_35 => 'Wrap z Hummusem i Warzywami';

  @override
  String get recipeCat_local_35 => 'Obiad';

  @override
  String get recipeIng_local_35_0 => 'Tortilla pełnoziarnista';

  @override
  String get recipeIngQty_local_35_0 => '1 duży';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 łyżka';

  @override
  String get recipeIng_local_35_2 => 'Ogórek';

  @override
  String get recipeIngQty_local_35_2 => '½ szt.';

  @override
  String get recipeIng_local_35_3 => 'Marchewka';

  @override
  String get recipeIngQty_local_35_3 => '1 szt.';

  @override
  String get recipeIng_local_35_4 => 'Sałata';

  @override
  String get recipeIngQty_local_35_4 => 'kilka listków';

  @override
  String get recipeIng_local_35_5 => 'Suszone pomidory';

  @override
  String get recipeIngQty_local_35_5 => '3 szt.';

  @override
  String get recipeStep_local_35_0 => 'Rozsmaruj hummus na tortilli.';

  @override
  String get recipeStep_local_35_1 =>
      'Zetrzyj marchewkę, pokrój ogórek w paski.';

  @override
  String get recipeStep_local_35_2 => 'Ułóż warzywa i sałatę na tortilli.';

  @override
  String get recipeStep_local_35_3 =>
      'Zwiń ciasno, przekrój po przekątnej i podawaj.';

  @override
  String get recipeTitle_local_36 => 'Sałatka Cezar z Kurczakiem';

  @override
  String get recipeCat_local_36 => 'Obiad';

  @override
  String get recipeIng_local_36_0 => 'Pierś kurczaka';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Sałata rzymska';

  @override
  String get recipeIngQty_local_36_1 => '1 główka';

  @override
  String get recipeIng_local_36_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Grzanki pełnoziarniste';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Jogurt grecki';

  @override
  String get recipeIngQty_local_36_4 => '2 łyżka';

  @override
  String get recipeIng_local_36_5 => 'Cytryna';

  @override
  String get recipeIngQty_local_36_5 => '½ szt.';

  @override
  String get recipeIng_local_36_6 => 'Czosnek';

  @override
  String get recipeIngQty_local_36_6 => '1 ząbek';

  @override
  String get recipeStep_local_36_0 =>
      'Grilluj przyprawioną pierś kurczaka, 5 min z każdej strony.';

  @override
  String get recipeStep_local_36_1 =>
      'Przygotuj sos: jogurt, cytryna, czosnek i parmezan.';

  @override
  String get recipeStep_local_36_2 => 'Porwij sałatę na kawałki.';

  @override
  String get recipeStep_local_36_3 =>
      'Pokrój kurczaka w paski, dodaj z grzankami.';

  @override
  String get recipeStep_local_36_4 => 'Polej sosem i podawaj od razu.';

  @override
  String get recipeTitle_local_37 => 'Tost z Awokado i Jajkiem';

  @override
  String get recipeCat_local_37 => 'Śniadanie';

  @override
  String get recipeIng_local_37_0 => 'Chleb z ziarnami';

  @override
  String get recipeIngQty_local_37_0 => '2 kromki';

  @override
  String get recipeIng_local_37_1 => 'Dojrzałe awokado';

  @override
  String get recipeIngQty_local_37_1 => '1 szt.';

  @override
  String get recipeIng_local_37_2 => 'Jajka';

  @override
  String get recipeIngQty_local_37_2 => '2 szt.';

  @override
  String get recipeIng_local_37_3 => 'Płatki chili';

  @override
  String get recipeIngQty_local_37_3 => 'szczypta';

  @override
  String get recipeIng_local_37_4 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_37_4 => 'do smaku';

  @override
  String get recipeStep_local_37_0 =>
      'Opiecz chleb i przygotuj jajka po benedyktyńsku lub sadzone.';

  @override
  String get recipeStep_local_37_1 => 'Rozgnieć awokado na toście, dopraw.';

  @override
  String get recipeStep_local_37_2 =>
      'Połóż jajka na wierzch i posyp płatkami chili.';

  @override
  String get recipeTitle_local_38 => 'Curry z Czerwonej Soczewicy';

  @override
  String get recipeCat_local_38 => 'Kolacja';

  @override
  String get recipeIng_local_38_0 => 'Czerwona soczewica';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Mleko kokosowe';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Cebula';

  @override
  String get recipeIngQty_local_38_2 => '1 szt.';

  @override
  String get recipeIng_local_38_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_38_3 => '3 ząbki';

  @override
  String get recipeIng_local_38_4 => 'Pasta curry';

  @override
  String get recipeIngQty_local_38_4 => '2 łyżka';

  @override
  String get recipeIng_local_38_5 => 'Świeży szpinak';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Ryż basmati';

  @override
  String get recipeIngQty_local_38_6 => 'do podania';

  @override
  String get recipeStep_local_38_0 => 'Podsmaż cebulę i czosnek 3 min.';

  @override
  String get recipeStep_local_38_1 => 'Dodaj pastę curry i mieszaj 1 min.';

  @override
  String get recipeStep_local_38_2 =>
      'Dodaj soczewicę, mleko kokosowe i 200 ml wody. Gotuj 20 min.';

  @override
  String get recipeStep_local_38_3 => 'Dodaj szpinak, dopraw solą.';

  @override
  String get recipeStep_local_38_4 => 'Podawaj na ryżu basmati z limonką.';

  @override
  String get recipeTitle_local_39 => 'Poke Bowl z Łososiem';

  @override
  String get recipeCat_local_39 => 'Kolacja';

  @override
  String get recipeIng_local_39_0 => 'Świeży łosoś (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Ryż do sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (suchy)';

  @override
  String get recipeIng_local_39_2 => 'Awokado';

  @override
  String get recipeIngQty_local_39_2 => '½ szt.';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Ogórek';

  @override
  String get recipeIngQty_local_39_4 => '½ szt.';

  @override
  String get recipeIng_local_39_5 => 'Sos sojowy';

  @override
  String get recipeIngQty_local_39_5 => '2 łyżka';

  @override
  String get recipeIng_local_39_6 => 'Nasiona sezamu';

  @override
  String get recipeIngQty_local_39_6 => '1 łyżeczka';

  @override
  String get recipeStep_local_39_0 =>
      'Ugotuj ryż do sushi i ostudź. Dopraw octem ryżowym.';

  @override
  String get recipeStep_local_39_1 =>
      'Pokrój łososia w 2 cm kostki, marynuj 5 min w sosie sojowym.';

  @override
  String get recipeStep_local_39_2 => 'Pokrój awokado i ogórek.';

  @override
  String get recipeStep_local_39_3 =>
      'Ułóż w miseczce: ryż, łosoś, awokado, ogórek, edamame.';

  @override
  String get recipeStep_local_39_4 => 'Posyp sezamem i polej sosem sojowym.';

  @override
  String get recipeTitle_local_40 => 'Budyń z Chia i Mango';

  @override
  String get recipeCat_local_40 => 'Przekąska';

  @override
  String get recipeIng_local_40_0 => 'Nasiona chia';

  @override
  String get recipeIngQty_local_40_0 => '3 łyżka';

  @override
  String get recipeIng_local_40_1 => 'Mleko kokosowe';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Dojrzałe mango';

  @override
  String get recipeIngQty_local_40_2 => '½ szt.';

  @override
  String get recipeIng_local_40_3 => 'Miód';

  @override
  String get recipeIngQty_local_40_3 => '1 łyżeczka';

  @override
  String get recipeIng_local_40_4 => 'Wanilia';

  @override
  String get recipeIngQty_local_40_4 => '½ łyżeczka ekstrakt';

  @override
  String get recipeStep_local_40_0 =>
      'Wymieszaj nasiona chia z mlekiem kokosowym, miodem i wanilią.';

  @override
  String get recipeStep_local_40_1 => 'Przykryj i schłodź minimum 4 godziny.';

  @override
  String get recipeStep_local_40_2 =>
      'Pokrój mango w kostkę i udekoruj przed podaniem.';

  @override
  String get recipeTitle_local_41 => 'Makaron Pełnoziarnisty z Pesto';

  @override
  String get recipeCat_local_41 => 'Kolacja';

  @override
  String get recipeIng_local_41_0 => 'Makaron pełnoziarnisty';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Świeża bazylia';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmezan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Orzeszki piniowe';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Oliwa extra virgin';

  @override
  String get recipeIngQty_local_41_4 => '3 łyżka';

  @override
  String get recipeIng_local_41_5 => 'Czosnek';

  @override
  String get recipeIngQty_local_41_5 => '1 ząbek';

  @override
  String get recipeStep_local_41_0 => 'Ugotuj makaron al dente.';

  @override
  String get recipeStep_local_41_1 =>
      'Zrób pesto: zblenduj bazylię, orzeszki, parmezan, czosnek i oliwę.';

  @override
  String get recipeStep_local_41_2 => 'Odcedź makaron, zostaw 2-3 łyżki wody.';

  @override
  String get recipeStep_local_41_3 =>
      'Wymieszaj makaron z pesto i wodą na kremową konsystencję.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta z Pomidorami i Bazylią';

  @override
  String get recipeCat_local_42 => 'Przekąska';

  @override
  String get recipeIng_local_42_0 => 'Rustykalna bagietka';

  @override
  String get recipeIngQty_local_42_0 => '½ szt.';

  @override
  String get recipeIng_local_42_1 => 'Dojrzałe pomidory';

  @override
  String get recipeIngQty_local_42_1 => '3 duży';

  @override
  String get recipeIng_local_42_2 => 'Świeża bazylia';

  @override
  String get recipeIngQty_local_42_2 => 'kilka listków';

  @override
  String get recipeIng_local_42_3 => 'Czosnek';

  @override
  String get recipeIngQty_local_42_3 => '1 ząbek';

  @override
  String get recipeIng_local_42_4 => 'Oliwa extra virgin';

  @override
  String get recipeIngQty_local_42_4 => '2 łyżka';

  @override
  String get recipeIng_local_42_5 => 'Sól morska';

  @override
  String get recipeIngQty_local_42_5 => 'szczypta';

  @override
  String get recipeStep_local_42_0 => 'Pokrój bagietkę na plastry i opiecz.';

  @override
  String get recipeStep_local_42_1 =>
      'Pokrój pomidory w kostkę, wymieszaj z bazylią, oliwą i solą.';

  @override
  String get recipeStep_local_42_2 => 'Natrzyj każdy kromkę czosnkiem.';

  @override
  String get recipeStep_local_42_3 =>
      'Nałóż mieszankę pomidorową i podawaj od razu.';

  @override
  String get recipeTitle_local_43 => 'Zdrowe Chili con Carne';

  @override
  String get recipeCat_local_43 => 'Kolacja';

  @override
  String get recipeIng_local_43_0 => 'Chuda wołowina mielona';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Fasola czerwona z puszki';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Pomidory krojone';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Cebula';

  @override
  String get recipeIngQty_local_43_3 => '1 szt.';

  @override
  String get recipeIng_local_43_4 => 'Czerwona papryka';

  @override
  String get recipeIngQty_local_43_4 => '1 szt.';

  @override
  String get recipeIng_local_43_5 => 'Czosnek';

  @override
  String get recipeIngQty_local_43_5 => '3 ząbki';

  @override
  String get recipeIng_local_43_6 => 'Kmin';

  @override
  String get recipeIngQty_local_43_6 => '1 łyżeczka';

  @override
  String get recipeIng_local_43_7 => 'Wędzona papryka';

  @override
  String get recipeIngQty_local_43_7 => '1 łyżeczka';

  @override
  String get recipeStep_local_43_0 =>
      'Obsmaż mięso na dużym ogniu, odlej tłuszcz.';

  @override
  String get recipeStep_local_43_1 =>
      'Podsmaż cebulę, paprykę i czosnek 3-4 min.';

  @override
  String get recipeStep_local_43_2 =>
      'Dodaj mięso, pomidory, kmin i wędzoną paprykę.';

  @override
  String get recipeStep_local_43_3 => 'Dodaj fasolę i 100 ml wody, duś 25 min.';

  @override
  String get recipeStep_local_43_4 =>
      'Dopraw i podawaj z jogurtem lub awokado.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats z Jabłkiem i Cynamonem';

  @override
  String get recipeCat_local_44 => 'Śniadanie';

  @override
  String get recipeIng_local_44_0 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Mleko migdałowe';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Jabłko';

  @override
  String get recipeIngQty_local_44_2 => '1 szt.';

  @override
  String get recipeIng_local_44_3 => 'Jogurt grecki';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Cynamon';

  @override
  String get recipeIngQty_local_44_4 => '½ łyżeczka';

  @override
  String get recipeIng_local_44_5 => 'Miód';

  @override
  String get recipeIngQty_local_44_5 => '1 łyżeczka';

  @override
  String get recipeStep_local_44_0 =>
      'Wymieszaj płatki, mleko, jogurt, cynamon i miód w słoiku.';

  @override
  String get recipeStep_local_44_1 =>
      'Przykryj i schłodź przez noc (min. 6 godzin).';

  @override
  String get recipeStep_local_44_2 => 'Rano zetrzyj jabłko i posyp cynamonem.';

  @override
  String get recipeTitle_local_45 => 'Grillowana Pierś Kurczaka z Warzywami';

  @override
  String get recipeCat_local_45 => 'Kolacja';

  @override
  String get recipeIng_local_45_0 => 'Pierś kurczaka';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Cukinia';

  @override
  String get recipeIngQty_local_45_1 => '1 szt.';

  @override
  String get recipeIng_local_45_2 => 'Papryka';

  @override
  String get recipeIngQty_local_45_2 => '1 szt.';

  @override
  String get recipeIng_local_45_3 => 'Pieczarki';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Oliwa z oliwek';

  @override
  String get recipeIngQty_local_45_4 => '2 łyżka';

  @override
  String get recipeIng_local_45_5 => 'Świeży rozmaryn';

  @override
  String get recipeIngQty_local_45_5 => '1 gałązka';

  @override
  String get recipeIng_local_45_6 => 'Sól i pieprz';

  @override
  String get recipeIngQty_local_45_6 => 'do smaku';

  @override
  String get recipeStep_local_45_0 =>
      'Zamarynuj kurczaka z oliwą, rozmarynem, solą i pieprzem na 10 min.';

  @override
  String get recipeStep_local_45_1 =>
      'Pokrój warzywa na kawałki do grillowania.';

  @override
  String get recipeStep_local_45_2 => 'Grilluj kurczaka 6 min z każdej strony.';

  @override
  String get recipeStep_local_45_3 => 'Grilluj warzywa z oliwą 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Podawaj pokrojonego kurczaka z grillowanymi warzywami.';

  @override
  String get recipeTitle_local_46 => 'Zdrowe Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Śniadanie';

  @override
  String get recipeIng_local_46_0 => 'Jajka';

  @override
  String get recipeIngQty_local_46_0 => '3 szt.';

  @override
  String get recipeIng_local_46_1 => 'Tortille kukurydziane';

  @override
  String get recipeIngQty_local_46_1 => '2 szt.';

  @override
  String get recipeIng_local_46_2 => 'Passata pomidorowa';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Czarna fasola z puszki';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Awokado';

  @override
  String get recipeIngQty_local_46_4 => '½ szt.';

  @override
  String get recipeIng_local_46_5 => 'Świeża kolendra';

  @override
  String get recipeIngQty_local_46_5 => 'kilka listków';

  @override
  String get recipeIng_local_46_6 => 'Kmin';

  @override
  String get recipeIngQty_local_46_6 => '½ łyżeczka';

  @override
  String get recipeStep_local_46_0 => 'Podgrzej passatę z kminem i fasolą.';

  @override
  String get recipeStep_local_46_1 => 'Zrób 3 zagłębienia i wbij po jajku.';

  @override
  String get recipeStep_local_46_2 => 'Przykryj i gotuj 5-7 min.';

  @override
  String get recipeStep_local_46_3 => 'Podgrzej tortille na patelni.';

  @override
  String get recipeStep_local_46_4 =>
      'Podawaj jajka z sosem na tortillach z awokado i kolendrą.';

  @override
  String get recipeTitle_local_47 => 'Sałatka z Tuńczykiem i Fasolą';

  @override
  String get recipeCat_local_47 => 'Obiad';

  @override
  String get recipeIng_local_47_0 => 'Tuńczyk w wodzie (puszka)';

  @override
  String get recipeIngQty_local_47_0 => '1 puszka (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Biała fasola z puszki';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Czerwona cebula';

  @override
  String get recipeIngQty_local_47_2 => '½ szt.';

  @override
  String get recipeIng_local_47_3 => 'Pomidory';

  @override
  String get recipeIngQty_local_47_3 => '2 szt.';

  @override
  String get recipeIng_local_47_4 => 'Świeża pietruszka';

  @override
  String get recipeIngQty_local_47_4 => '2 łyżka posiekany';

  @override
  String get recipeIng_local_47_5 => 'Oliwa z oliwek i cytryna';

  @override
  String get recipeIngQty_local_47_5 => '1 łyżka każdego';

  @override
  String get recipeStep_local_47_0 => 'Odcedź tuńczyka i fasolę.';

  @override
  String get recipeStep_local_47_1 =>
      'Pokrój cebulę w plasterki i pomidory w kostkę.';

  @override
  String get recipeStep_local_47_2 =>
      'Połącz wszystko, dodaj pietruszkę, oliwę i cytrynę.';

  @override
  String get recipeStep_local_47_3 => 'Delikatnie wymieszaj, dopraw i podawaj.';

  @override
  String get recipeTitle_local_48 => 'Falafel z Piekarnika z Sosem Tahini';

  @override
  String get recipeCat_local_48 => 'Kolacja';

  @override
  String get recipeIng_local_48_0 => 'Ciecierzyca z puszki';

  @override
  String get recipeIngQty_local_48_0 => '400 g (odcedzonych)';

  @override
  String get recipeIng_local_48_1 => 'Cebula';

  @override
  String get recipeIngQty_local_48_1 => '½ szt.';

  @override
  String get recipeIng_local_48_2 => 'Czosnek';

  @override
  String get recipeIngQty_local_48_2 => '2 ząbki';

  @override
  String get recipeIng_local_48_3 => 'Świeża pietruszka';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Kmin';

  @override
  String get recipeIngQty_local_48_4 => '1 łyżeczka';

  @override
  String get recipeIng_local_48_5 => 'Mąka z ciecierzycy';

  @override
  String get recipeIngQty_local_48_5 => '2 łyżka';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 łyżka';

  @override
  String get recipeStep_local_48_0 =>
      'Rozgrzej piekarnik do 200°C. Zblenduj ciecierzycę, cebulę, czosnek, pietruszkę i kmin.';

  @override
  String get recipeStep_local_48_1 => 'Zblenduj na grubą pastę, dodaj mąkę.';

  @override
  String get recipeStep_local_48_2 =>
      'Formuj kulki i ułóż na blasze z papierem.';

  @override
  String get recipeStep_local_48_3 => 'Piecz 25 min, obracając w połowie.';

  @override
  String get recipeStep_local_48_4 =>
      'Przygotuj sos tahini z wodą i cytryną, podawaj z falafelem.';

  @override
  String get recipeTitle_local_49 => 'Domowa Granola';

  @override
  String get recipeCat_local_49 => 'Przekąska';

  @override
  String get recipeIng_local_49_0 => 'Płatki owsiane';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Miód';

  @override
  String get recipeIngQty_local_49_1 => '3 łyżka';

  @override
  String get recipeIng_local_49_2 => 'Olej kokosowy';

  @override
  String get recipeIngQty_local_49_2 => '2 łyżka';

  @override
  String get recipeIng_local_49_3 => 'Migdały';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Pestki słonecznika';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Rodzynki';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Rozgrzej piekarnik do 160°C. Wymieszaj płatki z migdałami i pestkami.';

  @override
  String get recipeStep_local_49_1 =>
      'Podgrzej miód z olejem kokosowym i polej mieszankę.';

  @override
  String get recipeStep_local_49_2 =>
      'Rozłóż na blasze i piecz 20 min, mieszając w połowie.';

  @override
  String get recipeStep_local_49_3 =>
      'Ostudź, dodaj rodzynki i przechowuj w szczelnym pojemniku.';

  @override
  String get recipeTitle_local_50 => 'Risotto z Grzybami';

  @override
  String get recipeCat_local_50 => 'Kolacja';

  @override
  String get recipeIng_local_50_0 => 'Ryż arborio';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Pieczarki';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Cebula';

  @override
  String get recipeIngQty_local_50_2 => '1 szt.';

  @override
  String get recipeIng_local_50_3 => 'Wytrawne białe wino';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Bulion warzywny';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (ciepły)';

  @override
  String get recipeIng_local_50_5 => 'Parmezan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Masło';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Podsmaż cebulę na maśle 3 min. Dodaj pieczarki na 5 min.';

  @override
  String get recipeStep_local_50_1 => 'Dodaj ryż i smaż 2 min mieszając.';

  @override
  String get recipeStep_local_50_2 => 'Wlej wino i mieszaj do wchłonięcia.';

  @override
  String get recipeStep_local_50_3 =>
      'Dodawaj ciepły bulion chochlą po chochli, mieszając 18-20 min.';

  @override
  String get recipeStep_local_50_4 =>
      'Zdejmij z ognia, dodaj parmezan i podawaj od razu.';

  @override
  String get socialFollowers => 'Obserwujący';

  @override
  String get socialFollowing => 'Obserwowani';

  @override
  String get socialStreak => 'Seria';

  @override
  String get socialFollow => 'Obserwuj';

  @override
  String get socialUnfollow => 'Przestań obserwować';

  @override
  String get socialUserRecipes => 'Przepisy użytkownika';

  @override
  String get socialCommunity => 'Społeczność';

  @override
  String get socialMyRecipes => 'Moje przepisy';

  @override
  String get socialSearchUsers => 'Znajdź osoby';

  @override
  String get socialSearchHint => 'Szukaj po imieniu...';

  @override
  String get socialNoUsers => 'Nie znaleziono użytkowników';

  @override
  String get socialFollowersList => 'Obserwujący';

  @override
  String get socialFollowingList => 'Obserwowani';

  @override
  String get socialNoFollowers => 'Brak obserwujących';

  @override
  String get socialNoFollowing => 'Nie obserwuje nikogo';

  @override
  String get socialPublicRecipe => 'Publiczny przepis';

  @override
  String get socialPublicRecipeDesc => 'Widoczny dla społeczności';

  @override
  String get socialCommunityRecipes => 'Przepisy społeczności';

  @override
  String get socialNoCommunityRecipes => 'Brak przepisów społeczności';

  @override
  String get socialComingSoon => 'Przepisy spolecznosci wkrotce';

  @override
  String get socialComingSoonDesc =>
      'Dziel sie i odkrywaj przepisy ze spolecznosci Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count obserwujących';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count obserwowanych';
  }

  @override
  String get notifSettingsTitle => 'Ustawienia powiadomień';

  @override
  String get notifMealReminders => 'Przypomnienia o posiłkach';

  @override
  String get notifMealRemindersDesc =>
      'Otrzymuj powiadomienia o porach posiłków';

  @override
  String get notifWaterReminders => 'Przypomnienia o piciu wody';

  @override
  String get notifWaterRemindersDesc =>
      'Przypomnienie co 2 godziny, aby pić wodę';

  @override
  String get notifDailySummary => 'Podsumowanie dnia';

  @override
  String get notifDailySummaryDesc => 'Otrzymuj podsumowanie o 20:00';

  @override
  String get notifBreakfastTime => 'Pora śniadania';

  @override
  String get notifLunchTime => 'Pora obiadu';

  @override
  String get notifDinnerTime => 'Pora kolacji';

  @override
  String get notifSnackTime => 'Pora przekąski';

  @override
  String get notifMealReminderTitle => 'Czas na jedzenie!';

  @override
  String get notifMealReminderBody => 'Nie zapomnij zapisać swojego posiłku.';

  @override
  String get notifWaterReminderTitle => 'Napij się wody!';

  @override
  String get notifWaterReminderBody => 'Szklanka wody utrzyma cię w formie.';

  @override
  String get notifDailySummaryTitle => 'Twoje podsumowanie dnia';

  @override
  String get notifDailySummaryBody => 'Sprawdź swoje postępy w Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Osiągnięcie odblokowane!';

  @override
  String get achievementFirstMeal => 'Pierwszy posiłek zapisany';

  @override
  String get achievementStreak7 => 'Seria 7 dni';

  @override
  String get achievementStreak30 => 'Seria 30 dni';

  @override
  String get achievementMeals100 => '100 posiłków zapisanych';

  @override
  String get achievementFirstRecipe => 'Pierwszy przepis utworzony';

  @override
  String get achievementFirstFollow => 'Pierwszy znajomy obserwowany';

  @override
  String get achievementWellnessComplete => 'Dobre samopoczucie ukończone';

  @override
  String get achievementWeightGoal => 'Cel wagowy osiągnięty';

  @override
  String get reportsTitle => 'Raporty';

  @override
  String get reportsWeekly => 'Tygodniowy';

  @override
  String get reportsMonthly => 'Miesięczny';

  @override
  String get reportsAverageCalories => 'Śr. kalorie';

  @override
  String get reportsTotalMeals => 'Zarejestrowane posiłki';

  @override
  String get reportsDaysLogged => 'Zarejestrowane dni';

  @override
  String get reportsBestDay => 'Najlepszy dzień';

  @override
  String get reportsCaloriesPerDay => 'Kalorie / dzień';

  @override
  String get reportsMacroBreakdown => 'Makroskładniki';

  @override
  String get reportsVsPreviousWeek => 'vs. poprzedni tydzień';

  @override
  String get reportsVsPreviousMonth => 'vs. poprzedni miesiąc';

  @override
  String get reportsNoData => 'Niewystarczające dane';

  @override
  String get reportsViewReports => 'Zobacz raporty';

  @override
  String get reportsInsights => 'Spostrzeżenia';

  @override
  String get insightWeekendMore => 'Jesz więcej w weekendy';

  @override
  String get insightProteinLow => 'Spożycie białka jest poniżej celu';

  @override
  String get insightGreatConsistency => 'Świetna regularność!';

  @override
  String get insightCaloriesOnTarget => 'Kalorie w normie -- tak trzymaj!';

  @override
  String get insightCaloriesOver => 'Nieco powyżej dziennego celu kalorycznego';

  @override
  String get insightFatHigh => 'Spożycie tłuszczu jest powyżej celu';

  @override
  String get insightImprovingTrend => 'Poprawa trendu vs. poprzedni okres';

  @override
  String get insightLowLogging =>
      'Staraj się rejestrować posiłki bardziej regularnie';

  @override
  String get wellnessStreakExplanation =>
      'Dni z rzędu, w których rejestrowałeś posiłki';

  @override
  String get wellnessStreakTip =>
      'Rejestruj posiłki codziennie, aby budować serię';

  @override
  String get wellnessExerciseExplanation => 'Ukończone dziś ćwiczenia wellness';

  @override
  String get wellnessExerciseTip =>
      'Ukończ wszystkie codzienne ćwiczenia dla maksymalnych punktów';

  @override
  String get wellnessNutritionExplanation =>
      'Jak blisko jesteś celu kalorycznego';

  @override
  String get wellnessNutritionTip =>
      'Utrzymuj się między 90-110% dziennego celu';

  @override
  String get wellnessConsistencyExplanation =>
      'Długoterminowa konsekwencja śledzenia';

  @override
  String get wellnessConsistencyTip => 'Im dłuższa seria, tym wyższy wynik';

  @override
  String get wellnessWhatIsLongevity => 'Czym jest Wynik Długowieczności?';

  @override
  String get wellnessTapToLearnMore => 'Dotknij, aby dowiedzieć się więcej';

  @override
  String get wellnessInfoWellnessTitle => 'Zaangażowanie w wellness';

  @override
  String get wellnessInfoWellnessDesc =>
      'Twój Wynik Długowieczności odzwierciedla, jak konsekwentnie śledzisz posiłki, wykonujesz ćwiczenia i utrzymujesz cele żywieniowe. To twoja dzienna ocena wellness.';

  @override
  String get wellnessInfoBioAgeTitle => 'Wiek biologiczny';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Na podstawie twojego wyniku szacujemy wiek biologiczny młodszy niż twój prawdziwy wiek. Wyższy wynik = więcej odjętych lat.';

  @override
  String get wellnessInfoBreakdownTitle => 'Podział na kategorie';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Odżywianie (25pkt) + Nawodnienie (15pkt) + Ruch (25pkt) + Regeneracja (15pkt) + Konsekwencja (20pkt) = 100 punktów. Średnia z 7 dni.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years lat';
  }

  @override
  String get wellnessScoreHydration => 'Nawodnienie';

  @override
  String get wellnessScoreMovement => 'Ruch';

  @override
  String get wellnessScoreRecovery => 'Regeneracja';

  @override
  String get wellnessHydrationExplanation => 'Dzienne spożycie wody vs cel';

  @override
  String get wellnessHydrationTip => 'Pij co najmniej 8 szklanek wody dziennie';

  @override
  String get wellnessMovementExplanation =>
      'Kroki z Apple Health + wykonane ćwiczenia';

  @override
  String get wellnessMovementExplanationNoHK => 'Wykonane ćwiczenia dzisiaj';

  @override
  String get wellnessMovementTip =>
      'Celuj w 8000 kroków i wykonaj wszystkie ćwiczenia';

  @override
  String get wellnessRecoveryExplanation =>
      'Tętno spoczynkowe + HRV z Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Dobry sen i zarządzanie stresem poprawiają regenerację';

  @override
  String get wellnessConnectAppleHealth => 'Połącz z Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Uzyskaj kroki, tętno i HRV dla dokładniejszego wyniku';

  @override
  String get wellnessBuildingScore => 'Tworzenie Twojego wyniku';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days z 7 dni zarejestrowanych. Loguj dalej, aby odblokować swój wynik!';
  }

  @override
  String get dayMon => 'P';

  @override
  String get dayTue => 'W';

  @override
  String get dayWed => 'Ś';

  @override
  String get dayThu => 'C';

  @override
  String get dayFri => 'P';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'N';

  @override
  String get proverbEdimusUtVivamus => 'Jemy, by żyć, nie żyjemy, by jeść';

  @override
  String get proverbValetudobonum => 'Zdrowie jest najwyższym dobrem';

  @override
  String get proverbNaturaNonFacit =>
      'Natura nie czyni skoków, postęp jest stopniowy';

  @override
  String get proverbViresAcquirit => 'Zyskuje siłę w miarę postępu';

  @override
  String get proverbAnimaSana => 'Zdrowa dusza w zdrowym ciele';

  @override
  String get proverbQuiBeneBibit => 'Kto dobrze pije, dobrze śpi';

  @override
  String get proverbMediceCura => 'Lekarzu, ulecz się sam';

  @override
  String get proverbNonEstVivere => 'Życie to nie życie, lecz bycie zdrowym';

  @override
  String get proverbSanusPerAquam => 'Zdrowie przez wodę';

  @override
  String get proverbSimiliaSimilibus => 'Podobne leczy podobne';

  @override
  String get proverbVitaBrevis => 'Życie jest krótkie, sztuka długa';

  @override
  String get proverbMensAgitat => 'Umysł porusza materię';

  @override
  String get proverbLaborOmniaVincit => 'Praca zwycięża wszystko';

  @override
  String get proverbCitiusAltiusFortius => 'Szybciej, wyżej, mocniej';

  @override
  String get proverbCibusEstMedicina =>
      'Niech jedzenie będzie twoim lekarstwem';

  @override
  String get proverbVincitQuiPatitur => 'Kto wytrwa, zwycięży';

  @override
  String get proverbTempusFugit => 'Czas ucieka, ruszaj się dziś';

  @override
  String get proverbCarpeDiem => 'Chwytaj dzień';

  @override
  String get profileChangeName => 'Zmień imię';

  @override
  String get profileYourName => 'Twoje imię';

  @override
  String get profileGoalLabel => 'Cel';

  @override
  String get profileGoalQuestion => 'Jaki jest Twój cel?';

  @override
  String get profilePlanRecalculate =>
      'Twój plan zostanie automatycznie przeliczony';

  @override
  String get profileAlreadyThere => 'Już tam jesteś!';

  @override
  String get profileEstimateMonth => '~1 miesiąc';

  @override
  String profileEstimateMonths(int count) {
    return '~$count miesięcy';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Twoja aktualna waga: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Waga docelowa (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Szacunek: $estimate';
  }

  @override
  String get profileNewPlan => 'Twój nowy plan';

  @override
  String get profileKcalPerDay => 'kcal / dzień';

  @override
  String get profileTips => 'Wskazówki';

  @override
  String get profileConfirmGoal => 'Potwierdź cel';

  @override
  String get goalDescSlabesc =>
      'Deficyt kaloryczny ~500 kcal/dzień. Skupienie na wysokim białku, aby zachować masę mięśniową.';

  @override
  String get goalDescMentin =>
      'Kalorie na poziomie TDEE. Zrównoważone makro dla stabilności.';

  @override
  String get goalDescMasa =>
      'Nadwyżka kaloryczna ~300 kcal/dzień. Wysokie białko + trening siłowy.';

  @override
  String get goalDescRemodelare =>
      'Kalorie na poziomie TDEE z wysokim białkiem. Zamiana tłuszczu na mięśnie.';

  @override
  String get goalDescLongevitate =>
      'Lekki deficyt kaloryczny (~200 kcal). Dieta przeciwzapalna, bogata w składniki odżywcze.';

  @override
  String get goalDescPerformanta =>
      'Nadwyżka kaloryczna ~400 kcal/dzień. Wysokie węglowodany dla energii i regeneracji.';

  @override
  String get goalTipSlabesc1 => 'Małe, częste posiłki';

  @override
  String get goalTipSlabesc2 => 'Białko przy każdym posiłku';

  @override
  String get goalTipSlabesc3 => 'Nawodnienie 2-3L/dzień';

  @override
  String get goalTipMentin1 => 'Codzienna konsekwencja';

  @override
  String get goalTipMentin2 => 'Różnorodność w diecie';

  @override
  String get goalTipMentin3 => 'Umiarkowany sport';

  @override
  String get goalTipMasa1 => 'Po treningu: białko + węglowodany';

  @override
  String get goalTipMasa2 => 'Sen 7-8h na regenerację';

  @override
  String get goalTipMasa3 => 'Trening progresywny';

  @override
  String get goalTipRemodelare1 => 'Trening siłowy 4x/tydzień';

  @override
  String get goalTipRemodelare2 => 'Białko 2g/kg masy ciała';

  @override
  String get goalTipRemodelare3 => 'Cierpliwość — trwa 3-6 miesięcy';

  @override
  String get goalTipLongevitate1 => 'Kolorowe warzywa codziennie';

  @override
  String get goalTipLongevitate2 => 'Tłuste ryby 2x/tydzień';

  @override
  String get goalTipLongevitate3 => 'Spacer 30 min/dzień';

  @override
  String get goalTipPerformanta1 => 'Węglowodany przed treningiem';

  @override
  String get goalTipPerformanta2 => 'Aktywna regeneracja';

  @override
  String get goalTipPerformanta3 => 'Periodyzacja żywieniowa';

  @override
  String get authPasswordNeedsUppercase =>
      'Hasło musi zawierać co najmniej jedną wielką literę';

  @override
  String get authPasswordNeedsNumber =>
      'Hasło musi zawierać co najmniej jedną cyfrę';

  @override
  String get authPasswordNeedsSpecial =>
      'Hasło musi zawierać co najmniej jeden znak specjalny';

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
  String get wellnessScoreSleep => 'Sen';

  @override
  String get wellnessSleepExplanation =>
      'Czas trwania i jakość snu ostatniej nocy';

  @override
  String get wellnessSleepTip =>
      'Staraj się spać 7-9 godzin dla optymalnej regeneracji';

  @override
  String get sleepTrackingTitle => 'Sen';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Brak danych o śnie';

  @override
  String get sleepLogManually => 'Zapisz sen';

  @override
  String get sleepFromAppleWatch => 'Z Apple Watch';

  @override
  String get sleepDebtTitle => 'Dług snu';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h do nadrobienia';
  }

  @override
  String get sleepNoDebt => 'Gratulacje! Brak długu snu';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Regeneracja w ~$nights nocy';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Średnia 7 dni: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Optymalny zakres: 7-9 godzin';

  @override
  String get sleepDialogTitle => 'Ile godzin spałeś/aś ostatniej nocy?';

  @override
  String get sleepDialogSubtitle => 'Bez obaw, to krok ku poprawie!';

  @override
  String get sleepDialogSave => 'Zapisz';

  @override
  String get sleepDialogCancel => 'Anuluj';

  @override
  String sleepDialogHours(String hours) {
    return '$hours godzin';
  }

  @override
  String get sleepQualityGreat => 'Doskonały sen!';

  @override
  String get sleepQualityGood => 'Dobrze się spało!';

  @override
  String get sleepQualityFair => 'Może być lepiej';

  @override
  String get sleepQualityPoor => 'Potrzebujesz więcej snu';

  @override
  String get sleepTipBedtime => 'Chodź spać o tej samej porze każdego dnia';

  @override
  String get sleepTipNoPhone => 'Bez telefonu 30 min przed snem';

  @override
  String get sleepTipTemperature => 'Temperatura w pokoju: 18-20°C';

  @override
  String get sleepSaved => 'Sen zapisany pomyślnie!';

  @override
  String get privacySleepData =>
      'Jeśli połączysz Apple Health, odczytamy również dane o śnie, aby obliczyć wynik regeneracji i dług snu.';

  @override
  String get paywallTitle => 'Odblokuj swój pełny potencjał';

  @override
  String get paywallSubtitle => 'Uzyskaj dostęp do wszystkich funkcji premium';

  @override
  String get levelBeginner => 'Początkujący';

  @override
  String get levelWarrior => 'Wojownik';

  @override
  String get levelChampion => 'Mistrz';

  @override
  String get levelLegend => 'Legenda';

  @override
  String levelUp(String level) {
    return 'Awansowałeś na poziom $level!';
  }

  @override
  String get dailyMissions => 'Misje dnia';

  @override
  String missionScanMeals(int count) {
    return 'Zeskanuj $count posiłków';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Wypij $count szklanek wody';
  }

  @override
  String get missionStayUnder => 'Nie przekraczaj limitu kalorii';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Chcę schudnąć';

  @override
  String get onboardingGoalMuscle => 'Chcę zbudować mięśnie';

  @override
  String get onboardingGoalMaintain => 'Chcę utrzymać wagę';

  @override
  String get onboardingAboutTitle => 'Kilka szczegółów o Tobie';

  @override
  String get onboardingPlanReady => 'Twój plan jest gotowy!';

  @override
  String get onboardingStartNow => 'Zacznij teraz';

  @override
  String get scanLimitReached => 'Osiągnięto limit darmowych skanów';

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
    return '$count skanów pozostało';
  }

  @override
  String get scansUnlimited => 'Nieograniczone skanowanie';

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
  String get gymWorkouts => 'Treningi';

  @override
  String get gymNewWorkout => 'Nowy Trening';

  @override
  String get gymFromTemplate => 'Z Szablonu';

  @override
  String get gymDiscoverPrograms => 'Odkryj Programy';

  @override
  String get gymWorkoutHistory => 'Historia Treningów';

  @override
  String gymWorkoutCount(Object count) {
    return '$count treningów';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days dni z rzędu';
  }

  @override
  String get gymFinish => 'Zakończ';

  @override
  String get gymDiscard => 'Odrzuć';

  @override
  String get gymDiscardTitle => 'Odrzucić trening?';

  @override
  String get gymDiscardMessage =>
      'Cały postęp z tego treningu zostanie utracony.';

  @override
  String get gymContinue => 'Kontynuuj';

  @override
  String get gymWorkoutSummary => 'Podsumowanie treningu';

  @override
  String get gymDuration => 'Czas trwania';

  @override
  String get gymTotalVolume => 'Łączny wolumen';

  @override
  String get gymCompletedSets => 'Ukończone serie';

  @override
  String get gymRecords => 'Rekordy';

  @override
  String get gymSave => 'Zapisz';

  @override
  String get gymContinueWorkout => 'Kontynuuj trening';

  @override
  String get gymAddExercise => 'Dodaj Ćwiczenie';

  @override
  String get gymAddExercises => 'Dodaj ćwiczenia, aby rozpocząć';

  @override
  String get gymAddSet => 'Dodaj serię';

  @override
  String get gymAddNote => 'Dodaj notatkę';

  @override
  String get gymDeleteExercise => 'Usuń ćwiczenie';

  @override
  String get gymTapToComplete => 'Dotknij, aby ukończyć';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Poprzednio: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Ukończ Serię';

  @override
  String get gymWeight => 'WAGA (KG)';

  @override
  String get gymReps => 'POWTÓRZENIA';

  @override
  String get gymSets => 'SERIE';

  @override
  String get gymWorkoutName => 'Nazwa treningu';

  @override
  String gymPersonalRecords(Object count) {
    return '$count rekordów osobistych pobitych!';
  }

  @override
  String get gymRestTimer => 'Przerwa';

  @override
  String get gymSkip => 'Pomiń';

  @override
  String get gymSet => 'SERIA';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'POWT';

  @override
  String get pickerTitle => 'Wybierz Ćwiczenia';

  @override
  String get pickerReset => 'Resetuj';

  @override
  String get pickerSearch => 'Szukaj ćwiczeń...';

  @override
  String get pickerAdd => 'Dodaj';

  @override
  String pickerSelected(Object count) {
    return '$count ćwiczenie(-ń) wybrano';
  }

  @override
  String get pickerAll => 'Wszystkie';

  @override
  String get pickerChest => 'Klatka piersiowa';

  @override
  String get pickerBack => 'Plecy';

  @override
  String get pickerShoulders => 'Barki';

  @override
  String get pickerBiceps => 'Biceps';

  @override
  String get pickerTriceps => 'Triceps';

  @override
  String get pickerLegs => 'Nogi';

  @override
  String get pickerCore => 'Brzuch';

  @override
  String get pickerCardio => 'Kardio';

  @override
  String get pickerFullBody => 'Całe ciało';

  @override
  String get pickerNoResults => 'Nie znaleziono ćwiczeń';

  @override
  String get pickerTryAnother =>
      'Spróbuj innego hasła lub stwórz nowe ćwiczenie';

  @override
  String get pickerCreateExercise => 'Stwórz Ćwiczenie';

  @override
  String get pickerExerciseName => 'Nazwa ćwiczenia';

  @override
  String get pickerMuscleGroup => 'Grupa mięśniowa';

  @override
  String get pickerEquipment => 'Sprzęt';

  @override
  String get pickerCreate => 'Stwórz';

  @override
  String get pickerBarbell => 'Sztanga';

  @override
  String get pickerDumbbell => 'Hantle';

  @override
  String get pickerMachine => 'Maszyna';

  @override
  String get pickerCable => 'Wyciąg';

  @override
  String get pickerBodyweight => 'Ciężar ciała';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Guma';

  @override
  String get leaderboardTitle => 'Ranking';

  @override
  String get leaderboardLongevity => 'Długowieczność';

  @override
  String get leaderboardStreak => 'Seria';

  @override
  String get leaderboardExercises => 'Ćwiczenia';

  @override
  String get leaderboardFriends => 'Znajomi';

  @override
  String get leaderboardGlobal => 'Globalny';

  @override
  String get leaderboardGroups => 'Grupy';

  @override
  String get leaderboardPts => 'pkt';

  @override
  String get leaderboardDays => 'dni';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Zaproś znajomych do rywalizacji!';

  @override
  String get leaderboardEmptySubtitle =>
      'Wyślij zaproszenia i wyzwania znajomym,\naby wspinać się w rankingu.';

  @override
  String get leaderboardInviteFriends => 'Zaproś Znajomych';

  @override
  String get leaderboardError => 'Błąd ładowania rankingu';

  @override
  String get groupsTitle => 'Grupy';

  @override
  String get groupsCode => 'Kod';

  @override
  String get groupsCreateTitle => 'Stwórz Nową Grupę';

  @override
  String get groupsCreateSubtitle => 'Zaproś znajomych i rywalizujcie razem.';

  @override
  String get groupsName => 'Nazwa grupy';

  @override
  String get groupsNameHint => 'np. Ekipa Fitness';

  @override
  String get groupsDescription => 'Opis (opcjonalny)';

  @override
  String get groupsDescriptionHint => 'np. Wyzwania tygodniowe';

  @override
  String get groupsCreate => 'Stwórz';

  @override
  String get groupsJoinTitle => 'Dołącz do Grupy';

  @override
  String get groupsJoinSubtitle => 'Wpisz kod zaproszenia od znajomego.';

  @override
  String get groupsInviteCode => 'Kod zaproszenia';

  @override
  String get groupsInviteCodeHint => 'np. ABC12345';

  @override
  String get groupsJoin => 'Dołącz';

  @override
  String get groupsError => 'Błąd ładowania grup';

  @override
  String groupsMembers(Object count) {
    return '$count członków';
  }

  @override
  String get groupsLeaveTitle => 'Opuść Grupę';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Czy na pewno chcesz opuścić \"$name\"?\nMożesz wrócić w każdej chwili z kodem zaproszenia.';
  }

  @override
  String get groupsCancel => 'Anuluj';

  @override
  String get groupsLeave => 'Opuść';

  @override
  String get groupsDetails => 'Szczegóły Grupy';

  @override
  String get groupsCopied => 'Kod skopiowany!';

  @override
  String get groupsNoMembers => 'Brak członków';

  @override
  String get groupsInviteMembers => 'Zaproś znajomych kodem zaproszenia.';

  @override
  String get groupsNoResults => 'Brak wyników';

  @override
  String get groupsLeaderboardWillAppear => 'Ranking grupy pojawi się tutaj.';

  @override
  String get groupsCreator => 'Twórca';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Wyzwanie';

  @override
  String get challengeSteps => 'Kroki';

  @override
  String get challengeCalories => 'Kalorie';

  @override
  String get challengeExercises => 'Ćwiczenia';

  @override
  String get challengeWater => 'Woda';

  @override
  String get challengeLeaderboard => 'Ranking Wyzwania';

  @override
  String challengeParticipants(Object count) {
    return '$count uczestników';
  }

  @override
  String get challengeError => 'Błąd ładowania';

  @override
  String get challengeNotFound => 'Wyzwanie nie znalezione';

  @override
  String get challengeNoParticipants => 'Brak uczestników';

  @override
  String get challengeCompleted => 'Ukończone';

  @override
  String get challengeLastDay => 'Ostatni dzień';

  @override
  String get challengeOneDay => 'Pozostał 1 dzień';

  @override
  String challengeDaysLeft(Object days) {
    return 'Pozostało $days dni';
  }

  @override
  String get challengeNewChallenge => 'Nowe Wyzwanie';

  @override
  String get challengeNoActive => 'Brak aktywnych wyzwań';

  @override
  String get challengeCreateMotivation =>
      'Stwórz wyzwanie, aby zmotywować zespół.';

  @override
  String get challengeYourProgress => 'Twój Postęp';

  @override
  String get calorieRemaining => 'pozostało';

  @override
  String calorieOf(Object target) {
    return 'z $target kcal';
  }

  @override
  String get paywallTerms => 'Regulamin';

  @override
  String get paywallPrivacy => 'Prywatność';

  @override
  String get exerciseCompleted => 'Ćwiczenie ukończone!';

  @override
  String get homeLeaderboardTitle => 'Ranking i Wyzwania';

  @override
  String get homeLeaderboardSubtitle => 'Rywalizuj ze znajomymi';

  @override
  String get challengeDefault => 'Wyzwanie';

  @override
  String get challengeFinished => 'Ukończono';

  @override
  String get challengeLoadError => 'Błąd ładowania wyzwania';

  @override
  String get challengeParticipantsError => 'Błąd ładowania uczestników';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% ukończono';
  }

  @override
  String get challengeStreak => 'Seria';

  @override
  String get challengeWorkouts => 'Treningi';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Anuluj';

  @override
  String get groupDetailChallenges => 'Wyzwania';

  @override
  String get groupDetailChallengesError => 'Błąd ładowania wyzwań';

  @override
  String get groupDetailCodeCopied => 'Kod skopiowany!';

  @override
  String get groupDetailCompleted => 'Ukończono';

  @override
  String get groupDetailCreateChallengeHint =>
      'Stwórz wyzwanie, aby zmotywować zespół.';

  @override
  String get groupDetailCreator => 'Twórca';

  @override
  String get groupDetailInvite => 'Zaproś';

  @override
  String get groupDetailInviteHint => 'Zaproś znajomych kodem zaproszenia.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Od $date';
  }

  @override
  String get groupDetailLeaderboard => 'Ranking';

  @override
  String get groupDetailLeaderboardEmpty => 'Ranking grupy pojawi się tutaj.';

  @override
  String get groupDetailLeave => 'Opuść';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Czy na pewno chcesz opuścić \"$name\"?\nMożesz dołączyć ponownie w dowolnym momencie za pomocą kodu zaproszenia.';
  }

  @override
  String get groupDetailLeaveTitle => 'Opuść Grupę';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count członków';
  }

  @override
  String get groupDetailMembers => 'Członkowie';

  @override
  String get groupDetailMembersError => 'Błąd ładowania członków';

  @override
  String get groupDetailNewChallenge => 'Nowe Wyzwanie';

  @override
  String get groupDetailNoChallenges => 'Brak aktywnych wyzwań';

  @override
  String get groupDetailNoMembers => 'Brak członków';

  @override
  String get groupDetailNoResults => 'Brak wyników';

  @override
  String get groupDetailTitle => 'Szczegóły Grupy';

  @override
  String get groupsCodeHint => 'np. ABC12345';

  @override
  String get groupsCodeLabel => 'Kod zaproszenia';

  @override
  String get groupsCreateGroup => 'Utwórz';

  @override
  String get groupsCreateNew => 'Nowa Grupa';

  @override
  String get groupsDescriptionLabel => 'Opis (opcjonalnie)';

  @override
  String get groupsEmptySubtitle =>
      'Utwórz grupę lub dołącz do jednej za pomocą kodu.';

  @override
  String get groupsEmptyTitle => 'Brak grup';

  @override
  String get groupsHaveCode => 'Masz kod?';

  @override
  String groupsMemberCount(Object count) {
    return '$count członków';
  }

  @override
  String get groupsNameLabel => 'Nazwa grupy';

  @override
  String get groupsNewGroup => 'Nowa Grupa';

  @override
  String get gymActiveProgram => 'Aktywny Program';

  @override
  String get gymActiveWorkout => 'Aktywny Trening';

  @override
  String get gymChooseTemplate => 'Wybierz Szablon';

  @override
  String gymDaysAgo(Object days) {
    return '${days}d temu';
  }

  @override
  String get gymEmptySubtitle =>
      'Zacznij pierwszy trening, aby śledzić postępy.';

  @override
  String get gymEmptyTitle => 'Brak treningów';

  @override
  String get gymMyTemplates => 'Moje Szablony';

  @override
  String get gymNameWorkout => 'Nazwij swój trening';

  @override
  String get gymNoTemplates => 'Brak zapisanych szablonów';

  @override
  String get gymStartNow => 'Zacznij Teraz';

  @override
  String get gymStartWorkout => 'Rozpocznij Trening';

  @override
  String get gymToday => 'dzisiaj';

  @override
  String gymWeeksAgo(Object weeks) {
    return '${weeks}tyg temu';
  }

  @override
  String get gymYesterday => 'wczoraj';

  @override
  String get leaderboardInviteSubtitle =>
      'Wyślij zaproszenia i wyzwania znajomym,\naby wspiąć się w rankingu.';

  @override
  String get leaderboardInviteTitle => 'Zaproś znajomych do rywalizacji!';

  @override
  String get paywallAppStoreRating => '4,8 w App Store';

  @override
  String get quoteText_mens_sana => 'W zdrowym ciele zdrowy duch';

  @override
  String get quoteSub_mens_sana => 'Fundament dobrego życia';

  @override
  String get quoteText_carpe_diem => 'Chwytaj dzień, nie ufaj jutru';

  @override
  String get quoteSub_carpe_diem => 'Wykorzystaj każdą chwilę';

  @override
  String get quoteText_per_aspera => 'Przez trudy do gwiazd';

  @override
  String get quoteSub_per_aspera => 'Wyzwania czynią cię silniejszym';

  @override
  String get quoteText_veni_vidi_vici => 'Przybyłem, zobaczyłem, zwyciężyłem';

  @override
  String get quoteSub_veni_vidi_vici => 'Zwycięstwo należy do zdecydowanych';

  @override
  String get quoteText_cibus_est_medicina =>
      'Niech jedzenie będzie twoim lekarstwem';

  @override
  String get quoteSub_cibus_est_medicina => 'A nie będziesz potrzebować leków';

  @override
  String get quoteText_obstacles => 'Przeszkoda na drodze staje się drogą';

  @override
  String get quoteSub_obstacles =>
      'To co utrudnia działanie, przyspiesza działanie';

  @override
  String get quoteText_suffer_discipline =>
      'Wybierz swoje cierpienie: dyscyplina lub żal';

  @override
  String get quoteSub_suffer_discipline =>
      'Dyscyplina waży gramy, żal waży tony';

  @override
  String get quoteText_socrates_shame => 'Co za wstyd zestarzeć się';

  @override
  String get quoteSub_socrates_shame =>
      'Nie widząc, czym może stać się twoje ciało';

  @override
  String get quoteText_seneca_body => 'Nie jest tak, że mamy mało czasu';

  @override
  String get quoteSub_seneca_body => 'Lecz wiele go marnujemy';

  @override
  String get quoteText_aristotle_habit =>
      'Jesteśmy tym, co wielokrotnie powtarzamy';

  @override
  String get quoteSub_aristotle_habit =>
      'Doskonałość nie jest czynem, lecz nawykiem';

  @override
  String get quoteText_ali_impossible => 'Niemożliwe to tylko opinia';

  @override
  String get quoteSub_ali_impossible => 'To wyzwanie, które pozwala ci rosnąć';

  @override
  String get quoteText_schwarzenegger =>
      'Ostatnie powtórzenie to miejsce, gdzie rośniesz';

  @override
  String get quoteSub_schwarzenegger =>
      'Najtrudniejsze powtórzenia są tymi, które się liczą';

  @override
  String get quoteText_jordan_fail =>
      'Zawiodłem ponad 9 000 razy w mojej karierze';

  @override
  String get quoteSub_jordan_fail => 'Dlatego osiągnąłem sukces';

  @override
  String get quoteText_nike => 'Twoje ciało może prawie wszystko';

  @override
  String get quoteSub_nike => 'To swój umysł musisz przekonać';

  @override
  String get quoteText_bruce_lee =>
      'Nie boję się człowieka, który ćwiczył 10 000 kopnięć';

  @override
  String get quoteSub_bruce_lee =>
      'Boję się człowieka, który ćwiczył jedno kopnięcie 10 000 razy';

  @override
  String get quoteText_gutta_cavat => 'Kropla drąży skałę';

  @override
  String get quoteSub_gutta_cavat => 'Nie siłą, lecz wytrwałością';

  @override
  String get quoteText_labor_omnia_vincit => 'Ciężka praca zwycięża wszystko';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Wytrwały wysiłek pokonuje każdą przeszkodę';

  @override
  String get quoteText_consistency => 'Nie ważne jak wolno idziesz';

  @override
  String get quoteSub_consistency => 'Dopóki się nie zatrzymasz';

  @override
  String get quoteText_mandela => 'Zawsze wydaje się niemożliwe';

  @override
  String get quoteSub_mandela => 'Dopóki nie zostanie zrobione';

  @override
  String get quoteText_churchill =>
      'Sukces nie jest ostateczny, porażka nie jest śmiertelna';

  @override
  String get quoteSub_churchill => 'Liczy się odwaga, by kontynuować';

  @override
  String get quoteText_da_vinci => 'Prostota jest szczytem wyrafinowania';

  @override
  String get quoteSub_da_vinci => 'Jedz prosto, żyj dobrze';

  @override
  String get quoteText_gandhi_health => 'Zdrowie jest prawdziwym bogactwem';

  @override
  String get quoteSub_gandhi_health => 'Nie kawałki złota i srebra';

  @override
  String get quoteText_water_life => 'Woda jest siłą napędową całej natury';

  @override
  String get quoteSub_water_life => 'Każda szklanka przybliża cię do równowagi';

  @override
  String get quoteText_sleep_power => 'Sen jest najlepszym lekarstwem';

  @override
  String get quoteSub_sleep_power => 'Wypoczęte ciało to silne ciało';

  @override
  String get quoteText_beginning => 'Początek to połowa wszystkiego';

  @override
  String get quoteSub_beginning =>
      'Najtrudniejszy krok to pierwszy — już go zrobiłeś';

  @override
  String get workoutTitle => 'Trenuj';

  @override
  String get workoutSelectProgram => 'Wybierz program';

  @override
  String get workoutContinueWhereLeft =>
      'Kontynuuj od miejsca, w którym skończyłeś';

  @override
  String get workoutExercisesIncluded => 'Zawarte ćwiczenia';

  @override
  String get workoutStartWorkout => 'Rozpocznij trening';

  @override
  String get workoutCustomize => 'Dostosuj';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min szacunkowo';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count ćwiczeń';
  }

  @override
  String get workoutPause => 'Przerwa';

  @override
  String get workoutSkipRest => 'Pomiń przerwę';

  @override
  String get workoutFinishBtn => 'Zakończ';

  @override
  String get workoutCompleteTitle => 'Trening ukończony!';

  @override
  String get workoutExercises => 'Ćwiczenia';

  @override
  String get workoutSets => 'Serie';

  @override
  String get workoutVolume => 'Objętość';

  @override
  String get workoutCalories => 'Kalorie';

  @override
  String get workoutSave => 'Zapisz trening';

  @override
  String get workoutReview => 'Przejrzyj';

  @override
  String get workoutAddSet => 'Dodaj serię';

  @override
  String get workoutSetLabel => 'SERIA';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'POWT';

  @override
  String get workoutDurationLabel => 'CZAS';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Nieukończone serie';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Masz jeszcze $count serii. Zakończyć mimo to?';
  }

  @override
  String get workoutCancel => 'Anuluj';

  @override
  String get workoutDiscardTitle => 'Odrzucić trening?';

  @override
  String get workoutDiscardMessage => 'Cały postęp zostanie utracony.';

  @override
  String get workoutContinue => 'Kontynuuj';

  @override
  String get workoutDiscard => 'Odrzuć';

  @override
  String get workoutChooseFirst => 'Wybierz swój pierwszy trening';

  @override
  String workoutMinutes(int min) {
    return '$min minut';
  }

  @override
  String get workoutChest => 'Klatka piersiowa';

  @override
  String get workoutBack => 'Plecy';

  @override
  String get workoutLegs => 'Nogi';

  @override
  String get workoutShoulders => 'Barki';

  @override
  String get workoutArms => 'Ramiona';

  @override
  String get workoutFullBody => 'Całe ciało';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Własny';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Stwórz własny';

  @override
  String workoutWorkoutName(String name) {
    return 'Trening $name';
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
  String get sourcesTitle => 'Źródła naukowe';

  @override
  String get sourcesCategoryCalories => 'Kalorie i metabolizm';

  @override
  String get sourcesCategoryMacros => 'Makroskładniki';

  @override
  String get sourcesCategoryBmi => 'Wskaźnik Masy Ciała';

  @override
  String get sourcesCategoryLongevity => 'Wskaźnik długowieczności';

  @override
  String get sourcesCaloriesDesc =>
      'Standardowe równanie do obliczania Podstawowej Przemiany Materii (PPM), używane przez Calora Ai do szacowania dziennego zapotrzebowania kalorycznego.';

  @override
  String get sourcesMacrosDesc =>
      'Zakresy AMDR ustalone przez Institute of Medicine, używane do obliczania celów dla białka, węglowodanów i tłuszczów.';

  @override
  String get sourcesBmiDesc =>
      'Klasyfikacja BMI stosowana przez WHO dla kategorii niedowagi, wagi prawidłowej, nadwagi i otyłości.';

  @override
  String get sourcesLongevityTitle => 'Zastrzeżenie — Wskaźnik szacunkowy';

  @override
  String get sourcesLongevityDesc =>
      'Wskaźnik długowieczności wyświetlany w Calora Ai jest szacunkowym wskaźnikiem obliczonym na podstawie BMI, aktywności fizycznej i celów żywieniowych. Nie stanowi diagnozy medycznej i nie zastępuje konsultacji z lekarzem.';

  @override
  String get planCitationsHeading => 'Podstawy naukowe';

  @override
  String get planCitationCalories =>
      '• Kalorie: równanie Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Makroskładniki: zakresy AMDR (NIH)';

  @override
  String get planCitationBmi => '• BMI: klasyfikacja WHO';

  @override
  String get planCitationLongevityDisclaimer =>
      'Wskaźnik długowieczności jest wskaźnikiem szacunkowym, a nie diagnozą medyczną. Skonsultuj się z lekarzem, aby uzyskać spersonalizowane porady.';

  @override
  String get planCitationViewAll => 'Zobacz wszystkie źródła →';

  @override
  String get restorePurchasesTitle => 'Przywróć zakupy';

  @override
  String get restoreSuccess => 'Zakupy zostały pomyślnie przywrócone!';

  @override
  String get restoreNoneFound => 'Nie znaleziono poprzednich zakupów.';
}
