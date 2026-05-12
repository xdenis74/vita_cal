// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTagline => 'Mangia bene. Vivi a lungo.';

  @override
  String get navHome => 'Home';

  @override
  String get navRecipes => 'Ricette';

  @override
  String get navWellness => 'Benessere';

  @override
  String get navProfile => 'Profilo';

  @override
  String get authTagline => 'Mangia bene. Vivi a lungo.';

  @override
  String get authEmailHint => 'Inserisci il tuo indirizzo email';

  @override
  String get authEmailInvalid => 'Indirizzo email non valido';

  @override
  String get authPasswordHint => 'Inserisci la tua password';

  @override
  String get authPasswordMinLength =>
      'La password deve contenere almeno 6 caratteri';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authSignUp => 'Crea account';

  @override
  String get authNoAccount => 'Non hai un account? Creane uno';

  @override
  String get authHasAccount => 'Hai già un account? Accedi';

  @override
  String get onboardingWelcomeTitle => 'Mangia bene. Vivi a lungo.';

  @override
  String get onboardingStartJourney => 'Inizia il viaggio';

  @override
  String get onboardingTellUsAboutYou => 'Parlaci di te';

  @override
  String get onboardingPersonalizeDesc =>
      'Abbiamo bisogno di alcuni dettagli per personalizzare il tuo piano.';

  @override
  String get onboardingFirstName => 'Nome';

  @override
  String get onboardingFirstNameHint => 'Come ti chiami?';

  @override
  String get onboardingSex => 'Sesso';

  @override
  String get onboardingSexMale => 'Maschio';

  @override
  String get onboardingSexFemale => 'Femmina';

  @override
  String get onboardingAge => 'Età';

  @override
  String get onboardingWeightKg => 'Peso (kg)';

  @override
  String get onboardingHeightCm => 'Altezza (cm)';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingGoalTitle => 'Qual è il tuo obiettivo?';

  @override
  String get onboardingActivityTitle => 'Quanto sei attivo?';

  @override
  String get onboardingDailyPlan => 'Il tuo piano giornaliero';

  @override
  String get onboardingKcalPerDay => 'kcal / giorno';

  @override
  String get onboardingProtein => 'Proteine';

  @override
  String get onboardingCarbs => 'Carboidrati';

  @override
  String get onboardingFat => 'Grassi';

  @override
  String get onboardingLetsStart => 'Iniziamo!';

  @override
  String get goalLoseWeight => 'Perdere peso';

  @override
  String get goalMaintain => 'Mantenimento';

  @override
  String get goalMuscle => 'Aumentare la massa muscolare';

  @override
  String get goalRemodel => 'Ricomposizione corporea';

  @override
  String get goalLongevity => 'Longevità';

  @override
  String get goalPerformance => 'Prestazione';

  @override
  String get activitySedentary => 'Sedentario';

  @override
  String get activitySedentaryDesc => 'Ufficio, auto, divano. Lo ammetto.';

  @override
  String get activityLightlyActive => 'Leggermente attivo';

  @override
  String get activityLightlyActiveDesc =>
      'Brevi passeggiate, leggero movimento quotidiano.';

  @override
  String get activityModeratelyActive => 'Moderatamente attivo';

  @override
  String get activityModeratelyActiveDesc => 'Esercizio 3-5 volte a settimana.';

  @override
  String get activityVeryActive => 'Molto attivo';

  @override
  String get activityVeryActiveDesc => 'Allenamenti intensi quasi ogni giorno.';

  @override
  String get activityAthlete => 'Atleta';

  @override
  String get activityAthleteDesc =>
      'Allenamento ad alte prestazioni quotidiano.';

  @override
  String get greetingMorning => 'Buongiorno';

  @override
  String get greetingAfternoon => 'Buon pomeriggio';

  @override
  String get greetingEvening => 'Buonasera';

  @override
  String get mealTypeBreakfast => 'Colazione';

  @override
  String get mealTypeLunch => 'Pranzo';

  @override
  String get mealTypeDinner => 'Cena';

  @override
  String get mealTypeSnack => 'Spuntino';

  @override
  String get homeCaloriesConsumed => 'kcal consumate';

  @override
  String homeRemainingCalories(int count) {
    return '$count rimanenti';
  }

  @override
  String get homeTodaysMeals => 'Pasti di oggi';

  @override
  String get homeAdd => 'Aggiungi';

  @override
  String get homePhotographFirstMeal => 'Fotografa il tuo primo pasto';

  @override
  String get homeScanFood => 'Scansiona il tuo cibo';

  @override
  String get homeDeleteMealTitle => 'Eliminare il pasto?';

  @override
  String get homeDeleteMealConfirm => 'Questa azione non può essere annullata.';

  @override
  String get homeLoadingMealsError => 'Errore nel caricamento dei pasti.';

  @override
  String get waterTitle => 'Acqua';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target bicchieri';
  }

  @override
  String get macroProtein => 'Proteine';

  @override
  String get macroCarbs => 'Carboidrati';

  @override
  String get macroFat => 'Grassi';

  @override
  String get cameraAddMeal => 'Aggiungi un pasto';

  @override
  String get cameraPhotoOrGallery =>
      'Scatta una foto o scegli un\'immagine del tuo cibo';

  @override
  String get cameraPhotograph => 'Scatta una foto';

  @override
  String get cameraOpenCamera => 'Apri fotocamera';

  @override
  String get cameraChooseGallery => 'Scegli dalla galleria';

  @override
  String get cameraSelectExisting => 'Seleziona una foto esistente';

  @override
  String get cameraAnalyzing => 'Calora Ai sta analizzando...';

  @override
  String get cameraIdentifying => 'Identificazione degli alimenti...';

  @override
  String get cameraCalculating => 'Calcolo dei nutrienti...';

  @override
  String get cameraAnalysisError => 'Errore di analisi:';

  @override
  String get analysisKilocalories => 'kilocalorie';

  @override
  String get analysisProtein => 'Proteine';

  @override
  String get analysisCarbs => 'Carboidrati';

  @override
  String get analysisFat => 'Grassi';

  @override
  String get analysisTipTitle => 'Consiglio Calora Ai';

  @override
  String get analysisMealType => 'Tipo di pasto';

  @override
  String get analysisAddToJournal => 'Aggiungi al diario';

  @override
  String get analysisMealAdded => 'Pasto aggiunto con successo!';

  @override
  String get analysisModify => 'Modifica';

  @override
  String get analysisRetakePhoto => 'Riscatta la foto';

  @override
  String get analysisUserNotAuth => 'Utente non autenticato';

  @override
  String get recipesTitle => 'Ricette';

  @override
  String get recipesSearchPlaceholder => 'Cerca ricette...';

  @override
  String get recipesCategoryAll => 'Tutte';

  @override
  String get recipesCategoryBreakfast => 'Colazione';

  @override
  String get recipesCategoryLunch => 'Pranzo';

  @override
  String get recipesCategoryDinner => 'Cena';

  @override
  String get recipesCategorySnack => 'Spuntino';

  @override
  String get recipesCategoryQuick => 'Veloce';

  @override
  String get recipesCategoryVegetarian => 'Vegetariano';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Nessuna ricetta trovata';

  @override
  String get recipeNutritionPerServing => 'Valori nutrizionali per porzione';

  @override
  String get recipeIngredients => 'Ingredienti';

  @override
  String get recipePreparationSteps => 'Passaggi di preparazione';

  @override
  String get recipeServing => 'porzione';

  @override
  String get recipeServings => 'porzioni';

  @override
  String get recipeAddToJournalToday => 'Aggiungi al diario di oggi';

  @override
  String get recipeAddedToJournal => 'Aggiunto al diario di oggi!';

  @override
  String get recipeMustBeAuth => 'Devi aver effettuato l\'accesso';

  @override
  String get recipeAddedFromCollection =>
      'Ricetta aggiunta dalla collezione Calora Ai.';

  @override
  String get addRecipeTitle => 'Aggiungi ricetta';

  @override
  String get addRecipeQuote => 'Non siamo nati solo per noi stessi';

  @override
  String get addRecipeRecipeName => 'Titolo';

  @override
  String get addRecipeRecipeNameHint => 'Nome della ricetta';

  @override
  String get addRecipePhoto => 'Foto';

  @override
  String get addRecipeChoosePhoto => 'Scegli una foto';

  @override
  String get addRecipeChangePhoto => 'Cambia foto';

  @override
  String get addRecipeIngredients => 'Ingredienti';

  @override
  String get addRecipeIngredient => 'Ingrediente';

  @override
  String get addRecipeQuantity => 'Quantità';

  @override
  String get addRecipeAddIngredient => 'Aggiungi ingrediente';

  @override
  String get addRecipeSteps => 'Passaggi di preparazione';

  @override
  String get addRecipeDescribeStep => 'Descrivi il passaggio...';

  @override
  String get addRecipeAddStep => 'Aggiungi passaggio';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Tempo di preparazione (min)';

  @override
  String get addRecipeServingsCount => 'Porzioni';

  @override
  String get addRecipeCaloriesPerServing => 'Calorie per porzione';

  @override
  String get addRecipeMacrosPerServing => 'Macro per porzione';

  @override
  String get addRecipeProteinG => 'Proteine (g)';

  @override
  String get addRecipeCarbsG => 'Carboidrati (g)';

  @override
  String get addRecipeFatG => 'Grassi (g)';

  @override
  String get addRecipeCategory => 'Categoria';

  @override
  String get addRecipeSave => 'Salva ricetta';

  @override
  String get addRecipeSuccess => 'Ricetta aggiunta con successo!';

  @override
  String get addRecipeError => 'Errore nel salvataggio. Riprova.';

  @override
  String get addRecipeAtLeastOneIngredient => 'Aggiungi almeno un ingrediente.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Aggiungi almeno un passaggio di preparazione.';

  @override
  String get addRecipeEnterTitle => 'Inserisci un titolo';

  @override
  String get addRecipeRequired => 'Obbligatorio';

  @override
  String get wellnessExercisesForYou => 'Esercizi per te';

  @override
  String get wellnessLongevityTips => 'Consigli per una lunga vita';

  @override
  String get wellnessLongevityScore => 'Il tuo punteggio di longevità';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calcolato da serie, aderenza calorica ed esercizi';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count giorni consecutivi';
  }

  @override
  String get wellnessBodyRemodeling => 'Ricomposizione corporea';

  @override
  String get wellnessRecommendedExercises => 'Esercizi consigliati';

  @override
  String get wellnessRomeNotBuilt => 'Roma non fu costruita in un giorno';

  @override
  String get exerciseStretchingName => 'Stretching mattutino';

  @override
  String get exerciseStretchingDesc =>
      '10 minuti di stretching per flessibilità ed energia.';

  @override
  String get exerciseSquatsName => 'Squat';

  @override
  String get exerciseSquatsDesc =>
      '3 serie × 15 ripetizioni. Le fondamenta di un corpo forte.';

  @override
  String get exerciseGluteBridgeName => 'Ponte glutei';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 serie × 20 ripetizioni. Eccellente per la ricomposizione corporea.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 secondi. Core forte = postura elegante.';

  @override
  String get exercisePostMealWalkName => 'Passeggiata dopo il pasto';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minuti di camminata leggera. Riduce la glicemia del 30%.';

  @override
  String get exerciseBreathingName => 'Respirazione 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Inspira 4s, trattieni 7s, espira 8s. Riduce lo stress.';

  @override
  String get tipHydrationTitle => 'Idratazione mattutina';

  @override
  String get tipHydrationDesc =>
      'Un bicchiere d\'acqua al mattino attiva il metabolismo.';

  @override
  String get tipHarvardPlateTitle => 'Piatto di Harvard';

  @override
  String get tipHarvardPlateDesc =>
      '½ verdure, ¼ proteine, ¼ cereali integrali.';

  @override
  String get tipPostMealWalkTitle => 'Passeggiata dopo il pasto';

  @override
  String get tipPostMealWalkDesc =>
      '15 minuti di camminata riducono la glicemia del 30%.';

  @override
  String get tipSleepTitle => 'Dormi 7-8 ore';

  @override
  String get tipSleepDesc => 'Un sonno di qualità è la base della salute.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Pesce grasso 2-3 volte a settimana.';

  @override
  String get tipStressTitle => 'Stress e cortisolo';

  @override
  String get tipStressDesc =>
      'La meditazione riduce il cortisolo e l\'infiammazione.';

  @override
  String get tipEatRainbowTitle => 'Mangia l\'arcobaleno';

  @override
  String get tipEatRainbowDesc =>
      'Più colorati sono i tuoi piatti, più sono sani.';

  @override
  String get tipMuscleTitle => 'Muscoli = longevità';

  @override
  String get tipMuscleDesc =>
      'La massa muscolare è il miglior predittore di longevità.';

  @override
  String get tipSocialTitle => 'Relazioni sociali';

  @override
  String get tipSocialDesc =>
      'Relazioni sociali sane aumentano l\'aspettativa di vita.';

  @override
  String get tipHydrationStudy =>
      'Un\'idratazione adeguata è essenziale per il metabolismo, la regolazione della temperatura corporea e la funzione degli organi. Anche una lieve disidratazione può compromettere le prestazioni cognitive e fisiche.';

  @override
  String get tipHarvardPlateStudy =>
      'Una dieta ricca di verdure (metà piatto), cereali integrali e proteine magre riduce il rischio di malattie croniche fino al 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Solo 2-5 minuti di camminata leggera dopo i pasti riduce significativamente i picchi di glucosio nel sangue.';

  @override
  String get tipSleepStudy =>
      'Meta-analisi di 1,3 milioni di partecipanti: dormire 7-8 ore è associato al minor rischio di mortalità.';

  @override
  String get tipOmega3Study =>
      'Il consumo regolare di acidi grassi omega-3 dal pesce riduce la mortalità cardiovascolare dell\'8%.';

  @override
  String get tipStressStudy =>
      'Revisione sistematica che mostra che la meditazione mindfulness riduce significativamente i livelli di cortisolo.';

  @override
  String get tipEatRainbowStudy =>
      'Consumare 5 porzioni diverse di frutta e verdura al giorno è stato associato a una mortalità complessiva inferiore del 13%.';

  @override
  String get tipMuscleStudy =>
      'La forza di presa è un predittore di mortalità più forte della pressione arteriosa sistolica.';

  @override
  String get tipSocialStudy =>
      'Meta-analisi di 308.849 partecipanti: le relazioni sociali forti aumentano le probabilità di sopravvivenza del 50%.';

  @override
  String get wellnessTapToReadStudy => 'Tocca per leggere lo studio';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Studio di $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Leggi lo studio completo';

  @override
  String get profileActiveDays => 'Giorni attivi';

  @override
  String get profileMealsLogged => 'Pasti registrati';

  @override
  String get profileAverageCalories => 'Calorie medie';

  @override
  String get profileAchievements => 'Traguardi';

  @override
  String get profileBadgeFirstStep => 'Primo passo';

  @override
  String get profileBadge7Days => '7 giorni consecutivi';

  @override
  String get profileBadge30Days => '30 giorni';

  @override
  String get profileBadge50Meals => '50 pasti registrati';

  @override
  String get profileBadgeFirstRecipe => 'Prima ricetta';

  @override
  String get profileBadge100Days => '100 giorni';

  @override
  String get profileYourWeight => 'Il tuo peso';

  @override
  String get profileNoRecordYet => 'Nessun dato registrato';

  @override
  String get profileAddWeight => 'Aggiungi peso';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Salva';

  @override
  String get profileWeeklyCalories => 'Calorie settimanali';

  @override
  String get profileSettings => 'Impostazioni';

  @override
  String get profileDarkMode => 'Modalità scura';

  @override
  String get profileDarkModeAutomatic => 'Si adatta automaticamente al sistema';

  @override
  String get profileNotifications => 'Notifiche';

  @override
  String get profileUnits => 'Unità di misura';

  @override
  String get profileMetric => 'Metrico';

  @override
  String get profileSignOut => 'Esci';

  @override
  String get profileLanguage => 'Lingua';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonDelete => 'Elimina';

  @override
  String get commonError => 'Errore';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonMeal => 'Pasto';

  @override
  String get commonExcellentChoice => 'Scelta eccellente!';

  @override
  String get proverbMensSana => 'Mente sana in corpo sano';

  @override
  String get proverbNullaDies => 'Nessun giorno senza progresso';

  @override
  String get proverbGuttaCavat =>
      'La goccia scava la pietra, la costanza batte l\'intensità';

  @override
  String get proverbFestinaLente =>
      'Affrettati lentamente, i risultati arrivano gradualmente';

  @override
  String get proverbFaberEst => 'Ognuno è artefice del proprio destino';

  @override
  String get proverbPerAspera => 'Attraverso le difficoltà verso le stelle';

  @override
  String get proverbInMedio => 'La virtù sta nell\'equilibrio';

  @override
  String get proverbOmulSfinteste => 'Dai valore alle tue abitudini';

  @override
  String get proverbGrijaDeAzi => 'La cura di oggi previene i danni di domani';

  @override
  String get proverbCineSeScola => 'Chi si sveglia presto trova l\'oro';

  @override
  String get proverbPicaturaMica => 'La piccola goccia scava la grande pietra';

  @override
  String get cameraAddFood => 'Aggiungi alimento';

  @override
  String get cameraAddFoodDesc => 'Scegli come aggiungere';

  @override
  String get cameraScanFood => 'Scansiona alimento';

  @override
  String get cameraScanFoodDesc => 'Scatta una foto o scegli dalla galleria';

  @override
  String get cameraScanBarcode => 'Codice a barre';

  @override
  String get cameraScanBarcodeDesc =>
      'Scansiona il codice a barre del prodotto';

  @override
  String get cameraScanLabel => 'Etichetta nutrizionale';

  @override
  String get cameraScanLabelDesc => 'Scatta una foto dell\'etichetta';

  @override
  String get cameraManualEntry => 'Inserimento manuale';

  @override
  String get cameraManualEntryDesc => 'Inserisci i valori nutrizionali';

  @override
  String get cameraScanFridge => 'Scansiona il frigo';

  @override
  String get cameraScanFridgeDesc => 'Scopri ricette dagli ingredienti';

  @override
  String get manualEntryTitle => 'Aggiungi manualmente';

  @override
  String get manualEntryFoodName => 'Nome dell\'alimento';

  @override
  String get manualEntryFoodNameHint => 'es. Petto di pollo';

  @override
  String get manualEntryEstimate => 'Stima con IA';

  @override
  String get manualEntryEstimating => 'Stima dei valori...';

  @override
  String get manualEntryEstimated => 'Valori stimati dall\'IA';

  @override
  String get manualEntryOrManual => 'o compila manualmente';

  @override
  String get manualEntryCalories => 'Calorie (kcal)';

  @override
  String get manualEntryProtein => 'Proteine (g)';

  @override
  String get manualEntryCarbs => 'Carboidrati (g)';

  @override
  String get manualEntryFat => 'Grassi (g)';

  @override
  String get manualEntryQuantity => 'Quantità';

  @override
  String get manualEntryQuantityHint => 'es. 200 g, 1 pezzo';

  @override
  String get manualEntryAdd => 'Aggiungi al diario';

  @override
  String get manualEntrySuccess => 'Alimento aggiunto con successo!';

  @override
  String get manualEntryRequiredField => 'Campo obbligatorio';

  @override
  String get manualEntryInvalidNumber => 'Inserisci un numero valido';

  @override
  String get manualEntryNegativeError => 'Non può essere negativo';

  @override
  String get manualEntryHighCalorieWarning => 'Oltre 2000 kcal per pasto';

  @override
  String get wellnessScoreStreak => 'Serie';

  @override
  String get wellnessScoreExercises => 'Esercizi';

  @override
  String get wellnessScoreNutrition => 'Nutrizione';

  @override
  String get wellnessScoreConsistency => 'Costanza';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points punti';
  }

  @override
  String get wellnessProfileError => 'Errore nel caricamento del profilo.';

  @override
  String get barcodeTitle => 'Scansiona codice a barre';

  @override
  String get barcodePointCamera =>
      'Inquadra un codice a barre con la fotocamera';

  @override
  String get barcodeProductNotFound => 'Prodotto non trovato';

  @override
  String get barcodeProductNotFoundDesc => 'Questo prodotto non è nel database';

  @override
  String get barcodeTryAgain => 'Riprova';

  @override
  String get barcodeAddToJournal => 'Aggiungi al diario';

  @override
  String get barcodeNutritionPer100g => 'Valori nutrizionali per 100 g';

  @override
  String get barcodeServingSize => 'Porzione';

  @override
  String get barcodeNoNutrition => 'Informazioni nutrizionali non disponibili';

  @override
  String get barcodeProductAdded => 'Prodotto aggiunto con successo!';

  @override
  String get barcodeServings => 'Porzioni';

  @override
  String get labelScanTitle => 'Scansiona etichetta';

  @override
  String get labelScanDesc => 'Scatta una foto dell\'etichetta nutrizionale';

  @override
  String get labelAnalyzing => 'Lettura dell\'etichetta nutrizionale...';

  @override
  String get fridgeScanTitle => 'Scansiona il frigo';

  @override
  String get fridgeScanDesc => 'Scatta una foto del contenuto del tuo frigo';

  @override
  String get fridgeAnalyzing => 'Analisi del contenuto del frigo...';

  @override
  String get fridgeIdentifying => 'Identificazione degli ingredienti...';

  @override
  String get fridgeFindingRecipes => 'Ricerca di ricette compatibili...';

  @override
  String get fridgeIngredientsFound => 'Ingredienti trovati';

  @override
  String get fridgeSuggestedRecipes => 'Ricette suggerite';

  @override
  String get fridgeNoRecipesFound => 'Nessuna ricetta compatibile trovata';

  @override
  String get fridgeCookThis => 'Cucina questo';

  @override
  String fridgeServings(int count) {
    return '$count porzioni';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Scegli la lingua';

  @override
  String get languageSelectionContinue => 'Continua';

  @override
  String get recipeCatBreakfast => 'Colazione';

  @override
  String get recipeCatLunch => 'Pranzo';

  @override
  String get recipeCatDinner => 'Cena';

  @override
  String get recipeCatSnack => 'Spuntino';

  @override
  String get recipeByAuthor => 'di';

  @override
  String get recipeDetailError => 'Errore';

  @override
  String get recipeTitle_local_1 => 'Frittata di Verdure';

  @override
  String get recipeCat_local_1 => 'Colazione';

  @override
  String get recipeIng_local_1_0 => 'Uova';

  @override
  String get recipeIngQty_local_1_0 => '3 pz';

  @override
  String get recipeIng_local_1_1 => 'Peperone rosso';

  @override
  String get recipeIngQty_local_1_1 => '½ pz';

  @override
  String get recipeIng_local_1_2 => 'Pomodorini';

  @override
  String get recipeIngQty_local_1_2 => '5 pz';

  @override
  String get recipeIng_local_1_3 => 'Cipollotto';

  @override
  String get recipeIngQty_local_1_3 => '2 gambi';

  @override
  String get recipeIng_local_1_4 => 'Feta';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_1_5 => '1 cucchiaio';

  @override
  String get recipeIng_local_1_6 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_1_6 => 'q.b.';

  @override
  String get recipeStep_local_1_0 => 'Sbatti le uova in una ciotola.';

  @override
  String get recipeStep_local_1_1 =>
      'Taglia a cubetti il peperone e i pomodorini, affetta il cipollotto.';

  @override
  String get recipeStep_local_1_2 =>
      'Scalda l\'olio in una padella antiaderente a fuoco medio.';

  @override
  String get recipeStep_local_1_3 => 'Versa le uova e cuoci per 1-2 minuti.';

  @override
  String get recipeStep_local_1_4 =>
      'Aggiungi le verdure e la feta, piega a metà e cuoci per altri 2 minuti.';

  @override
  String get recipeTitle_local_2 => 'Petto di Pollo alla Griglia';

  @override
  String get recipeCat_local_2 => 'Pranzo';

  @override
  String get recipeIng_local_2_0 => 'Petto di pollo';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_2_1 => '1 cucchiaio';

  @override
  String get recipeIng_local_2_2 => 'Aglio';

  @override
  String get recipeIngQty_local_2_2 => '2 spicchi';

  @override
  String get recipeIng_local_2_3 => 'Limone';

  @override
  String get recipeIngQty_local_2_3 => '½ pz';

  @override
  String get recipeIng_local_2_4 => 'Origano secco';

  @override
  String get recipeIngQty_local_2_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_2_5 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_2_5 => 'q.b.';

  @override
  String get recipeIng_local_2_6 => 'Insalata mista';

  @override
  String get recipeIngQty_local_2_6 => 'per servire';

  @override
  String get recipeStep_local_2_0 =>
      'Marina il pollo con olio, aglio, succo di limone, origano, sale e pepe per 10 minuti.';

  @override
  String get recipeStep_local_2_1 =>
      'Preriscalda la griglia a fuoco medio-alto.';

  @override
  String get recipeStep_local_2_2 => 'Cuoci il pollo per 5-6 minuti per lato.';

  @override
  String get recipeStep_local_2_3 => 'Lascia riposare per 3 minuti.';

  @override
  String get recipeStep_local_2_4 => 'Affetta e servi sull\'insalata mista.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Colazione';

  @override
  String get recipeIng_local_3_0 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Latte di mandorla';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Yogurt greco';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Semi di chia';

  @override
  String get recipeIngQty_local_3_3 => '1 cucchiaio';

  @override
  String get recipeIng_local_3_4 => 'Miele';

  @override
  String get recipeIngQty_local_3_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_3_5 => 'Frutti di bosco misti';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banana';

  @override
  String get recipeIngQty_local_3_6 => '½ pz';

  @override
  String get recipeStep_local_3_0 =>
      'Mescola i fiocchi d\'avena, il latte di mandorla, lo yogurt e i semi di chia in un barattolo.';

  @override
  String get recipeStep_local_3_1 => 'Aggiungi il miele e mescola bene.';

  @override
  String get recipeStep_local_3_2 =>
      'Copri e riponi in frigorifero per tutta la notte.';

  @override
  String get recipeStep_local_3_3 =>
      'Al mattino guarnisci con frutti di bosco e banana a fette.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Colazione';

  @override
  String get recipeIng_local_4_0 => 'Banana congelata';

  @override
  String get recipeIngQty_local_4_0 => '1 pz';

  @override
  String get recipeIng_local_4_1 => 'Frutti di bosco congelati';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Latte di cocco';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Semi di lino';

  @override
  String get recipeIngQty_local_4_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ pz';

  @override
  String get recipeStep_local_4_0 =>
      'Frulla la banana, i frutti di bosco e il latte di cocco fino a ottenere una consistenza densa e cremosa.';

  @override
  String get recipeStep_local_4_1 => 'Versa il composto in una ciotola.';

  @override
  String get recipeStep_local_4_2 =>
      'Guarnisci con granola, fette di kiwi e semi di lino.';

  @override
  String get recipeTitle_local_5 => 'Toast con Avocado';

  @override
  String get recipeCat_local_5 => 'Colazione';

  @override
  String get recipeIng_local_5_0 => 'Pane integrale';

  @override
  String get recipeIngQty_local_5_0 => '2 fette';

  @override
  String get recipeIng_local_5_1 => 'Avocado maturo';

  @override
  String get recipeIngQty_local_5_1 => '1 pz';

  @override
  String get recipeIng_local_5_2 => 'Limone';

  @override
  String get recipeIngQty_local_5_2 => 'qualche goccia';

  @override
  String get recipeIng_local_5_3 => 'Pomodorini';

  @override
  String get recipeIngQty_local_5_3 => '4 pz';

  @override
  String get recipeIng_local_5_4 => 'Fiocchi di peperoncino';

  @override
  String get recipeIngQty_local_5_4 => 'facoltativo';

  @override
  String get recipeIng_local_5_5 => 'Sale marino';

  @override
  String get recipeIngQty_local_5_5 => 'un pizzico';

  @override
  String get recipeStep_local_5_0 => 'Tosta le fette di pane.';

  @override
  String get recipeStep_local_5_1 =>
      'Schiaccia l\'avocado con una forchetta e aggiungi qualche goccia di limone.';

  @override
  String get recipeStep_local_5_2 => 'Spalma l\'avocado sul pane tostato.';

  @override
  String get recipeStep_local_5_3 =>
      'Guarnisci con pomodorini tagliati a metà e fiocchi di peperoncino.';

  @override
  String get recipeTitle_local_6 => 'Insalata Greca';

  @override
  String get recipeCat_local_6 => 'Pranzo';

  @override
  String get recipeIng_local_6_0 => 'Cetrioli';

  @override
  String get recipeIngQty_local_6_0 => '1 pz';

  @override
  String get recipeIng_local_6_1 => 'Pomodori';

  @override
  String get recipeIngQty_local_6_1 => '2 pz';

  @override
  String get recipeIng_local_6_2 => 'Peperone verde';

  @override
  String get recipeIngQty_local_6_2 => '1 pz';

  @override
  String get recipeIng_local_6_3 => 'Cipolla rossa';

  @override
  String get recipeIngQty_local_6_3 => '½ pz';

  @override
  String get recipeIng_local_6_4 => 'Olive Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Feta';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Olio extravergine d\'oliva';

  @override
  String get recipeIngQty_local_6_6 => '2 cucchiai';

  @override
  String get recipeIng_local_6_7 => 'Origano secco';

  @override
  String get recipeIngQty_local_6_7 => '½ cucchiaino';

  @override
  String get recipeStep_local_6_0 =>
      'Taglia i cetrioli, i pomodori e il peperone a pezzi grossi.';

  @override
  String get recipeStep_local_6_1 => 'Affetta finemente la cipolla rossa.';

  @override
  String get recipeStep_local_6_2 =>
      'Unisci le verdure con le olive in una ciotola capiente.';

  @override
  String get recipeStep_local_6_3 =>
      'Aggiungi la feta a pezzi sopra l\'insalata.';

  @override
  String get recipeStep_local_6_4 =>
      'Condisci con olio extravergine d\'oliva e origano.';

  @override
  String get recipeTitle_local_7 => 'Pasta al Tonno';

  @override
  String get recipeCat_local_7 => 'Cena';

  @override
  String get recipeIng_local_7_0 => 'Penne integrali';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Tonno in scatola al naturale';

  @override
  String get recipeIngQty_local_7_1 => '1 lattina';

  @override
  String get recipeIng_local_7_2 => 'Pomodorini';

  @override
  String get recipeIngQty_local_7_2 => '8 pz';

  @override
  String get recipeIng_local_7_3 => 'Aglio';

  @override
  String get recipeIngQty_local_7_3 => '2 spicchi';

  @override
  String get recipeIng_local_7_4 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_7_4 => '1 cucchiaio';

  @override
  String get recipeIng_local_7_5 => 'Basilico fresco';

  @override
  String get recipeIngQty_local_7_5 => 'qualche foglia';

  @override
  String get recipeIng_local_7_6 => 'Parmigiano';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Cuoci la pasta al dente e metti da parte 50 ml di acqua di cottura.';

  @override
  String get recipeStep_local_7_1 =>
      'Soffriggi l\'aglio nell\'olio per 30 secondi.';

  @override
  String get recipeStep_local_7_2 =>
      'Aggiungi i pomodorini tagliati a metà e cuoci per 3-4 minuti.';

  @override
  String get recipeStep_local_7_3 =>
      'Aggiungi il tonno sgocciolato, la pasta e l\'acqua di cottura. Mescola bene.';

  @override
  String get recipeStep_local_7_4 =>
      'Servi con parmigiano grattugiato e basilico fresco.';

  @override
  String get recipeTitle_local_8 => 'Vellutata di Pomodoro';

  @override
  String get recipeCat_local_8 => 'Pranzo';

  @override
  String get recipeIng_local_8_0 => 'Pomodori pelati arrosto in scatola';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Cipolla';

  @override
  String get recipeIngQty_local_8_1 => '1 pz';

  @override
  String get recipeIng_local_8_2 => 'Aglio';

  @override
  String get recipeIngQty_local_8_2 => '3 spicchi';

  @override
  String get recipeIng_local_8_3 => 'Brodo vegetale';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Panna da cucina';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_8_5 => '1 cucchiaio';

  @override
  String get recipeIng_local_8_6 => 'Basilico secco';

  @override
  String get recipeIngQty_local_8_6 => '1 cucchiaino';

  @override
  String get recipeIng_local_8_7 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_8_7 => 'q.b.';

  @override
  String get recipeStep_local_8_0 =>
      'Soffriggi la cipolla e l\'aglio tritati per 3-4 minuti.';

  @override
  String get recipeStep_local_8_1 =>
      'Aggiungi i pomodori, il brodo e il basilico. Cuoci per 15 minuti.';

  @override
  String get recipeStep_local_8_2 =>
      'Frulla il tutto fino a ottenere una crema liscia.';

  @override
  String get recipeStep_local_8_3 =>
      'Aggiungi la panna, aggiusta di sale e pepe.';

  @override
  String get recipeStep_local_8_4 => 'Servi ben calda.';

  @override
  String get recipeTitle_local_9 => 'Salmone alla Griglia';

  @override
  String get recipeCat_local_9 => 'Cena';

  @override
  String get recipeIng_local_9_0 => 'Filetto di salmone';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_9_1 => '1 cucchiaio';

  @override
  String get recipeIng_local_9_2 => 'Limone';

  @override
  String get recipeIngQty_local_9_2 => '1 pz';

  @override
  String get recipeIng_local_9_3 => 'Aneto fresco';

  @override
  String get recipeIngQty_local_9_3 => '2 cucchiai';

  @override
  String get recipeIng_local_9_4 => 'Asparagi';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_9_5 => 'q.b.';

  @override
  String get recipeStep_local_9_0 =>
      'Condisci il salmone con olio, sale e pepe.';

  @override
  String get recipeStep_local_9_1 =>
      'Preriscalda la griglia a fuoco medio-alto.';

  @override
  String get recipeStep_local_9_2 =>
      'Griglia il salmone con la pelle verso il basso per 4 minuti, poi gira e cuoci per altri 3 minuti.';

  @override
  String get recipeStep_local_9_3 => 'Griglia gli asparagi per 3-4 minuti.';

  @override
  String get recipeStep_local_9_4 =>
      'Servi il salmone con gli asparagi, aneto e spicchi di limone.';

  @override
  String get recipeTitle_local_10 => 'Insalata César';

  @override
  String get recipeCat_local_10 => 'Pranzo';

  @override
  String get recipeIng_local_10_0 => 'Lattuga romana';

  @override
  String get recipeIngQty_local_10_0 => '1 grande';

  @override
  String get recipeIng_local_10_1 => 'Pollo grigliato';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmigiano';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Crostini';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Salsa César';

  @override
  String get recipeIngQty_local_10_4 => '2 cucchiai';

  @override
  String get recipeIng_local_10_5 => 'Limone';

  @override
  String get recipeIngQty_local_10_5 => 'qualche goccia';

  @override
  String get recipeStep_local_10_0 => 'Lava e spezza la lattuga in pezzi.';

  @override
  String get recipeStep_local_10_1 => 'Affetta il pollo grigliato.';

  @override
  String get recipeStep_local_10_2 =>
      'Condisci la lattuga con la salsa César e mescola.';

  @override
  String get recipeStep_local_10_3 =>
      'Aggiungi il pollo, il parmigiano a scaglie e i crostini.';

  @override
  String get recipeStep_local_10_4 => 'Completa con qualche goccia di limone.';

  @override
  String get recipeTitle_local_11 => 'Polenta con Formaggio';

  @override
  String get recipeCat_local_11 => 'Cena';

  @override
  String get recipeIng_local_11_0 => 'Farina di mais';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Acqua';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Telemea';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Panna acida';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Burro';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Sale';

  @override
  String get recipeIngQty_local_11_5 => '½ cucchiaino';

  @override
  String get recipeStep_local_11_0 =>
      'Porta l\'acqua a ebollizione e aggiungi il sale.';

  @override
  String get recipeStep_local_11_1 =>
      'Versa la farina di mais a pioggia, mescolando continuamente.';

  @override
  String get recipeStep_local_11_2 =>
      'Cuoci a fuoco basso per 20 minuti, mescolando di tanto in tanto.';

  @override
  String get recipeStep_local_11_3 =>
      'Servi la polenta con telemea, panna acida e una noce di burro.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Pranzo';

  @override
  String get recipeIng_local_12_0 => 'Riso integrale';

  @override
  String get recipeIngQty_local_12_0 => '80 g (secco)';

  @override
  String get recipeIng_local_12_1 => 'Ceci in scatola';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocado';

  @override
  String get recipeIngQty_local_12_2 => '½ pz';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Carota';

  @override
  String get recipeIngQty_local_12_4 => '1 pz';

  @override
  String get recipeIng_local_12_5 => 'Cavolo rosso';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Salsa tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 cucchiai';

  @override
  String get recipeIng_local_12_7 => 'Semi di sesamo';

  @override
  String get recipeIngQty_local_12_7 => '1 cucchiaino';

  @override
  String get recipeStep_local_12_0 =>
      'Cuoci il riso integrale secondo le istruzioni sulla confezione.';

  @override
  String get recipeStep_local_12_1 =>
      'Grattugia la carota, taglia il cavolo rosso a julienne e affetta l\'avocado.';

  @override
  String get recipeStep_local_12_2 => 'Scalda i ceci in una padella.';

  @override
  String get recipeStep_local_12_3 =>
      'Disponi tutti gli ingredienti nella ciotola.';

  @override
  String get recipeStep_local_12_4 =>
      'Condisci con salsa tahini e semi di sesamo.';

  @override
  String get recipeTitle_local_13 => 'Pancake Proteici';

  @override
  String get recipeCat_local_13 => 'Colazione';

  @override
  String get recipeIng_local_13_0 => 'Banana matura';

  @override
  String get recipeIngQty_local_13_0 => '1 pz';

  @override
  String get recipeIng_local_13_1 => 'Uova';

  @override
  String get recipeIngQty_local_13_1 => '2 pz';

  @override
  String get recipeIng_local_13_2 => 'Proteine whey alla vaniglia';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bicarbonato';

  @override
  String get recipeIngQty_local_13_4 => 'un pizzico';

  @override
  String get recipeIng_local_13_5 => 'Frutti di bosco misti';

  @override
  String get recipeIngQty_local_13_5 => 'per guarnire';

  @override
  String get recipeIng_local_13_6 => 'Sciroppo d\'acero';

  @override
  String get recipeIngQty_local_13_6 => '1 cucchiaino';

  @override
  String get recipeStep_local_13_0 =>
      'Frulla tutti gli ingredienti fino a ottenere un composto liscio.';

  @override
  String get recipeStep_local_13_1 =>
      'Scalda una padella antiaderente a fuoco medio.';

  @override
  String get recipeStep_local_13_2 =>
      'Versa 2 cucchiai di impasto per ogni pancake.';

  @override
  String get recipeStep_local_13_3 =>
      'Cuoci per 2 minuti, gira e cuoci per 1 minuto.';

  @override
  String get recipeStep_local_13_4 =>
      'Servi impilati con frutti di bosco e sciroppo d\'acero.';

  @override
  String get recipeTitle_local_14 => 'Wrap di Pollo';

  @override
  String get recipeCat_local_14 => 'Pranzo';

  @override
  String get recipeIng_local_14_0 => 'Tortilla integrale';

  @override
  String get recipeIngQty_local_14_0 => '1 grande';

  @override
  String get recipeIng_local_14_1 => 'Pollo cotto';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Lattuga iceberg';

  @override
  String get recipeIngQty_local_14_2 => '2 foglie';

  @override
  String get recipeIng_local_14_3 => 'Pomodori';

  @override
  String get recipeIngQty_local_14_3 => '½ pz';

  @override
  String get recipeIng_local_14_4 => 'Yogurt greco';

  @override
  String get recipeIngQty_local_14_4 => '2 cucchiai';

  @override
  String get recipeIng_local_14_5 => 'Senape di Digione';

  @override
  String get recipeIngQty_local_14_5 => '1 cucchiaino';

  @override
  String get recipeIng_local_14_6 => 'Mais dolce';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 => 'Mescola lo yogurt greco con la senape.';

  @override
  String get recipeStep_local_14_1 => 'Spalma la salsa sulla tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Aggiungi la lattuga, il pollo, i pomodori a fettine e il mais.';

  @override
  String get recipeStep_local_14_3 => 'Arrotola la tortilla chiudendo i bordi.';

  @override
  String get recipeStep_local_14_4 => 'Taglia in diagonale e servi.';

  @override
  String get recipeTitle_local_15 => 'Bowl di Quinoa';

  @override
  String get recipeCat_local_15 => 'Cena';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (secca)';

  @override
  String get recipeIng_local_15_1 => 'Patata dolce';

  @override
  String get recipeIngQty_local_15_1 => '1 media';

  @override
  String get recipeIng_local_15_2 => 'Spinaci freschi';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Ceci in scatola';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Pomodori secchi';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_15_5 => '1 cucchiaio';

  @override
  String get recipeIng_local_15_6 => 'Limone';

  @override
  String get recipeIngQty_local_15_6 => '½ pz';

  @override
  String get recipeIng_local_15_7 => 'Semi di zucca';

  @override
  String get recipeIngQty_local_15_7 => '1 cucchiaio';

  @override
  String get recipeStep_local_15_0 =>
      'Cuoci la quinoa secondo le istruzioni sulla confezione.';

  @override
  String get recipeStep_local_15_1 =>
      'Taglia la patata dolce a cubetti e arrostisci in forno a 200 °C per 15 minuti.';

  @override
  String get recipeStep_local_15_2 => 'Scalda i ceci in una padella.';

  @override
  String get recipeStep_local_15_3 =>
      'Disponi la quinoa, la patata dolce, gli spinaci, i ceci e i pomodori secchi nella ciotola.';

  @override
  String get recipeStep_local_15_4 =>
      'Condisci con olio d\'oliva, succo di limone e semi di zucca.';

  @override
  String get profileBmi => 'IMC';

  @override
  String get profileBmiSubtitle => 'Indice di massa corporea';

  @override
  String get profileBmiUnderweight => 'Sottopeso';

  @override
  String get profileBmiNormal => 'Normale';

  @override
  String get profileBmiOverweight => 'Sovrappeso';

  @override
  String get profileBmiObese => 'Obeso';

  @override
  String get homeLongevityScore => 'Punteggio di longevità';

  @override
  String homeBiologicalAge(int age) {
    return 'Il tuo corpo ha $age anni';
  }

  @override
  String get homeLongevityMotivationHigh => 'Eccellente! Continua così!';

  @override
  String get homeLongevityMotivationMedium => 'Buoni progressi, continua così!';

  @override
  String get homeLongevityMotivationLow => 'Ogni passo conta!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Stai aggiungendo $years anni alla tua vita';
  }

  @override
  String homeStreakDays(int count) {
    return '$count giorni';
  }

  @override
  String get profileBadge200Meals => '200 pasti';

  @override
  String get profileBadge365Days => '365 giorni';

  @override
  String get profileBadgeHealthyBmi => 'IMC sano';

  @override
  String get wellnessAiGuidance => 'Consigli personalizzati';

  @override
  String get aiGuidanceLowCalories =>
      'Non hai mangiato abbastanza oggi. Non dimenticare di nutrire il tuo corpo!';

  @override
  String get aiGuidanceHighCalories =>
      'Hai superato un po\' l\'obiettivo. Domani è un nuovo giorno!';

  @override
  String get aiGuidanceGoodCalories =>
      'Eccellente! Sei in linea con le calorie oggi.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count giorni consecutivi! Le tue abitudini costruiscono la longevità.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Tutti gli esercizi completati! Il tuo punteggio di longevità sta salendo.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Hai ancora esercizi da fare oggi. Ogni movimento conta!';

  @override
  String get aiGuidanceHydration =>
      'Non dimenticare l\'acqua! L\'idratazione è la chiave dell\'energia.';

  @override
  String get aiGuidanceWalk =>
      'Una camminata di 15 min dopo mangiato riduce la glicemia del 30%.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get languageSelectionSubtitle =>
      'Puoi cambiarlo in seguito nelle impostazioni';

  @override
  String get offlineBanner => 'Nessuna connessione internet';

  @override
  String get onboardingDietaryTitle => 'Preferenze alimentari?';

  @override
  String get onboardingDietarySubtitle =>
      'Personalizzeremo ricette e consigli per te';

  @override
  String get onboardingDietaryNone => 'Nessuna restrizione';

  @override
  String get onboardingDietaryVegetarian => 'Vegetariano';

  @override
  String get onboardingDietaryVegan => 'Vegano';

  @override
  String get onboardingDietaryPescatarian => 'Pescatariano';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Obiettivo acqua giornaliero';

  @override
  String get onboardingWaterSubtitle => 'Quanti bicchieri d\'acqua al giorno?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count bicchieri';
  }

  @override
  String get onboardingMealsTitle => 'Pasti al giorno';

  @override
  String get onboardingMealsSubtitle => 'Quanti pasti fai di solito?';

  @override
  String onboardingMealsCount(int count) {
    return '$count pasti';
  }

  @override
  String get onboardingNotifTitle => 'Resta in carreggiata';

  @override
  String get onboardingNotifSubtitle =>
      'Ricevi promemoria gentili per pasti, acqua ed esercizi';

  @override
  String get onboardingNotifEnable => 'Attiva notifiche';

  @override
  String get onboardingNotifSkip => 'Forse più tardi';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Involtini di Cavolo)';

  @override
  String get recipeCat_local_16 => 'Cena';

  @override
  String get recipeIng_local_16_0 => 'Foglie di cavolo acido';

  @override
  String get recipeIngQty_local_16_0 => '8 pz';

  @override
  String get recipeIng_local_16_1 => 'Carne macinata mista';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Riso';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Cipolla';

  @override
  String get recipeIngQty_local_16_3 => '1 pz';

  @override
  String get recipeIng_local_16_4 => 'Concentrato di pomodoro';

  @override
  String get recipeIngQty_local_16_4 => '2 cucchiai';

  @override
  String get recipeIng_local_16_5 => 'Panna acida';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_16_6 => 'q.b.';

  @override
  String get recipeStep_local_16_0 =>
      'Prepara il ripieno mescolando la carne macinata con il riso cotto, la cipolla tritata finemente, sale e pepe.';

  @override
  String get recipeStep_local_16_1 =>
      'Metti un cucchiaio di ripieno su ogni foglia di cavolo e arrotola bene, chiudendo le estremità.';

  @override
  String get recipeStep_local_16_2 =>
      'Disponi gli involtini in una pentola pesante, aggiungendo il concentrato di pomodoro diluito con acqua tra gli strati.';

  @override
  String get recipeStep_local_16_3 =>
      'Copri e cuoci a fuoco lento per 2 ore, controllando il livello del liquido periodicamente.';

  @override
  String get recipeStep_local_16_4 => 'Servi caldo con panna acida sopra.';

  @override
  String get recipeTitle_local_17 => 'Zuppa di Trippa';

  @override
  String get recipeCat_local_17 => 'Pranzo';

  @override
  String get recipeIng_local_17_0 => 'Trippa di manzo';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Cipolla';

  @override
  String get recipeIngQty_local_17_1 => '1 pz';

  @override
  String get recipeIng_local_17_2 => 'Carota';

  @override
  String get recipeIngQty_local_17_2 => '1 pz';

  @override
  String get recipeIng_local_17_3 => 'Aglio';

  @override
  String get recipeIngQty_local_17_3 => '4 spicchi';

  @override
  String get recipeIng_local_17_4 => 'Panna acida';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Tuorli d\'uovo';

  @override
  String get recipeIngQty_local_17_5 => '2 pz';

  @override
  String get recipeIng_local_17_6 => 'Aceto';

  @override
  String get recipeIngQty_local_17_6 => '2 cucchiai';

  @override
  String get recipeIng_local_17_7 => 'Peperoncini piccanti';

  @override
  String get recipeIngQty_local_17_7 => 'q.b.';

  @override
  String get recipeStep_local_17_0 =>
      'Cuoci la trippa pulita in acqua salata per 2-3 ore fino a quando è tenera.';

  @override
  String get recipeStep_local_17_1 =>
      'Taglia la trippa cotta a strisce sottili.';

  @override
  String get recipeStep_local_17_2 =>
      'Soffriggi la cipolla a cubetti e la carota grattugiata, aggiungi al brodo di trippa.';

  @override
  String get recipeStep_local_17_3 =>
      'Cuoci per 15 minuti, poi aggiungi le strisce di trippa.';

  @override
  String get recipeStep_local_17_4 =>
      'Mescola i tuorli d\'uovo con la panna acida e l\'aceto, tempera con il brodo caldo, poi versa nella zuppa.';

  @override
  String get recipeStep_local_17_5 =>
      'Servi calda con peperoncini piccanti e aceto extra a parte.';

  @override
  String get recipeTitle_local_18 => 'Peperoni Ripieni';

  @override
  String get recipeCat_local_18 => 'Cena';

  @override
  String get recipeIng_local_18_0 => 'Peperoni';

  @override
  String get recipeIngQty_local_18_0 => '4 pz';

  @override
  String get recipeIng_local_18_1 => 'Macinato misto di maiale e manzo';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Riso';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Cipolla';

  @override
  String get recipeIngQty_local_18_3 => '1 pz';

  @override
  String get recipeIng_local_18_4 => 'Pomodori in scatola';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Panna acida';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Prezzemolo fresco';

  @override
  String get recipeIngQty_local_18_6 => 'una manciata';

  @override
  String get recipeStep_local_18_0 =>
      'Svuota i peperoni, rimuovendo semi e membrane.';

  @override
  String get recipeStep_local_18_1 =>
      'Mescola la carne macinata con il riso cotto, la cipolla a cubetti, il prezzemolo tritato, sale e pepe.';

  @override
  String get recipeStep_local_18_2 =>
      'Farcisci ogni peperone con il ripieno e disponili in piedi in una pentola.';

  @override
  String get recipeStep_local_18_3 =>
      'Versa i pomodori in scatola sopra i peperoni, aggiungi acqua fino a metà e cuoci a fuoco lento per 45 minuti.';

  @override
  String get recipeStep_local_18_4 => 'Servi con panna acida sopra.';

  @override
  String get recipeTitle_local_19 => 'Palline Energetiche';

  @override
  String get recipeCat_local_19 => 'Spuntino';

  @override
  String get recipeIng_local_19_0 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Burro di arachidi';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Miele';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Gocce di cioccolato fondente';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Semi di chia';

  @override
  String get recipeIngQty_local_19_4 => '1 cucchiaio';

  @override
  String get recipeIng_local_19_5 => 'Scaglie di cocco';

  @override
  String get recipeIngQty_local_19_5 => 'per rotolare';

  @override
  String get recipeStep_local_19_0 =>
      'Mescola i fiocchi d\'avena, il burro di arachidi, il miele, le gocce di cioccolato e i semi di chia in una ciotola.';

  @override
  String get recipeStep_local_19_1 =>
      'Metti il composto in frigorifero per 15 minuti fino a quando si rassoda.';

  @override
  String get recipeStep_local_19_2 =>
      'Forma delle palline con le mani bagnate.';

  @override
  String get recipeStep_local_19_3 =>
      'Rotola ogni pallina nelle scaglie di cocco e conserva in frigorifero per almeno 30 minuti.';

  @override
  String get recipeTitle_local_20 => 'Salmone Teriyaki Bowl';

  @override
  String get recipeCat_local_20 => 'Cena';

  @override
  String get recipeIng_local_20_0 => 'Filetto di salmone';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Salsa di soia';

  @override
  String get recipeIngQty_local_20_1 => '2 cucchiai';

  @override
  String get recipeIng_local_20_2 => 'Miele';

  @override
  String get recipeIngQty_local_20_2 => '1 cucchiaio';

  @override
  String get recipeIng_local_20_3 => 'Olio di sesamo';

  @override
  String get recipeIngQty_local_20_3 => '1 cucchiaino';

  @override
  String get recipeIng_local_20_4 => 'Broccoli al vapore';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Riso jasmine';

  @override
  String get recipeIngQty_local_20_5 => '100 g secco';

  @override
  String get recipeIng_local_20_6 => 'Semi di sesamo';

  @override
  String get recipeIngQty_local_20_6 => '1 cucchiaino';

  @override
  String get recipeStep_local_20_0 =>
      'Mescola la salsa di soia, il miele e l\'olio di sesamo per la glassa teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Marina il salmone nella metà della glassa per 10 minuti.';

  @override
  String get recipeStep_local_20_2 =>
      'Cuoci il riso secondo le istruzioni sulla confezione, cuoci i broccoli al vapore.';

  @override
  String get recipeStep_local_20_3 =>
      'Rosola il salmone in padella per 3-4 minuti per lato, spennellando con la glassa rimanente.';

  @override
  String get recipeStep_local_20_4 =>
      'Servi in una ciotola con riso e broccoli, cosparso di semi di sesamo.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Pranzo';

  @override
  String get recipeIng_local_21_0 => 'Pomodori maturi';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Cetriolo';

  @override
  String get recipeIngQty_local_21_1 => '1 pz';

  @override
  String get recipeIng_local_21_2 => 'Peperone rosso';

  @override
  String get recipeIngQty_local_21_2 => '1 pz';

  @override
  String get recipeIng_local_21_3 => 'Aglio';

  @override
  String get recipeIngQty_local_21_3 => '1 spicchio';

  @override
  String get recipeIng_local_21_4 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_21_4 => '2 cucchiai';

  @override
  String get recipeIng_local_21_5 => 'Aceto di Jerez';

  @override
  String get recipeIngQty_local_21_5 => '1 cucchiaio';

  @override
  String get recipeStep_local_21_0 =>
      'Taglia grossolanamente i pomodori, il cetriolo e il peperone.';

  @override
  String get recipeStep_local_21_1 =>
      'Frulla tutte le verdure con l\'aglio, l\'olio d\'oliva e l\'aceto fino a ottenere una crema liscia.';

  @override
  String get recipeStep_local_21_2 =>
      'Aggiusta di sale e pepe, riponi in frigorifero per almeno 1 ora.';

  @override
  String get recipeStep_local_21_3 =>
      'Servi freddo con un filo d\'olio d\'oliva e cubetti di cetriolo sopra.';

  @override
  String get recipeTitle_local_22 => 'Tacchino Saltato in Padella';

  @override
  String get recipeCat_local_22 => 'Cena';

  @override
  String get recipeIng_local_22_0 => 'Petto di tacchino';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Peperoni misti';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Cimette di broccoli';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Salsa di soia';

  @override
  String get recipeIngQty_local_22_3 => '2 cucchiai';

  @override
  String get recipeIng_local_22_4 => 'Zenzero';

  @override
  String get recipeIngQty_local_22_4 => '1 cucchiaino grattugiato';

  @override
  String get recipeIng_local_22_5 => 'Aglio';

  @override
  String get recipeIngQty_local_22_5 => '2 spicchi';

  @override
  String get recipeIng_local_22_6 => 'Riso integrale';

  @override
  String get recipeIngQty_local_22_6 => '100 g secco';

  @override
  String get recipeStep_local_22_0 =>
      'Cuoci il riso integrale secondo le istruzioni sulla confezione.';

  @override
  String get recipeStep_local_22_1 =>
      'Taglia il tacchino a strisce, saltalo nel wok ben caldo per 3-4 minuti.';

  @override
  String get recipeStep_local_22_2 =>
      'Aggiungi i peperoni a fette, i broccoli, l\'aglio tritato e lo zenzero grattugiato, cuoci per 4 minuti.';

  @override
  String get recipeStep_local_22_3 =>
      'Versa la salsa di soia e mescola per distribuirla uniformemente.';

  @override
  String get recipeStep_local_22_4 =>
      'Servi il saltato sopra il riso integrale.';

  @override
  String get recipeTitle_local_23 => 'Frittata di Albumi';

  @override
  String get recipeCat_local_23 => 'Colazione';

  @override
  String get recipeIng_local_23_0 => 'Albumi d\'uovo';

  @override
  String get recipeIngQty_local_23_0 => '5 pz';

  @override
  String get recipeIng_local_23_1 => 'Spinaci freschi';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Funghi';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Formaggio magro';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Pomodorini';

  @override
  String get recipeIngQty_local_23_4 => '4 pz';

  @override
  String get recipeIng_local_23_5 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_23_5 => 'q.b.';

  @override
  String get recipeStep_local_23_0 =>
      'Sbatti gli albumi con sale e pepe fino a renderli leggermente spumosi.';

  @override
  String get recipeStep_local_23_1 =>
      'Soffriggi i funghi affettati e gli spinaci in una padella antiaderente per 2 minuti.';

  @override
  String get recipeStep_local_23_2 =>
      'Versa gli albumi e cuoci a fuoco medio-basso fino a quando sono quasi rappreso.';

  @override
  String get recipeStep_local_23_3 =>
      'Aggiungi i pomodorini tagliati a metà e il formaggio, piega e servi subito.';

  @override
  String get recipeTitle_local_24 => 'Costolette di Agnello alle Erbe';

  @override
  String get recipeCat_local_24 => 'Cena';

  @override
  String get recipeIng_local_24_0 => 'Costolette di agnello';

  @override
  String get recipeIngQty_local_24_0 => '4 pz';

  @override
  String get recipeIng_local_24_1 => 'Rosmarino fresco';

  @override
  String get recipeIngQty_local_24_1 => '2 rametti';

  @override
  String get recipeIng_local_24_2 => 'Timo fresco';

  @override
  String get recipeIngQty_local_24_2 => '2 rametti';

  @override
  String get recipeIng_local_24_3 => 'Aglio';

  @override
  String get recipeIngQty_local_24_3 => '3 spicchi';

  @override
  String get recipeIng_local_24_4 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_24_4 => '2 cucchiai';

  @override
  String get recipeIng_local_24_5 => 'Limone';

  @override
  String get recipeIngQty_local_24_5 => '1 pz';

  @override
  String get recipeIng_local_24_6 => 'Patata dolce';

  @override
  String get recipeIngQty_local_24_6 => '1 media';

  @override
  String get recipeIng_local_24_7 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_24_7 => 'q.b.';

  @override
  String get recipeStep_local_24_0 =>
      'Strofina le costolette con olio d\'oliva, aglio tritato, rosmarino e timo tritati, sale e pepe.';

  @override
  String get recipeStep_local_24_1 =>
      'Lascia marinare a temperatura ambiente per 20 minuti.';

  @override
  String get recipeStep_local_24_2 =>
      'Nel frattempo, taglia la patata dolce a cubetti e arrostisci in forno a 200 °C per 20 minuti.';

  @override
  String get recipeStep_local_24_3 =>
      'Scalda una padella in ghisa a fuoco alto. Rosola le costolette per 3 minuti per lato per una cottura al sangue.';

  @override
  String get recipeStep_local_24_4 =>
      'Fai riposare la carne per 5 minuti prima di servire.';

  @override
  String get recipeStep_local_24_5 =>
      'Impiatta con la patata dolce arrosto e una spruzzata di limone.';

  @override
  String get recipeTitle_local_25 => 'Smoothie di Banana e Avena';

  @override
  String get recipeCat_local_25 => 'Colazione';

  @override
  String get recipeIng_local_25_0 => 'Banana matura';

  @override
  String get recipeIngQty_local_25_0 => '1 pz';

  @override
  String get recipeIng_local_25_1 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Latte';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Cannella';

  @override
  String get recipeIngQty_local_25_3 => '½ cucchiaino';

  @override
  String get recipeIng_local_25_4 => 'Miele';

  @override
  String get recipeIngQty_local_25_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_25_5 => 'Cubetti di ghiaccio';

  @override
  String get recipeIngQty_local_25_5 => '4 pz';

  @override
  String get recipeStep_local_25_0 =>
      'Aggiungi la banana, i fiocchi d\'avena, il latte, la cannella e il miele nel frullatore.';

  @override
  String get recipeStep_local_25_1 =>
      'Aggiungi i cubetti di ghiaccio e frulla alla massima velocità per 45 secondi fino a ottenere un composto liscio.';

  @override
  String get recipeStep_local_25_2 => 'Versa in un bicchiere alto.';

  @override
  String get recipeStep_local_25_3 =>
      'Completa con un pizzico di cannella e servi subito.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Moussaka Rumena)';

  @override
  String get recipeCat_local_26 => 'Cena';

  @override
  String get recipeIng_local_26_0 => 'Patate';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Carne macinata di manzo';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Cipolla';

  @override
  String get recipeIngQty_local_26_2 => '1 pz';

  @override
  String get recipeIng_local_26_3 => 'Uova';

  @override
  String get recipeIngQty_local_26_3 => '3 pz';

  @override
  String get recipeIng_local_26_4 => 'Panna acida';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Pomodori in scatola';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Burro';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Aneto fresco';

  @override
  String get recipeIngQty_local_26_7 => 'una manciata';

  @override
  String get recipeStep_local_26_0 =>
      'Pela e taglia le patate a fette sottili, sbollentale per 5 minuti.';

  @override
  String get recipeStep_local_26_1 =>
      'Rosola la carne macinata con la cipolla a cubetti, aggiungi i pomodori in scatola, condisci e cuoci a fuoco lento per 10 minuti.';

  @override
  String get recipeStep_local_26_2 =>
      'Imburra una teglia, alterna strati di patate e ragù di carne.';

  @override
  String get recipeStep_local_26_3 =>
      'Sbatti le uova con la panna acida e versa sopra l\'ultimo strato.';

  @override
  String get recipeStep_local_26_4 =>
      'Inforna a 180 °C per 35-40 minuti fino a doratura.';

  @override
  String get recipeStep_local_26_5 =>
      'Lascia riposare 5 minuti, guarnisci con aneto fresco e servi.';

  @override
  String get recipeTitle_local_27 => 'Bowl di Yogurt Greco';

  @override
  String get recipeCat_local_27 => 'Colazione';

  @override
  String get recipeIng_local_27_0 => 'Yogurt greco';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Miele';

  @override
  String get recipeIngQty_local_27_1 => '1 cucchiaio';

  @override
  String get recipeIng_local_27_2 => 'Noci';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Frutti di bosco freschi';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Versa lo yogurt in una ciotola.';

  @override
  String get recipeStep_local_27_1 =>
      'Guarnisci con granola, noci e frutti di bosco freschi.';

  @override
  String get recipeStep_local_27_2 => 'Versa un filo di miele e servi subito.';

  @override
  String get recipeTitle_local_28 => 'Chicken Tikka Bowl';

  @override
  String get recipeCat_local_28 => 'Pranzo';

  @override
  String get recipeIng_local_28_0 => 'Coscia di pollo';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Marinata di yogurt greco';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Mix di spezie tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 cucchiaio';

  @override
  String get recipeIng_local_28_3 => 'Riso basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g secco';

  @override
  String get recipeIng_local_28_4 => 'Cetriolo';

  @override
  String get recipeIngQty_local_28_4 => '½ pz';

  @override
  String get recipeIng_local_28_5 => 'Cipolla rossa';

  @override
  String get recipeIngQty_local_28_5 => '¼ pz';

  @override
  String get recipeIng_local_28_6 => 'Coriandolo fresco';

  @override
  String get recipeIngQty_local_28_6 => 'una manciata';

  @override
  String get recipeStep_local_28_0 =>
      'Marina il pollo a cubetti nello yogurt e nelle spezie tikka per almeno 30 minuti.';

  @override
  String get recipeStep_local_28_1 =>
      'Cuoci il riso basmati secondo le istruzioni sulla confezione.';

  @override
  String get recipeStep_local_28_2 =>
      'Griglia o salta in padella il pollo marinato per 6-8 minuti fino a doratura.';

  @override
  String get recipeStep_local_28_3 =>
      'Taglia il cetriolo e la cipolla rossa a cubetti per un\'insalatina veloce.';

  @override
  String get recipeStep_local_28_4 =>
      'Componi la ciotola con riso, pollo, insalatina e coriandolo fresco.';

  @override
  String get recipeTitle_local_29 => 'Toast Caprese';

  @override
  String get recipeCat_local_29 => 'Colazione';

  @override
  String get recipeIng_local_29_0 => 'Pane a lievitazione naturale';

  @override
  String get recipeIngQty_local_29_0 => '2 fette';

  @override
  String get recipeIng_local_29_1 => 'Mozzarella fresca';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Pomodori maturi';

  @override
  String get recipeIngQty_local_29_2 => '1 grande';

  @override
  String get recipeIng_local_29_3 => 'Basilico fresco';

  @override
  String get recipeIngQty_local_29_3 => '4 foglie';

  @override
  String get recipeIng_local_29_4 => 'Glassa di aceto balsamico';

  @override
  String get recipeIngQty_local_29_4 => '1 cucchiaio';

  @override
  String get recipeIng_local_29_5 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_29_5 => '1 cucchiaino';

  @override
  String get recipeStep_local_29_0 =>
      'Tosta il pane fino a doratura e croccantezza.';

  @override
  String get recipeStep_local_29_1 =>
      'Taglia la mozzarella e i pomodori a fette uniformi.';

  @override
  String get recipeStep_local_29_2 =>
      'Disponi pomodoro e mozzarella sul pane, aggiungi le foglie di basilico.';

  @override
  String get recipeStep_local_29_3 =>
      'Condisci con glassa di aceto balsamico e olio d\'oliva, aggiusta di sale.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Spezzatino Rumeno di Maiale)';

  @override
  String get recipeCat_local_30 => 'Cena';

  @override
  String get recipeIng_local_30_0 => 'Spalla di maiale';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Salsiccia affumicata';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Salsa di pomodoro';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Peperone rosso';

  @override
  String get recipeIngQty_local_30_3 => '1 pz';

  @override
  String get recipeIng_local_30_4 => 'Aglio';

  @override
  String get recipeIngQty_local_30_4 => '4 spicchi';

  @override
  String get recipeIng_local_30_5 => 'Paprika';

  @override
  String get recipeIngQty_local_30_5 => '1 cucchiaio';

  @override
  String get recipeIng_local_30_6 => 'Uova';

  @override
  String get recipeIngQty_local_30_6 => '2 pz';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'per servire';

  @override
  String get recipeStep_local_30_0 =>
      'Taglia la carne di maiale a cubetti e rosolala in una pentola pesante a fuoco alto.';

  @override
  String get recipeStep_local_30_1 =>
      'Aggiungi la salsiccia a fette, il peperone a cubetti e l\'aglio tritato, cuoci per 5 minuti.';

  @override
  String get recipeStep_local_30_2 =>
      'Versa la salsa di pomodoro e la paprika, aggiungi acqua a coprire e cuoci a fuoco lento per 30 minuti.';

  @override
  String get recipeStep_local_30_3 =>
      'Negli ultimi 5 minuti, friggi le uova al tegamino in una padella separata.';

  @override
  String get recipeStep_local_30_4 =>
      'Servi lo spezzatino sulla polenta, guarnito con le uova fritte.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl ai Frutti di Bosco';

  @override
  String get recipeCat_local_31 => 'Colazione';

  @override
  String get recipeIng_local_31_0 => 'Frutti di bosco surgelati';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Banana surgelata';

  @override
  String get recipeIngQty_local_31_1 => '1 pz';

  @override
  String get recipeIng_local_31_2 => 'Latte di mandorla';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Semi di chia';

  @override
  String get recipeIngQty_local_31_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_31_5 => 'Miele';

  @override
  String get recipeIngQty_local_31_5 => '1 cucchiaino';

  @override
  String get recipeStep_local_31_0 =>
      'Frulla i frutti di bosco, la banana e il latte fino a ottenere una crema densa.';

  @override
  String get recipeStep_local_31_1 => 'Versa in una ciotola ampia.';

  @override
  String get recipeStep_local_31_2 =>
      'Decora con granola, semi di chia e un filo di miele.';

  @override
  String get recipeStep_local_31_3 =>
      'Servi subito per mantenere la consistenza cremosa.';

  @override
  String get recipeTitle_local_32 => 'Vellutata di Zucca';

  @override
  String get recipeCat_local_32 => 'Pranzo';

  @override
  String get recipeIng_local_32_0 => 'Zucca';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Cipolla';

  @override
  String get recipeIngQty_local_32_1 => '1 pz';

  @override
  String get recipeIng_local_32_2 => 'Aglio';

  @override
  String get recipeIngQty_local_32_2 => '2 spicchi';

  @override
  String get recipeIng_local_32_3 => 'Brodo vegetale';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Panna da cucina';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_32_5 => '1 cucchiaio';

  @override
  String get recipeIng_local_32_6 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_32_6 => 'q.b.';

  @override
  String get recipeStep_local_32_0 =>
      'Sbuccia e taglia la zucca a cubetti. Trita cipolla e aglio.';

  @override
  String get recipeStep_local_32_1 =>
      'Soffriggi cipolla e aglio in olio 3 minuti.';

  @override
  String get recipeStep_local_32_2 =>
      'Aggiungi zucca e brodo, cuoci 20 minuti.';

  @override
  String get recipeStep_local_32_3 =>
      'Frulla tutto, aggiungi panna e condisci.';

  @override
  String get recipeStep_local_32_4 => 'Servi caldo con semi di zucca tostati.';

  @override
  String get recipeTitle_local_33 => 'Bowl di Quinoa e Avocado';

  @override
  String get recipeCat_local_33 => 'Pranzo';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (secco)';

  @override
  String get recipeIng_local_33_1 => 'Avocado';

  @override
  String get recipeIngQty_local_33_1 => '1 pz';

  @override
  String get recipeIng_local_33_2 => 'Pomodorini';

  @override
  String get recipeIngQty_local_33_2 => '8 pz';

  @override
  String get recipeIng_local_33_3 => 'Mais in scatola';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Fagioli neri in scatola';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Lime';

  @override
  String get recipeIngQty_local_33_5 => '½ pz';

  @override
  String get recipeIng_local_33_6 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_33_6 => '1 cucchiaio';

  @override
  String get recipeStep_local_33_0 =>
      'Cuoci la quinoa secondo le istruzioni e lascia raffreddare.';

  @override
  String get recipeStep_local_33_1 =>
      'Affetta l\'avocado e taglia i pomodorini a metà.';

  @override
  String get recipeStep_local_33_2 =>
      'Componi la bowl: quinoa, avocado, pomodori, mais e fagioli neri.';

  @override
  String get recipeStep_local_33_3 =>
      'Condisci con lime e olio d\'oliva a piacere.';

  @override
  String get recipeTitle_local_34 => 'Pancake Proteici alla Banana';

  @override
  String get recipeCat_local_34 => 'Colazione';

  @override
  String get recipeIng_local_34_0 => 'Banana matura';

  @override
  String get recipeIngQty_local_34_0 => '1 grande';

  @override
  String get recipeIng_local_34_1 => 'Uova';

  @override
  String get recipeIngQty_local_34_1 => '2 pz';

  @override
  String get recipeIng_local_34_2 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Proteine whey';

  @override
  String get recipeIngQty_local_34_3 => '1 misurino (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Cannella';

  @override
  String get recipeIngQty_local_34_4 => '½ cucchiaino';

  @override
  String get recipeIng_local_34_5 => 'Olio di cocco';

  @override
  String get recipeIngQty_local_34_5 => 'per la padella';

  @override
  String get recipeStep_local_34_0 =>
      'Schiaccia la banana e mescola con uova, avena, proteine e cannella.';

  @override
  String get recipeStep_local_34_1 =>
      'Scalda una padella antiaderente con olio di cocco a fuoco medio.';

  @override
  String get recipeStep_local_34_2 =>
      'Versa 2-3 cucchiai di impasto e cuoci 2 minuti per lato.';

  @override
  String get recipeStep_local_34_3 =>
      'Servi con frutta fresca e un filo di miele o sciroppo d\'acero.';

  @override
  String get recipeTitle_local_35 => 'Wrap con Hummus e Verdure';

  @override
  String get recipeCat_local_35 => 'Pranzo';

  @override
  String get recipeIng_local_35_0 => 'Tortilla integrale';

  @override
  String get recipeIngQty_local_35_0 => '1 grande';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 cucchiaio';

  @override
  String get recipeIng_local_35_2 => 'Cetriolo';

  @override
  String get recipeIngQty_local_35_2 => '½ pz';

  @override
  String get recipeIng_local_35_3 => 'Carota';

  @override
  String get recipeIngQty_local_35_3 => '1 pz';

  @override
  String get recipeIng_local_35_4 => 'Insalata verde';

  @override
  String get recipeIngQty_local_35_4 => 'qualche foglia';

  @override
  String get recipeIng_local_35_5 => 'Pomodori secchi';

  @override
  String get recipeIngQty_local_35_5 => '3 pz';

  @override
  String get recipeStep_local_35_0 => 'Spalma l\'hummus sulla tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Grattugia la carota, taglia il cetriolo a bastoncini, trita i pomodori.';

  @override
  String get recipeStep_local_35_2 =>
      'Disponi le verdure e l\'insalata sulla tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Arrotola stretto, taglia in diagonale e servi.';

  @override
  String get recipeTitle_local_36 => 'Insalata Caesar con Pollo';

  @override
  String get recipeCat_local_36 => 'Pranzo';

  @override
  String get recipeIng_local_36_0 => 'Petto di pollo';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Lattuga romana';

  @override
  String get recipeIngQty_local_36_1 => '1 cespo';

  @override
  String get recipeIng_local_36_2 => 'Parmigiano';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Crostini integrali';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Yogurt greco';

  @override
  String get recipeIngQty_local_36_4 => '2 cucchiaio';

  @override
  String get recipeIng_local_36_5 => 'Limone';

  @override
  String get recipeIngQty_local_36_5 => '½ pz';

  @override
  String get recipeIng_local_36_6 => 'Aglio';

  @override
  String get recipeIngQty_local_36_6 => '1 spicchio';

  @override
  String get recipeStep_local_36_0 =>
      'Griglia il petto di pollo condito, 5 min per lato.';

  @override
  String get recipeStep_local_36_1 =>
      'Prepara il dressing: yogurt, limone, aglio e parmigiano.';

  @override
  String get recipeStep_local_36_2 =>
      'Spezza la lattuga romana in pezzi in una ciotola.';

  @override
  String get recipeStep_local_36_3 =>
      'Taglia il pollo a strisce, aggiungi con i crostini.';

  @override
  String get recipeStep_local_36_4 => 'Condisci e servi subito.';

  @override
  String get recipeTitle_local_37 => 'Toast Avocado e Uovo';

  @override
  String get recipeCat_local_37 => 'Colazione';

  @override
  String get recipeIng_local_37_0 => 'Pane ai semi';

  @override
  String get recipeIngQty_local_37_0 => '2 fette';

  @override
  String get recipeIng_local_37_1 => 'Avocado maturo';

  @override
  String get recipeIngQty_local_37_1 => '1 pz';

  @override
  String get recipeIng_local_37_2 => 'Uova';

  @override
  String get recipeIngQty_local_37_2 => '2 pz';

  @override
  String get recipeIng_local_37_3 => 'Fiocchi di peperoncino';

  @override
  String get recipeIngQty_local_37_3 => 'un pizzico';

  @override
  String get recipeIng_local_37_4 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_37_4 => 'q.b.';

  @override
  String get recipeStep_local_37_0 =>
      'Tosta il pane e prepara le uova in camicia o al tegamino.';

  @override
  String get recipeStep_local_37_1 =>
      'Schiaccia l\'avocado sul toast, condisci.';

  @override
  String get recipeStep_local_37_2 =>
      'Metti le uova sopra e cospargi con fiocchi di peperoncino.';

  @override
  String get recipeTitle_local_38 => 'Curry di Lenticchie Rosse';

  @override
  String get recipeCat_local_38 => 'Cena';

  @override
  String get recipeIng_local_38_0 => 'Lenticchie rosse';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Latte di cocco';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Cipolla';

  @override
  String get recipeIngQty_local_38_2 => '1 pz';

  @override
  String get recipeIng_local_38_3 => 'Aglio';

  @override
  String get recipeIngQty_local_38_3 => '3 spicchi';

  @override
  String get recipeIng_local_38_4 => 'Pasta di curry';

  @override
  String get recipeIngQty_local_38_4 => '2 cucchiaio';

  @override
  String get recipeIng_local_38_5 => 'Spinaci freschi';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Riso basmati';

  @override
  String get recipeIngQty_local_38_6 => 'per servire';

  @override
  String get recipeStep_local_38_0 =>
      'Soffriggi cipolla e aglio tritati in olio 3 minuti.';

  @override
  String get recipeStep_local_38_1 =>
      'Aggiungi la pasta di curry e mescola 1 minuto.';

  @override
  String get recipeStep_local_38_2 =>
      'Aggiungi lenticchie, latte di cocco e 200 ml d\'acqua. Cuoci 20 min.';

  @override
  String get recipeStep_local_38_3 => 'Aggiungi gli spinaci, aggiusta di sale.';

  @override
  String get recipeStep_local_38_4 =>
      'Servi su riso basmati con una fetta di lime.';

  @override
  String get recipeTitle_local_39 => 'Poke Bowl al Salmone';

  @override
  String get recipeCat_local_39 => 'Cena';

  @override
  String get recipeIng_local_39_0 => 'Salmone fresco (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Riso per sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (secco)';

  @override
  String get recipeIng_local_39_2 => 'Avocado';

  @override
  String get recipeIngQty_local_39_2 => '½ pz';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Cetriolo';

  @override
  String get recipeIngQty_local_39_4 => '½ pz';

  @override
  String get recipeIng_local_39_5 => 'Salsa di soia';

  @override
  String get recipeIngQty_local_39_5 => '2 cucchiaio';

  @override
  String get recipeIng_local_39_6 => 'Semi di sesamo';

  @override
  String get recipeIngQty_local_39_6 => '1 cucchiaino';

  @override
  String get recipeStep_local_39_0 =>
      'Cuoci il riso per sushi e lascia raffreddare. Condisci con aceto di riso.';

  @override
  String get recipeStep_local_39_1 =>
      'Taglia il salmone a cubetti di 2 cm e marina 5 min in salsa di soia.';

  @override
  String get recipeStep_local_39_2 => 'Affetta sottilmente avocado e cetriolo.';

  @override
  String get recipeStep_local_39_3 =>
      'Componi la bowl: riso, salmone, avocado, cetriolo, edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Cospargi con semi di sesamo e salsa di soia.';

  @override
  String get recipeTitle_local_40 => 'Budino di Chia al Mango';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Semi di chia';

  @override
  String get recipeIngQty_local_40_0 => '3 cucchiaio';

  @override
  String get recipeIng_local_40_1 => 'Latte di cocco';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Mango maturo';

  @override
  String get recipeIngQty_local_40_2 => '½ pz';

  @override
  String get recipeIng_local_40_3 => 'Miele';

  @override
  String get recipeIngQty_local_40_3 => '1 cucchiaino';

  @override
  String get recipeIng_local_40_4 => 'Vaniglia';

  @override
  String get recipeIngQty_local_40_4 => '½ cucchiaino estratto';

  @override
  String get recipeStep_local_40_0 =>
      'Mescola i semi di chia con latte di cocco, miele e vaniglia.';

  @override
  String get recipeStep_local_40_1 =>
      'Copri e refrigera almeno 4 ore o tutta la notte.';

  @override
  String get recipeStep_local_40_2 =>
      'Taglia il mango a cubetti e decora prima di servire.';

  @override
  String get recipeTitle_local_41 => 'Pasta Integrale al Pesto di Basilico';

  @override
  String get recipeCat_local_41 => 'Cena';

  @override
  String get recipeIng_local_41_0 => 'Pasta integrale';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Basilico fresco';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmigiano';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pinoli';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Olio extravergine d\'oliva';

  @override
  String get recipeIngQty_local_41_4 => '3 cucchiaio';

  @override
  String get recipeIng_local_41_5 => 'Aglio';

  @override
  String get recipeIngQty_local_41_5 => '1 spicchio';

  @override
  String get recipeStep_local_41_0 =>
      'Cuoci la pasta al dente secondo le istruzioni.';

  @override
  String get recipeStep_local_41_1 =>
      'Prepara il pesto: frulla basilico, pinoli, parmigiano, aglio e olio.';

  @override
  String get recipeStep_local_41_2 =>
      'Scola la pasta, conserva 2-3 cucchiai dell\'acqua di cottura.';

  @override
  String get recipeStep_local_41_3 =>
      'Condisci la pasta con il pesto e l\'acqua per una consistenza cremosa.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta Pomodoro e Basilico';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Baguette rustica';

  @override
  String get recipeIngQty_local_42_0 => '½ pz';

  @override
  String get recipeIng_local_42_1 => 'Pomodori maturi';

  @override
  String get recipeIngQty_local_42_1 => '3 grande';

  @override
  String get recipeIng_local_42_2 => 'Basilico fresco';

  @override
  String get recipeIngQty_local_42_2 => 'qualche foglia';

  @override
  String get recipeIng_local_42_3 => 'Aglio';

  @override
  String get recipeIngQty_local_42_3 => '1 spicchio';

  @override
  String get recipeIng_local_42_4 => 'Olio extravergine d\'oliva';

  @override
  String get recipeIngQty_local_42_4 => '2 cucchiaio';

  @override
  String get recipeIng_local_42_5 => 'Sale marino';

  @override
  String get recipeIngQty_local_42_5 => 'un pizzico';

  @override
  String get recipeStep_local_42_0 =>
      'Taglia la baguette a fette di 2 cm e tostale.';

  @override
  String get recipeStep_local_42_1 =>
      'Taglia i pomodori a cubetti, mescola con basilico, olio e sale.';

  @override
  String get recipeStep_local_42_2 => 'Strofina ogni fetta con l\'aglio.';

  @override
  String get recipeStep_local_42_3 =>
      'Distribuisci il composto di pomodoro e servi subito.';

  @override
  String get recipeTitle_local_43 => 'Chili con Carne Leggero';

  @override
  String get recipeCat_local_43 => 'Cena';

  @override
  String get recipeIng_local_43_0 => 'Manzo macinato magro';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Fagioli rossi in scatola';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Pomodori passati';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Cipolla';

  @override
  String get recipeIngQty_local_43_3 => '1 pz';

  @override
  String get recipeIng_local_43_4 => 'Peperone rosso';

  @override
  String get recipeIngQty_local_43_4 => '1 pz';

  @override
  String get recipeIng_local_43_5 => 'Aglio';

  @override
  String get recipeIngQty_local_43_5 => '3 spicchi';

  @override
  String get recipeIng_local_43_6 => 'Cumino';

  @override
  String get recipeIngQty_local_43_6 => '1 cucchiaino';

  @override
  String get recipeIng_local_43_7 => 'Paprika affumicata';

  @override
  String get recipeIngQty_local_43_7 => '1 cucchiaino';

  @override
  String get recipeStep_local_43_0 =>
      'Rosola la carne a fuoco vivo, elimina il grasso in eccesso.';

  @override
  String get recipeStep_local_43_1 =>
      'Soffriggi cipolla, peperone e aglio 3-4 min.';

  @override
  String get recipeStep_local_43_2 =>
      'Rimetti la carne, aggiungi pomodori, cumino e paprika.';

  @override
  String get recipeStep_local_43_3 =>
      'Aggiungi i fagioli e 100 ml d\'acqua, cuoci a fuoco lento 25 min.';

  @override
  String get recipeStep_local_43_4 =>
      'Aggiusta di sale e servi con yogurt greco o avocado.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats Mela e Cannella';

  @override
  String get recipeCat_local_44 => 'Colazione';

  @override
  String get recipeIng_local_44_0 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Latte di mandorla';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Mela';

  @override
  String get recipeIngQty_local_44_2 => '1 pz';

  @override
  String get recipeIng_local_44_3 => 'Yogurt greco';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Cannella';

  @override
  String get recipeIngQty_local_44_4 => '½ cucchiaino';

  @override
  String get recipeIng_local_44_5 => 'Miele';

  @override
  String get recipeIngQty_local_44_5 => '1 cucchiaino';

  @override
  String get recipeStep_local_44_0 =>
      'Mescola avena, latte di mandorla, yogurt, cannella e miele in un barattolo.';

  @override
  String get recipeStep_local_44_1 =>
      'Copri e refrigera tutta la notte (almeno 6 ore).';

  @override
  String get recipeStep_local_44_2 =>
      'Al mattino, grattugia la mela sopra e aggiungi cannella.';

  @override
  String get recipeTitle_local_45 => 'Petto di Pollo alla Griglia con Verdure';

  @override
  String get recipeCat_local_45 => 'Cena';

  @override
  String get recipeIng_local_45_0 => 'Petto di pollo';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Zucchina';

  @override
  String get recipeIngQty_local_45_1 => '1 pz';

  @override
  String get recipeIng_local_45_2 => 'Peperone';

  @override
  String get recipeIngQty_local_45_2 => '1 pz';

  @override
  String get recipeIng_local_45_3 => 'Funghi champignon';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Olio d\'oliva';

  @override
  String get recipeIngQty_local_45_4 => '2 cucchiaio';

  @override
  String get recipeIng_local_45_5 => 'Rosmarino fresco';

  @override
  String get recipeIngQty_local_45_5 => '1 rametto';

  @override
  String get recipeIng_local_45_6 => 'Sale e pepe';

  @override
  String get recipeIngQty_local_45_6 => 'q.b.';

  @override
  String get recipeStep_local_45_0 =>
      'Marina il pollo con olio, rosmarino, sale e pepe per 10 min.';

  @override
  String get recipeStep_local_45_1 =>
      'Taglia le verdure a pezzi adatti alla griglia.';

  @override
  String get recipeStep_local_45_2 =>
      'Griglia il pollo 6 min per lato a fuoco medio-alto.';

  @override
  String get recipeStep_local_45_3 => 'Griglia le verdure oliate 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Servi il pollo affettato con le verdure grigliate.';

  @override
  String get recipeTitle_local_46 => 'Huevos Rancheros Sani';

  @override
  String get recipeCat_local_46 => 'Colazione';

  @override
  String get recipeIng_local_46_0 => 'Uova';

  @override
  String get recipeIngQty_local_46_0 => '3 pz';

  @override
  String get recipeIng_local_46_1 => 'Tortillas di mais';

  @override
  String get recipeIngQty_local_46_1 => '2 pz';

  @override
  String get recipeIng_local_46_2 => 'Passata di pomodoro';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Fagioli neri in scatola';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocado';

  @override
  String get recipeIngQty_local_46_4 => '½ pz';

  @override
  String get recipeIng_local_46_5 => 'Coriandolo fresco';

  @override
  String get recipeIngQty_local_46_5 => 'qualche foglia';

  @override
  String get recipeIng_local_46_6 => 'Cumino';

  @override
  String get recipeIngQty_local_46_6 => '½ cucchiaino';

  @override
  String get recipeStep_local_46_0 =>
      'Scalda la passata con cumino e fagioli a fuoco medio.';

  @override
  String get recipeStep_local_46_1 =>
      'Fai 3 incavi nella salsa e rompi un uovo in ciascuno.';

  @override
  String get recipeStep_local_46_2 =>
      'Copri e cuoci 5-7 min fino a coagulazione.';

  @override
  String get recipeStep_local_46_3 =>
      'Scalda le tortillas sulla griglia o in padella asciutta.';

  @override
  String get recipeStep_local_46_4 =>
      'Servi le uova con salsa sulle tortillas, con avocado e coriandolo.';

  @override
  String get recipeTitle_local_47 => 'Insalata di Tonno e Fagioli';

  @override
  String get recipeCat_local_47 => 'Pranzo';

  @override
  String get recipeIng_local_47_0 => 'Tonno al naturale (in scatola)';

  @override
  String get recipeIngQty_local_47_0 => '1 lattina (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Fagioli bianchi in scatola';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Cipolla rossa';

  @override
  String get recipeIngQty_local_47_2 => '½ pz';

  @override
  String get recipeIng_local_47_3 => 'Pomodori';

  @override
  String get recipeIngQty_local_47_3 => '2 pz';

  @override
  String get recipeIng_local_47_4 => 'Prezzemolo fresco';

  @override
  String get recipeIngQty_local_47_4 => '2 cucchiaio tritato';

  @override
  String get recipeIng_local_47_5 => 'Olio d\'oliva e limone';

  @override
  String get recipeIngQty_local_47_5 => '1 cucchiaio ciascuno';

  @override
  String get recipeStep_local_47_0 =>
      'Scola tonno e fagioli, mettili in una ciotola.';

  @override
  String get recipeStep_local_47_1 =>
      'Affetta la cipolla sottile e taglia i pomodori a cubetti.';

  @override
  String get recipeStep_local_47_2 =>
      'Combina tutto, aggiungi prezzemolo, olio e succo di limone.';

  @override
  String get recipeStep_local_47_3 =>
      'Mescola delicatamente, condisci e servi.';

  @override
  String get recipeTitle_local_48 => 'Falafel al Forno con Salsa Tahini';

  @override
  String get recipeCat_local_48 => 'Cena';

  @override
  String get recipeIng_local_48_0 => 'Ceci in scatola';

  @override
  String get recipeIngQty_local_48_0 => '400 g (scolati)';

  @override
  String get recipeIng_local_48_1 => 'Cipolla';

  @override
  String get recipeIngQty_local_48_1 => '½ pz';

  @override
  String get recipeIng_local_48_2 => 'Aglio';

  @override
  String get recipeIngQty_local_48_2 => '2 spicchi';

  @override
  String get recipeIng_local_48_3 => 'Prezzemolo fresco';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Cumino';

  @override
  String get recipeIngQty_local_48_4 => '1 cucchiaino';

  @override
  String get recipeIng_local_48_5 => 'Farina di ceci';

  @override
  String get recipeIngQty_local_48_5 => '2 cucchiaio';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 cucchiaio';

  @override
  String get recipeStep_local_48_0 =>
      'Preriscalda il forno a 200°C. Frulla ceci, cipolla, aglio, prezzemolo e cumino.';

  @override
  String get recipeStep_local_48_1 =>
      'Frulla in una pasta grossolana, aggiungi la farina.';

  @override
  String get recipeStep_local_48_2 =>
      'Forma palline grandi come noci e disponile su carta da forno.';

  @override
  String get recipeStep_local_48_3 => 'Cuoci 25 min, girando a metà cottura.';

  @override
  String get recipeStep_local_48_4 =>
      'Prepara la salsa tahini con acqua e limone, servi con i falafel.';

  @override
  String get recipeTitle_local_49 => 'Granola Fatta in Casa';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Fiocchi d\'avena';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Miele';

  @override
  String get recipeIngQty_local_49_1 => '3 cucchiaio';

  @override
  String get recipeIng_local_49_2 => 'Olio di cocco';

  @override
  String get recipeIngQty_local_49_2 => '2 cucchiaio';

  @override
  String get recipeIng_local_49_3 => 'Mandorle';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Semi di girasole';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Uvetta';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Preriscalda il forno a 160°C. Mescola avena con mandorle e semi.';

  @override
  String get recipeStep_local_49_1 =>
      'Scalda miele con olio di cocco e versa sul mix secco.';

  @override
  String get recipeStep_local_49_2 =>
      'Stendi su teglia e cuoci 20 min, mescolando a metà.';

  @override
  String get recipeStep_local_49_3 =>
      'Lascia raffreddare, aggiungi uvetta e conserva in barattolo ermetico.';

  @override
  String get recipeTitle_local_50 => 'Risotto ai Funghi';

  @override
  String get recipeCat_local_50 => 'Cena';

  @override
  String get recipeIng_local_50_0 => 'Riso arborio';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Funghi champignon';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Cipolla';

  @override
  String get recipeIngQty_local_50_2 => '1 pz';

  @override
  String get recipeIng_local_50_3 => 'Vino bianco secco';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Brodo vegetale';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (caldo)';

  @override
  String get recipeIng_local_50_5 => 'Parmigiano';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Burro';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Soffriggi la cipolla nel burro 3 min. Aggiungi i funghi e cuoci 5 min.';

  @override
  String get recipeStep_local_50_1 =>
      'Aggiungi il riso e tostalo 2 min mescolando.';

  @override
  String get recipeStep_local_50_2 =>
      'Versa il vino bianco e mescola fino ad assorbimento.';

  @override
  String get recipeStep_local_50_3 =>
      'Aggiungi il brodo un mestolo alla volta, mescolando per 18-20 min.';

  @override
  String get recipeStep_local_50_4 =>
      'Togli dal fuoco, manteca con parmigiano e servi subito.';

  @override
  String get socialFollowers => 'Follower';

  @override
  String get socialFollowing => 'Seguiti';

  @override
  String get socialStreak => 'Serie';

  @override
  String get socialFollow => 'Segui';

  @override
  String get socialUnfollow => 'Smetti di seguire';

  @override
  String get socialUserRecipes => 'Ricette dell\'utente';

  @override
  String get socialCommunity => 'Comunità';

  @override
  String get socialMyRecipes => 'Le mie ricette';

  @override
  String get socialSearchUsers => 'Trova persone';

  @override
  String get socialSearchHint => 'Cerca per nome...';

  @override
  String get socialNoUsers => 'Nessun utente trovato';

  @override
  String get socialFollowersList => 'Follower';

  @override
  String get socialFollowingList => 'Seguiti';

  @override
  String get socialNoFollowers => 'Ancora nessun follower';

  @override
  String get socialNoFollowing => 'Non segue nessuno';

  @override
  String get socialPublicRecipe => 'Ricetta pubblica';

  @override
  String get socialPublicRecipeDesc => 'Visibile alla comunità';

  @override
  String get socialCommunityRecipes => 'Ricette della comunità';

  @override
  String get socialNoCommunityRecipes =>
      'Ancora nessuna ricetta della comunità';

  @override
  String get socialComingSoon => 'Ricette della comunita in arrivo';

  @override
  String get socialComingSoonDesc =>
      'Condividi e scopri ricette dalla comunita Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count follower';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count seguiti';
  }

  @override
  String get notifSettingsTitle => 'Impostazioni notifiche';

  @override
  String get notifMealReminders => 'Promemoria pasti';

  @override
  String get notifMealRemindersDesc => 'Ricevi una notifica all\'ora dei pasti';

  @override
  String get notifWaterReminders => 'Promemoria acqua';

  @override
  String get notifWaterRemindersDesc =>
      'Un promemoria ogni 2 ore per bere acqua';

  @override
  String get notifDailySummary => 'Riepilogo giornaliero';

  @override
  String get notifDailySummaryDesc => 'Ricevi un riepilogo alle 20:00';

  @override
  String get notifBreakfastTime => 'Ora della colazione';

  @override
  String get notifLunchTime => 'Ora del pranzo';

  @override
  String get notifDinnerTime => 'Ora della cena';

  @override
  String get notifSnackTime => 'Ora dello spuntino';

  @override
  String get notifMealReminderTitle => 'Ora di mangiare!';

  @override
  String get notifMealReminderBody =>
      'Non dimenticare di registrare il tuo pasto.';

  @override
  String get notifWaterReminderTitle => 'Bevi acqua!';

  @override
  String get notifWaterReminderBody =>
      'Un bicchiere d\'acqua ti mantiene in forma.';

  @override
  String get notifDailySummaryTitle => 'Il tuo riepilogo giornaliero';

  @override
  String get notifDailySummaryBody =>
      'Controlla i tuoi progressi di oggi su Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Obiettivo sbloccato!';

  @override
  String get achievementFirstMeal => 'Primo pasto registrato';

  @override
  String get achievementStreak7 => 'Serie di 7 giorni';

  @override
  String get achievementStreak30 => 'Serie di 30 giorni';

  @override
  String get achievementMeals100 => '100 pasti registrati';

  @override
  String get achievementFirstRecipe => 'Prima ricetta creata';

  @override
  String get achievementFirstFollow => 'Primo amico seguito';

  @override
  String get achievementWellnessComplete => 'Benessere completato';

  @override
  String get achievementWeightGoal => 'Obiettivo di peso raggiunto';

  @override
  String get reportsTitle => 'Report';

  @override
  String get reportsWeekly => 'Settimanale';

  @override
  String get reportsMonthly => 'Mensile';

  @override
  String get reportsAverageCalories => 'Cal. medie';

  @override
  String get reportsTotalMeals => 'Pasti registrati';

  @override
  String get reportsDaysLogged => 'Giorni registrati';

  @override
  String get reportsBestDay => 'Giorno migliore';

  @override
  String get reportsCaloriesPerDay => 'Calorie / giorno';

  @override
  String get reportsMacroBreakdown => 'Macronutrienti';

  @override
  String get reportsVsPreviousWeek => 'vs. settimana precedente';

  @override
  String get reportsVsPreviousMonth => 'vs. mese precedente';

  @override
  String get reportsNoData => 'Dati insufficienti';

  @override
  String get reportsViewReports => 'Visualizza report';

  @override
  String get reportsInsights => 'Osservazioni';

  @override
  String get insightWeekendMore => 'Mangi di più nel fine settimana';

  @override
  String get insightProteinLow => 'L\'apporto proteico è sotto l\'obiettivo';

  @override
  String get insightGreatConsistency => 'Ottima costanza!';

  @override
  String get insightCaloriesOnTarget =>
      'Calorie in linea con l\'obiettivo -- continua così!';

  @override
  String get insightCaloriesOver =>
      'Leggermente sopra l\'obiettivo calorico giornaliero';

  @override
  String get insightFatHigh => 'L\'apporto di grassi è sopra l\'obiettivo';

  @override
  String get insightImprovingTrend =>
      'Tendenza in miglioramento vs. periodo precedente';

  @override
  String get insightLowLogging =>
      'Prova a registrare i pasti con più regolarità';

  @override
  String get wellnessStreakExplanation =>
      'Giorni consecutivi in cui hai registrato pasti';

  @override
  String get wellnessStreakTip =>
      'Registra i pasti ogni giorno per costruire la serie';

  @override
  String get wellnessExerciseExplanation =>
      'Esercizi di benessere completati oggi';

  @override
  String get wellnessExerciseTip =>
      'Completa tutti gli esercizi giornalieri per il punteggio massimo';

  @override
  String get wellnessNutritionExplanation =>
      'Quanto sei vicino al tuo obiettivo calorico';

  @override
  String get wellnessNutritionTip =>
      'Mantieniti tra il 90-110% del tuo obiettivo giornaliero';

  @override
  String get wellnessConsistencyExplanation =>
      'Costanza nel monitoraggio a lungo termine';

  @override
  String get wellnessConsistencyTip =>
      'Più lunga è la serie, più alto il punteggio';

  @override
  String get wellnessWhatIsLongevity => 'Cos\'è il Punteggio di Longevità?';

  @override
  String get wellnessTapToLearnMore => 'Tocca per saperne di più';

  @override
  String get wellnessInfoWellnessTitle => 'Impegno per il benessere';

  @override
  String get wellnessInfoWellnessDesc =>
      'Il tuo Punteggio di Longevità riflette quanto costantemente monitori i pasti, completi esercizi e raggiungi i tuoi obiettivi nutrizionali. È il tuo voto giornaliero di benessere.';

  @override
  String get wellnessInfoBioAgeTitle => 'Età biologica';

  @override
  String get wellnessInfoBioAgeDesc =>
      'In base al tuo punteggio, stimiamo un\'età biologica più giovane della tua età reale. Punteggio più alto = più anni sottratti.';

  @override
  String get wellnessInfoBreakdownTitle => 'Dettaglio categorie';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutrizione (25p) + Idratazione (15p) + Movimento (25p) + Recupero (15p) + Costanza (20p) = 100 punti. Media di 7 giorni.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years anni';
  }

  @override
  String get wellnessScoreHydration => 'Idratazione';

  @override
  String get wellnessScoreMovement => 'Movimento';

  @override
  String get wellnessScoreRecovery => 'Recupero';

  @override
  String get wellnessHydrationExplanation =>
      'Consumo giornaliero di acqua vs obiettivo';

  @override
  String get wellnessHydrationTip =>
      'Bevi almeno 8 bicchieri d\'acqua al giorno';

  @override
  String get wellnessMovementExplanation =>
      'Passi da Apple Health + esercizi completati';

  @override
  String get wellnessMovementExplanationNoHK => 'Esercizi completati oggi';

  @override
  String get wellnessMovementTip =>
      'Punta a 8.000 passi e completa tutti gli esercizi';

  @override
  String get wellnessRecoveryExplanation =>
      'Frequenza cardiaca a riposo + HRV da Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Buon sonno e gestione dello stress migliorano il recupero';

  @override
  String get wellnessConnectAppleHealth => 'Connetti Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Ottieni passi, frequenza cardiaca e HRV per un punteggio più preciso';

  @override
  String get wellnessBuildingScore => 'Costruzione del tuo punteggio';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days di 7 giorni registrati. Continua a registrare per sbloccare il tuo punteggio!';
  }

  @override
  String get dayMon => 'L';

  @override
  String get dayTue => 'M';

  @override
  String get dayWed => 'M';

  @override
  String get dayThu => 'G';

  @override
  String get dayFri => 'V';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get proverbEdimusUtVivamus =>
      'Mangiamo per vivere, non viviamo per mangiare';

  @override
  String get proverbValetudobonum => 'La salute è il bene più grande';

  @override
  String get proverbNaturaNonFacit =>
      'La natura non fa salti, il progresso è graduale';

  @override
  String get proverbViresAcquirit => 'Acquista forza mentre avanza';

  @override
  String get proverbAnimaSana => 'Un\'anima sana in un corpo sano';

  @override
  String get proverbQuiBeneBibit => 'Chi beve bene, dorme bene';

  @override
  String get proverbMediceCura => 'Medico, cura te stesso';

  @override
  String get proverbNonEstVivere => 'Vivere non è vita, ma essere sani';

  @override
  String get proverbSanusPerAquam => 'Salute attraverso l\'acqua';

  @override
  String get proverbSimiliaSimilibus => 'Il simile cura il simile';

  @override
  String get proverbVitaBrevis => 'La vita è breve, l\'arte è lunga';

  @override
  String get proverbMensAgitat => 'La mente muove la materia';

  @override
  String get proverbLaborOmniaVincit => 'Il lavoro vince tutto';

  @override
  String get proverbCitiusAltiusFortius => 'Più veloce, più in alto, più forte';

  @override
  String get proverbCibusEstMedicina =>
      'Lascia che il cibo sia la tua medicina';

  @override
  String get proverbVincitQuiPatitur => 'Chi resiste, vince';

  @override
  String get proverbTempusFugit => 'Il tempo vola, muoviti oggi';

  @override
  String get proverbCarpeDiem => 'Cogli l\'attimo';

  @override
  String get profileChangeName => 'Cambia nome';

  @override
  String get profileYourName => 'Il tuo nome';

  @override
  String get profileGoalLabel => 'Obiettivo';

  @override
  String get profileGoalQuestion => 'Qual è il tuo obiettivo?';

  @override
  String get profilePlanRecalculate =>
      'Il tuo piano verrà ricalcolato automaticamente';

  @override
  String get profileAlreadyThere => 'Ci sei già!';

  @override
  String get profileEstimateMonth => '~1 mese';

  @override
  String profileEstimateMonths(int count) {
    return '~$count mesi';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Il tuo peso attuale: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Peso obiettivo (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Stima: $estimate';
  }

  @override
  String get profileNewPlan => 'Il tuo nuovo piano';

  @override
  String get profileKcalPerDay => 'kcal / giorno';

  @override
  String get profileTips => 'Consigli';

  @override
  String get profileConfirmGoal => 'Conferma obiettivo';

  @override
  String get goalDescSlabesc =>
      'Deficit calorico di ~500 kcal/giorno. Focus sulle proteine per preservare la massa muscolare.';

  @override
  String get goalDescMentin =>
      'Calorie al livello TDEE. Equilibrio dei macro per stabilità.';

  @override
  String get goalDescMasa =>
      'Surplus calorico di ~300 kcal/giorno. Proteine elevate + allenamento di forza.';

  @override
  String get goalDescRemodelare =>
      'Calorie al livello TDEE con proteine elevate. Sostituire grasso con muscolo.';

  @override
  String get goalDescLongevitate =>
      'Leggero deficit calorico (~200 kcal). Dieta antinfiammatoria, ricca di nutrienti.';

  @override
  String get goalDescPerformanta =>
      'Surplus calorico di ~400 kcal/giorno. Carboidrati elevati per energia e recupero.';

  @override
  String get goalTipSlabesc1 => 'Pasti piccoli e frequenti';

  @override
  String get goalTipSlabesc2 => 'Proteine ad ogni pasto';

  @override
  String get goalTipSlabesc3 => 'Idratazione 2-3L/giorno';

  @override
  String get goalTipMentin1 => 'Costanza quotidiana';

  @override
  String get goalTipMentin2 => 'Varietà nell\'alimentazione';

  @override
  String get goalTipMentin3 => 'Sport moderato';

  @override
  String get goalTipMasa1 => 'Post-allenamento: proteine + carboidrati';

  @override
  String get goalTipMasa2 => 'Sonno 7-8h per il recupero';

  @override
  String get goalTipMasa3 => 'Allenamento progressivo';

  @override
  String get goalTipRemodelare1 => 'Allenamento di forza 4x/settimana';

  @override
  String get goalTipRemodelare2 => 'Proteine 2g/kg di peso';

  @override
  String get goalTipRemodelare3 => 'Pazienza — richiede 3-6 mesi';

  @override
  String get goalTipLongevitate1 => 'Verdure colorate ogni giorno';

  @override
  String get goalTipLongevitate2 => 'Pesce grasso 2x/settimana';

  @override
  String get goalTipLongevitate3 => 'Camminata 30 min/giorno';

  @override
  String get goalTipPerformanta1 => 'Carboidrati prima dell\'allenamento';

  @override
  String get goalTipPerformanta2 => 'Recupero attivo';

  @override
  String get goalTipPerformanta3 => 'Periodizzazione nutrizionale';

  @override
  String get authPasswordNeedsUppercase =>
      'La password deve contenere almeno una lettera maiuscola';

  @override
  String get authPasswordNeedsNumber =>
      'La password deve contenere almeno un numero';

  @override
  String get authPasswordNeedsSpecial =>
      'La password deve contenere almeno un carattere speciale';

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
  String get wellnessScoreSleep => 'Sonno';

  @override
  String get wellnessSleepExplanation =>
      'Durata e qualità del sonno della scorsa notte';

  @override
  String get wellnessSleepTip =>
      'Punta a 7-9 ore di sonno per un recupero ottimale';

  @override
  String get sleepTrackingTitle => 'Sonno';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Nessun dato sul sonno ancora';

  @override
  String get sleepLogManually => 'Registra il sonno';

  @override
  String get sleepFromAppleWatch => 'Dall\'Apple Watch';

  @override
  String get sleepDebtTitle => 'Debito di sonno';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h in sospeso';
  }

  @override
  String get sleepNoDebt => 'Complimenti! Nessun debito di sonno';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Recupero in ~$nights notti';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Media 7 giorni: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Range ottimale: 7-9 ore';

  @override
  String get sleepDialogTitle => 'Quante ore hai dormito stanotte?';

  @override
  String get sleepDialogSubtitle =>
      'Non preoccuparti, è un passo verso il miglioramento!';

  @override
  String get sleepDialogSave => 'Salva';

  @override
  String get sleepDialogCancel => 'Annulla';

  @override
  String sleepDialogHours(String hours) {
    return '$hours ore';
  }

  @override
  String get sleepQualityGreat => 'Sonno eccellente!';

  @override
  String get sleepQualityGood => 'Hai dormito bene!';

  @override
  String get sleepQualityFair => 'Si può fare di meglio';

  @override
  String get sleepQualityPoor => 'Hai bisogno di più sonno';

  @override
  String get sleepTipBedtime => 'Vai a letto alla stessa ora ogni giorno';

  @override
  String get sleepTipNoPhone => 'Niente telefono 30 min prima di dormire';

  @override
  String get sleepTipTemperature => 'Temperatura ambiente: 18-20°C';

  @override
  String get sleepSaved => 'Sonno salvato con successo!';

  @override
  String get privacySleepData =>
      'Se colleghi Apple Health, leggiamo anche i dati sul sonno per calcolare il punteggio di recupero e il debito di sonno.';

  @override
  String get paywallTitle => 'Sblocca il tuo pieno potenziale';

  @override
  String get paywallSubtitle => 'Accedi a tutte le funzionalità premium';

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelWarrior => 'Guerriero';

  @override
  String get levelChampion => 'Campione';

  @override
  String get levelLegend => 'Leggenda';

  @override
  String levelUp(String level) {
    return 'Hai raggiunto il livello $level!';
  }

  @override
  String get dailyMissions => 'Missioni giornaliere';

  @override
  String missionScanMeals(int count) {
    return 'Scansiona $count pasti';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Bevi $count bicchieri d\'acqua';
  }

  @override
  String get missionStayUnder => 'Resta sotto il limite calorico';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Voglio dimagrire';

  @override
  String get onboardingGoalMuscle => 'Voglio mettere massa muscolare';

  @override
  String get onboardingGoalMaintain => 'Voglio mantenere il peso';

  @override
  String get onboardingAboutTitle => 'Qualche dettaglio su di te';

  @override
  String get onboardingPlanReady => 'Il tuo piano è pronto!';

  @override
  String get onboardingStartNow => 'Inizia ora';

  @override
  String get scanLimitReached => 'Limite di scansioni gratuite raggiunto';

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
    return '$count scansioni rimanenti';
  }

  @override
  String get scansUnlimited => 'Scansioni illimitate';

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
  String get gymWorkouts => 'Allenamenti';

  @override
  String get gymNewWorkout => 'Nuovo Allenamento';

  @override
  String get gymFromTemplate => 'Da Modello';

  @override
  String get gymDiscoverPrograms => 'Scopri i Programmi';

  @override
  String get gymWorkoutHistory => 'Cronologia Allenamenti';

  @override
  String gymWorkoutCount(Object count) {
    return '$count allenamenti';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days giorni consecutivi';
  }

  @override
  String get gymFinish => 'Termina';

  @override
  String get gymDiscard => 'Scarta';

  @override
  String get gymDiscardTitle => 'Scartare l\'allenamento?';

  @override
  String get gymDiscardMessage =>
      'Tutti i progressi di questo allenamento andranno persi.';

  @override
  String get gymContinue => 'Continua';

  @override
  String get gymWorkoutSummary => 'Riepilogo allenamento';

  @override
  String get gymDuration => 'Durata';

  @override
  String get gymTotalVolume => 'Volume totale';

  @override
  String get gymCompletedSets => 'Serie completate';

  @override
  String get gymRecords => 'Record';

  @override
  String get gymSave => 'Salva';

  @override
  String get gymContinueWorkout => 'Continua allenamento';

  @override
  String get gymAddExercise => 'Aggiungi Esercizio';

  @override
  String get gymAddExercises => 'Aggiungi esercizi per iniziare';

  @override
  String get gymAddSet => 'Aggiungi serie';

  @override
  String get gymAddNote => 'Aggiungi nota';

  @override
  String get gymDeleteExercise => 'Elimina esercizio';

  @override
  String get gymTapToComplete => 'Tocca per completare';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Precedente: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Completa Serie';

  @override
  String get gymWeight => 'PESO (KG)';

  @override
  String get gymReps => 'RIPETIZIONI';

  @override
  String get gymSets => 'SERIE';

  @override
  String get gymWorkoutName => 'Nome dell\'allenamento';

  @override
  String gymPersonalRecords(Object count) {
    return '$count record personale/i battuto/i!';
  }

  @override
  String get gymRestTimer => 'Riposo';

  @override
  String get gymSkip => 'Salta';

  @override
  String get gymSet => 'SERIE';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'RIP';

  @override
  String get pickerTitle => 'Scegli Esercizi';

  @override
  String get pickerReset => 'Reimposta';

  @override
  String get pickerSearch => 'Cerca esercizi...';

  @override
  String get pickerAdd => 'Aggiungi';

  @override
  String pickerSelected(Object count) {
    return '$count esercizio/i selezionato/i';
  }

  @override
  String get pickerAll => 'Tutti';

  @override
  String get pickerChest => 'Petto';

  @override
  String get pickerBack => 'Schiena';

  @override
  String get pickerShoulders => 'Spalle';

  @override
  String get pickerBiceps => 'Bicipiti';

  @override
  String get pickerTriceps => 'Tricipiti';

  @override
  String get pickerLegs => 'Gambe';

  @override
  String get pickerCore => 'Addominali';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Tutto il corpo';

  @override
  String get pickerNoResults => 'Nessun esercizio trovato';

  @override
  String get pickerTryAnother =>
      'Prova un altro termine di ricerca o creane uno nuovo';

  @override
  String get pickerCreateExercise => 'Crea Esercizio';

  @override
  String get pickerExerciseName => 'Nome dell\'esercizio';

  @override
  String get pickerMuscleGroup => 'Gruppo muscolare';

  @override
  String get pickerEquipment => 'Attrezzatura';

  @override
  String get pickerCreate => 'Crea';

  @override
  String get pickerBarbell => 'Bilanciere';

  @override
  String get pickerDumbbell => 'Manubrio';

  @override
  String get pickerMachine => 'Macchina';

  @override
  String get pickerCable => 'Cavo';

  @override
  String get pickerBodyweight => 'Corpo libero';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Elastico';

  @override
  String get leaderboardTitle => 'Classifica';

  @override
  String get leaderboardLongevity => 'Longevità';

  @override
  String get leaderboardStreak => 'Serie';

  @override
  String get leaderboardExercises => 'Esercizi';

  @override
  String get leaderboardFriends => 'Amici';

  @override
  String get leaderboardGlobal => 'Globale';

  @override
  String get leaderboardGroups => 'Gruppi';

  @override
  String get leaderboardPts => 'pt';

  @override
  String get leaderboardDays => 'giorni';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Invita amici per competere!';

  @override
  String get leaderboardEmptySubtitle =>
      'Invia inviti e sfide ai tuoi amici\nper scalare la classifica.';

  @override
  String get leaderboardInviteFriends => 'Invita Amici';

  @override
  String get leaderboardError => 'Errore nel caricamento della classifica';

  @override
  String get groupsTitle => 'Gruppi';

  @override
  String get groupsCode => 'Codice';

  @override
  String get groupsCreateTitle => 'Crea Nuovo Gruppo';

  @override
  String get groupsCreateSubtitle => 'Invita amici e competete insieme.';

  @override
  String get groupsName => 'Nome del gruppo';

  @override
  String get groupsNameHint => 'es. Team Fitness';

  @override
  String get groupsDescription => 'Descrizione (facoltativa)';

  @override
  String get groupsDescriptionHint => 'es. Sfide settimanali';

  @override
  String get groupsCreate => 'Crea';

  @override
  String get groupsJoinTitle => 'Unisciti a un Gruppo';

  @override
  String get groupsJoinSubtitle => 'Inserisci il codice d\'invito di un amico.';

  @override
  String get groupsInviteCode => 'Codice d\'invito';

  @override
  String get groupsInviteCodeHint => 'es. ABC12345';

  @override
  String get groupsJoin => 'Unisciti';

  @override
  String get groupsError => 'Errore nel caricamento dei gruppi';

  @override
  String groupsMembers(Object count) {
    return '$count membri';
  }

  @override
  String get groupsLeaveTitle => 'Lascia il Gruppo';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Sei sicuro di voler lasciare \"$name\"?\nPuoi rientrare in qualsiasi momento con il codice d\'invito.';
  }

  @override
  String get groupsCancel => 'Annulla';

  @override
  String get groupsLeave => 'Lascia';

  @override
  String get groupsDetails => 'Dettagli Gruppo';

  @override
  String get groupsCopied => 'Codice copiato!';

  @override
  String get groupsNoMembers => 'Nessun membro';

  @override
  String get groupsInviteMembers => 'Invita amici con il codice d\'invito.';

  @override
  String get groupsNoResults => 'Nessun risultato ancora';

  @override
  String get groupsLeaderboardWillAppear =>
      'La classifica del gruppo apparirà qui.';

  @override
  String get groupsCreator => 'Creatore';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Sfida';

  @override
  String get challengeSteps => 'Passi';

  @override
  String get challengeCalories => 'Calorie';

  @override
  String get challengeExercises => 'Esercizi';

  @override
  String get challengeWater => 'Acqua';

  @override
  String get challengeLeaderboard => 'Classifica della Sfida';

  @override
  String challengeParticipants(Object count) {
    return '$count partecipanti';
  }

  @override
  String get challengeError => 'Errore nel caricamento';

  @override
  String get challengeNotFound => 'Sfida non trovata';

  @override
  String get challengeNoParticipants => 'Nessun partecipante ancora';

  @override
  String get challengeCompleted => 'Completata';

  @override
  String get challengeLastDay => 'Ultimo giorno';

  @override
  String get challengeOneDay => '1 giorno rimasto';

  @override
  String challengeDaysLeft(Object days) {
    return '$days giorni rimasti';
  }

  @override
  String get challengeNewChallenge => 'Nuova Sfida';

  @override
  String get challengeNoActive => 'Nessuna sfida attiva';

  @override
  String get challengeCreateMotivation =>
      'Crea una sfida per motivare il team.';

  @override
  String get challengeYourProgress => 'Il Tuo Progresso';

  @override
  String get calorieRemaining => 'rimanenti';

  @override
  String calorieOf(Object target) {
    return 'di $target kcal';
  }

  @override
  String get paywallTerms => 'Termini';

  @override
  String get paywallPrivacy => 'Privacy';

  @override
  String get exerciseCompleted => 'Esercizio completato!';

  @override
  String get homeLeaderboardTitle => 'Classifica & Sfide';

  @override
  String get homeLeaderboardSubtitle => 'Sfida i tuoi amici';

  @override
  String get challengeDefault => 'Sfida';

  @override
  String get challengeFinished => 'Completata';

  @override
  String get challengeLoadError => 'Errore nel caricamento della sfida';

  @override
  String get challengeParticipantsError =>
      'Errore nel caricamento dei partecipanti';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% completato';
  }

  @override
  String get challengeStreak => 'Serie';

  @override
  String get challengeWorkouts => 'Allenamenti';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Annulla';

  @override
  String get groupDetailChallenges => 'Sfide';

  @override
  String get groupDetailChallengesError => 'Errore nel caricamento delle sfide';

  @override
  String get groupDetailCodeCopied => 'Codice copiato!';

  @override
  String get groupDetailCompleted => 'Completato';

  @override
  String get groupDetailCreateChallengeHint =>
      'Crea una sfida per motivare il team.';

  @override
  String get groupDetailCreator => 'Creatore';

  @override
  String get groupDetailInvite => 'Invita';

  @override
  String get groupDetailInviteHint => 'Invita amici con il codice invito.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Dal $date';
  }

  @override
  String get groupDetailLeaderboard => 'Classifica';

  @override
  String get groupDetailLeaderboardEmpty =>
      'La classifica del gruppo apparirà qui.';

  @override
  String get groupDetailLeave => 'Esci';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Sei sicuro di voler uscire da \"$name\"?\nPuoi rientrare in qualsiasi momento con il codice invito.';
  }

  @override
  String get groupDetailLeaveTitle => 'Esci dal Gruppo';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count membri';
  }

  @override
  String get groupDetailMembers => 'Membri';

  @override
  String get groupDetailMembersError => 'Errore nel caricamento dei membri';

  @override
  String get groupDetailNewChallenge => 'Nuova Sfida';

  @override
  String get groupDetailNoChallenges => 'Nessuna sfida attiva';

  @override
  String get groupDetailNoMembers => 'Nessun membro';

  @override
  String get groupDetailNoResults => 'Nessun risultato ancora';

  @override
  String get groupDetailTitle => 'Dettagli Gruppo';

  @override
  String get groupsCodeHint => 'es. ABC12345';

  @override
  String get groupsCodeLabel => 'Codice invito';

  @override
  String get groupsCreateGroup => 'Crea';

  @override
  String get groupsCreateNew => 'Nuovo Gruppo';

  @override
  String get groupsDescriptionLabel => 'Descrizione (facoltativo)';

  @override
  String get groupsEmptySubtitle =>
      'Crea un gruppo o unisciti a uno con un codice.';

  @override
  String get groupsEmptyTitle => 'Nessun gruppo ancora';

  @override
  String get groupsHaveCode => 'Hai un codice?';

  @override
  String groupsMemberCount(Object count) {
    return '$count membri';
  }

  @override
  String get groupsNameLabel => 'Nome del gruppo';

  @override
  String get groupsNewGroup => 'Nuovo Gruppo';

  @override
  String get gymActiveProgram => 'Programma Attivo';

  @override
  String get gymActiveWorkout => 'Allenamento Attivo';

  @override
  String get gymChooseTemplate => 'Scegli Modello';

  @override
  String gymDaysAgo(Object days) {
    return '${days}g fa';
  }

  @override
  String get gymEmptySubtitle =>
      'Inizia il primo allenamento per monitorare i progressi.';

  @override
  String get gymEmptyTitle => 'Nessun allenamento ancora';

  @override
  String get gymMyTemplates => 'I Miei Modelli';

  @override
  String get gymNameWorkout => 'Dai un nome al tuo allenamento';

  @override
  String get gymNoTemplates => 'Nessun modello salvato';

  @override
  String get gymStartNow => 'Inizia Ora';

  @override
  String get gymStartWorkout => 'Inizia Allenamento';

  @override
  String get gymToday => 'oggi';

  @override
  String gymWeeksAgo(Object weeks) {
    return '${weeks}sett fa';
  }

  @override
  String get gymYesterday => 'ieri';

  @override
  String get leaderboardInviteSubtitle =>
      'Invia inviti e sfide agli amici\nper scalare la classifica.';

  @override
  String get leaderboardInviteTitle => 'Invita amici a competere!';

  @override
  String get paywallAppStoreRating => '4,8 su App Store';

  @override
  String get quoteText_mens_sana => 'Mente sana in corpo sano';

  @override
  String get quoteSub_mens_sana => 'Il fondamento di una buona vita';

  @override
  String get quoteText_carpe_diem =>
      'Cogli l\'attimo, affidati il meno possibile al domani';

  @override
  String get quoteSub_carpe_diem => 'Approfitta di ogni momento';

  @override
  String get quoteText_per_aspera =>
      'Attraverso le difficoltà fino alle stelle';

  @override
  String get quoteSub_per_aspera => 'Le sfide ti rendono più forte';

  @override
  String get quoteText_veni_vidi_vici => 'Venni, vidi, vinsi';

  @override
  String get quoteSub_veni_vidi_vici => 'La vittoria appartiene ai determinati';

  @override
  String get quoteText_cibus_est_medicina =>
      'Fa\' che il cibo sia la tua medicina';

  @override
  String get quoteSub_cibus_est_medicina => 'E non avrai bisogno di medicine';

  @override
  String get quoteText_obstacles =>
      'L\'ostacolo sul cammino diventa il cammino';

  @override
  String get quoteSub_obstacles =>
      'L\'impedimento all\'azione fa avanzare l\'azione';

  @override
  String get quoteText_suffer_discipline =>
      'Scegli la tua sofferenza: disciplina o rimpianto';

  @override
  String get quoteSub_suffer_discipline =>
      'La disciplina pesa grammi, il rimpianto pesa tonnellate';

  @override
  String get quoteText_socrates_shame => 'Che vergogna invecchiare';

  @override
  String get quoteSub_socrates_shame =>
      'Senza vedere cosa può diventare il tuo corpo';

  @override
  String get quoteText_seneca_body => 'Non è che abbiamo poco tempo per vivere';

  @override
  String get quoteSub_seneca_body => 'Ma ne sprechiamo molto';

  @override
  String get quoteText_aristotle_habit =>
      'Noi siamo ciò che facciamo ripetutamente';

  @override
  String get quoteSub_aristotle_habit =>
      'L\'eccellenza non è un atto, ma un\'abitudine';

  @override
  String get quoteText_ali_impossible => 'Impossibile è solo un\'opinione';

  @override
  String get quoteSub_ali_impossible => 'È una sfida che ti fa crescere';

  @override
  String get quoteText_schwarzenegger =>
      'L\'ultima ripetizione è dove avviene la crescita';

  @override
  String get quoteSub_schwarzenegger =>
      'Le ripetizioni più dure sono quelle che contano';

  @override
  String get quoteText_jordan_fail =>
      'Ho fallito più di 9.000 volte nella mia carriera';

  @override
  String get quoteSub_jordan_fail => 'Per questo ho avuto successo';

  @override
  String get quoteText_nike => 'Il tuo corpo può fare quasi tutto';

  @override
  String get quoteSub_nike => 'È la tua mente che devi convincere';

  @override
  String get quoteText_bruce_lee =>
      'Non temo l\'uomo che ha praticato 10.000 calci';

  @override
  String get quoteSub_bruce_lee =>
      'Temo l\'uomo che ha praticato un calcio 10.000 volte';

  @override
  String get quoteText_gutta_cavat => 'La goccia scava la pietra';

  @override
  String get quoteSub_gutta_cavat => 'Non con la forza, ma con la costanza';

  @override
  String get quoteText_labor_omnia_vincit => 'Il duro lavoro vince su tutto';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Lo sforzo costante supera ogni ostacolo';

  @override
  String get quoteText_consistency => 'Non importa quanto vai piano';

  @override
  String get quoteSub_consistency => 'Purché non ti fermi';

  @override
  String get quoteText_mandela => 'Sembra sempre impossibile';

  @override
  String get quoteSub_mandela => 'Finché non viene fatto';

  @override
  String get quoteText_churchill =>
      'Il successo non è definitivo, il fallimento non è fatale';

  @override
  String get quoteSub_churchill => 'Ciò che conta è il coraggio di continuare';

  @override
  String get quoteText_da_vinci => 'La semplicità è la raffinatezza suprema';

  @override
  String get quoteSub_da_vinci => 'Mangia semplice, vivi bene';

  @override
  String get quoteText_gandhi_health => 'La salute è la vera ricchezza';

  @override
  String get quoteSub_gandhi_health => 'Non pezzi d\'oro e d\'argento';

  @override
  String get quoteText_water_life =>
      'L\'acqua è la forza motrice di tutta la natura';

  @override
  String get quoteSub_water_life =>
      'Ogni bicchiere ti avvicina all\'equilibrio';

  @override
  String get quoteText_sleep_power => 'Il sonno è la migliore medicina';

  @override
  String get quoteSub_sleep_power => 'Un corpo riposato è un corpo forte';

  @override
  String get quoteText_beginning => 'L\'inizio è la metà di tutto';

  @override
  String get quoteSub_beginning =>
      'Il passo più difficile è il primo — lo hai già fatto';

  @override
  String get workoutTitle => 'Allenati';

  @override
  String get workoutSelectProgram => 'Seleziona programma';

  @override
  String get workoutContinueWhereLeft => 'Continua da dove avevi lasciato';

  @override
  String get workoutExercisesIncluded => 'Esercizi inclusi';

  @override
  String get workoutStartWorkout => 'Inizia allenamento';

  @override
  String get workoutCustomize => 'Personalizza';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min stimati';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count esercizi';
  }

  @override
  String get workoutPause => 'Pausa';

  @override
  String get workoutSkipRest => 'Salta pausa';

  @override
  String get workoutFinishBtn => 'Termina';

  @override
  String get workoutCompleteTitle => 'Allenamento completato!';

  @override
  String get workoutExercises => 'Esercizi';

  @override
  String get workoutSets => 'Serie';

  @override
  String get workoutVolume => 'Volume';

  @override
  String get workoutCalories => 'Calorie';

  @override
  String get workoutSave => 'Salva allenamento';

  @override
  String get workoutReview => 'Rivedi';

  @override
  String get workoutAddSet => 'Aggiungi serie';

  @override
  String get workoutSetLabel => 'SERIE';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'RIP';

  @override
  String get workoutDurationLabel => 'DURATA';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Serie incomplete';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Hai ancora $count serie. Terminare comunque?';
  }

  @override
  String get workoutCancel => 'Annulla';

  @override
  String get workoutDiscardTitle => 'Abbandonare l\'allenamento?';

  @override
  String get workoutDiscardMessage => 'Tutti i progressi andranno persi.';

  @override
  String get workoutContinue => 'Continua';

  @override
  String get workoutDiscard => 'Abbandona';

  @override
  String get workoutChooseFirst => 'Scegli il tuo primo allenamento';

  @override
  String workoutMinutes(int min) {
    return '$min minuti';
  }

  @override
  String get workoutChest => 'Petto';

  @override
  String get workoutBack => 'Schiena';

  @override
  String get workoutLegs => 'Gambe';

  @override
  String get workoutShoulders => 'Spalle';

  @override
  String get workoutArms => 'Braccia';

  @override
  String get workoutFullBody => 'Tutto il corpo';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Personalizzato';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Crea il tuo';

  @override
  String workoutWorkoutName(String name) {
    return 'Allenamento $name';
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
  String get sourcesTitle => 'Fonti scientifiche';

  @override
  String get sourcesCategoryCalories => 'Calorie e metabolismo';

  @override
  String get sourcesCategoryMacros => 'Macronutrienti';

  @override
  String get sourcesCategoryBmi => 'Indice di Massa Corporea';

  @override
  String get sourcesCategoryLongevity => 'Punteggio di longevità';

  @override
  String get sourcesCaloriesDesc =>
      'Equazione standard per il calcolo del Metabolismo Basale (MB), utilizzata da Calora Ai per stimare il fabbisogno calorico giornaliero.';

  @override
  String get sourcesMacrosDesc =>
      'Intervalli AMDR stabiliti dall\'Institute of Medicine, utilizzati per calcolare gli obiettivi di proteine, carboidrati e grassi.';

  @override
  String get sourcesBmiDesc =>
      'Classificazione dell\'IMC utilizzata dall\'OMS per le categorie sottopeso, normopeso, sovrappeso e obesità.';

  @override
  String get sourcesLongevityTitle => 'Avvertenza — Indicatore stimato';

  @override
  String get sourcesLongevityDesc =>
      'Il punteggio di longevità visualizzato in Calora Ai è un indicatore stimato basato su IMC, attività fisica e obiettivi nutrizionali. Non rappresenta una diagnosi medica e non sostituisce la consulenza di un medico.';

  @override
  String get planCitationsHeading => 'Base scientifica';

  @override
  String get planCitationCalories =>
      '• Calorie: equazione Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutrienti: intervalli AMDR (NIH)';

  @override
  String get planCitationBmi => '• IMC: classificazione OMS';

  @override
  String get planCitationLongevityDisclaimer =>
      'Il punteggio di longevità è un indicatore stimato, non una diagnosi medica. Consulta un medico per consigli personalizzati.';

  @override
  String get planCitationViewAll => 'Vedi tutte le fonti →';

  @override
  String get restorePurchasesTitle => 'Ripristina acquisti';

  @override
  String get restoreSuccess => 'Acquisti ripristinati con successo!';

  @override
  String get restoreNoneFound => 'Nessun acquisto precedente trovato.';
}
