// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTagline => 'Gut essen. Lang leben.';

  @override
  String get navHome => 'Startseite';

  @override
  String get navRecipes => 'Rezepte';

  @override
  String get navWellness => 'Wellness';

  @override
  String get navProfile => 'Profil';

  @override
  String get authTagline => 'Gut essen. Lang leben.';

  @override
  String get authEmailHint => 'E-Mail-Adresse eingeben';

  @override
  String get authEmailInvalid => 'Ungültige E-Mail-Adresse';

  @override
  String get authPasswordHint => 'Passwort eingeben';

  @override
  String get authPasswordMinLength =>
      'Das Passwort muss mindestens 6 Zeichen lang sein';

  @override
  String get authSignIn => 'Anmelden';

  @override
  String get authSignUp => 'Konto erstellen';

  @override
  String get authNoAccount => 'Noch kein Konto? Jetzt erstellen';

  @override
  String get authHasAccount => 'Bereits ein Konto? Anmelden';

  @override
  String get onboardingWelcomeTitle => 'Gut essen. Lang leben.';

  @override
  String get onboardingStartJourney => 'Starte die Reise';

  @override
  String get onboardingTellUsAboutYou => 'Erzähl uns von dir';

  @override
  String get onboardingPersonalizeDesc =>
      'Wir brauchen ein paar Angaben, um deinen Plan zu personalisieren.';

  @override
  String get onboardingFirstName => 'Vorname';

  @override
  String get onboardingFirstNameHint => 'Wie heißt du?';

  @override
  String get onboardingSex => 'Geschlecht';

  @override
  String get onboardingSexMale => 'Männlich';

  @override
  String get onboardingSexFemale => 'Weiblich';

  @override
  String get onboardingAge => 'Alter';

  @override
  String get onboardingWeightKg => 'Gewicht (kg)';

  @override
  String get onboardingHeightCm => 'Größe (cm)';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingGoalTitle => 'Was ist dein Ziel?';

  @override
  String get onboardingActivityTitle => 'Wie aktiv bist du?';

  @override
  String get onboardingDailyPlan => 'Dein Tagesplan';

  @override
  String get onboardingKcalPerDay => 'kcal / Tag';

  @override
  String get onboardingProtein => 'Eiweiß';

  @override
  String get onboardingCarbs => 'Kohlenhydrate';

  @override
  String get onboardingFat => 'Fett';

  @override
  String get onboardingLetsStart => 'Los geht\'s!';

  @override
  String get goalLoseWeight => 'Abnehmen';

  @override
  String get goalMaintain => 'Gewicht halten';

  @override
  String get goalMuscle => 'Muskelaufbau';

  @override
  String get goalRemodel => 'Körperrekomposition';

  @override
  String get goalLongevity => 'Langlebigkeit';

  @override
  String get goalPerformance => 'Leistung';

  @override
  String get activitySedentary => 'Sitzend';

  @override
  String get activitySedentaryDesc => 'Büro, Auto, Couch. Ich geb\'s zu.';

  @override
  String get activityLightlyActive => 'Leicht aktiv';

  @override
  String get activityLightlyActiveDesc =>
      'Kurze Spaziergänge, leichte tägliche Bewegung.';

  @override
  String get activityModeratelyActive => 'Mäßig aktiv';

  @override
  String get activityModeratelyActiveDesc => '3–5 Mal pro Woche Training.';

  @override
  String get activityVeryActive => 'Sehr aktiv';

  @override
  String get activityVeryActiveDesc => 'Fast täglich intensives Training.';

  @override
  String get activityAthlete => 'Athlet';

  @override
  String get activityAthleteDesc => 'Tägliches Leistungstraining.';

  @override
  String get greetingMorning => 'Guten Morgen';

  @override
  String get greetingAfternoon => 'Guten Tag';

  @override
  String get greetingEvening => 'Guten Abend';

  @override
  String get mealTypeBreakfast => 'Frühstück';

  @override
  String get mealTypeLunch => 'Mittagessen';

  @override
  String get mealTypeDinner => 'Abendessen';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String get homeCaloriesConsumed => 'kcal aufgenommen';

  @override
  String homeRemainingCalories(int count) {
    return '$count übrig';
  }

  @override
  String get homeTodaysMeals => 'Heutige Mahlzeiten';

  @override
  String get homeAdd => 'Hinzufügen';

  @override
  String get homePhotographFirstMeal => 'Fotografiere deine erste Mahlzeit';

  @override
  String get homeScanFood => 'Essen scannen';

  @override
  String get homeDeleteMealTitle => 'Mahlzeit löschen?';

  @override
  String get homeDeleteMealConfirm =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get homeLoadingMealsError => 'Fehler beim Laden der Mahlzeiten.';

  @override
  String get waterTitle => 'Wasser';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target Gläser';
  }

  @override
  String get macroProtein => 'Eiweiß';

  @override
  String get macroCarbs => 'Kohlenhydrate';

  @override
  String get macroFat => 'Fett';

  @override
  String get cameraAddMeal => 'Mahlzeit hinzufügen';

  @override
  String get cameraPhotoOrGallery =>
      'Mach ein Foto oder wähle ein Bild deines Essens';

  @override
  String get cameraPhotograph => 'Foto aufnehmen';

  @override
  String get cameraOpenCamera => 'Kamera öffnen';

  @override
  String get cameraChooseGallery => 'Aus Galerie wählen';

  @override
  String get cameraSelectExisting => 'Ein vorhandenes Foto auswählen';

  @override
  String get cameraAnalyzing => 'Calora Ai analysiert...';

  @override
  String get cameraIdentifying => 'Lebensmittel werden erkannt...';

  @override
  String get cameraCalculating => 'Nährwerte werden berechnet...';

  @override
  String get cameraAnalysisError => 'Analysefehler:';

  @override
  String get analysisKilocalories => 'Kilokalorien';

  @override
  String get analysisProtein => 'Eiweiß';

  @override
  String get analysisCarbs => 'Kohlenhydrate';

  @override
  String get analysisFat => 'Fett';

  @override
  String get analysisTipTitle => 'Calora Ai-Tipp';

  @override
  String get analysisMealType => 'Mahlzeittyp';

  @override
  String get analysisAddToJournal => 'Zum Tagebuch hinzufügen';

  @override
  String get analysisMealAdded => 'Mahlzeit erfolgreich hinzugefügt!';

  @override
  String get analysisModify => 'Bearbeiten';

  @override
  String get analysisRetakePhoto => 'Foto erneut aufnehmen';

  @override
  String get analysisUserNotAuth => 'Benutzer nicht authentifiziert';

  @override
  String get recipesTitle => 'Rezepte';

  @override
  String get recipesSearchPlaceholder => 'Rezepte suchen...';

  @override
  String get recipesCategoryAll => 'Alle';

  @override
  String get recipesCategoryBreakfast => 'Frühstück';

  @override
  String get recipesCategoryLunch => 'Mittagessen';

  @override
  String get recipesCategoryDinner => 'Abendessen';

  @override
  String get recipesCategorySnack => 'Snack';

  @override
  String get recipesCategoryQuick => 'Schnell';

  @override
  String get recipesCategoryVegetarian => 'Vegetarisch';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Keine Rezepte gefunden';

  @override
  String get recipeNutritionPerServing => 'Nährwerte pro Portion';

  @override
  String get recipeIngredients => 'Zutaten';

  @override
  String get recipePreparationSteps => 'Zubereitungsschritte';

  @override
  String get recipeServing => 'Portion';

  @override
  String get recipeServings => 'Portionen';

  @override
  String get recipeAddToJournalToday => 'Zum heutigen Tagebuch hinzufügen';

  @override
  String get recipeAddedToJournal => 'Zum heutigen Tagebuch hinzugefügt!';

  @override
  String get recipeMustBeAuth => 'Du musst angemeldet sein';

  @override
  String get recipeAddedFromCollection =>
      'Rezept aus der Calora Ai-Sammlung hinzugefügt.';

  @override
  String get addRecipeTitle => 'Rezept hinzufügen';

  @override
  String get addRecipeQuote => 'Wir sind nicht für uns allein geboren';

  @override
  String get addRecipeRecipeName => 'Titel';

  @override
  String get addRecipeRecipeNameHint => 'Rezeptname';

  @override
  String get addRecipePhoto => 'Foto';

  @override
  String get addRecipeChoosePhoto => 'Foto auswählen';

  @override
  String get addRecipeChangePhoto => 'Foto ändern';

  @override
  String get addRecipeIngredients => 'Zutaten';

  @override
  String get addRecipeIngredient => 'Zutat';

  @override
  String get addRecipeQuantity => 'Menge';

  @override
  String get addRecipeAddIngredient => 'Zutat hinzufügen';

  @override
  String get addRecipeSteps => 'Zubereitungsschritte';

  @override
  String get addRecipeDescribeStep => 'Beschreibe den Schritt...';

  @override
  String get addRecipeAddStep => 'Schritt hinzufügen';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Zubereitungszeit (Min.)';

  @override
  String get addRecipeServingsCount => 'Portionen';

  @override
  String get addRecipeCaloriesPerServing => 'Kalorien pro Portion';

  @override
  String get addRecipeMacrosPerServing => 'Makros pro Portion';

  @override
  String get addRecipeProteinG => 'Eiweiß (g)';

  @override
  String get addRecipeCarbsG => 'Kohlenhydrate (g)';

  @override
  String get addRecipeFatG => 'Fett (g)';

  @override
  String get addRecipeCategory => 'Kategorie';

  @override
  String get addRecipeSave => 'Rezept speichern';

  @override
  String get addRecipeSuccess => 'Rezept erfolgreich hinzugefügt!';

  @override
  String get addRecipeError =>
      'Fehler beim Speichern. Bitte versuche es erneut.';

  @override
  String get addRecipeAtLeastOneIngredient =>
      'Füge mindestens eine Zutat hinzu.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Füge mindestens einen Zubereitungsschritt hinzu.';

  @override
  String get addRecipeEnterTitle => 'Titel eingeben';

  @override
  String get addRecipeRequired => 'Erforderlich';

  @override
  String get wellnessExercisesForYou => 'Übungen für dich';

  @override
  String get wellnessLongevityTips => 'Tipps für ein langes Leben';

  @override
  String get wellnessLongevityScore => 'Dein Langlebigkeits-Score';

  @override
  String get wellnessLongevityScoreDesc =>
      'Berechnet aus Streak, Kalorieneinhaltung und Übungen';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count aufeinanderfolgende Tage';
  }

  @override
  String get wellnessBodyRemodeling => 'Körperrekomposition';

  @override
  String get wellnessRecommendedExercises => 'Empfohlene Übungen';

  @override
  String get wellnessRomeNotBuilt => 'Rom wurde nicht an einem Tag erbaut';

  @override
  String get exerciseStretchingName => 'Morgendliches Dehnen';

  @override
  String get exerciseStretchingDesc =>
      '10 Minuten Dehnen für Flexibilität und Energie.';

  @override
  String get exerciseSquatsName => 'Kniebeugen';

  @override
  String get exerciseSquatsDesc =>
      '3 Sätze × 15 Wiederholungen. Das Fundament eines starken Körpers.';

  @override
  String get exerciseGluteBridgeName => 'Glute Bridge';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 Sätze × 20 Wiederholungen. Hervorragend für die Körperrekomposition.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 Sekunden. Starke Körpermitte = elegante Haltung.';

  @override
  String get exercisePostMealWalkName => 'Spaziergang nach dem Essen';

  @override
  String get exercisePostMealWalkDesc =>
      '15 Minuten leichtes Gehen. Senkt den Blutzucker um 30 %.';

  @override
  String get exerciseBreathingName => '4-7-8 Atemübung';

  @override
  String get exerciseBreathingDesc =>
      '4s einatmen, 7s halten, 8s ausatmen. Reduziert Stress.';

  @override
  String get tipHydrationTitle => 'Morgendliche Flüssigkeitszufuhr';

  @override
  String get tipHydrationDesc =>
      'Ein Glas Wasser am Morgen regt den Stoffwechsel an.';

  @override
  String get tipHarvardPlateTitle => 'Harvard-Teller';

  @override
  String get tipHarvardPlateDesc => '½ Gemüse, ¼ Eiweiß, ¼ Vollkornprodukte.';

  @override
  String get tipPostMealWalkTitle => 'Spaziergang nach dem Essen';

  @override
  String get tipPostMealWalkDesc =>
      '15 Minuten Gehen senkt den Blutzucker um 30 %.';

  @override
  String get tipSleepTitle => '7–8 Stunden schlafen';

  @override
  String get tipSleepDesc => 'Guter Schlaf ist die Grundlage der Gesundheit.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Fetter Fisch 2–3 Mal pro Woche.';

  @override
  String get tipStressTitle => 'Stress und Cortisol';

  @override
  String get tipStressDesc => 'Meditation senkt Cortisol und Entzündungen.';

  @override
  String get tipEatRainbowTitle => 'Iss den Regenbogen';

  @override
  String get tipEatRainbowDesc => 'Je bunter deine Teller, desto gesünder.';

  @override
  String get tipMuscleTitle => 'Muskeln = Langlebigkeit';

  @override
  String get tipMuscleDesc =>
      'Muskelmasse ist der beste Indikator für Langlebigkeit.';

  @override
  String get tipSocialTitle => 'Soziale Kontakte';

  @override
  String get tipSocialDesc =>
      'Gesunde soziale Beziehungen erhöhen die Lebenserwartung.';

  @override
  String get tipHydrationStudy =>
      'Ausreichende Flüssigkeitszufuhr ist essentiell für den Stoffwechsel, die Körpertemperaturregulation und die Organfunktion. Selbst leichte Dehydrierung kann die kognitive und körperliche Leistung beeinträchtigen.';

  @override
  String get tipHarvardPlateStudy =>
      'Eine Ernährung reich an Gemüse (halber Teller), Vollkornprodukten und magerem Protein reduziert das Risiko chronischer Erkrankungen um bis zu 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Nur 2-5 Minuten leichtes Gehen nach den Mahlzeiten reduziert Blutzuckerspitzen signifikant.';

  @override
  String get tipSleepStudy =>
      'Meta-Analyse mit 1,3 Millionen Teilnehmern: 7-8 Stunden Schlaf ist mit dem niedrigsten Mortalitätsrisiko verbunden.';

  @override
  String get tipOmega3Study =>
      'Regelmäßiger Konsum von Omega-3-Fettsäuren aus Fisch reduziert die kardiovaskuläre Mortalität um 8%.';

  @override
  String get tipStressStudy =>
      'Systematische Übersicht zeigt, dass Achtsamkeitsmeditation den Cortisolspiegel signifikant senkt.';

  @override
  String get tipEatRainbowStudy =>
      '5 Portionen vielfältiges Obst und Gemüse täglich waren mit einer 13% niedrigeren Gesamtmortalität verbunden.';

  @override
  String get tipMuscleStudy =>
      'Griffstärke ist ein stärkerer Prädiktor für Mortalität als der systolische Blutdruck.';

  @override
  String get tipSocialStudy =>
      'Meta-Analyse mit 308.849 Teilnehmern: starke soziale Beziehungen erhöhen die Überlebenschancen um 50%.';

  @override
  String get wellnessTapToReadStudy => 'Tippe, um die Studie zu lesen';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Studie von $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Vollständige Studie lesen';

  @override
  String get profileActiveDays => 'Aktive Tage';

  @override
  String get profileMealsLogged => 'Erfasste Mahlzeiten';

  @override
  String get profileAverageCalories => 'Durchschn. Kalorien';

  @override
  String get profileAchievements => 'Erfolge';

  @override
  String get profileBadgeFirstStep => 'Erster Schritt';

  @override
  String get profileBadge7Days => '7 Tage in Folge';

  @override
  String get profileBadge30Days => '30 Tage';

  @override
  String get profileBadge50Meals => '50 Mahlzeiten erfasst';

  @override
  String get profileBadgeFirstRecipe => 'Erstes Rezept';

  @override
  String get profileBadge100Days => '100 Tage';

  @override
  String get profileYourWeight => 'Dein Gewicht';

  @override
  String get profileNoRecordYet => 'Noch keine Einträge';

  @override
  String get profileAddWeight => 'Gewicht hinzufügen';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Speichern';

  @override
  String get profileWeeklyCalories => 'Wöchentliche Kalorien';

  @override
  String get profileSettings => 'Einstellungen';

  @override
  String get profileDarkMode => 'Dunkelmodus';

  @override
  String get profileDarkModeAutomatic =>
      'Ändert sich automatisch mit dem System';

  @override
  String get profileNotifications => 'Benachrichtigungen';

  @override
  String get profileUnits => 'Einheiten';

  @override
  String get profileMetric => 'Metrisch';

  @override
  String get profileSignOut => 'Abmelden';

  @override
  String get profileLanguage => 'Sprache';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonError => 'Fehler';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonMeal => 'Mahlzeit';

  @override
  String get commonExcellentChoice => 'Ausgezeichnete Wahl!';

  @override
  String get proverbMensSana => 'Ein gesunder Geist in einem gesunden Körper';

  @override
  String get proverbNullaDies => 'Kein Tag ohne Fortschritt';

  @override
  String get proverbGuttaCavat =>
      'Steter Tropfen höhlt den Stein, Beständigkeit schlägt Intensität';

  @override
  String get proverbFestinaLente =>
      'Eile mit Weile, Ergebnisse kommen nach und nach';

  @override
  String get proverbFaberEst => 'Jeder ist seines Glückes Schmied';

  @override
  String get proverbPerAspera => 'Durch Mühen zu den Sternen';

  @override
  String get proverbInMedio => 'Tugend liegt im Gleichgewicht';

  @override
  String get proverbOmulSfinteste => 'Du gibst deinen Gewohnheiten ihren Wert';

  @override
  String get proverbGrijaDeAzi => 'Vorsorge heute verhindert Schaden morgen';

  @override
  String get proverbCineSeScola => 'Der frühe Vogel fängt den Wurm';

  @override
  String get proverbPicaturaMica => 'Der kleine Tropfen höhlt den großen Stein';

  @override
  String get cameraAddFood => 'Essen hinzufügen';

  @override
  String get cameraAddFoodDesc => 'Wähle eine Methode';

  @override
  String get cameraScanFood => 'Essen scannen';

  @override
  String get cameraScanFoodDesc => 'Foto aufnehmen oder aus der Galerie wählen';

  @override
  String get cameraScanBarcode => 'Barcode';

  @override
  String get cameraScanBarcodeDesc => 'Produkt-Barcode scannen';

  @override
  String get cameraScanLabel => 'Nährwertetikett';

  @override
  String get cameraScanLabelDesc => 'Etikett fotografieren';

  @override
  String get cameraManualEntry => 'Manuell eingeben';

  @override
  String get cameraManualEntryDesc => 'Nährwerte eingeben';

  @override
  String get cameraScanFridge => 'Kühlschrank scannen';

  @override
  String get cameraScanFridgeDesc => 'Rezepte aus Zutaten entdecken';

  @override
  String get manualEntryTitle => 'Manuell hinzufügen';

  @override
  String get manualEntryFoodName => 'Lebensmittelname';

  @override
  String get manualEntryFoodNameHint => 'z. B. Hähnchenbrust';

  @override
  String get manualEntryEstimate => 'Mit KI schätzen';

  @override
  String get manualEntryEstimating => 'Werte werden geschätzt...';

  @override
  String get manualEntryEstimated => 'Werte von KI geschätzt';

  @override
  String get manualEntryOrManual => 'oder manuell ausfüllen';

  @override
  String get manualEntryCalories => 'Kalorien (kcal)';

  @override
  String get manualEntryProtein => 'Eiweiß (g)';

  @override
  String get manualEntryCarbs => 'Kohlenhydrate (g)';

  @override
  String get manualEntryFat => 'Fett (g)';

  @override
  String get manualEntryQuantity => 'Menge';

  @override
  String get manualEntryQuantityHint => 'z. B. 200 g, 1 Stück';

  @override
  String get manualEntryAdd => 'Zum Tagebuch hinzufügen';

  @override
  String get manualEntrySuccess => 'Lebensmittel erfolgreich hinzugefügt!';

  @override
  String get manualEntryRequiredField => 'Pflichtfeld';

  @override
  String get manualEntryInvalidNumber => 'Gib eine gültige Zahl ein';

  @override
  String get manualEntryNegativeError => 'Darf nicht negativ sein';

  @override
  String get manualEntryHighCalorieWarning => 'Über 2000 kcal pro Mahlzeit';

  @override
  String get wellnessScoreStreak => 'Serie';

  @override
  String get wellnessScoreExercises => 'Übungen';

  @override
  String get wellnessScoreNutrition => 'Ernährung';

  @override
  String get wellnessScoreConsistency => 'Beständigkeit';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points Punkte';
  }

  @override
  String get wellnessProfileError => 'Fehler beim Laden des Profils.';

  @override
  String get barcodeTitle => 'Barcode scannen';

  @override
  String get barcodePointCamera => 'Richte die Kamera auf einen Barcode';

  @override
  String get barcodeProductNotFound => 'Produkt nicht gefunden';

  @override
  String get barcodeProductNotFoundDesc =>
      'Dieses Produkt ist nicht in der Datenbank';

  @override
  String get barcodeTryAgain => 'Erneut versuchen';

  @override
  String get barcodeAddToJournal => 'Zum Tagebuch hinzufügen';

  @override
  String get barcodeNutritionPer100g => 'Nährwerte pro 100 g';

  @override
  String get barcodeServingSize => 'Portionsgröße';

  @override
  String get barcodeNoNutrition => 'Nährwertangaben nicht verfügbar';

  @override
  String get barcodeProductAdded => 'Produkt erfolgreich hinzugefügt!';

  @override
  String get barcodeServings => 'Portionen';

  @override
  String get labelScanTitle => 'Etikett scannen';

  @override
  String get labelScanDesc => 'Fotografiere das Nährwertetikett';

  @override
  String get labelAnalyzing => 'Nährwertetikett wird gelesen...';

  @override
  String get fridgeScanTitle => 'Kühlschrank scannen';

  @override
  String get fridgeScanDesc => 'Fotografiere den Inhalt deines Kühlschranks';

  @override
  String get fridgeAnalyzing => 'Kühlschrankinhalt wird analysiert...';

  @override
  String get fridgeIdentifying => 'Zutaten werden erkannt...';

  @override
  String get fridgeFindingRecipes => 'Passende Rezepte werden gesucht...';

  @override
  String get fridgeIngredientsFound => 'Gefundene Zutaten';

  @override
  String get fridgeSuggestedRecipes => 'Rezeptvorschläge';

  @override
  String get fridgeNoRecipesFound => 'Keine passenden Rezepte gefunden';

  @override
  String get fridgeCookThis => 'Das kochen';

  @override
  String fridgeServings(int count) {
    return '$count Portionen';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get languageSelectionTitle => 'Sprache wählen';

  @override
  String get languageSelectionContinue => 'Weiter';

  @override
  String get recipeCatBreakfast => 'Frühstück';

  @override
  String get recipeCatLunch => 'Mittagessen';

  @override
  String get recipeCatDinner => 'Abendessen';

  @override
  String get recipeCatSnack => 'Snack';

  @override
  String get recipeByAuthor => 'von';

  @override
  String get recipeDetailError => 'Fehler';

  @override
  String get recipeTitle_local_1 => 'Gemüseomelett';

  @override
  String get recipeCat_local_1 => 'Frühstück';

  @override
  String get recipeIng_local_1_0 => 'Eier';

  @override
  String get recipeIngQty_local_1_0 => '3 Stk.';

  @override
  String get recipeIng_local_1_1 => 'Rote Paprika';

  @override
  String get recipeIngQty_local_1_1 => '½ Stk.';

  @override
  String get recipeIng_local_1_2 => 'Kirschtomaten';

  @override
  String get recipeIngQty_local_1_2 => '5 Stk.';

  @override
  String get recipeIng_local_1_3 => 'Frühlingszwiebel';

  @override
  String get recipeIngQty_local_1_3 => '2 Stangen';

  @override
  String get recipeIng_local_1_4 => 'Feta-Käse';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Olivenöl';

  @override
  String get recipeIngQty_local_1_5 => '1 EL';

  @override
  String get recipeIng_local_1_6 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_1_6 => 'nach Geschmack';

  @override
  String get recipeStep_local_1_0 =>
      'Die Eier in einer Schüssel mit einer Prise Salz und Pfeffer verquirlen.';

  @override
  String get recipeStep_local_1_1 =>
      'Die Paprika und Kirschtomaten in kleine Würfel schneiden, die Frühlingszwiebel in dünne Ringe schneiden.';

  @override
  String get recipeStep_local_1_2 =>
      'Das Öl in einer beschichteten Pfanne bei mittlerer Hitze erhitzen.';

  @override
  String get recipeStep_local_1_3 =>
      'Die verquirlten Eier hineingießen und 1-2 Minuten stocken lassen.';

  @override
  String get recipeStep_local_1_4 =>
      'Das Gemüse und den zerbröselten Feta hinzufügen, das Omelett zusammenklappen und weitere 2 Minuten garen.';

  @override
  String get recipeTitle_local_2 => 'Gegrillte Hähnchenbrust';

  @override
  String get recipeCat_local_2 => 'Mittagessen';

  @override
  String get recipeIng_local_2_0 => 'Hähnchenbrust';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Olivenöl';

  @override
  String get recipeIngQty_local_2_1 => '1 EL';

  @override
  String get recipeIng_local_2_2 => 'Knoblauch';

  @override
  String get recipeIngQty_local_2_2 => '2 Zehen';

  @override
  String get recipeIng_local_2_3 => 'Zitrone';

  @override
  String get recipeIngQty_local_2_3 => '½ Stk.';

  @override
  String get recipeIng_local_2_4 => 'Getrockneter Oregano';

  @override
  String get recipeIngQty_local_2_4 => '1 TL';

  @override
  String get recipeIng_local_2_5 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_2_5 => 'nach Geschmack';

  @override
  String get recipeIng_local_2_6 => 'Grüner Salat';

  @override
  String get recipeIngQty_local_2_6 => 'zum Servieren';

  @override
  String get recipeStep_local_2_0 =>
      'Die Hähnchenbrust mit Öl, gepresstem Knoblauch, Zitronensaft, Oregano, Salz und Pfeffer 10 Minuten marinieren.';

  @override
  String get recipeStep_local_2_1 =>
      'Den Grill oder die Grillpfanne auf hoher Stufe vorheizen.';

  @override
  String get recipeStep_local_2_2 =>
      'Das Hähnchen 5-6 Minuten pro Seite grillen, bis goldene Grillstreifen entstehen.';

  @override
  String get recipeStep_local_2_3 =>
      'Das Fleisch 3 Minuten ruhen lassen, bevor es aufgeschnitten wird.';

  @override
  String get recipeStep_local_2_4 =>
      'In Scheiben geschnitten auf einem Bett aus grünem Salat mit einer Zitronenspalte servieren.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Frühstück';

  @override
  String get recipeIng_local_3_0 => 'Haferflocken';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Mandelmilch';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Griechischer Joghurt';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Chiasamen';

  @override
  String get recipeIngQty_local_3_3 => '1 EL';

  @override
  String get recipeIng_local_3_4 => 'Honig';

  @override
  String get recipeIngQty_local_3_4 => '1 TL';

  @override
  String get recipeIng_local_3_5 => 'Waldbeeren';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banane';

  @override
  String get recipeIngQty_local_3_6 => '½ Stk.';

  @override
  String get recipeStep_local_3_0 =>
      'Haferflocken, Mandelmilch, Joghurt und Chiasamen in einem Glas vermischen.';

  @override
  String get recipeStep_local_3_1 => 'Den Honig hinzufügen und gut umrühren.';

  @override
  String get recipeStep_local_3_2 =>
      'Abdecken und über Nacht in den Kühlschrank stellen (mindestens 6 Stunden).';

  @override
  String get recipeStep_local_3_3 =>
      'Am Morgen mit Bananenscheiben und Waldbeeren garnieren.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Frühstück';

  @override
  String get recipeIng_local_4_0 => 'Gefrorene Banane';

  @override
  String get recipeIngQty_local_4_0 => '1 Stk.';

  @override
  String get recipeIng_local_4_1 => 'Gefrorene Waldbeeren';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Kokosmilch';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Leinsamen';

  @override
  String get recipeIngQty_local_4_4 => '1 TL';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ Stk.';

  @override
  String get recipeStep_local_4_0 =>
      'Die gefrorene Banane, Waldbeeren und Kokosmilch zu einer dicken Creme mixen.';

  @override
  String get recipeStep_local_4_1 => 'Die Creme in eine Schüssel gießen.';

  @override
  String get recipeStep_local_4_2 =>
      'Mit Granola, Kiwischeiben und Leinsamen garnieren.';

  @override
  String get recipeTitle_local_5 => 'Avocado-Toast';

  @override
  String get recipeCat_local_5 => 'Frühstück';

  @override
  String get recipeIng_local_5_0 => 'Vollkornbrot';

  @override
  String get recipeIngQty_local_5_0 => '2 Scheiben';

  @override
  String get recipeIng_local_5_1 => 'Reife Avocado';

  @override
  String get recipeIngQty_local_5_1 => '1 Stk.';

  @override
  String get recipeIng_local_5_2 => 'Zitrone';

  @override
  String get recipeIngQty_local_5_2 => 'ein paar Tropfen';

  @override
  String get recipeIng_local_5_3 => 'Kirschtomaten';

  @override
  String get recipeIngQty_local_5_3 => '4 Stk.';

  @override
  String get recipeIng_local_5_4 => 'Chiliflocken';

  @override
  String get recipeIngQty_local_5_4 => 'optional';

  @override
  String get recipeIng_local_5_5 => 'Meersalz';

  @override
  String get recipeIngQty_local_5_5 => 'eine Prise';

  @override
  String get recipeStep_local_5_0 =>
      'Die Vollkornbrotscheiben knusprig toasten.';

  @override
  String get recipeStep_local_5_1 =>
      'Die Avocado schälen und mit einer Gabel zerdrücken, Zitronensaft und Salz hinzufügen.';

  @override
  String get recipeStep_local_5_2 =>
      'Die Avocadocreme auf das getoastete Brot streichen.';

  @override
  String get recipeStep_local_5_3 =>
      'Mit halbierten Kirschtomaten und Chiliflocken garnieren.';

  @override
  String get recipeTitle_local_6 => 'Griechischer Salat';

  @override
  String get recipeCat_local_6 => 'Mittagessen';

  @override
  String get recipeIng_local_6_0 => 'Gurken';

  @override
  String get recipeIngQty_local_6_0 => '1 Stk.';

  @override
  String get recipeIng_local_6_1 => 'Tomaten';

  @override
  String get recipeIngQty_local_6_1 => '2 Stk.';

  @override
  String get recipeIng_local_6_2 => 'Grüne Paprika';

  @override
  String get recipeIngQty_local_6_2 => '1 Stk.';

  @override
  String get recipeIng_local_6_3 => 'Rote Zwiebel';

  @override
  String get recipeIngQty_local_6_3 => '½ Stk.';

  @override
  String get recipeIng_local_6_4 => 'Kalamata-Oliven';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Feta-Käse';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Natives Olivenöl extra';

  @override
  String get recipeIngQty_local_6_6 => '2 EL';

  @override
  String get recipeIng_local_6_7 => 'Getrockneter Oregano';

  @override
  String get recipeIngQty_local_6_7 => '½ TL';

  @override
  String get recipeStep_local_6_0 =>
      'Gurken, Tomaten und Paprika in große Würfel schneiden.';

  @override
  String get recipeStep_local_6_1 =>
      'Die rote Zwiebel in dünne Halbringe schneiden.';

  @override
  String get recipeStep_local_6_2 =>
      'Das Gemüse in einer großen Schüssel vermengen, die Oliven hinzufügen.';

  @override
  String get recipeStep_local_6_3 =>
      'Den Feta-Käse obenauf legen (am Stück oder zerbröselt).';

  @override
  String get recipeStep_local_6_4 =>
      'Mit Olivenöl beträufeln und Oregano darüber streuen.';

  @override
  String get recipeTitle_local_7 => 'Pasta mit Thunfisch';

  @override
  String get recipeCat_local_7 => 'Abendessen';

  @override
  String get recipeIng_local_7_0 => 'Vollkorn-Penne';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Thunfisch in Wasser (Dose)';

  @override
  String get recipeIngQty_local_7_1 => '1 Dose';

  @override
  String get recipeIng_local_7_2 => 'Kirschtomaten';

  @override
  String get recipeIngQty_local_7_2 => '8 Stk.';

  @override
  String get recipeIng_local_7_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_7_3 => '2 Zehen';

  @override
  String get recipeIng_local_7_4 => 'Olivenöl';

  @override
  String get recipeIngQty_local_7_4 => '1 EL';

  @override
  String get recipeIng_local_7_5 => 'Frisches Basilikum';

  @override
  String get recipeIngQty_local_7_5 => 'einige Blätter';

  @override
  String get recipeIng_local_7_6 => 'Parmesan';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Die Pasta nach Packungsanleitung kochen. Abgießen und 50 ml Kochwasser aufbewahren.';

  @override
  String get recipeStep_local_7_1 =>
      'In einer großen Pfanne den Knoblauch in Olivenöl 30 Sekunden anschwitzen.';

  @override
  String get recipeStep_local_7_2 =>
      'Die halbierten Kirschtomaten hinzufügen und 3-4 Minuten garen.';

  @override
  String get recipeStep_local_7_3 =>
      'Den abgetropften Thunfisch und die gekochte Pasta hinzufügen, plus etwas Kochwasser.';

  @override
  String get recipeStep_local_7_4 =>
      'Mit geriebenem Parmesan und frischem Basilikum servieren.';

  @override
  String get recipeTitle_local_8 => 'Cremige Tomatensuppe';

  @override
  String get recipeCat_local_8 => 'Mittagessen';

  @override
  String get recipeIng_local_8_0 => 'Geröstete Dosentomaten';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Zwiebel';

  @override
  String get recipeIngQty_local_8_1 => '1 Stk.';

  @override
  String get recipeIng_local_8_2 => 'Knoblauch';

  @override
  String get recipeIngQty_local_8_2 => '3 Zehen';

  @override
  String get recipeIng_local_8_3 => 'Gemüsebrühe';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Kochsahne';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Olivenöl';

  @override
  String get recipeIngQty_local_8_5 => '1 EL';

  @override
  String get recipeIng_local_8_6 => 'Getrocknetes Basilikum';

  @override
  String get recipeIngQty_local_8_6 => '1 TL';

  @override
  String get recipeIng_local_8_7 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_8_7 => 'nach Geschmack';

  @override
  String get recipeStep_local_8_0 =>
      'Die gewürfelte Zwiebel und den Knoblauch in Olivenöl 3-4 Minuten anschwitzen.';

  @override
  String get recipeStep_local_8_1 =>
      'Die Dosentomaten, Brühe und Basilikum hinzufügen. 15 Minuten köcheln lassen.';

  @override
  String get recipeStep_local_8_2 =>
      'Alles mit einem Stabmixer glatt pürieren.';

  @override
  String get recipeStep_local_8_3 =>
      'Die Sahne einrühren und mit Salz und Pfeffer abschmecken.';

  @override
  String get recipeStep_local_8_4 =>
      'Heiß servieren mit einem Sahnetupfer und Croutons.';

  @override
  String get recipeTitle_local_9 => 'Gegrillter Lachs';

  @override
  String get recipeCat_local_9 => 'Abendessen';

  @override
  String get recipeIng_local_9_0 => 'Lachsfilet';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Olivenöl';

  @override
  String get recipeIngQty_local_9_1 => '1 EL';

  @override
  String get recipeIng_local_9_2 => 'Zitrone';

  @override
  String get recipeIngQty_local_9_2 => '1 Stk.';

  @override
  String get recipeIng_local_9_3 => 'Frischer Dill';

  @override
  String get recipeIngQty_local_9_3 => '2 EL';

  @override
  String get recipeIng_local_9_4 => 'Spargel';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_9_5 => 'nach Geschmack';

  @override
  String get recipeStep_local_9_0 =>
      'Das Lachsfilet mit Salz, Pfeffer und Zitronensaft würzen.';

  @override
  String get recipeStep_local_9_1 =>
      'Den Grill auf hoher Stufe vorheizen. Den Lachs mit Olivenöl einpinseln.';

  @override
  String get recipeStep_local_9_2 =>
      'Den Lachs mit der Hautseite nach unten 4 Minuten grillen, dann wenden und weitere 3 Minuten garen.';

  @override
  String get recipeStep_local_9_3 =>
      'Gleichzeitig den mit Öl bestrichenen Spargel 3-4 Minuten grillen.';

  @override
  String get recipeStep_local_9_4 =>
      'Den Lachs auf dem Spargel mit frischem Dill und einer Zitronenspalte servieren.';

  @override
  String get recipeTitle_local_10 => 'Caesar-Salat';

  @override
  String get recipeCat_local_10 => 'Mittagessen';

  @override
  String get recipeIng_local_10_0 => 'Römersalat';

  @override
  String get recipeIngQty_local_10_0 => '1 großer Kopf';

  @override
  String get recipeIng_local_10_1 => 'Gegrillte Hähnchenbrust';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Croutons';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Caesar-Dressing';

  @override
  String get recipeIngQty_local_10_4 => '2 EL';

  @override
  String get recipeIng_local_10_5 => 'Zitrone';

  @override
  String get recipeIngQty_local_10_5 => 'ein paar Tropfen';

  @override
  String get recipeStep_local_10_0 =>
      'Den Römersalat waschen und in große Stücke zupfen.';

  @override
  String get recipeStep_local_10_1 =>
      'Die gegarte Hähnchenbrust in dünne Streifen schneiden.';

  @override
  String get recipeStep_local_10_2 =>
      'Den Salat mit dem Caesar-Dressing vermengen.';

  @override
  String get recipeStep_local_10_3 =>
      'Das Hähnchen, die Croutons und den geriebenen Parmesan darüber geben.';

  @override
  String get recipeStep_local_10_4 =>
      'Mit ein paar Tropfen Zitronensaft beträufeln und sofort servieren.';

  @override
  String get recipeTitle_local_11 => 'Polenta mit Käse';

  @override
  String get recipeCat_local_11 => 'Abendessen';

  @override
  String get recipeIng_local_11_0 => 'Maisgrieß';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Wasser';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Telemea-Käse';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Sauerrahm';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Butter';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Salz';

  @override
  String get recipeIngQty_local_11_5 => '½ TL';

  @override
  String get recipeStep_local_11_0 =>
      'Das Salzwasser in einem Topf zum Kochen bringen.';

  @override
  String get recipeStep_local_11_1 =>
      'Wenn es kocht, den Maisgrieß unter ständigem Rühren einrieseln lassen.';

  @override
  String get recipeStep_local_11_2 =>
      'Bei niedriger Hitze 20 Minuten kochen, gelegentlich umrühren.';

  @override
  String get recipeStep_local_11_3 =>
      'Die heiße Polenta mit zerbröseltem Telemea-Käse, Sauerrahm und einem Stückchen Butter servieren.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Mittagessen';

  @override
  String get recipeIng_local_12_0 => 'Brauner Reis';

  @override
  String get recipeIngQty_local_12_0 => '80 g (trocken)';

  @override
  String get recipeIng_local_12_1 => 'Kichererbsen (Dose)';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocado';

  @override
  String get recipeIngQty_local_12_2 => '½ Stk.';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Karotte';

  @override
  String get recipeIngQty_local_12_4 => '1 Stk.';

  @override
  String get recipeIng_local_12_5 => 'Rotkohl';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Tahini-Soße';

  @override
  String get recipeIngQty_local_12_6 => '2 EL';

  @override
  String get recipeIng_local_12_7 => 'Sesamsamen';

  @override
  String get recipeIngQty_local_12_7 => '1 TL';

  @override
  String get recipeStep_local_12_0 =>
      'Den braunen Reis nach Packungsanleitung kochen.';

  @override
  String get recipeStep_local_12_1 =>
      'Die Karotte raspeln und den Rotkohl in feine Streifen schneiden. Die Avocado in Scheiben schneiden.';

  @override
  String get recipeStep_local_12_2 =>
      'Die Kichererbsen mit einer Prise Paprikapulver und Salz 3 Minuten in der Pfanne erwärmen.';

  @override
  String get recipeStep_local_12_3 =>
      'Alles in einer Schüssel anrichten: Reis, Kichererbsen, Avocado, Edamame, Karotte, Rotkohl.';

  @override
  String get recipeStep_local_12_4 =>
      'Mit Tahini-Soße beträufeln und Sesamsamen darüber streuen.';

  @override
  String get recipeTitle_local_13 => 'Protein-Pancakes';

  @override
  String get recipeCat_local_13 => 'Frühstück';

  @override
  String get recipeIng_local_13_0 => 'Reife Banane';

  @override
  String get recipeIngQty_local_13_0 => '1 Stk.';

  @override
  String get recipeIng_local_13_1 => 'Eier';

  @override
  String get recipeIngQty_local_13_1 => '2 Stk.';

  @override
  String get recipeIng_local_13_2 => 'Vanille-Whey-Protein';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Haferflocken';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Natron';

  @override
  String get recipeIngQty_local_13_4 => 'eine Messerspitze';

  @override
  String get recipeIng_local_13_5 => 'Waldbeeren';

  @override
  String get recipeIngQty_local_13_5 => 'zum Garnieren';

  @override
  String get recipeIng_local_13_6 => 'Ahornsirup';

  @override
  String get recipeIngQty_local_13_6 => '1 TL';

  @override
  String get recipeStep_local_13_0 =>
      'Banane, Eier, Proteinpulver, Haferflocken und Natron zu einem glatten Teig mixen.';

  @override
  String get recipeStep_local_13_1 =>
      'Eine beschichtete Pfanne bei mittlerer bis niedriger Hitze erhitzen.';

  @override
  String get recipeStep_local_13_2 =>
      'Jeweils 2 Esslöffel Teig pro Pancake in die Pfanne geben.';

  @override
  String get recipeStep_local_13_3 =>
      '2 Minuten auf einer Seite backen (bis Blasen entstehen), dann 1 Minute auf der anderen Seite.';

  @override
  String get recipeStep_local_13_4 =>
      'Gestapelt mit Waldbeeren und einem Schuss Ahornsirup servieren.';

  @override
  String get recipeTitle_local_14 => 'Hähnchen-Wrap';

  @override
  String get recipeCat_local_14 => 'Mittagessen';

  @override
  String get recipeIng_local_14_0 => 'Vollkorn-Tortilla';

  @override
  String get recipeIngQty_local_14_0 => '1 große';

  @override
  String get recipeIng_local_14_1 => 'Gegarte Hähnchenbrust';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Eisbergsalat';

  @override
  String get recipeIngQty_local_14_2 => '2 Blätter';

  @override
  String get recipeIng_local_14_3 => 'Tomaten';

  @override
  String get recipeIngQty_local_14_3 => '½ Stk.';

  @override
  String get recipeIng_local_14_4 => 'Griechischer Joghurt';

  @override
  String get recipeIngQty_local_14_4 => '2 EL';

  @override
  String get recipeIng_local_14_5 => 'Dijon-Senf';

  @override
  String get recipeIngQty_local_14_5 => '1 TL';

  @override
  String get recipeIng_local_14_6 => 'Maiskörner';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Den Joghurt mit dem Senf für das Dressing verrühren.';

  @override
  String get recipeStep_local_14_1 =>
      'Das Dressing auf die Tortilla streichen.';

  @override
  String get recipeStep_local_14_2 =>
      'Den gezupften Salat, das in Streifen geschnittene Hähnchen, die Tomatenscheiben und den Mais hinzufügen.';

  @override
  String get recipeStep_local_14_3 =>
      'Die Tortilla fest einrollen, dabei zuerst die Enden einklappen.';

  @override
  String get recipeStep_local_14_4 => 'Diagonal halbieren und servieren.';

  @override
  String get recipeTitle_local_15 => 'Quinoa-Bowl';

  @override
  String get recipeCat_local_15 => 'Abendessen';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (trocken)';

  @override
  String get recipeIng_local_15_1 => 'Süßkartoffel';

  @override
  String get recipeIngQty_local_15_1 => '1 mittelgroße';

  @override
  String get recipeIng_local_15_2 => 'Frischer Spinat';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Kichererbsen (Dose)';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Getrocknete Tomaten';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Olivenöl';

  @override
  String get recipeIngQty_local_15_5 => '1 EL';

  @override
  String get recipeIng_local_15_6 => 'Zitrone';

  @override
  String get recipeIngQty_local_15_6 => '½ Stk.';

  @override
  String get recipeIng_local_15_7 => 'Kürbiskerne';

  @override
  String get recipeIngQty_local_15_7 => '1 EL';

  @override
  String get recipeStep_local_15_0 =>
      'Die Quinoa nach Packungsanleitung kochen (in der Regel 15 Minuten in der doppelten Menge Wasser).';

  @override
  String get recipeStep_local_15_1 =>
      'Die Süßkartoffel würfeln und bei 200°C mit etwas Öl 15 Minuten backen.';

  @override
  String get recipeStep_local_15_2 =>
      'Die Kichererbsen mit einer Prise Paprikapulver in der Pfanne erwärmen.';

  @override
  String get recipeStep_local_15_3 =>
      'Alles in einer Schüssel anrichten: Quinoa, Süßkartoffel, Spinat, Kichererbsen, getrocknete Tomaten.';

  @override
  String get recipeStep_local_15_4 =>
      'Mit Olivenöl und Zitronensaft beträufeln, Kürbiskerne darüber streuen.';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'Body-Mass-Index';

  @override
  String get profileBmiUnderweight => 'Untergewicht';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Übergewicht';

  @override
  String get profileBmiObese => 'Fettleibig';

  @override
  String get homeLongevityScore => 'Langlebigkeits-Score';

  @override
  String homeBiologicalAge(int age) {
    return 'Dein Körper ist $age Jahre alt';
  }

  @override
  String get homeLongevityMotivationHigh => 'Ausgezeichnet! Weiter so!';

  @override
  String get homeLongevityMotivationMedium => 'Guter Fortschritt, mach weiter!';

  @override
  String get homeLongevityMotivationLow => 'Jeder Schritt zählt!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Du fügst deinem Leben $years Jahre hinzu';
  }

  @override
  String homeStreakDays(int count) {
    return '$count Tage';
  }

  @override
  String get profileBadge200Meals => '200 Mahlzeiten';

  @override
  String get profileBadge365Days => '365 Tage';

  @override
  String get profileBadgeHealthyBmi => 'Gesunder BMI';

  @override
  String get wellnessAiGuidance => 'Personalisierte Empfehlungen';

  @override
  String get aiGuidanceLowCalories =>
      'Du hast heute nicht genug gegessen. Vergiss nicht, deinen Körper zu versorgen!';

  @override
  String get aiGuidanceHighCalories =>
      'Du hast das Ziel etwas überschritten. Morgen ist ein neuer Tag!';

  @override
  String get aiGuidanceGoodCalories =>
      'Ausgezeichnet! Du bist heute mit den Kalorien auf Kurs.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count aufeinanderfolgende Tage! Deine Gewohnheiten bauen Langlebigkeit auf.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Alle Übungen abgeschlossen! Dein Langlebigkeits-Score steigt.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Du hast heute noch Übungen zu machen. Jede Bewegung zählt!';

  @override
  String get aiGuidanceHydration =>
      'Vergiss das Wasser nicht! Hydratation ist der Schlüssel zur Energie.';

  @override
  String get aiGuidanceWalk =>
      'Ein 15-minütiger Spaziergang nach dem Essen senkt den Blutzucker um 30%.';

  @override
  String get authEmailLabel => 'E-Mail';

  @override
  String get authPasswordLabel => 'Passwort';

  @override
  String get languageSelectionSubtitle =>
      'Du kannst dies später in den Einstellungen ändern';

  @override
  String get offlineBanner => 'Keine Internetverbindung';

  @override
  String get onboardingDietaryTitle => 'Ernährungspräferenzen?';

  @override
  String get onboardingDietarySubtitle =>
      'Wir passen Rezepte und Tipps für dich an';

  @override
  String get onboardingDietaryNone => 'Keine Einschränkungen';

  @override
  String get onboardingDietaryVegetarian => 'Vegetarisch';

  @override
  String get onboardingDietaryVegan => 'Vegan';

  @override
  String get onboardingDietaryPescatarian => 'Pescetarisch';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Tägliches Wasserziel';

  @override
  String get onboardingWaterSubtitle => 'Wie viele Gläser Wasser pro Tag?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count Gläser';
  }

  @override
  String get onboardingMealsTitle => 'Mahlzeiten pro Tag';

  @override
  String get onboardingMealsSubtitle =>
      'Wie viele Mahlzeiten isst du normalerweise?';

  @override
  String onboardingMealsCount(int count) {
    return '$count Mahlzeiten';
  }

  @override
  String get onboardingNotifTitle => 'Bleib dran';

  @override
  String get onboardingNotifSubtitle =>
      'Erhalte sanfte Erinnerungen für Mahlzeiten, Wasser und Übungen';

  @override
  String get onboardingNotifEnable => 'Benachrichtigungen aktivieren';

  @override
  String get onboardingNotifSkip => 'Vielleicht später';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Kohlrouladen)';

  @override
  String get recipeCat_local_16 => 'Abendessen';

  @override
  String get recipeIng_local_16_0 => 'Sauerkrautblätter';

  @override
  String get recipeIngQty_local_16_0 => '8 Stk.';

  @override
  String get recipeIng_local_16_1 => 'Gemischtes Hackfleisch';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Reis';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Zwiebel';

  @override
  String get recipeIngQty_local_16_3 => '1 Stk.';

  @override
  String get recipeIng_local_16_4 => 'Tomatenmark';

  @override
  String get recipeIngQty_local_16_4 => '2 EL';

  @override
  String get recipeIng_local_16_5 => 'Sauerrahm';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_16_6 => 'nach Geschmack';

  @override
  String get recipeStep_local_16_0 =>
      'Die Füllung aus Hackfleisch, gekochtem Reis, fein gewürfelter Zwiebel, Salz und Pfeffer zubereiten.';

  @override
  String get recipeStep_local_16_1 =>
      'Einen Löffel Füllung auf jedes Kohlblatt geben und fest einrollen, dabei die Enden einklappen.';

  @override
  String get recipeStep_local_16_2 =>
      'Die Rouladen in einem schweren Topf schichten, dazwischen Tomatenmark mit Wasser vermischt hinzufügen.';

  @override
  String get recipeStep_local_16_3 =>
      'Zugedeckt bei niedriger Hitze 2 Stunden köcheln lassen, regelmäßig den Flüssigkeitsstand prüfen.';

  @override
  String get recipeStep_local_16_4 => 'Heiß mit Sauerrahm servieren.';

  @override
  String get recipeTitle_local_17 => 'Kuttelsuppe';

  @override
  String get recipeCat_local_17 => 'Mittagessen';

  @override
  String get recipeIng_local_17_0 => 'Rinderkutteln';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Zwiebel';

  @override
  String get recipeIngQty_local_17_1 => '1 Stk.';

  @override
  String get recipeIng_local_17_2 => 'Karotte';

  @override
  String get recipeIngQty_local_17_2 => '1 Stk.';

  @override
  String get recipeIng_local_17_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_17_3 => '4 Zehen';

  @override
  String get recipeIng_local_17_4 => 'Sauerrahm';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Eigelb';

  @override
  String get recipeIngQty_local_17_5 => '2 Stk.';

  @override
  String get recipeIng_local_17_6 => 'Essig';

  @override
  String get recipeIngQty_local_17_6 => '2 EL';

  @override
  String get recipeIng_local_17_7 => 'Peperoni';

  @override
  String get recipeIngQty_local_17_7 => 'nach Geschmack';

  @override
  String get recipeStep_local_17_0 =>
      'Die gereinigten Kutteln in Salzwasser 2-3 Stunden weich kochen.';

  @override
  String get recipeStep_local_17_1 =>
      'Die gegarten Kutteln in dünne Streifen schneiden.';

  @override
  String get recipeStep_local_17_2 =>
      'Gewürfelte Zwiebel und geriebene Karotte anschwitzen und zur Kuttelbrühe geben.';

  @override
  String get recipeStep_local_17_3 =>
      '15 Minuten köcheln lassen, dann die Kuttelstreifen hinzufügen.';

  @override
  String get recipeStep_local_17_4 =>
      'Eigelb mit Sauerrahm und Essig verrühren, mit heißer Brühe temperieren und dann in die Suppe einrühren.';

  @override
  String get recipeStep_local_17_5 =>
      'Heiß servieren mit Peperoni und extra Essig dazu.';

  @override
  String get recipeTitle_local_18 => 'Gefüllte Paprika';

  @override
  String get recipeCat_local_18 => 'Abendessen';

  @override
  String get recipeIng_local_18_0 => 'Paprikaschoten';

  @override
  String get recipeIngQty_local_18_0 => '4 Stk.';

  @override
  String get recipeIng_local_18_1 =>
      'Gemischtes Hackfleisch (Schwein und Rind)';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Reis';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Zwiebel';

  @override
  String get recipeIngQty_local_18_3 => '1 Stk.';

  @override
  String get recipeIng_local_18_4 => 'Dosentomaten';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Sauerrahm';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Frische Petersilie';

  @override
  String get recipeIngQty_local_18_6 => 'eine Handvoll';

  @override
  String get recipeStep_local_18_0 =>
      'Die Paprika aushöhlen, Kerne und Trennwände entfernen.';

  @override
  String get recipeStep_local_18_1 =>
      'Hackfleisch mit gekochtem Reis, gewürfelter Zwiebel, gehackter Petersilie, Salz und Pfeffer mischen.';

  @override
  String get recipeStep_local_18_2 =>
      'Jede Paprika mit der Füllung füllen und aufrecht in einen Topf stellen.';

  @override
  String get recipeStep_local_18_3 =>
      'Dosentomaten über die Paprika gießen, Wasser bis zur Hälfte auffüllen und 45 Minuten köcheln lassen.';

  @override
  String get recipeStep_local_18_4 => 'Mit Sauerrahm servieren.';

  @override
  String get recipeTitle_local_19 => 'Energy Balls';

  @override
  String get recipeCat_local_19 => 'Snack';

  @override
  String get recipeIng_local_19_0 => 'Haferflocken';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Erdnussbutter';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Honig';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Dunkle Schokoladenstückchen';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Chiasamen';

  @override
  String get recipeIngQty_local_19_4 => '1 EL';

  @override
  String get recipeIng_local_19_5 => 'Kokosflocken';

  @override
  String get recipeIngQty_local_19_5 => 'zum Wälzen';

  @override
  String get recipeStep_local_19_0 =>
      'Haferflocken, Erdnussbutter, Honig, Schokoladenstückchen und Chiasamen in einer Schüssel vermengen.';

  @override
  String get recipeStep_local_19_1 =>
      'Die Masse 15 Minuten im Kühlschrank fest werden lassen.';

  @override
  String get recipeStep_local_19_2 =>
      'Mit feuchten Händen zu kleinen Kugeln formen.';

  @override
  String get recipeStep_local_19_3 =>
      'Jede Kugel in Kokosflocken wälzen und mindestens 30 Minuten kalt stellen.';

  @override
  String get recipeTitle_local_20 => 'Teriyaki-Lachs-Bowl';

  @override
  String get recipeCat_local_20 => 'Abendessen';

  @override
  String get recipeIng_local_20_0 => 'Lachsfilet';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Sojasauce';

  @override
  String get recipeIngQty_local_20_1 => '2 EL';

  @override
  String get recipeIng_local_20_2 => 'Honig';

  @override
  String get recipeIngQty_local_20_2 => '1 EL';

  @override
  String get recipeIng_local_20_3 => 'Sesamöl';

  @override
  String get recipeIngQty_local_20_3 => '1 TL';

  @override
  String get recipeIng_local_20_4 => 'Gedämpfter Brokkoli';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Jasminreis';

  @override
  String get recipeIngQty_local_20_5 => '100 g trocken';

  @override
  String get recipeIng_local_20_6 => 'Sesamsamen';

  @override
  String get recipeIngQty_local_20_6 => '1 TL';

  @override
  String get recipeStep_local_20_0 =>
      'Sojasauce, Honig und Sesamöl für die Teriyaki-Glasur vermischen.';

  @override
  String get recipeStep_local_20_1 =>
      'Den Lachs in der Hälfte der Glasur 10 Minuten marinieren.';

  @override
  String get recipeStep_local_20_2 =>
      'Den Reis nach Packungsanleitung kochen, den Brokkoli dämpfen.';

  @override
  String get recipeStep_local_20_3 =>
      'Den Lachs 3-4 Minuten pro Seite in der Pfanne braten und mit der restlichen Glasur bestreichen.';

  @override
  String get recipeStep_local_20_4 =>
      'In einer Schüssel mit Reis und Brokkoli servieren, mit Sesamsamen bestreuen.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Mittagessen';

  @override
  String get recipeIng_local_21_0 => 'Reife Tomaten';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Gurke';

  @override
  String get recipeIngQty_local_21_1 => '1 Stk.';

  @override
  String get recipeIng_local_21_2 => 'Rote Paprika';

  @override
  String get recipeIngQty_local_21_2 => '1 Stk.';

  @override
  String get recipeIng_local_21_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_21_3 => '1 Zehe';

  @override
  String get recipeIng_local_21_4 => 'Olivenöl';

  @override
  String get recipeIngQty_local_21_4 => '2 EL';

  @override
  String get recipeIng_local_21_5 => 'Sherryessig';

  @override
  String get recipeIngQty_local_21_5 => '1 EL';

  @override
  String get recipeStep_local_21_0 =>
      'Tomaten, Gurke und Paprika grob zerkleinern.';

  @override
  String get recipeStep_local_21_1 =>
      'Alles mit Knoblauch, Olivenöl und Essig glatt pürieren.';

  @override
  String get recipeStep_local_21_2 =>
      'Mit Salz und Pfeffer abschmecken und mindestens 1 Stunde kalt stellen.';

  @override
  String get recipeStep_local_21_3 =>
      'Kalt servieren mit einem Schuss Olivenöl und gewürfelter Gurke obenauf.';

  @override
  String get recipeTitle_local_22 => 'Puten-Wok';

  @override
  String get recipeCat_local_22 => 'Abendessen';

  @override
  String get recipeIng_local_22_0 => 'Putenbrust';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Gemischte Paprika';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Brokkoliröschen';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Sojasauce';

  @override
  String get recipeIngQty_local_22_3 => '2 EL';

  @override
  String get recipeIng_local_22_4 => 'Ingwer';

  @override
  String get recipeIngQty_local_22_4 => '1 TL gerieben';

  @override
  String get recipeIng_local_22_5 => 'Knoblauch';

  @override
  String get recipeIngQty_local_22_5 => '2 Zehen';

  @override
  String get recipeIng_local_22_6 => 'Brauner Reis';

  @override
  String get recipeIngQty_local_22_6 => '100 g trocken';

  @override
  String get recipeStep_local_22_0 =>
      'Den braunen Reis nach Packungsanleitung kochen.';

  @override
  String get recipeStep_local_22_1 =>
      'Die Pute in Streifen schneiden und im heißen Wok 3-4 Minuten anbraten.';

  @override
  String get recipeStep_local_22_2 =>
      'Geschnittene Paprika, Brokkoli, gehackten Knoblauch und geriebenen Ingwer hinzufügen und 4 Minuten braten.';

  @override
  String get recipeStep_local_22_3 =>
      'Sojasauce darüber gießen und gleichmäßig vermengen.';

  @override
  String get recipeStep_local_22_4 =>
      'Das Wokgericht auf braunem Reis servieren.';

  @override
  String get recipeTitle_local_23 => 'Eiweiß-Omelett';

  @override
  String get recipeCat_local_23 => 'Frühstück';

  @override
  String get recipeIng_local_23_0 => 'Eiweiß';

  @override
  String get recipeIngQty_local_23_0 => '5 Stk.';

  @override
  String get recipeIng_local_23_1 => 'Frischer Spinat';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Champignons';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Fettarmer Käse';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Kirschtomaten';

  @override
  String get recipeIngQty_local_23_4 => '4 Stk.';

  @override
  String get recipeIng_local_23_5 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_23_5 => 'nach Geschmack';

  @override
  String get recipeStep_local_23_0 =>
      'Das Eiweiß mit Salz und Pfeffer leicht schaumig schlagen.';

  @override
  String get recipeStep_local_23_1 =>
      'Geschnittene Champignons und Spinat in einer beschichteten Pfanne 2 Minuten anschwitzen.';

  @override
  String get recipeStep_local_23_2 =>
      'Das Eiweiß hineingießen und bei mittlerer bis niedriger Hitze fast vollständig stocken lassen.';

  @override
  String get recipeStep_local_23_3 =>
      'Halbierte Tomaten und Käse hinzufügen, zusammenklappen und sofort servieren.';

  @override
  String get recipeTitle_local_24 => 'Lammkoteletts mit Kräutern';

  @override
  String get recipeCat_local_24 => 'Abendessen';

  @override
  String get recipeIng_local_24_0 => 'Lammkoteletts';

  @override
  String get recipeIngQty_local_24_0 => '4 Stk.';

  @override
  String get recipeIng_local_24_1 => 'Frischer Rosmarin';

  @override
  String get recipeIngQty_local_24_1 => '2 Zweige';

  @override
  String get recipeIng_local_24_2 => 'Frischer Thymian';

  @override
  String get recipeIngQty_local_24_2 => '2 Zweige';

  @override
  String get recipeIng_local_24_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_24_3 => '3 Zehen';

  @override
  String get recipeIng_local_24_4 => 'Olivenöl';

  @override
  String get recipeIngQty_local_24_4 => '2 EL';

  @override
  String get recipeIng_local_24_5 => 'Zitrone';

  @override
  String get recipeIngQty_local_24_5 => '1 Stk.';

  @override
  String get recipeIng_local_24_6 => 'Süßkartoffel';

  @override
  String get recipeIngQty_local_24_6 => '1 mittelgroße';

  @override
  String get recipeIng_local_24_7 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_24_7 => 'nach Geschmack';

  @override
  String get recipeStep_local_24_0 =>
      'Die Lammkoteletts mit Olivenöl, gehacktem Knoblauch, gehacktem Rosmarin und Thymian, Salz und Pfeffer einreiben.';

  @override
  String get recipeStep_local_24_1 =>
      '20 Minuten bei Raumtemperatur marinieren lassen.';

  @override
  String get recipeStep_local_24_2 =>
      'In der Zwischenzeit die Süßkartoffel würfeln und bei 200°C 20 Minuten backen.';

  @override
  String get recipeStep_local_24_3 =>
      'Eine Gusseisenpfanne stark erhitzen. Die Lammkoteletts 3 Minuten pro Seite für medium-rare anbraten.';

  @override
  String get recipeStep_local_24_4 =>
      'Das Fleisch 5 Minuten ruhen lassen vor dem Servieren.';

  @override
  String get recipeStep_local_24_5 =>
      'Mit gerösteter Süßkartoffel und einem Spritzer Zitrone anrichten.';

  @override
  String get recipeTitle_local_25 => 'Bananen-Hafer-Smoothie';

  @override
  String get recipeCat_local_25 => 'Frühstück';

  @override
  String get recipeIng_local_25_0 => 'Reife Banane';

  @override
  String get recipeIngQty_local_25_0 => '1 Stk.';

  @override
  String get recipeIng_local_25_1 => 'Haferflocken';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Milch';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Zimt';

  @override
  String get recipeIngQty_local_25_3 => '½ TL';

  @override
  String get recipeIng_local_25_4 => 'Honig';

  @override
  String get recipeIngQty_local_25_4 => '1 TL';

  @override
  String get recipeIng_local_25_5 => 'Eiswürfel';

  @override
  String get recipeIngQty_local_25_5 => '4 Stk.';

  @override
  String get recipeStep_local_25_0 =>
      'Banane, Haferflocken, Milch, Zimt und Honig in einen Mixer geben.';

  @override
  String get recipeStep_local_25_1 =>
      'Eiswürfel hinzufügen und 45 Sekunden auf höchster Stufe mixen.';

  @override
  String get recipeStep_local_25_2 => 'In ein hohes Glas gießen.';

  @override
  String get recipeStep_local_25_3 =>
      'Mit einer Prise Zimt bestreuen und sofort servieren.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Rumänische Moussaka)';

  @override
  String get recipeCat_local_26 => 'Abendessen';

  @override
  String get recipeIng_local_26_0 => 'Kartoffeln';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Rinderhackfleisch';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Zwiebel';

  @override
  String get recipeIngQty_local_26_2 => '1 Stk.';

  @override
  String get recipeIng_local_26_3 => 'Eier';

  @override
  String get recipeIngQty_local_26_3 => '3 Stk.';

  @override
  String get recipeIng_local_26_4 => 'Sauerrahm';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Dosentomaten';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Butter';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Frischer Dill';

  @override
  String get recipeIngQty_local_26_7 => 'eine Handvoll';

  @override
  String get recipeStep_local_26_0 =>
      'Kartoffeln schälen, dünn schneiden und 5 Minuten vorkochen.';

  @override
  String get recipeStep_local_26_1 =>
      'Rinderhackfleisch mit gewürfelter Zwiebel anbraten, Dosentomaten hinzufügen, würzen und 10 Minuten köcheln lassen.';

  @override
  String get recipeStep_local_26_2 =>
      'Eine Auflaufform mit Butter einfetten, abwechselnd Kartoffeln und Fleischsauce schichten.';

  @override
  String get recipeStep_local_26_3 =>
      'Eier mit Sauerrahm verquirlen und über die oberste Schicht gießen.';

  @override
  String get recipeStep_local_26_4 =>
      'Bei 180°C 35-40 Minuten backen, bis die Oberfläche goldbraun ist.';

  @override
  String get recipeStep_local_26_5 =>
      '5 Minuten ruhen lassen, mit frischem Dill garnieren und servieren.';

  @override
  String get recipeTitle_local_27 => 'Griechische Joghurt-Bowl';

  @override
  String get recipeCat_local_27 => 'Frühstück';

  @override
  String get recipeIng_local_27_0 => 'Griechischer Joghurt';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Honig';

  @override
  String get recipeIngQty_local_27_1 => '1 EL';

  @override
  String get recipeIng_local_27_2 => 'Walnüsse';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Frische Beeren';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Joghurt in eine Schüssel geben.';

  @override
  String get recipeStep_local_27_1 =>
      'Mit Granola, Walnüssen und frischen Beeren garnieren.';

  @override
  String get recipeStep_local_27_2 =>
      'Mit Honig beträufeln und sofort servieren.';

  @override
  String get recipeTitle_local_28 => 'Chicken-Tikka-Bowl';

  @override
  String get recipeCat_local_28 => 'Mittagessen';

  @override
  String get recipeIng_local_28_0 => 'Hähnchenschenkel';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Joghurt-Marinade';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Tikka-Gewürzmischung';

  @override
  String get recipeIngQty_local_28_2 => '1 EL';

  @override
  String get recipeIng_local_28_3 => 'Basmatireis';

  @override
  String get recipeIngQty_local_28_3 => '100 g trocken';

  @override
  String get recipeIng_local_28_4 => 'Gurke';

  @override
  String get recipeIngQty_local_28_4 => '½ Stk.';

  @override
  String get recipeIng_local_28_5 => 'Rote Zwiebel';

  @override
  String get recipeIngQty_local_28_5 => '¼ Stk.';

  @override
  String get recipeIng_local_28_6 => 'Frischer Koriander';

  @override
  String get recipeIngQty_local_28_6 => 'eine Handvoll';

  @override
  String get recipeStep_local_28_0 =>
      'Das gewürfelte Hähnchen mindestens 30 Minuten in Joghurt und Tikka-Gewürzen marinieren.';

  @override
  String get recipeStep_local_28_1 =>
      'Den Basmatireis nach Packungsanleitung kochen.';

  @override
  String get recipeStep_local_28_2 =>
      'Das marinierte Hähnchen 6-8 Minuten grillen oder in der Pfanne braten, bis es leicht verkohlt ist.';

  @override
  String get recipeStep_local_28_3 =>
      'Gurke und rote Zwiebel für einen schnellen Salat würfeln.';

  @override
  String get recipeStep_local_28_4 =>
      'Die Schüssel mit Reis, Hähnchen, Salat und frischem Koriander anrichten.';

  @override
  String get recipeTitle_local_29 => 'Caprese-Toast';

  @override
  String get recipeCat_local_29 => 'Frühstück';

  @override
  String get recipeIng_local_29_0 => 'Sauerteigbrot';

  @override
  String get recipeIngQty_local_29_0 => '2 Scheiben';

  @override
  String get recipeIng_local_29_1 => 'Frischer Mozzarella';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Reife Tomaten';

  @override
  String get recipeIngQty_local_29_2 => '1 große';

  @override
  String get recipeIng_local_29_3 => 'Frisches Basilikum';

  @override
  String get recipeIngQty_local_29_3 => '4 Blätter';

  @override
  String get recipeIng_local_29_4 => 'Balsamico-Glasur';

  @override
  String get recipeIngQty_local_29_4 => '1 EL';

  @override
  String get recipeIng_local_29_5 => 'Olivenöl';

  @override
  String get recipeIngQty_local_29_5 => '1 TL';

  @override
  String get recipeStep_local_29_0 =>
      'Das Sauerteigbrot goldbraun und knusprig toasten.';

  @override
  String get recipeStep_local_29_1 =>
      'Mozzarella und Tomaten in gleichmäßige Scheiben schneiden.';

  @override
  String get recipeStep_local_29_2 =>
      'Tomaten und Mozzarella auf den Toast schichten, Basilikumblätter hinzufügen.';

  @override
  String get recipeStep_local_29_3 =>
      'Mit Balsamico-Glasur und Olivenöl beträufeln, mit Salz würzen.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Rumänischer Schweineeintopf)';

  @override
  String get recipeCat_local_30 => 'Abendessen';

  @override
  String get recipeIng_local_30_0 => 'Schweineschulter';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Geräucherte Wurst';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Tomatensoße';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Rote Paprika';

  @override
  String get recipeIngQty_local_30_3 => '1 Stk.';

  @override
  String get recipeIng_local_30_4 => 'Knoblauch';

  @override
  String get recipeIngQty_local_30_4 => '4 Zehen';

  @override
  String get recipeIng_local_30_5 => 'Paprikapulver';

  @override
  String get recipeIngQty_local_30_5 => '1 EL';

  @override
  String get recipeIng_local_30_6 => 'Eier';

  @override
  String get recipeIngQty_local_30_6 => '2 Stk.';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'zum Servieren';

  @override
  String get recipeStep_local_30_0 =>
      'Das Schweinefleisch in Würfel schneiden und in einem schweren Topf bei starker Hitze anbraten.';

  @override
  String get recipeStep_local_30_1 =>
      'Geschnittene Wurst, gewürfelte Paprika und gehackten Knoblauch hinzufügen und 5 Minuten braten.';

  @override
  String get recipeStep_local_30_2 =>
      'Tomatensoße und Paprikapulver einrühren, mit Wasser auffüllen und 30 Minuten köcheln lassen.';

  @override
  String get recipeStep_local_30_3 =>
      'In den letzten 5 Minuten die Eier als Spiegeleier in einer separaten Pfanne braten.';

  @override
  String get recipeStep_local_30_4 =>
      'Den Eintopf auf Polenta servieren, mit Spiegeleiern garniert.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl mit Beeren';

  @override
  String get recipeCat_local_31 => 'Frühstück';

  @override
  String get recipeIng_local_31_0 => 'Gefrorene Beeren';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Gefrorene Banane';

  @override
  String get recipeIngQty_local_31_1 => '1 Stk.';

  @override
  String get recipeIng_local_31_2 => 'Mandelmilch';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Chiasamen';

  @override
  String get recipeIngQty_local_31_4 => '1 TL';

  @override
  String get recipeIng_local_31_5 => 'Honig';

  @override
  String get recipeIngQty_local_31_5 => '1 TL';

  @override
  String get recipeStep_local_31_0 =>
      'Gefrorene Beeren, Banane und Mandelmilch zu einer dicken Creme mixen.';

  @override
  String get recipeStep_local_31_1 =>
      'Die Mischung in eine breite Schüssel geben.';

  @override
  String get recipeStep_local_31_2 =>
      'Mit Granola, Chiasamen und einem Faden Honig dekorieren.';

  @override
  String get recipeStep_local_31_3 => 'Sofort servieren für cremige Textur.';

  @override
  String get recipeTitle_local_32 => 'Kürbiscremesuppe';

  @override
  String get recipeCat_local_32 => 'Mittagessen';

  @override
  String get recipeIng_local_32_0 => 'Kürbis';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Zwiebel';

  @override
  String get recipeIngQty_local_32_1 => '1 Stk.';

  @override
  String get recipeIng_local_32_2 => 'Knoblauch';

  @override
  String get recipeIngQty_local_32_2 => '2 Zehen';

  @override
  String get recipeIng_local_32_3 => 'Gemüsebrühe';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Kochsahne';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Olivenöl';

  @override
  String get recipeIngQty_local_32_5 => '1 EL';

  @override
  String get recipeIng_local_32_6 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_32_6 => 'nach Geschmack';

  @override
  String get recipeStep_local_32_0 =>
      'Kürbis schälen und würfeln. Zwiebel und Knoblauch fein hacken.';

  @override
  String get recipeStep_local_32_1 =>
      'Zwiebel und Knoblauch in Olivenöl 3 Minuten anbraten.';

  @override
  String get recipeStep_local_32_2 =>
      'Kürbis und Brühe hinzufügen, 20 Minuten kochen.';

  @override
  String get recipeStep_local_32_3 =>
      'Alles pürieren, Sahne und Gewürze hinzufügen.';

  @override
  String get recipeStep_local_32_4 =>
      'Heiß servieren mit gerösteten Kürbiskernen.';

  @override
  String get recipeTitle_local_33 => 'Quinoa-Avocado-Bowl';

  @override
  String get recipeCat_local_33 => 'Mittagessen';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (trocken)';

  @override
  String get recipeIng_local_33_1 => 'Avocado';

  @override
  String get recipeIngQty_local_33_1 => '1 Stk.';

  @override
  String get recipeIng_local_33_2 => 'Kirschtomaten';

  @override
  String get recipeIngQty_local_33_2 => '8 Stk.';

  @override
  String get recipeIng_local_33_3 => 'Dosenmais';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Schwarze Bohnen (Dose)';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Limette';

  @override
  String get recipeIngQty_local_33_5 => '½ Stk.';

  @override
  String get recipeIng_local_33_6 => 'Olivenöl';

  @override
  String get recipeIngQty_local_33_6 => '1 EL';

  @override
  String get recipeStep_local_33_0 =>
      'Quinoa nach Packungsanleitung kochen und abkühlen lassen.';

  @override
  String get recipeStep_local_33_1 =>
      'Avocado in Scheiben und Kirschtomaten halbieren.';

  @override
  String get recipeStep_local_33_2 =>
      'In einer Schüssel anrichten: Quinoa, Avocado, Tomaten, Mais und Bohnen.';

  @override
  String get recipeStep_local_33_3 =>
      'Mit Limettensaft und Olivenöl beträufeln, nach Geschmack würzen.';

  @override
  String get recipeTitle_local_34 => 'Protein-Pfannkuchen mit Banane';

  @override
  String get recipeCat_local_34 => 'Frühstück';

  @override
  String get recipeIng_local_34_0 => 'Reife Banane';

  @override
  String get recipeIngQty_local_34_0 => '1 große';

  @override
  String get recipeIng_local_34_1 => 'Eier';

  @override
  String get recipeIngQty_local_34_1 => '2 Stk.';

  @override
  String get recipeIng_local_34_2 => 'Haferflocken';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Whey-Protein';

  @override
  String get recipeIngQty_local_34_3 => '1 Messlöffel (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Zimt';

  @override
  String get recipeIngQty_local_34_4 => '½ TL';

  @override
  String get recipeIng_local_34_5 => 'Kokosöl';

  @override
  String get recipeIngQty_local_34_5 => 'für die Pfanne';

  @override
  String get recipeStep_local_34_0 =>
      'Banane zerdrücken und mit Eiern, Haferflocken, Protein und Zimt verrühren.';

  @override
  String get recipeStep_local_34_1 =>
      'Beschichtete Pfanne mit Kokosöl bei mittlerer Hitze erhitzen.';

  @override
  String get recipeStep_local_34_2 =>
      'Je 2-3 EL Teig hineingeben und 2 Minuten pro Seite braten.';

  @override
  String get recipeStep_local_34_3 =>
      'Mit frischen Früchten und Honig oder Ahornsirup servieren.';

  @override
  String get recipeTitle_local_35 => 'Wrap mit Hummus und Gemüse';

  @override
  String get recipeCat_local_35 => 'Mittagessen';

  @override
  String get recipeIng_local_35_0 => 'Vollkorn-Tortilla';

  @override
  String get recipeIngQty_local_35_0 => '1 große';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 EL';

  @override
  String get recipeIng_local_35_2 => 'Gurke';

  @override
  String get recipeIngQty_local_35_2 => '½ Stk.';

  @override
  String get recipeIng_local_35_3 => 'Karotte';

  @override
  String get recipeIngQty_local_35_3 => '1 Stk.';

  @override
  String get recipeIng_local_35_4 => 'Grüner Salat';

  @override
  String get recipeIngQty_local_35_4 => 'einige Blätter';

  @override
  String get recipeIng_local_35_5 => 'Getrocknete Tomaten';

  @override
  String get recipeIngQty_local_35_5 => '3 Stk.';

  @override
  String get recipeStep_local_35_0 =>
      'Hummus gleichmäßig auf der Tortilla verteilen.';

  @override
  String get recipeStep_local_35_1 =>
      'Karotte raspeln, Gurke in Streifen schneiden, Tomaten hacken.';

  @override
  String get recipeStep_local_35_2 =>
      'Gemüse und Salatblätter auf der Tortilla anrichten.';

  @override
  String get recipeStep_local_35_3 =>
      'Fest einrollen, diagonal halbieren und servieren.';

  @override
  String get recipeTitle_local_36 => 'Caesar-Salat mit Hähnchen';

  @override
  String get recipeCat_local_36 => 'Mittagessen';

  @override
  String get recipeIng_local_36_0 => 'Hähnchenbrust';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Römersalat';

  @override
  String get recipeIngQty_local_36_1 => '1 Kopf';

  @override
  String get recipeIng_local_36_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Vollkorn-Croutons';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Griechischer Joghurt';

  @override
  String get recipeIngQty_local_36_4 => '2 EL';

  @override
  String get recipeIng_local_36_5 => 'Zitrone';

  @override
  String get recipeIngQty_local_36_5 => '½ Stk.';

  @override
  String get recipeIng_local_36_6 => 'Knoblauch';

  @override
  String get recipeIngQty_local_36_6 => '1 Zehe';

  @override
  String get recipeStep_local_36_0 =>
      'Hähnchenbrust mit Salz und Pfeffer grillen, 5 Min. pro Seite.';

  @override
  String get recipeStep_local_36_1 =>
      'Dressing: Joghurt mit Zitronensaft, Knoblauch und Parmesan mischen.';

  @override
  String get recipeStep_local_36_2 => 'Römersalat in Stücke zupfen.';

  @override
  String get recipeStep_local_36_3 =>
      'Hähnchen in Streifen schneiden, mit Croutons über den Salat geben.';

  @override
  String get recipeStep_local_36_4 =>
      'Dressing darübergeben und sofort servieren.';

  @override
  String get recipeTitle_local_37 => 'Avocado-Ei-Toast';

  @override
  String get recipeCat_local_37 => 'Frühstück';

  @override
  String get recipeIng_local_37_0 => 'Samenbrot';

  @override
  String get recipeIngQty_local_37_0 => '2 Scheiben';

  @override
  String get recipeIng_local_37_1 => 'Reife Avocado';

  @override
  String get recipeIngQty_local_37_1 => '1 Stk.';

  @override
  String get recipeIng_local_37_2 => 'Eier';

  @override
  String get recipeIngQty_local_37_2 => '2 Stk.';

  @override
  String get recipeIng_local_37_3 => 'Chiliflocken';

  @override
  String get recipeIngQty_local_37_3 => 'eine Prise';

  @override
  String get recipeIng_local_37_4 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_37_4 => 'nach Geschmack';

  @override
  String get recipeStep_local_37_0 =>
      'Brot toasten und pochierte oder Spiegeleier zubereiten.';

  @override
  String get recipeStep_local_37_1 =>
      'Avocado auf dem Toast zerdrücken, würzen.';

  @override
  String get recipeStep_local_37_2 =>
      'Eier darauflegen, Chiliflocken darüberstreuen.';

  @override
  String get recipeTitle_local_38 => 'Rote-Linsen-Curry';

  @override
  String get recipeCat_local_38 => 'Abendessen';

  @override
  String get recipeIng_local_38_0 => 'Rote Linsen';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Kokosmilch';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Zwiebel';

  @override
  String get recipeIngQty_local_38_2 => '1 Stk.';

  @override
  String get recipeIng_local_38_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_38_3 => '3 Zehen';

  @override
  String get recipeIng_local_38_4 => 'Currypaste';

  @override
  String get recipeIngQty_local_38_4 => '2 EL';

  @override
  String get recipeIng_local_38_5 => 'Frischer Spinat';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Basmatireis';

  @override
  String get recipeIngQty_local_38_6 => 'zum Servieren';

  @override
  String get recipeStep_local_38_0 =>
      'Zwiebel und Knoblauch fein hacken und in Öl 3 Min. anbraten.';

  @override
  String get recipeStep_local_38_1 =>
      'Currypaste hinzufügen und 1 Minute rühren.';

  @override
  String get recipeStep_local_38_2 =>
      'Linsen, Kokosmilch und 200 ml Wasser hinzufügen. 20 Min. kochen.';

  @override
  String get recipeStep_local_38_3 =>
      'Spinat unterheben, mit Salz abschmecken.';

  @override
  String get recipeStep_local_38_4 => 'Über Basmatireis mit Limette servieren.';

  @override
  String get recipeTitle_local_39 => 'Lachs-Poke-Bowl';

  @override
  String get recipeCat_local_39 => 'Abendessen';

  @override
  String get recipeIng_local_39_0 => 'Frischer Lachs (Sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Sushi-Reis';

  @override
  String get recipeIngQty_local_39_1 => '100 g (trocken)';

  @override
  String get recipeIng_local_39_2 => 'Avocado';

  @override
  String get recipeIngQty_local_39_2 => '½ Stk.';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Gurke';

  @override
  String get recipeIngQty_local_39_4 => '½ Stk.';

  @override
  String get recipeIng_local_39_5 => 'Sojasauce';

  @override
  String get recipeIngQty_local_39_5 => '2 EL';

  @override
  String get recipeIng_local_39_6 => 'Sesamsamen';

  @override
  String get recipeIngQty_local_39_6 => '1 TL';

  @override
  String get recipeStep_local_39_0 =>
      'Sushi-Reis kochen und abkühlen lassen. Mit Reisessig würzen.';

  @override
  String get recipeStep_local_39_1 =>
      'Lachs in 2-cm-Würfel schneiden und 5 Min. in Sojasauce marinieren.';

  @override
  String get recipeStep_local_39_2 => 'Avocado und Gurke dünn aufschneiden.';

  @override
  String get recipeStep_local_39_3 =>
      'In der Schüssel anrichten: Reis, Lachs, Avocado, Gurke, Edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Sesamsamen darüberstreuen und mit Sojasauce beträufeln.';

  @override
  String get recipeTitle_local_40 => 'Chia-Pudding mit Mango';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Chiasamen';

  @override
  String get recipeIngQty_local_40_0 => '3 EL';

  @override
  String get recipeIng_local_40_1 => 'Kokosmilch';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Reife Mango';

  @override
  String get recipeIngQty_local_40_2 => '½ Stk.';

  @override
  String get recipeIng_local_40_3 => 'Honig';

  @override
  String get recipeIngQty_local_40_3 => '1 TL';

  @override
  String get recipeIng_local_40_4 => 'Vanille';

  @override
  String get recipeIngQty_local_40_4 => '½ TL Extrakt';

  @override
  String get recipeStep_local_40_0 =>
      'Chiasamen mit Kokosmilch, Honig und Vanille verrühren.';

  @override
  String get recipeStep_local_40_1 =>
      'Abdecken und mindestens 4 Stunden oder über Nacht kühlen.';

  @override
  String get recipeStep_local_40_2 =>
      'Mango würfeln und vor dem Servieren dekorieren.';

  @override
  String get recipeTitle_local_41 => 'Vollkornpasta mit Basilikum-Pesto';

  @override
  String get recipeCat_local_41 => 'Abendessen';

  @override
  String get recipeIng_local_41_0 => 'Vollkornpasta';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Frisches Basilikum';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pinienkerne';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Natives Olivenöl extra';

  @override
  String get recipeIngQty_local_41_4 => '3 EL';

  @override
  String get recipeIng_local_41_5 => 'Knoblauch';

  @override
  String get recipeIngQty_local_41_5 => '1 Zehe';

  @override
  String get recipeStep_local_41_0 =>
      'Pasta al dente nach Packungsanleitung kochen.';

  @override
  String get recipeStep_local_41_1 =>
      'Pesto: Basilikum, Pinienkerne, Parmesan, Knoblauch und Öl mixen.';

  @override
  String get recipeStep_local_41_2 =>
      'Pasta abgießen, 2-3 EL Kochwasser aufbewahren.';

  @override
  String get recipeStep_local_41_3 =>
      'Pasta mit Pesto und Kochwasser für cremige Konsistenz mischen.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta mit Tomaten';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Rustikales Baguette';

  @override
  String get recipeIngQty_local_42_0 => '½ Stk.';

  @override
  String get recipeIng_local_42_1 => 'Reife Tomaten';

  @override
  String get recipeIngQty_local_42_1 => '3 große';

  @override
  String get recipeIng_local_42_2 => 'Frisches Basilikum';

  @override
  String get recipeIngQty_local_42_2 => 'einige Blätter';

  @override
  String get recipeIng_local_42_3 => 'Knoblauch';

  @override
  String get recipeIngQty_local_42_3 => '1 Zehe';

  @override
  String get recipeIng_local_42_4 => 'Natives Olivenöl extra';

  @override
  String get recipeIngQty_local_42_4 => '2 EL';

  @override
  String get recipeIng_local_42_5 => 'Meersalz';

  @override
  String get recipeIngQty_local_42_5 => 'eine Prise';

  @override
  String get recipeStep_local_42_0 =>
      'Baguette in 2-cm-Scheiben schneiden und rösten.';

  @override
  String get recipeStep_local_42_1 =>
      'Tomaten würfeln, mit Basilikum, Öl und Salz mischen.';

  @override
  String get recipeStep_local_42_2 => 'Brotscheiben mit Knoblauch einreiben.';

  @override
  String get recipeStep_local_42_3 =>
      'Tomatenmischung darauf verteilen und sofort servieren.';

  @override
  String get recipeTitle_local_43 => 'Gesundes Chili con Carne';

  @override
  String get recipeCat_local_43 => 'Abendessen';

  @override
  String get recipeIng_local_43_0 => 'Mageres Rinderhack';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Kidneybohnen (Dose)';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Passierte Tomaten';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Zwiebel';

  @override
  String get recipeIngQty_local_43_3 => '1 Stk.';

  @override
  String get recipeIng_local_43_4 => 'Rote Paprika';

  @override
  String get recipeIngQty_local_43_4 => '1 Stk.';

  @override
  String get recipeIng_local_43_5 => 'Knoblauch';

  @override
  String get recipeIngQty_local_43_5 => '3 Zehen';

  @override
  String get recipeIng_local_43_6 => 'Kreuzkümmel';

  @override
  String get recipeIngQty_local_43_6 => '1 TL';

  @override
  String get recipeIng_local_43_7 => 'Rauchpaprika';

  @override
  String get recipeIngQty_local_43_7 => '1 TL';

  @override
  String get recipeStep_local_43_0 =>
      'Hackfleisch bei hoher Hitze anbraten, Fett abgießen.';

  @override
  String get recipeStep_local_43_1 =>
      'Zwiebel, Paprika und Knoblauch 3-4 Min. anbraten.';

  @override
  String get recipeStep_local_43_2 =>
      'Fleisch zurückgeben, Tomaten, Kreuzkümmel und Rauchpaprika hinzufügen.';

  @override
  String get recipeStep_local_43_3 =>
      'Bohnen und 100 ml Wasser hinzufügen, 25 Min. köcheln.';

  @override
  String get recipeStep_local_43_4 => 'Mit Joghurt oder Avocado servieren.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats mit Apfel und Zimt';

  @override
  String get recipeCat_local_44 => 'Frühstück';

  @override
  String get recipeIng_local_44_0 => 'Haferflocken';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Mandelmilch';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Apfel';

  @override
  String get recipeIngQty_local_44_2 => '1 Stk.';

  @override
  String get recipeIng_local_44_3 => 'Griechischer Joghurt';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Zimt';

  @override
  String get recipeIngQty_local_44_4 => '½ TL';

  @override
  String get recipeIng_local_44_5 => 'Honig';

  @override
  String get recipeIngQty_local_44_5 => '1 TL';

  @override
  String get recipeStep_local_44_0 =>
      'Haferflocken, Mandelmilch, Joghurt, Zimt und Honig verrühren.';

  @override
  String get recipeStep_local_44_1 =>
      'Abdecken und über Nacht kühlen (mind. 6 Stunden).';

  @override
  String get recipeStep_local_44_2 =>
      'Morgens Apfel darüberraspeln und extra Zimt streuen.';

  @override
  String get recipeTitle_local_45 => 'Gegrillte Hähnchenbrust mit Gemüse';

  @override
  String get recipeCat_local_45 => 'Abendessen';

  @override
  String get recipeIng_local_45_0 => 'Hähnchenbrust';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Zucchini';

  @override
  String get recipeIngQty_local_45_1 => '1 Stk.';

  @override
  String get recipeIng_local_45_2 => 'Paprika';

  @override
  String get recipeIngQty_local_45_2 => '1 Stk.';

  @override
  String get recipeIng_local_45_3 => 'Champignons';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Olivenöl';

  @override
  String get recipeIngQty_local_45_4 => '2 EL';

  @override
  String get recipeIng_local_45_5 => 'Frischer Rosmarin';

  @override
  String get recipeIngQty_local_45_5 => '1 Zweig';

  @override
  String get recipeIng_local_45_6 => 'Salz und Pfeffer';

  @override
  String get recipeIngQty_local_45_6 => 'nach Geschmack';

  @override
  String get recipeStep_local_45_0 =>
      'Hähnchen mit Öl, Rosmarin, Salz und Pfeffer 10 Min. marinieren.';

  @override
  String get recipeStep_local_45_1 =>
      'Gemüse in grillgerechte Stücke schneiden.';

  @override
  String get recipeStep_local_45_2 => 'Hähnchen 6 Min. pro Seite grillen.';

  @override
  String get recipeStep_local_45_3 => 'Geöltes Gemüse 4-5 Min. grillen.';

  @override
  String get recipeStep_local_45_4 =>
      'Geschnittenes Hähnchen mit Grillgemüse servieren.';

  @override
  String get recipeTitle_local_46 => 'Gesunde Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Frühstück';

  @override
  String get recipeIng_local_46_0 => 'Eier';

  @override
  String get recipeIngQty_local_46_0 => '3 Stk.';

  @override
  String get recipeIng_local_46_1 => 'Mais-Tortillas';

  @override
  String get recipeIngQty_local_46_1 => '2 Stk.';

  @override
  String get recipeIng_local_46_2 => 'Passierte Tomaten';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Schwarze Bohnen (Dose)';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocado';

  @override
  String get recipeIngQty_local_46_4 => '½ Stk.';

  @override
  String get recipeIng_local_46_5 => 'Frischer Koriander';

  @override
  String get recipeIngQty_local_46_5 => 'einige Blätter';

  @override
  String get recipeIng_local_46_6 => 'Kreuzkümmel';

  @override
  String get recipeIngQty_local_46_6 => '½ TL';

  @override
  String get recipeStep_local_46_0 =>
      'Passierte Tomaten mit Kreuzkümmel und Bohnen erhitzen.';

  @override
  String get recipeStep_local_46_1 =>
      '3 Mulden drücken und je ein Ei hineinschlagen.';

  @override
  String get recipeStep_local_46_2 =>
      'Zugedeckt 5-7 Min. garen, bis die Eier gestockt sind.';

  @override
  String get recipeStep_local_46_3 =>
      'Tortillas auf dem Grill oder in trockener Pfanne erwärmen.';

  @override
  String get recipeStep_local_46_4 =>
      'Eier mit Sauce auf Tortillas servieren, mit Avocado und Koriander.';

  @override
  String get recipeTitle_local_47 => 'Thunfisch-Bohnen-Salat';

  @override
  String get recipeCat_local_47 => 'Mittagessen';

  @override
  String get recipeIng_local_47_0 => 'Thunfisch in Wasser (Dose)';

  @override
  String get recipeIngQty_local_47_0 => '1 Dose (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Weiße Bohnen (Dose)';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Rote Zwiebel';

  @override
  String get recipeIngQty_local_47_2 => '½ Stk.';

  @override
  String get recipeIng_local_47_3 => 'Tomaten';

  @override
  String get recipeIngQty_local_47_3 => '2 Stk.';

  @override
  String get recipeIng_local_47_4 => 'Frische Petersilie';

  @override
  String get recipeIngQty_local_47_4 => '2 EL gehackt';

  @override
  String get recipeIng_local_47_5 => 'Olivenöl und Zitrone';

  @override
  String get recipeIngQty_local_47_5 => 'je 1 EL';

  @override
  String get recipeStep_local_47_0 => 'Thunfisch und Bohnen abtropfen lassen.';

  @override
  String get recipeStep_local_47_1 =>
      'Rote Zwiebel in Scheiben, Tomaten in Würfel schneiden.';

  @override
  String get recipeStep_local_47_2 =>
      'Alles kombinieren, Petersilie, Öl und Zitronensaft hinzufügen.';

  @override
  String get recipeStep_local_47_3 =>
      'Vorsichtig mischen, würzen und servieren.';

  @override
  String get recipeTitle_local_48 => 'Ofen-Falafel mit Tahini-Sauce';

  @override
  String get recipeCat_local_48 => 'Abendessen';

  @override
  String get recipeIng_local_48_0 => 'Kichererbsen (Dose)';

  @override
  String get recipeIngQty_local_48_0 => '400 g (abgetropft)';

  @override
  String get recipeIng_local_48_1 => 'Zwiebel';

  @override
  String get recipeIngQty_local_48_1 => '½ Stk.';

  @override
  String get recipeIng_local_48_2 => 'Knoblauch';

  @override
  String get recipeIngQty_local_48_2 => '2 Zehen';

  @override
  String get recipeIng_local_48_3 => 'Frische Petersilie';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Kreuzkümmel';

  @override
  String get recipeIngQty_local_48_4 => '1 TL';

  @override
  String get recipeIng_local_48_5 => 'Kichererbsenmehl';

  @override
  String get recipeIngQty_local_48_5 => '2 EL';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 EL';

  @override
  String get recipeStep_local_48_0 =>
      'Ofen auf 200°C vorheizen. Alles im Mixer mixen.';

  @override
  String get recipeStep_local_48_1 =>
      'Zu einer groben Paste mixen, Kichererbsenmehl hinzufügen.';

  @override
  String get recipeStep_local_48_2 =>
      'Walnussgroße Kugeln formen und auf Backpapier setzen.';

  @override
  String get recipeStep_local_48_3 => '25 Min. backen, nach der Hälfte wenden.';

  @override
  String get recipeStep_local_48_4 =>
      'Tahini-Sauce mit Wasser und Zitrone anrühren und servieren.';

  @override
  String get recipeTitle_local_49 => 'Selbstgemachtes Granola';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Haferflocken';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Honig';

  @override
  String get recipeIngQty_local_49_1 => '3 EL';

  @override
  String get recipeIng_local_49_2 => 'Kokosöl';

  @override
  String get recipeIngQty_local_49_2 => '2 EL';

  @override
  String get recipeIng_local_49_3 => 'Mandeln';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Sonnenblumenkerne';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Rosinen';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Ofen auf 160°C vorheizen. Haferflocken mit Mandeln und Kernen mischen.';

  @override
  String get recipeStep_local_49_1 =>
      'Honig mit Kokosöl erwärmen und über die Mischung gießen.';

  @override
  String get recipeStep_local_49_2 =>
      'Auf Backblech verteilen und 20 Min. backen, zwischendurch rühren.';

  @override
  String get recipeStep_local_49_3 =>
      'Abkühlen lassen, Rosinen hinzufügen und luftdicht aufbewahren.';

  @override
  String get recipeTitle_local_50 => 'Pilzrisotto';

  @override
  String get recipeCat_local_50 => 'Abendessen';

  @override
  String get recipeIng_local_50_0 => 'Arborio-Reis';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Champignons';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Zwiebel';

  @override
  String get recipeIngQty_local_50_2 => '1 Stk.';

  @override
  String get recipeIng_local_50_3 => 'Trockener Weißwein';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Gemüsebrühe';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (warm)';

  @override
  String get recipeIng_local_50_5 => 'Parmesan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Butter';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Zwiebel in Butter 3 Min. anbraten. Pilze hinzufügen und 5 Min. braten.';

  @override
  String get recipeStep_local_50_1 =>
      'Reis hinzufügen und 2 Min. unter Rühren anrösten.';

  @override
  String get recipeStep_local_50_2 =>
      'Weißwein eingießen und rühren, bis er aufgesogen ist.';

  @override
  String get recipeStep_local_50_3 =>
      'Warme Brühe kellenweise hinzufügen, 18-20 Min. rühren.';

  @override
  String get recipeStep_local_50_4 =>
      'Vom Herd nehmen, Parmesan unterrühren und sofort servieren.';

  @override
  String get socialFollowers => 'Follower';

  @override
  String get socialFollowing => 'Folge ich';

  @override
  String get socialStreak => 'Serie';

  @override
  String get socialFollow => 'Folgen';

  @override
  String get socialUnfollow => 'Entfolgen';

  @override
  String get socialUserRecipes => 'Rezepte des Benutzers';

  @override
  String get socialCommunity => 'Community';

  @override
  String get socialMyRecipes => 'Meine Rezepte';

  @override
  String get socialSearchUsers => 'Personen finden';

  @override
  String get socialSearchHint => 'Nach Name suchen...';

  @override
  String get socialNoUsers => 'Keine Benutzer gefunden';

  @override
  String get socialFollowersList => 'Follower';

  @override
  String get socialFollowingList => 'Folge ich';

  @override
  String get socialNoFollowers => 'Noch keine Follower';

  @override
  String get socialNoFollowing => 'Folgt niemandem';

  @override
  String get socialPublicRecipe => 'Öffentliches Rezept';

  @override
  String get socialPublicRecipeDesc => 'Für die Community sichtbar';

  @override
  String get socialCommunityRecipes => 'Community-Rezepte';

  @override
  String get socialNoCommunityRecipes => 'Noch keine Community-Rezepte';

  @override
  String get socialComingSoon => 'Community-Rezepte kommen bald';

  @override
  String get socialComingSoonDesc =>
      'Teile und entdecke Rezepte aus der Calora Ai Community';

  @override
  String socialProfileFollowers(int count) {
    return '$count Follower';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count Folge ich';
  }

  @override
  String get notifSettingsTitle => 'Benachrichtigungseinstellungen';

  @override
  String get notifMealReminders => 'Mahlzeiterinnerungen';

  @override
  String get notifMealRemindersDesc =>
      'Lass dich zu deinen Mahlzeiten erinnern';

  @override
  String get notifWaterReminders => 'Wassererinnerungen';

  @override
  String get notifWaterRemindersDesc =>
      'Alle 2 Stunden eine Erinnerung, Wasser zu trinken';

  @override
  String get notifDailySummary => 'Tägliche Zusammenfassung';

  @override
  String get notifDailySummaryDesc =>
      'Erhalte um 20:00 Uhr eine Zusammenfassung';

  @override
  String get notifBreakfastTime => 'Frühstückszeit';

  @override
  String get notifLunchTime => 'Mittagszeit';

  @override
  String get notifDinnerTime => 'Abendessenszeit';

  @override
  String get notifSnackTime => 'Snackzeit';

  @override
  String get notifMealReminderTitle => 'Zeit zu essen!';

  @override
  String get notifMealReminderBody =>
      'Vergiss nicht, deine Mahlzeit zu erfassen.';

  @override
  String get notifWaterReminderTitle => 'Trink Wasser!';

  @override
  String get notifWaterReminderBody => 'Ein Glas Wasser hält dich fit.';

  @override
  String get notifDailySummaryTitle => 'Deine tägliche Zusammenfassung';

  @override
  String get notifDailySummaryBody =>
      'Überprüfe deinen Fortschritt heute in Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Erfolg freigeschaltet!';

  @override
  String get achievementFirstMeal => 'Erste Mahlzeit erfasst';

  @override
  String get achievementStreak7 => '7-Tage-Serie';

  @override
  String get achievementStreak30 => '30-Tage-Serie';

  @override
  String get achievementMeals100 => '100 Mahlzeiten erfasst';

  @override
  String get achievementFirstRecipe => 'Erstes Rezept erstellt';

  @override
  String get achievementFirstFollow => 'Erster Freund gefolgt';

  @override
  String get achievementWellnessComplete => 'Wohlbefinden abgeschlossen';

  @override
  String get achievementWeightGoal => 'Gewichtsziel erreicht';

  @override
  String get reportsTitle => 'Berichte';

  @override
  String get reportsWeekly => 'Wöchentlich';

  @override
  String get reportsMonthly => 'Monatlich';

  @override
  String get reportsAverageCalories => 'Durchschn. Kalorien';

  @override
  String get reportsTotalMeals => 'Erfasste Mahlzeiten';

  @override
  String get reportsDaysLogged => 'Erfasste Tage';

  @override
  String get reportsBestDay => 'Bester Tag';

  @override
  String get reportsCaloriesPerDay => 'Kalorien / Tag';

  @override
  String get reportsMacroBreakdown => 'Makronährstoffe';

  @override
  String get reportsVsPreviousWeek => 'vs. Vorwoche';

  @override
  String get reportsVsPreviousMonth => 'vs. Vormonat';

  @override
  String get reportsNoData => 'Nicht genügend Daten';

  @override
  String get reportsViewReports => 'Berichte anzeigen';

  @override
  String get reportsInsights => 'Erkenntnisse';

  @override
  String get insightWeekendMore => 'Sie essen am Wochenende mehr';

  @override
  String get insightProteinLow => 'Proteinzufuhr liegt unter dem Ziel';

  @override
  String get insightGreatConsistency => 'Tolle Beständigkeit!';

  @override
  String get insightCaloriesOnTarget => 'Kalorien im Zielbereich -- weiter so!';

  @override
  String get insightCaloriesOver => 'Leicht über dem täglichen Kalorienziel';

  @override
  String get insightFatHigh => 'Fettzufuhr liegt über dem Ziel';

  @override
  String get insightImprovingTrend =>
      'Verbesserungstrend vs. vorherige Periode';

  @override
  String get insightLowLogging =>
      'Versuchen Sie, Mahlzeiten regelmäßiger zu erfassen';

  @override
  String get wellnessStreakExplanation =>
      'Tage hintereinander, an denen du Mahlzeiten erfasst hast';

  @override
  String get wellnessStreakTip =>
      'Erfasse täglich Mahlzeiten, um deine Serie aufzubauen';

  @override
  String get wellnessExerciseExplanation =>
      'Heute abgeschlossene Wellness-Übungen';

  @override
  String get wellnessExerciseTip =>
      'Absolviere alle täglichen Übungen für maximale Punkte';

  @override
  String get wellnessNutritionExplanation =>
      'Wie nah du an deinem Kalorienziel bist';

  @override
  String get wellnessNutritionTip => 'Bleib zwischen 90-110% deines Tagesziels';

  @override
  String get wellnessConsistencyExplanation =>
      'Langfristige Tracking-Beständigkeit';

  @override
  String get wellnessConsistencyTip =>
      'Je länger deine Serie, desto höher der Wert';

  @override
  String get wellnessWhatIsLongevity => 'Was ist der Langlebigkeits-Score?';

  @override
  String get wellnessTapToLearnMore => 'Tippe, um mehr zu erfahren';

  @override
  String get wellnessInfoWellnessTitle => 'Wellness-Engagement';

  @override
  String get wellnessInfoWellnessDesc =>
      'Dein Langlebigkeits-Score zeigt, wie konsequent du Mahlzeiten trackst, Übungen absolvierst und dein Ernährungsziel einhältst. Er ist deine tägliche Wellness-Note.';

  @override
  String get wellnessInfoBioAgeTitle => 'Biologisches Alter';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Basierend auf deinem Score schätzen wir ein biologisches Alter, das jünger als dein echtes Alter ist. Höherer Score = mehr abgezogene Jahre.';

  @override
  String get wellnessInfoBreakdownTitle => 'Kategorien-Aufschlüsselung';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Ernährung (25P) + Hydratation (15P) + Bewegung (25P) + Erholung (15P) + Konsistenz (20P) = 100 Punkte. 7-Tage-Durchschnitt.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years J.';
  }

  @override
  String get wellnessScoreHydration => 'Hydratation';

  @override
  String get wellnessScoreMovement => 'Bewegung';

  @override
  String get wellnessScoreRecovery => 'Erholung';

  @override
  String get wellnessHydrationExplanation => 'Tägliche Wasseraufnahme vs. Ziel';

  @override
  String get wellnessHydrationTip =>
      'Trinken Sie mindestens 8 Gläser Wasser pro Tag';

  @override
  String get wellnessMovementExplanation =>
      'Schritte aus Apple Health + abgeschlossene Übungen';

  @override
  String get wellnessMovementExplanationNoHK => 'Heute abgeschlossene Übungen';

  @override
  String get wellnessMovementTip =>
      'Streben Sie 8.000 Schritte an und absolvieren Sie alle Übungen';

  @override
  String get wellnessRecoveryExplanation =>
      'Ruheherzfrequenz + HRV von Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Guter Schlaf und Stressmanagement verbessern die Erholung';

  @override
  String get wellnessConnectAppleHealth => 'Apple Health verbinden';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Erhalten Sie Schritte, Herzfrequenz und HRV für einen genaueren Score';

  @override
  String get wellnessBuildingScore => 'Ihr Score wird erstellt';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days von 7 Tagen erfasst. Loggen Sie weiter, um Ihren Score freizuschalten!';
  }

  @override
  String get dayMon => 'M';

  @override
  String get dayTue => 'D';

  @override
  String get dayWed => 'M';

  @override
  String get dayThu => 'D';

  @override
  String get dayFri => 'F';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'S';

  @override
  String get proverbEdimusUtVivamus =>
      'Wir essen, um zu leben, nicht leben, um zu essen';

  @override
  String get proverbValetudobonum => 'Gesundheit ist das höchste Gut';

  @override
  String get proverbNaturaNonFacit =>
      'Die Natur macht keine Sprünge, Fortschritt ist schrittweise';

  @override
  String get proverbViresAcquirit =>
      'Es gewinnt Kraft, während es voranschreitet';

  @override
  String get proverbAnimaSana => 'Eine gesunde Seele in einem gesunden Körper';

  @override
  String get proverbQuiBeneBibit => 'Wer gut trinkt, schläft gut';

  @override
  String get proverbMediceCura => 'Arzt, heile dich selbst';

  @override
  String get proverbNonEstVivere =>
      'Leben ist nicht das Leben, sondern gesund zu sein';

  @override
  String get proverbSanusPerAquam => 'Gesundheit durch Wasser';

  @override
  String get proverbSimiliaSimilibus => 'Ähnliches heilt Ähnliches';

  @override
  String get proverbVitaBrevis => 'Das Leben ist kurz, die Kunst ist lang';

  @override
  String get proverbMensAgitat => 'Der Geist bewegt die Materie';

  @override
  String get proverbLaborOmniaVincit => 'Arbeit besiegt alles';

  @override
  String get proverbCitiusAltiusFortius => 'Schneller, höher, stärker';

  @override
  String get proverbCibusEstMedicina => 'Lass Nahrung deine Medizin sein';

  @override
  String get proverbVincitQuiPatitur => 'Wer durchhält, gewinnt';

  @override
  String get proverbTempusFugit => 'Die Zeit vergeht, bewege dich heute';

  @override
  String get proverbCarpeDiem => 'Nutze den Tag';

  @override
  String get profileChangeName => 'Name ändern';

  @override
  String get profileYourName => 'Dein Name';

  @override
  String get profileGoalLabel => 'Ziel';

  @override
  String get profileGoalQuestion => 'Was ist dein Ziel?';

  @override
  String get profilePlanRecalculate =>
      'Dein Plan wird automatisch neu berechnet';

  @override
  String get profileAlreadyThere => 'Du bist schon da!';

  @override
  String get profileEstimateMonth => '~1 Monat';

  @override
  String profileEstimateMonths(int count) {
    return '~$count Monate';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Dein aktuelles Gewicht: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Zielgewicht (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Schätzung: $estimate';
  }

  @override
  String get profileNewPlan => 'Dein neuer Plan';

  @override
  String get profileKcalPerDay => 'kcal / Tag';

  @override
  String get profileTips => 'Tipps';

  @override
  String get profileConfirmGoal => 'Ziel bestätigen';

  @override
  String get goalDescSlabesc =>
      'Kaloriendefizit von ~500 kcal/Tag. Fokus auf viel Protein um Muskelmasse zu erhalten.';

  @override
  String get goalDescMentin =>
      'Kalorien auf TDEE-Niveau. Ausgewogene Makros für Stabilität.';

  @override
  String get goalDescMasa =>
      'Kalorienüberschuss von ~300 kcal/Tag. Viel Protein + Krafttraining.';

  @override
  String get goalDescRemodelare =>
      'Kalorien auf TDEE-Niveau mit viel Protein. Fett durch Muskeln ersetzen.';

  @override
  String get goalDescLongevitate =>
      'Leichtes Kaloriendefizit (~200 kcal). Entzündungshemmende, nährstoffreiche Ernährung.';

  @override
  String get goalDescPerformanta =>
      'Kalorienüberschuss von ~400 kcal/Tag. Viele Kohlenhydrate für Energie und Erholung.';

  @override
  String get goalTipSlabesc1 => 'Kleine, häufige Mahlzeiten';

  @override
  String get goalTipSlabesc2 => 'Protein bei jeder Mahlzeit';

  @override
  String get goalTipSlabesc3 => 'Hydration 2-3L/Tag';

  @override
  String get goalTipMentin1 => 'Tägliche Konsequenz';

  @override
  String get goalTipMentin2 => 'Abwechslung in der Ernährung';

  @override
  String get goalTipMentin3 => 'Moderater Sport';

  @override
  String get goalTipMasa1 => 'Post-Workout: Protein + Kohlenhydrate';

  @override
  String get goalTipMasa2 => 'Schlaf 7-8h zur Erholung';

  @override
  String get goalTipMasa3 => 'Progressives Training';

  @override
  String get goalTipRemodelare1 => 'Krafttraining 4x/Woche';

  @override
  String get goalTipRemodelare2 => 'Protein 2g/kg Körpergewicht';

  @override
  String get goalTipRemodelare3 => 'Geduld — dauert 3-6 Monate';

  @override
  String get goalTipLongevitate1 => 'Buntes Gemüse täglich';

  @override
  String get goalTipLongevitate2 => 'Fetter Fisch 2x/Woche';

  @override
  String get goalTipLongevitate3 => '30 Min/Tag gehen';

  @override
  String get goalTipPerformanta1 => 'Kohlenhydrate vor dem Training';

  @override
  String get goalTipPerformanta2 => 'Aktive Erholung';

  @override
  String get goalTipPerformanta3 => 'Ernährungsperiodisierung';

  @override
  String get authPasswordNeedsUppercase =>
      'Das Passwort muss mindestens einen Großbuchstaben enthalten';

  @override
  String get authPasswordNeedsNumber =>
      'Das Passwort muss mindestens eine Zahl enthalten';

  @override
  String get authPasswordNeedsSpecial =>
      'Das Passwort muss mindestens ein Sonderzeichen enthalten';

  @override
  String get authSignInWithApple => 'Mit Apple fortfahren';

  @override
  String get authSignInWithGoogle => 'Mit Google fortfahren';

  @override
  String get authOrDivider => 'oder';

  @override
  String get authLegalNotice =>
      'Mit der Anmeldung stimmen Sie unserer Datenschutzrichtlinie und den Nutzungsbedingungen zu.';

  @override
  String get profilePrivacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get profileDeleteAccount => 'Konto löschen';

  @override
  String get profileDeleteAccountTitle => 'Konto löschen?';

  @override
  String get profileDeleteAccountConfirm =>
      'Diese Aktion löscht Ihr Konto und alle Daten dauerhaft. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get profileDeleteAccountAction => 'Löschen';

  @override
  String get privacyPolicyTitle => 'Datenschutzrichtlinie';

  @override
  String get privacyLastUpdated => 'Letzte Aktualisierung: März 2026';

  @override
  String get privacySection1Title => '1. Erhobene Informationen';

  @override
  String get privacySection1Body =>
      'Wir erheben Ihre Angaben: Name, E-Mail, Alter, Gewicht, Größe, Geschlecht, Ernährungsziele und Mahlzeitenfotos. Wir erheben auch Apple Health Daten (Schritte, Herzfrequenz, HRV), wenn Sie die Berechtigung erteilen.';

  @override
  String get privacySection2Title => '2. Verwendung der Informationen';

  @override
  String get privacySection2Body =>
      'Ihre Daten werden verwendet für: personalisierte Kalorien- und Makroziele, Ernährungs- und Wellness-Tracking, Longevity-Score-Berechnung und KI-basierte Ernährungsberatung. Wir verkaufen Ihre Daten nicht.';

  @override
  String get privacySection3Title => '3. Datenspeicherung und Sicherheit';

  @override
  String get privacySection3Body =>
      'Ihre Daten werden sicher auf Supabase mit Row-Level-Security gespeichert. Alle Übertragungen sind über HTTPS/TLS verschlüsselt.';

  @override
  String get privacySection4Title => '4. Apple Health Integration';

  @override
  String get privacySection4Body =>
      'Bei Verbindung mit Apple Health lesen wir Schritte, Ruheherzfrequenz, HRV und aktive Energie. Diese Daten werden nicht mit Dritten geteilt.';

  @override
  String get privacySection5Title => '5. Ihre Rechte';

  @override
  String get privacySection5Body =>
      'Sie können Ihr Konto und alle zugehörigen Daten jederzeit in den Einstellungen löschen. Apple Health Berechtigungen können in den iOS-Einstellungen widerrufen werden.';

  @override
  String get privacySection6Title => '6. Datenspeicherung';

  @override
  String get privacySection6Body =>
      'Ihre Daten werden gespeichert, solange Ihr Konto aktiv ist. Bei Kontolöschung werden alle Daten innerhalb von 30 Tagen dauerhaft entfernt.';

  @override
  String get privacyContact =>
      'Fragen? Kontaktieren Sie uns: support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Schlaf';

  @override
  String get wellnessSleepExplanation =>
      'Schlafdauer und -qualität der letzten Nacht';

  @override
  String get wellnessSleepTip =>
      'Strebe 7-9 Stunden Schlaf für optimale Erholung an';

  @override
  String get sleepTrackingTitle => 'Schlaf';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Noch keine Schlafdaten vorhanden';

  @override
  String get sleepLogManually => 'Schlaf erfassen';

  @override
  String get sleepFromAppleWatch => 'Von der Apple Watch';

  @override
  String get sleepDebtTitle => 'Schlafdefizit';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h ausstehend';
  }

  @override
  String get sleepNoDebt => 'Glückwunsch! Kein Schlafdefizit';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Erholung in ~$nights Nächten';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7-Tage-Durchschnitt: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Optimaler Bereich: 7-9 Stunden';

  @override
  String get sleepDialogTitle =>
      'Wie viele Stunden hast du letzte Nacht geschlafen?';

  @override
  String get sleepDialogSubtitle =>
      'Keine Sorge, es ist ein Schritt zur Verbesserung!';

  @override
  String get sleepDialogSave => 'Speichern';

  @override
  String get sleepDialogCancel => 'Abbrechen';

  @override
  String sleepDialogHours(String hours) {
    return '$hours Stunden';
  }

  @override
  String get sleepQualityGreat => 'Ausgezeichneter Schlaf!';

  @override
  String get sleepQualityGood => 'Gut geschlafen!';

  @override
  String get sleepQualityFair => 'Da geht noch mehr';

  @override
  String get sleepQualityPoor => 'Du brauchst mehr Schlaf';

  @override
  String get sleepTipBedtime => 'Geh jeden Tag zur gleichen Zeit ins Bett';

  @override
  String get sleepTipNoPhone => 'Kein Handy 30 Min. vor dem Schlafen';

  @override
  String get sleepTipTemperature => 'Raumtemperatur: 18-20°C';

  @override
  String get sleepSaved => 'Schlaf erfolgreich gespeichert!';

  @override
  String get privacySleepData =>
      'Bei Verbindung mit Apple Health lesen wir auch Schlafdaten, um den Erholungswert und das Schlafdefizit zu berechnen.';

  @override
  String get paywallTitle => 'Entfessle dein volles Potenzial';

  @override
  String get paywallSubtitle => 'Erhalte Zugang zu allen Premium-Funktionen';

  @override
  String get levelBeginner => 'Anfänger';

  @override
  String get levelWarrior => 'Krieger';

  @override
  String get levelChampion => 'Champion';

  @override
  String get levelLegend => 'Legende';

  @override
  String levelUp(String level) {
    return 'Du hast Level $level erreicht!';
  }

  @override
  String get dailyMissions => 'Tägliche Missionen';

  @override
  String missionScanMeals(int count) {
    return '$count Mahlzeiten scannen';
  }

  @override
  String missionDrinkWater(int count) {
    return '$count Gläser Wasser trinken';
  }

  @override
  String get missionStayUnder => 'Unter dem Kalorienlimit bleiben';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Ich möchte abnehmen';

  @override
  String get onboardingGoalMuscle => 'Ich möchte Muskeln aufbauen';

  @override
  String get onboardingGoalMaintain => 'Ich möchte mein Gewicht halten';

  @override
  String get onboardingAboutTitle => 'Ein paar Details über dich';

  @override
  String get onboardingPlanReady => 'Dein Plan ist fertig!';

  @override
  String get onboardingStartNow => 'Jetzt starten';

  @override
  String get scanLimitReached => 'Gratis-Scan-Limit erreicht';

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
    return '$count Scans übrig';
  }

  @override
  String get scansUnlimited => 'Unbegrenzte Scans';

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
  String get gymWorkouts => 'Trainings';

  @override
  String get gymNewWorkout => 'Neues Training';

  @override
  String get gymFromTemplate => 'Aus Vorlage';

  @override
  String get gymDiscoverPrograms => 'Programme entdecken';

  @override
  String get gymWorkoutHistory => 'Trainingsverlauf';

  @override
  String gymWorkoutCount(Object count) {
    return '$count Trainings';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days Tage Serie';
  }

  @override
  String get gymFinish => 'Beenden';

  @override
  String get gymDiscard => 'Verwerfen';

  @override
  String get gymDiscardTitle => 'Training verwerfen?';

  @override
  String get gymDiscardMessage =>
      'Der gesamte Fortschritt dieses Trainings geht verloren.';

  @override
  String get gymContinue => 'Weiter';

  @override
  String get gymWorkoutSummary => 'Trainingszusammenfassung';

  @override
  String get gymDuration => 'Dauer';

  @override
  String get gymTotalVolume => 'Gesamtvolumen';

  @override
  String get gymCompletedSets => 'Abgeschlossene Sätze';

  @override
  String get gymRecords => 'Rekorde';

  @override
  String get gymSave => 'Speichern';

  @override
  String get gymContinueWorkout => 'Training fortsetzen';

  @override
  String get gymAddExercise => 'Übung hinzufügen';

  @override
  String get gymAddExercises => 'Füge Übungen hinzu, um zu starten';

  @override
  String get gymAddSet => 'Satz hinzufügen';

  @override
  String get gymAddNote => 'Notiz hinzufügen';

  @override
  String get gymDeleteExercise => 'Übung löschen';

  @override
  String get gymTapToComplete => 'Tippe zum Abschließen';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Vorherig: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Satz abschließen';

  @override
  String get gymWeight => 'GEWICHT (KG)';

  @override
  String get gymReps => 'WIEDERHOLUNGEN';

  @override
  String get gymSets => 'SÄTZE';

  @override
  String get gymWorkoutName => 'Trainingsname';

  @override
  String gymPersonalRecords(Object count) {
    return '$count persönliche Rekorde gebrochen!';
  }

  @override
  String get gymRestTimer => 'Pause';

  @override
  String get gymSkip => 'Überspringen';

  @override
  String get gymSet => 'SATZ';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'WDH';

  @override
  String get pickerTitle => 'Übungen auswählen';

  @override
  String get pickerReset => 'Zurücksetzen';

  @override
  String get pickerSearch => 'Übungen suchen...';

  @override
  String get pickerAdd => 'Hinzufügen';

  @override
  String pickerSelected(Object count) {
    return '$count Übung(en) ausgewählt';
  }

  @override
  String get pickerAll => 'Alle';

  @override
  String get pickerChest => 'Brust';

  @override
  String get pickerBack => 'Rücken';

  @override
  String get pickerShoulders => 'Schultern';

  @override
  String get pickerBiceps => 'Bizeps';

  @override
  String get pickerTriceps => 'Trizeps';

  @override
  String get pickerLegs => 'Beine';

  @override
  String get pickerCore => 'Rumpf';

  @override
  String get pickerCardio => 'Ausdauer';

  @override
  String get pickerFullBody => 'Ganzkörper';

  @override
  String get pickerNoResults => 'Keine Übungen gefunden';

  @override
  String get pickerTryAnother =>
      'Versuche einen anderen Suchbegriff oder erstelle eine neue Übung';

  @override
  String get pickerCreateExercise => 'Übung erstellen';

  @override
  String get pickerExerciseName => 'Übungsname';

  @override
  String get pickerMuscleGroup => 'Muskelgruppe';

  @override
  String get pickerEquipment => 'Ausrüstung';

  @override
  String get pickerCreate => 'Erstellen';

  @override
  String get pickerBarbell => 'Langhantel';

  @override
  String get pickerDumbbell => 'Kurzhantel';

  @override
  String get pickerMachine => 'Maschine';

  @override
  String get pickerCable => 'Kabelzug';

  @override
  String get pickerBodyweight => 'Eigengewicht';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Widerstandsband';

  @override
  String get leaderboardTitle => 'Bestenliste';

  @override
  String get leaderboardLongevity => 'Langlebigkeit';

  @override
  String get leaderboardStreak => 'Serie';

  @override
  String get leaderboardExercises => 'Übungen';

  @override
  String get leaderboardFriends => 'Freunde';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Gruppen';

  @override
  String get leaderboardPts => 'Pkt';

  @override
  String get leaderboardDays => 'Tage';

  @override
  String get leaderboardMin => 'Min';

  @override
  String get leaderboardEmpty => 'Lade Freunde zum Wettkampf ein!';

  @override
  String get leaderboardEmptySubtitle =>
      'Sende Einladungen und Herausforderungen an Freunde,\num in der Bestenliste aufzusteigen.';

  @override
  String get leaderboardInviteFriends => 'Freunde einladen';

  @override
  String get leaderboardError => 'Fehler beim Laden der Bestenliste';

  @override
  String get groupsTitle => 'Gruppen';

  @override
  String get groupsCode => 'Code';

  @override
  String get groupsCreateTitle => 'Neue Gruppe erstellen';

  @override
  String get groupsCreateSubtitle =>
      'Lade Freunde ein und tretet gemeinsam an.';

  @override
  String get groupsName => 'Gruppenname';

  @override
  String get groupsNameHint => 'z.B. Fitness Team';

  @override
  String get groupsDescription => 'Beschreibung (optional)';

  @override
  String get groupsDescriptionHint => 'z.B. Wöchentliche Challenges';

  @override
  String get groupsCreate => 'Erstellen';

  @override
  String get groupsJoinTitle => 'Gruppe beitreten';

  @override
  String get groupsJoinSubtitle => 'Gib den Einladungscode eines Freundes ein.';

  @override
  String get groupsInviteCode => 'Einladungscode';

  @override
  String get groupsInviteCodeHint => 'z.B. ABC12345';

  @override
  String get groupsJoin => 'Beitreten';

  @override
  String get groupsError => 'Fehler beim Laden der Gruppen';

  @override
  String groupsMembers(Object count) {
    return '$count Mitglieder';
  }

  @override
  String get groupsLeaveTitle => 'Gruppe verlassen';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Bist du sicher, dass du \"$name\" verlassen möchtest?\nDu kannst jederzeit mit dem Einladungscode wieder beitreten.';
  }

  @override
  String get groupsCancel => 'Abbrechen';

  @override
  String get groupsLeave => 'Verlassen';

  @override
  String get groupsDetails => 'Gruppendetails';

  @override
  String get groupsCopied => 'Code kopiert!';

  @override
  String get groupsNoMembers => 'Keine Mitglieder';

  @override
  String get groupsInviteMembers => 'Lade Freunde mit dem Einladungscode ein.';

  @override
  String get groupsNoResults => 'Noch keine Ergebnisse';

  @override
  String get groupsLeaderboardWillAppear =>
      'Die Gruppenbestenliste erscheint hier.';

  @override
  String get groupsCreator => 'Ersteller';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Herausforderung';

  @override
  String get challengeSteps => 'Schritte';

  @override
  String get challengeCalories => 'Kalorien';

  @override
  String get challengeExercises => 'Übungen';

  @override
  String get challengeWater => 'Wasser';

  @override
  String get challengeLeaderboard => 'Challenge-Bestenliste';

  @override
  String challengeParticipants(Object count) {
    return '$count Teilnehmer';
  }

  @override
  String get challengeError => 'Fehler beim Laden';

  @override
  String get challengeNotFound => 'Herausforderung nicht gefunden';

  @override
  String get challengeNoParticipants => 'Noch keine Teilnehmer';

  @override
  String get challengeCompleted => 'Abgeschlossen';

  @override
  String get challengeLastDay => 'Letzter Tag';

  @override
  String get challengeOneDay => '1 Tag übrig';

  @override
  String challengeDaysLeft(Object days) {
    return '$days Tage übrig';
  }

  @override
  String get challengeNewChallenge => 'Neue Herausforderung';

  @override
  String get challengeNoActive => 'Keine aktiven Herausforderungen';

  @override
  String get challengeCreateMotivation =>
      'Erstelle eine Herausforderung, um das Team zu motivieren.';

  @override
  String get challengeYourProgress => 'Dein Fortschritt';

  @override
  String get calorieRemaining => 'übrig';

  @override
  String calorieOf(Object target) {
    return 'von $target kcal';
  }

  @override
  String get paywallTerms => 'AGB';

  @override
  String get paywallPrivacy => 'Datenschutz';

  @override
  String get exerciseCompleted => 'Übung abgeschlossen!';

  @override
  String get homeLeaderboardTitle => 'Bestenliste & Herausforderungen';

  @override
  String get homeLeaderboardSubtitle => 'Tritt gegen deine Freunde an';

  @override
  String get challengeDefault => 'Herausforderung';

  @override
  String get challengeFinished => 'Beendet';

  @override
  String get challengeLoadError => 'Fehler beim Laden der Herausforderung';

  @override
  String get challengeParticipantsError => 'Fehler beim Laden der Teilnehmer';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% abgeschlossen';
  }

  @override
  String get challengeStreak => 'Serie';

  @override
  String get challengeWorkouts => 'Trainings';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Abbrechen';

  @override
  String get groupDetailChallenges => 'Herausforderungen';

  @override
  String get groupDetailChallengesError =>
      'Fehler beim Laden der Herausforderungen';

  @override
  String get groupDetailCodeCopied => 'Code kopiert!';

  @override
  String get groupDetailCompleted => 'Abgeschlossen';

  @override
  String get groupDetailCreateChallengeHint =>
      'Erstelle eine Herausforderung, um das Team zu motivieren.';

  @override
  String get groupDetailCreator => 'Ersteller';

  @override
  String get groupDetailInvite => 'Einladen';

  @override
  String get groupDetailInviteHint =>
      'Lade Freunde mit dem Einladungscode ein.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Seit $date';
  }

  @override
  String get groupDetailLeaderboard => 'Bestenliste';

  @override
  String get groupDetailLeaderboardEmpty =>
      'Die Gruppenbestenliste erscheint hier.';

  @override
  String get groupDetailLeave => 'Verlassen';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Bist du sicher, dass du \"$name\" verlassen möchtest?\nDu kannst jederzeit mit dem Einladungscode wieder beitreten.';
  }

  @override
  String get groupDetailLeaveTitle => 'Gruppe verlassen';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count Mitglieder';
  }

  @override
  String get groupDetailMembers => 'Mitglieder';

  @override
  String get groupDetailMembersError => 'Fehler beim Laden der Mitglieder';

  @override
  String get groupDetailNewChallenge => 'Neue Herausforderung';

  @override
  String get groupDetailNoChallenges => 'Keine aktiven Herausforderungen';

  @override
  String get groupDetailNoMembers => 'Keine Mitglieder';

  @override
  String get groupDetailNoResults => 'Noch keine Ergebnisse';

  @override
  String get groupDetailTitle => 'Gruppendetails';

  @override
  String get groupsCodeHint => 'z.B. ABC12345';

  @override
  String get groupsCodeLabel => 'Einladungscode';

  @override
  String get groupsCreateGroup => 'Erstellen';

  @override
  String get groupsCreateNew => 'Neue Gruppe';

  @override
  String get groupsDescriptionLabel => 'Beschreibung (optional)';

  @override
  String get groupsEmptySubtitle =>
      'Erstelle eine Gruppe oder tritt einer mit einem Code bei.';

  @override
  String get groupsEmptyTitle => 'Noch keine Gruppen';

  @override
  String get groupsHaveCode => 'Hast du einen Code?';

  @override
  String groupsMemberCount(Object count) {
    return '$count Mitglieder';
  }

  @override
  String get groupsNameLabel => 'Gruppenname';

  @override
  String get groupsNewGroup => 'Neue Gruppe';

  @override
  String get gymActiveProgram => 'Aktives Programm';

  @override
  String get gymActiveWorkout => 'Aktives Training';

  @override
  String get gymChooseTemplate => 'Vorlage wählen';

  @override
  String gymDaysAgo(Object days) {
    return 'vor $days T.';
  }

  @override
  String get gymEmptySubtitle =>
      'Starte dein erstes Training, um Fortschritte zu verfolgen.';

  @override
  String get gymEmptyTitle => 'Noch keine Trainings';

  @override
  String get gymMyTemplates => 'Meine Vorlagen';

  @override
  String get gymNameWorkout => 'Benenne dein Training';

  @override
  String get gymNoTemplates => 'Keine gespeicherten Vorlagen';

  @override
  String get gymStartNow => 'Jetzt starten';

  @override
  String get gymStartWorkout => 'Training starten';

  @override
  String get gymToday => 'heute';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'vor $weeks W.';
  }

  @override
  String get gymYesterday => 'gestern';

  @override
  String get leaderboardInviteSubtitle =>
      'Sende Einladungen und Herausforderungen an Freunde,\num in der Bestenliste aufzusteigen.';

  @override
  String get leaderboardInviteTitle => 'Lade Freunde zum Wettkampf ein!';

  @override
  String get paywallAppStoreRating => '4,8 im App Store';

  @override
  String get quoteText_mens_sana =>
      'Ein gesunder Geist in einem gesunden Körper';

  @override
  String get quoteSub_mens_sana => 'Das Fundament eines guten Lebens';

  @override
  String get quoteText_carpe_diem =>
      'Nutze den Tag, vertraue dem Morgen so wenig wie möglich';

  @override
  String get quoteSub_carpe_diem => 'Mach das Beste aus dem Heute';

  @override
  String get quoteText_per_aspera => 'Durch Mühsal gelangt man zu den Sternen';

  @override
  String get quoteSub_per_aspera => 'Herausforderungen machen dich stärker';

  @override
  String get quoteText_veni_vidi_vici => 'Ich kam, ich sah, ich siegte';

  @override
  String get quoteSub_veni_vidi_vici => 'Der Sieg gehört den Entschlossenen';

  @override
  String get quoteText_cibus_est_medicina =>
      'Lass die Nahrung deine Medizin sein';

  @override
  String get quoteSub_cibus_est_medicina =>
      'Und du wirst keine Medizin brauchen';

  @override
  String get quoteText_obstacles => 'Das Hindernis auf dem Weg wird zum Weg';

  @override
  String get quoteSub_obstacles =>
      'Was das Handeln behindert, fördert das Handeln';

  @override
  String get quoteText_suffer_discipline =>
      'Wähle dein Leiden: Disziplin oder Reue';

  @override
  String get quoteSub_suffer_discipline =>
      'Disziplin wiegt Gramm, Reue wiegt Tonnen';

  @override
  String get quoteText_socrates_shame => 'Welche Schande, alt zu werden';

  @override
  String get quoteSub_socrates_shame =>
      'Ohne zu sehen, was dein Körper werden kann';

  @override
  String get quoteText_seneca_body =>
      'Es ist nicht so, dass wir wenig Zeit hätten';

  @override
  String get quoteSub_seneca_body => 'Sondern dass wir viel davon verschwenden';

  @override
  String get quoteText_aristotle_habit => 'Wir sind, was wir wiederholt tun';

  @override
  String get quoteSub_aristotle_habit =>
      'Exzellenz ist keine Handlung, sondern eine Gewohnheit';

  @override
  String get quoteText_ali_impossible => 'Unmöglich ist nur eine Meinung';

  @override
  String get quoteSub_ali_impossible =>
      'Es ist eine Herausforderung, die dich wachsen lässt';

  @override
  String get quoteText_schwarzenegger =>
      'Die letzte Wiederholung bringt das Wachstum';

  @override
  String get quoteSub_schwarzenegger =>
      'Die schwersten Wiederholungen sind die, die zählen';

  @override
  String get quoteText_jordan_fail =>
      'Ich habe in meiner Karriere mehr als 9.000 Mal versagt';

  @override
  String get quoteSub_jordan_fail => 'Deshalb habe ich Erfolg';

  @override
  String get quoteText_nike => 'Dein Körper kann fast alles schaffen';

  @override
  String get quoteSub_nike => 'Es ist dein Geist, den du überzeugen musst';

  @override
  String get quoteText_bruce_lee =>
      'Ich fürchte nicht den, der 10.000 Tritte geübt hat';

  @override
  String get quoteSub_bruce_lee =>
      'Ich fürchte den, der einen Tritt 10.000 Mal geübt hat';

  @override
  String get quoteText_gutta_cavat => 'Steter Tropfen höhlt den Stein';

  @override
  String get quoteSub_gutta_cavat =>
      'Nicht durch Kraft, sondern durch Beharrlichkeit';

  @override
  String get quoteText_labor_omnia_vincit => 'Harte Arbeit besiegt alles';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Beständiger Einsatz überwindet jedes Hindernis';

  @override
  String get quoteText_consistency =>
      'Es spielt keine Rolle, wie langsam du gehst';

  @override
  String get quoteSub_consistency => 'Solange du nicht stehen bleibst';

  @override
  String get quoteText_mandela => 'Es scheint immer unmöglich';

  @override
  String get quoteSub_mandela => 'Bis es vollbracht ist';

  @override
  String get quoteText_churchill =>
      'Erfolg ist nicht endgültig, Misserfolg ist nicht tödlich';

  @override
  String get quoteSub_churchill => 'Was zählt, ist der Mut weiterzumachen';

  @override
  String get quoteText_da_vinci =>
      'Einfachheit ist die höchste Stufe der Vollendung';

  @override
  String get quoteSub_da_vinci => 'Iss einfach, lebe gut';

  @override
  String get quoteText_gandhi_health => 'Gesundheit ist der wahre Reichtum';

  @override
  String get quoteSub_gandhi_health => 'Nicht Gold- und Silberstücke';

  @override
  String get quoteText_water_life =>
      'Wasser ist die treibende Kraft der gesamten Natur';

  @override
  String get quoteSub_water_life =>
      'Jedes Glas bringt dich näher ins Gleichgewicht';

  @override
  String get quoteText_sleep_power => 'Schlaf ist die beste Medizin';

  @override
  String get quoteSub_sleep_power =>
      'Ein ausgeruhter Körper ist ein starker Körper';

  @override
  String get quoteText_beginning => 'Der Anfang ist die Hälfte des Ganzen';

  @override
  String get quoteSub_beginning =>
      'Der schwerste Schritt ist der erste — du hast ihn bereits getan';

  @override
  String get workoutTitle => 'Trainieren';

  @override
  String get workoutSelectProgram => 'Programm auswählen';

  @override
  String get workoutContinueWhereLeft =>
      'Dort weitermachen, wo du aufgehört hast';

  @override
  String get workoutExercisesIncluded => 'Enthaltene Übungen';

  @override
  String get workoutStartWorkout => 'Training starten';

  @override
  String get workoutCustomize => 'Anpassen';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min Min. geschätzt';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count Übungen';
  }

  @override
  String get workoutPause => 'Pause';

  @override
  String get workoutSkipRest => 'Pause überspringen';

  @override
  String get workoutFinishBtn => 'Beenden';

  @override
  String get workoutCompleteTitle => 'Training abgeschlossen!';

  @override
  String get workoutExercises => 'Übungen';

  @override
  String get workoutSets => 'Sätze';

  @override
  String get workoutVolume => 'Volumen';

  @override
  String get workoutCalories => 'Kalorien';

  @override
  String get workoutSave => 'Training speichern';

  @override
  String get workoutReview => 'Überprüfen';

  @override
  String get workoutAddSet => 'Satz hinzufügen';

  @override
  String get workoutSetLabel => 'SATZ';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'WDH';

  @override
  String get workoutDurationLabel => 'DAUER';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Unvollständige Sätze';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Du hast noch $count Sätze übrig. Trotzdem beenden?';
  }

  @override
  String get workoutCancel => 'Abbrechen';

  @override
  String get workoutDiscardTitle => 'Training verwerfen?';

  @override
  String get workoutDiscardMessage => 'Der gesamte Fortschritt geht verloren.';

  @override
  String get workoutContinue => 'Weiter';

  @override
  String get workoutDiscard => 'Verwerfen';

  @override
  String get workoutChooseFirst => 'Wähle dein erstes Training';

  @override
  String workoutMinutes(int min) {
    return '$min Minuten';
  }

  @override
  String get workoutChest => 'Brust';

  @override
  String get workoutBack => 'Rücken';

  @override
  String get workoutLegs => 'Beine';

  @override
  String get workoutShoulders => 'Schultern';

  @override
  String get workoutArms => 'Arme';

  @override
  String get workoutFullBody => 'Ganzkörper';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Individuell';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Eigenes erstellen';

  @override
  String workoutWorkoutName(String name) {
    return '$name-Training';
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
  String get sourcesTitle => 'Wissenschaftliche Quellen';

  @override
  String get sourcesCategoryCalories => 'Kalorien & Stoffwechsel';

  @override
  String get sourcesCategoryMacros => 'Makronährstoffe';

  @override
  String get sourcesCategoryBmi => 'Body-Mass-Index';

  @override
  String get sourcesCategoryLongevity => 'Langlebigkeitswert';

  @override
  String get sourcesCaloriesDesc =>
      'Standardformel zur Berechnung des Grundumsatzes (GU), die von Calora Ai zur Schätzung des täglichen Kalorienbedarfs verwendet wird.';

  @override
  String get sourcesMacrosDesc =>
      'Die vom Institute of Medicine festgelegten AMDR-Bereiche, die zur Berechnung der Protein-, Kohlenhydrat- und Fettziele verwendet werden.';

  @override
  String get sourcesBmiDesc =>
      'BMI-Klassifikation der WHO für die Kategorien Untergewicht, Normalgewicht, Übergewicht und Adipositas.';

  @override
  String get sourcesLongevityTitle => 'Hinweis — Schätzwert';

  @override
  String get sourcesLongevityDesc =>
      'Der in Calora Ai angezeigte Langlebigkeitswert ist ein Schätzindikator, der auf BMI, körperlicher Aktivität und Ernährungszielen basiert. Er stellt keine medizinische Diagnose dar und ersetzt nicht die Beratung durch einen Arzt.';

  @override
  String get planCitationsHeading => 'Wissenschaftliche Grundlage';

  @override
  String get planCitationCalories =>
      '• Kalorien: Mifflin-St Jeor-Gleichung (PMID 2305711)';

  @override
  String get planCitationMacros => '• Makronährstoffe: AMDR-Bereiche (NIH)';

  @override
  String get planCitationBmi => '• BMI: WHO-Klassifikation';

  @override
  String get planCitationLongevityDisclaimer =>
      'Der Langlebigkeitswert ist ein Schätzindikator und keine medizinische Diagnose. Konsultieren Sie einen Arzt für persönliche Empfehlungen.';

  @override
  String get planCitationViewAll => 'Alle Quellen anzeigen →';

  @override
  String get restorePurchasesTitle => 'Käufe wiederherstellen';

  @override
  String get restoreSuccess => 'Käufe erfolgreich wiederhergestellt!';

  @override
  String get restoreNoneFound => 'Keine früheren Käufe gefunden.';
}
