// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTagline => 'Bien manger. Vivre longtemps.';

  @override
  String get navHome => 'Accueil';

  @override
  String get navRecipes => 'Recettes';

  @override
  String get navWellness => 'Bien-être';

  @override
  String get navProfile => 'Profil';

  @override
  String get authTagline => 'Bien manger. Vivre longtemps.';

  @override
  String get authEmailHint => 'Entrez votre adresse e-mail';

  @override
  String get authEmailInvalid => 'Adresse e-mail invalide';

  @override
  String get authPasswordHint => 'Entrez votre mot de passe';

  @override
  String get authPasswordMinLength =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authSignUp => 'Créer un compte';

  @override
  String get authNoAccount => 'Vous n\'avez pas de compte ? Créez-en un';

  @override
  String get authHasAccount => 'Vous avez déjà un compte ? Connectez-vous';

  @override
  String get onboardingWelcomeTitle => 'Bien manger. Vivre longtemps.';

  @override
  String get onboardingStartJourney => 'Commencer le voyage';

  @override
  String get onboardingTellUsAboutYou => 'Parlez-nous de vous';

  @override
  String get onboardingPersonalizeDesc =>
      'Nous avons besoin de quelques détails pour personnaliser votre plan.';

  @override
  String get onboardingFirstName => 'Prénom';

  @override
  String get onboardingFirstNameHint => 'Comment vous appelez-vous ?';

  @override
  String get onboardingSex => 'Sexe';

  @override
  String get onboardingSexMale => 'Homme';

  @override
  String get onboardingSexFemale => 'Femme';

  @override
  String get onboardingAge => 'Âge';

  @override
  String get onboardingWeightKg => 'Poids (kg)';

  @override
  String get onboardingHeightCm => 'Taille (cm)';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingGoalTitle => 'Quel est votre objectif ?';

  @override
  String get onboardingActivityTitle => 'Quel est votre niveau d\'activité ?';

  @override
  String get onboardingDailyPlan => 'Votre plan quotidien';

  @override
  String get onboardingKcalPerDay => 'kcal / jour';

  @override
  String get onboardingProtein => 'Protéines';

  @override
  String get onboardingCarbs => 'Glucides';

  @override
  String get onboardingFat => 'Lipides';

  @override
  String get onboardingLetsStart => 'C\'est parti !';

  @override
  String get goalLoseWeight => 'Perdre du poids';

  @override
  String get goalMaintain => 'Maintenir';

  @override
  String get goalMuscle => 'Prendre du muscle';

  @override
  String get goalRemodel => 'Recomposition corporelle';

  @override
  String get goalLongevity => 'Longévité';

  @override
  String get goalPerformance => 'Performance';

  @override
  String get activitySedentary => 'Sédentaire';

  @override
  String get activitySedentaryDesc => 'Bureau, voiture, canapé. Je l\'avoue.';

  @override
  String get activityLightlyActive => 'Légèrement actif';

  @override
  String get activityLightlyActiveDesc =>
      'Petites promenades, mouvements quotidiens légers.';

  @override
  String get activityModeratelyActive => 'Modérément actif';

  @override
  String get activityModeratelyActiveDesc => 'Exercice 3 à 5 fois par semaine.';

  @override
  String get activityVeryActive => 'Très actif';

  @override
  String get activityVeryActiveDesc =>
      'Entraînements intenses presque quotidiens.';

  @override
  String get activityAthlete => 'Athlète';

  @override
  String get activityAthleteDesc => 'Entraînement de performance quotidien.';

  @override
  String get greetingMorning => 'Bonjour';

  @override
  String get greetingAfternoon => 'Bon après-midi';

  @override
  String get greetingEvening => 'Bonsoir';

  @override
  String get mealTypeBreakfast => 'Petit-déjeuner';

  @override
  String get mealTypeLunch => 'Déjeuner';

  @override
  String get mealTypeDinner => 'Dîner';

  @override
  String get mealTypeSnack => 'Collation';

  @override
  String get homeCaloriesConsumed => 'kcal consommées';

  @override
  String homeRemainingCalories(int count) {
    return '$count restantes';
  }

  @override
  String get homeTodaysMeals => 'Repas du jour';

  @override
  String get homeAdd => 'Ajouter';

  @override
  String get homePhotographFirstMeal => 'Photographiez votre premier repas';

  @override
  String get homeScanFood => 'Scannez votre nourriture';

  @override
  String get homeDeleteMealTitle => 'Supprimer le repas ?';

  @override
  String get homeDeleteMealConfirm => 'Cette action est irréversible.';

  @override
  String get homeLoadingMealsError => 'Erreur lors du chargement des repas.';

  @override
  String get waterTitle => 'Eau';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target verres';
  }

  @override
  String get macroProtein => 'Protéines';

  @override
  String get macroCarbs => 'Glucides';

  @override
  String get macroFat => 'Lipides';

  @override
  String get cameraAddMeal => 'Ajouter un repas';

  @override
  String get cameraPhotoOrGallery =>
      'Prenez une photo ou choisissez une image de votre repas';

  @override
  String get cameraPhotograph => 'Prendre une photo';

  @override
  String get cameraOpenCamera => 'Ouvrir l\'appareil photo';

  @override
  String get cameraChooseGallery => 'Choisir dans la galerie';

  @override
  String get cameraSelectExisting => 'Sélectionner une photo existante';

  @override
  String get cameraAnalyzing => 'Calora Ai analyse...';

  @override
  String get cameraIdentifying => 'Identification des aliments...';

  @override
  String get cameraCalculating => 'Calcul des nutriments...';

  @override
  String get cameraAnalysisError => 'Erreur d\'analyse :';

  @override
  String get analysisKilocalories => 'kilocalories';

  @override
  String get analysisProtein => 'Protéines';

  @override
  String get analysisCarbs => 'Glucides';

  @override
  String get analysisFat => 'Lipides';

  @override
  String get analysisTipTitle => 'Conseil Calora Ai';

  @override
  String get analysisMealType => 'Type de repas';

  @override
  String get analysisAddToJournal => 'Ajouter au journal';

  @override
  String get analysisMealAdded => 'Repas ajouté avec succès !';

  @override
  String get analysisModify => 'Modifier';

  @override
  String get analysisRetakePhoto => 'Reprendre la photo';

  @override
  String get analysisUserNotAuth => 'Utilisateur non authentifié';

  @override
  String get recipesTitle => 'Recettes';

  @override
  String get recipesSearchPlaceholder => 'Rechercher des recettes...';

  @override
  String get recipesCategoryAll => 'Tout';

  @override
  String get recipesCategoryBreakfast => 'Petit-déjeuner';

  @override
  String get recipesCategoryLunch => 'Déjeuner';

  @override
  String get recipesCategoryDinner => 'Dîner';

  @override
  String get recipesCategorySnack => 'Collation';

  @override
  String get recipesCategoryQuick => 'Rapide';

  @override
  String get recipesCategoryVegetarian => 'Végétarien';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Aucune recette trouvée';

  @override
  String get recipeNutritionPerServing => 'Valeurs nutritionnelles par portion';

  @override
  String get recipeIngredients => 'Ingrédients';

  @override
  String get recipePreparationSteps => 'Étapes de préparation';

  @override
  String get recipeServing => 'portion';

  @override
  String get recipeServings => 'portions';

  @override
  String get recipeAddToJournalToday => 'Ajouter au journal du jour';

  @override
  String get recipeAddedToJournal => 'Ajouté au journal du jour !';

  @override
  String get recipeMustBeAuth => 'Vous devez être connecté';

  @override
  String get recipeAddedFromCollection =>
      'Recette ajoutée depuis la collection Calora Ai.';

  @override
  String get addRecipeTitle => 'Ajouter une recette';

  @override
  String get addRecipeQuote => 'Nous ne sommes pas nés pour nous seuls';

  @override
  String get addRecipeRecipeName => 'Titre';

  @override
  String get addRecipeRecipeNameHint => 'Nom de la recette';

  @override
  String get addRecipePhoto => 'Photo';

  @override
  String get addRecipeChoosePhoto => 'Choisir une photo';

  @override
  String get addRecipeChangePhoto => 'Changer la photo';

  @override
  String get addRecipeIngredients => 'Ingrédients';

  @override
  String get addRecipeIngredient => 'Ingrédient';

  @override
  String get addRecipeQuantity => 'Quantité';

  @override
  String get addRecipeAddIngredient => 'Ajouter un ingrédient';

  @override
  String get addRecipeSteps => 'Étapes de préparation';

  @override
  String get addRecipeDescribeStep => 'Décrivez l\'étape...';

  @override
  String get addRecipeAddStep => 'Ajouter une étape';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Temps de préparation (min)';

  @override
  String get addRecipeServingsCount => 'Portions';

  @override
  String get addRecipeCaloriesPerServing => 'Calories par portion';

  @override
  String get addRecipeMacrosPerServing => 'Macros par portion';

  @override
  String get addRecipeProteinG => 'Protéines (g)';

  @override
  String get addRecipeCarbsG => 'Glucides (g)';

  @override
  String get addRecipeFatG => 'Lipides (g)';

  @override
  String get addRecipeCategory => 'Catégorie';

  @override
  String get addRecipeSave => 'Enregistrer la recette';

  @override
  String get addRecipeSuccess => 'Recette ajoutée avec succès !';

  @override
  String get addRecipeError => 'Erreur lors de la sauvegarde. Réessaie.';

  @override
  String get addRecipeAtLeastOneIngredient => 'Ajoutez au moins un ingrédient.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Ajoutez au moins une étape de préparation.';

  @override
  String get addRecipeEnterTitle => 'Entrez un titre';

  @override
  String get addRecipeRequired => 'Obligatoire';

  @override
  String get wellnessExercisesForYou => 'Exercices pour vous';

  @override
  String get wellnessLongevityTips => 'Conseils pour une longue vie';

  @override
  String get wellnessLongevityScore => 'Votre score de longévité';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calculé à partir de la régularité, de l\'adhérence calorique et des exercices';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count jours consécutifs';
  }

  @override
  String get wellnessBodyRemodeling => 'Recomposition corporelle';

  @override
  String get wellnessRecommendedExercises => 'Exercices recommandés';

  @override
  String get wellnessRomeNotBuilt => 'Rome ne s\'est pas faite en un jour';

  @override
  String get exerciseStretchingName => 'Étirements matinaux';

  @override
  String get exerciseStretchingDesc =>
      '10 minutes d\'étirements pour la souplesse et l\'énergie.';

  @override
  String get exerciseSquatsName => 'Squats';

  @override
  String get exerciseSquatsDesc =>
      '3 séries × 15 répétitions. La base d\'un corps solide.';

  @override
  String get exerciseGluteBridgeName => 'Pont fessier';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 séries × 20 répétitions. Excellent pour la recomposition corporelle.';

  @override
  String get exercisePlankName => 'Gainage';

  @override
  String get exercisePlankDesc =>
      '3 × 45 secondes. Un tronc solide = une posture élégante.';

  @override
  String get exercisePostMealWalkName => 'Marche après le repas';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minutes de marche légère. Réduit la glycémie de 30 %.';

  @override
  String get exerciseBreathingName => 'Respiration 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Inspirez 4s, retenez 7s, expirez 8s. Réduit le stress.';

  @override
  String get tipHydrationTitle => 'Hydratation matinale';

  @override
  String get tipHydrationDesc =>
      'Un verre d\'eau le matin active votre métabolisme.';

  @override
  String get tipHarvardPlateTitle => 'Assiette de Harvard';

  @override
  String get tipHarvardPlateDesc =>
      '½ légumes, ¼ protéines, ¼ céréales complètes.';

  @override
  String get tipPostMealWalkTitle => 'Marche après le repas';

  @override
  String get tipPostMealWalkDesc =>
      '15 minutes de marche réduisent la glycémie de 30 %.';

  @override
  String get tipSleepTitle => 'Dormir 7-8h';

  @override
  String get tipSleepDesc =>
      'Un sommeil de qualité est le fondement de la santé.';

  @override
  String get tipOmega3Title => 'Oméga-3';

  @override
  String get tipOmega3Desc => 'Poisson gras 2 à 3 fois par semaine.';

  @override
  String get tipStressTitle => 'Stress et cortisol';

  @override
  String get tipStressDesc =>
      'La méditation réduit le cortisol et l\'inflammation.';

  @override
  String get tipEatRainbowTitle => 'Mangez l\'arc-en-ciel';

  @override
  String get tipEatRainbowDesc =>
      'Plus vos assiettes sont colorées, plus elles sont saines.';

  @override
  String get tipMuscleTitle => 'Muscle = longévité';

  @override
  String get tipMuscleDesc =>
      'La masse musculaire est le meilleur indicateur de longévité.';

  @override
  String get tipSocialTitle => 'Liens sociaux';

  @override
  String get tipSocialDesc =>
      'Des relations sociales saines augmentent l\'espérance de vie.';

  @override
  String get tipHydrationStudy =>
      'Une hydratation adéquate est essentielle pour le métabolisme, la régulation de la température corporelle et le fonctionnement des organes. Même une déshydratation légère peut altérer les performances cognitives et physiques.';

  @override
  String get tipHarvardPlateStudy =>
      'Un régime riche en légumes (moitié de l\'assiette), céréales complètes et protéines maigres réduit le risque de maladies chroniques jusqu\'à 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Seulement 2-5 minutes de marche légère après les repas réduit significativement les pics de glycémie.';

  @override
  String get tipSleepStudy =>
      'Méta-analyse de 1,3 million de participants : dormir 7-8 heures est associé au plus faible risque de mortalité.';

  @override
  String get tipOmega3Study =>
      'La consommation régulière d\'acides gras oméga-3 provenant du poisson réduit la mortalité cardiovasculaire de 8%.';

  @override
  String get tipStressStudy =>
      'Revue systématique montrant que la méditation de pleine conscience réduit significativement les niveaux de cortisol.';

  @override
  String get tipEatRainbowStudy =>
      'Consommer 5 portions variées de fruits et légumes par jour a été associé à une mortalité globale inférieure de 13%.';

  @override
  String get tipMuscleStudy =>
      'La force de préhension est un prédicteur de mortalité plus puissant que la pression artérielle systolique.';

  @override
  String get tipSocialStudy =>
      'Méta-analyse de 308 849 participants : les relations sociales fortes augmentent les chances de survie de 50%.';

  @override
  String get wellnessTapToReadStudy => 'Appuie pour lire l\'étude';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Étude par $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Lire l\'étude complète';

  @override
  String get profileActiveDays => 'Jours actifs';

  @override
  String get profileMealsLogged => 'Repas enregistrés';

  @override
  String get profileAverageCalories => 'Calories moy.';

  @override
  String get profileAchievements => 'Réalisations';

  @override
  String get profileBadgeFirstStep => 'Premier pas';

  @override
  String get profileBadge7Days => '7 jours consécutifs';

  @override
  String get profileBadge30Days => '30 jours';

  @override
  String get profileBadge50Meals => '50 repas enregistrés';

  @override
  String get profileBadgeFirstRecipe => 'Première recette';

  @override
  String get profileBadge100Days => '100 jours';

  @override
  String get profileYourWeight => 'Votre poids';

  @override
  String get profileNoRecordYet => 'Aucun enregistrement pour le moment';

  @override
  String get profileAddWeight => 'Ajouter le poids';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Enregistrer';

  @override
  String get profileWeeklyCalories => 'Calories hebdomadaires';

  @override
  String get profileSettings => 'Paramètres';

  @override
  String get profileDarkMode => 'Mode sombre';

  @override
  String get profileDarkModeAutomatic =>
      'Change automatiquement avec le système';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileUnits => 'Unités';

  @override
  String get profileMetric => 'Métrique';

  @override
  String get profileSignOut => 'Se déconnecter';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonError => 'Erreur';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonMeal => 'Repas';

  @override
  String get commonExcellentChoice => 'Excellent choix !';

  @override
  String get proverbMensSana => 'Un esprit sain dans un corps sain';

  @override
  String get proverbNullaDies => 'Nul jour sans progrès';

  @override
  String get proverbGuttaCavat =>
      'La goutte creuse la pierre, la constance bat l\'intensité';

  @override
  String get proverbFestinaLente =>
      'Hâtez-vous lentement, les résultats viennent progressivement';

  @override
  String get proverbFaberEst => 'Chacun est l\'architecte de son propre destin';

  @override
  String get proverbPerAspera => 'Par les épreuves jusqu\'aux étoiles';

  @override
  String get proverbInMedio => 'La vertu se trouve dans l\'équilibre';

  @override
  String get proverbOmulSfinteste => 'Vous donnez de la valeur à vos habitudes';

  @override
  String get proverbGrijaDeAzi =>
      'Le soin d\'aujourd\'hui prévient les dommages de demain';

  @override
  String get proverbCineSeScola =>
      'L\'avenir appartient à ceux qui se lèvent tôt';

  @override
  String get proverbPicaturaMica => 'La petite goutte creuse la grande pierre';

  @override
  String get cameraAddFood => 'Ajouter un aliment';

  @override
  String get cameraAddFoodDesc => 'Choisissez comment ajouter';

  @override
  String get cameraScanFood => 'Scanner un aliment';

  @override
  String get cameraScanFoodDesc =>
      'Prenez une photo ou choisissez dans la galerie';

  @override
  String get cameraScanBarcode => 'Code-barres';

  @override
  String get cameraScanBarcodeDesc => 'Scanner le code-barres du produit';

  @override
  String get cameraScanLabel => 'Étiquette nutritionnelle';

  @override
  String get cameraScanLabelDesc => 'Prenez une photo de l\'étiquette';

  @override
  String get cameraManualEntry => 'Saisie manuelle';

  @override
  String get cameraManualEntryDesc => 'Entrez les valeurs nutritionnelles';

  @override
  String get cameraScanFridge => 'Scanner le frigo';

  @override
  String get cameraScanFridgeDesc =>
      'Découvrez des recettes à partir des ingrédients';

  @override
  String get manualEntryTitle => 'Ajouter manuellement';

  @override
  String get manualEntryFoodName => 'Nom de l\'aliment';

  @override
  String get manualEntryFoodNameHint => 'p. ex. Blanc de poulet';

  @override
  String get manualEntryEstimate => 'Estimer avec l\'IA';

  @override
  String get manualEntryEstimating => 'Estimation en cours...';

  @override
  String get manualEntryEstimated => 'Valeurs estimées par l\'IA';

  @override
  String get manualEntryOrManual => 'ou remplir manuellement';

  @override
  String get manualEntryCalories => 'Calories (kcal)';

  @override
  String get manualEntryProtein => 'Protéines (g)';

  @override
  String get manualEntryCarbs => 'Glucides (g)';

  @override
  String get manualEntryFat => 'Lipides (g)';

  @override
  String get manualEntryQuantity => 'Quantité';

  @override
  String get manualEntryQuantityHint => 'p. ex. 200 g, 1 pièce';

  @override
  String get manualEntryAdd => 'Ajouter au journal';

  @override
  String get manualEntrySuccess => 'Aliment ajouté avec succès !';

  @override
  String get manualEntryRequiredField => 'Champ obligatoire';

  @override
  String get manualEntryInvalidNumber => 'Entre un nombre valide';

  @override
  String get manualEntryNegativeError => 'Ne peut pas être négatif';

  @override
  String get manualEntryHighCalorieWarning => 'Plus de 2000 kcal par repas';

  @override
  String get wellnessScoreStreak => 'Série';

  @override
  String get wellnessScoreExercises => 'Exercices';

  @override
  String get wellnessScoreNutrition => 'Nutrition';

  @override
  String get wellnessScoreConsistency => 'Régularité';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points points';
  }

  @override
  String get wellnessProfileError => 'Erreur lors du chargement du profil.';

  @override
  String get barcodeTitle => 'Scanner le code-barres';

  @override
  String get barcodePointCamera => 'Dirigez la caméra vers un code-barres';

  @override
  String get barcodeProductNotFound => 'Produit non trouvé';

  @override
  String get barcodeProductNotFoundDesc =>
      'Ce produit n\'est pas dans la base de données';

  @override
  String get barcodeTryAgain => 'Réessayer';

  @override
  String get barcodeAddToJournal => 'Ajouter au journal';

  @override
  String get barcodeNutritionPer100g => 'Valeurs nutritionnelles pour 100 g';

  @override
  String get barcodeServingSize => 'Taille de la portion';

  @override
  String get barcodeNoNutrition =>
      'Informations nutritionnelles non disponibles';

  @override
  String get barcodeProductAdded => 'Produit ajouté avec succès !';

  @override
  String get barcodeServings => 'Portions';

  @override
  String get labelScanTitle => 'Scanner l\'étiquette';

  @override
  String get labelScanDesc => 'Prenez une photo de l\'étiquette nutritionnelle';

  @override
  String get labelAnalyzing => 'Lecture de l\'étiquette nutritionnelle...';

  @override
  String get fridgeScanTitle => 'Scanner le frigo';

  @override
  String get fridgeScanDesc => 'Prenez une photo du contenu de votre frigo';

  @override
  String get fridgeAnalyzing => 'Analyse du contenu du frigo...';

  @override
  String get fridgeIdentifying => 'Identification des ingrédients...';

  @override
  String get fridgeFindingRecipes => 'Recherche de recettes correspondantes...';

  @override
  String get fridgeIngredientsFound => 'Ingrédients trouvés';

  @override
  String get fridgeSuggestedRecipes => 'Recettes suggérées';

  @override
  String get fridgeNoRecipesFound => 'Aucune recette correspondante trouvée';

  @override
  String get fridgeCookThis => 'Cuisiner';

  @override
  String fridgeServings(int count) {
    return '$count portions';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Choisir la langue';

  @override
  String get languageSelectionContinue => 'Continuer';

  @override
  String get recipeCatBreakfast => 'Petit-déjeuner';

  @override
  String get recipeCatLunch => 'Déjeuner';

  @override
  String get recipeCatDinner => 'Dîner';

  @override
  String get recipeCatSnack => 'Collation';

  @override
  String get recipeByAuthor => 'par';

  @override
  String get recipeDetailError => 'Erreur';

  @override
  String get recipeTitle_local_1 => 'Omelette aux Légumes';

  @override
  String get recipeCat_local_1 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_1_0 => 'Œufs';

  @override
  String get recipeIngQty_local_1_0 => '3 pièces';

  @override
  String get recipeIng_local_1_1 => 'Poivron rouge';

  @override
  String get recipeIngQty_local_1_1 => '½ pièce';

  @override
  String get recipeIng_local_1_2 => 'Tomates cerises';

  @override
  String get recipeIngQty_local_1_2 => '5 pièces';

  @override
  String get recipeIng_local_1_3 => 'Oignon vert';

  @override
  String get recipeIngQty_local_1_3 => '2 tiges';

  @override
  String get recipeIng_local_1_4 => 'Fromage feta';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_1_5 => '1 c. à s.';

  @override
  String get recipeIng_local_1_6 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_1_6 => 'selon goût';

  @override
  String get recipeStep_local_1_0 =>
      'Battez les œufs avec le sel et le poivre.';

  @override
  String get recipeStep_local_1_1 =>
      'Coupez le poivron et les tomates en dés, émincez l\'oignon.';

  @override
  String get recipeStep_local_1_2 =>
      'Faites chauffer l\'huile dans une poêle antiadhésive à feu moyen.';

  @override
  String get recipeStep_local_1_3 =>
      'Versez les œufs et laissez prendre 1 à 2 minutes.';

  @override
  String get recipeStep_local_1_4 =>
      'Ajoutez les légumes et la feta, pliez l\'omelette et poursuivez la cuisson 2 minutes.';

  @override
  String get recipeTitle_local_2 => 'Blanc de Poulet Grillé';

  @override
  String get recipeCat_local_2 => 'Déjeuner';

  @override
  String get recipeIng_local_2_0 => 'Blanc de poulet';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_2_1 => '1 c. à s.';

  @override
  String get recipeIng_local_2_2 => 'Ail';

  @override
  String get recipeIngQty_local_2_2 => '2 gousses';

  @override
  String get recipeIng_local_2_3 => 'Citron';

  @override
  String get recipeIngQty_local_2_3 => '½ pièce';

  @override
  String get recipeIng_local_2_4 => 'Origan séché';

  @override
  String get recipeIngQty_local_2_4 => '1 c. à c.';

  @override
  String get recipeIng_local_2_5 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_2_5 => 'selon goût';

  @override
  String get recipeIng_local_2_6 => 'Mesclun';

  @override
  String get recipeIngQty_local_2_6 => 'pour servir';

  @override
  String get recipeStep_local_2_0 =>
      'Faites mariner le poulet avec l\'huile, l\'ail, le citron, l\'origan, le sel et le poivre pendant 10 minutes.';

  @override
  String get recipeStep_local_2_1 => 'Préchauffez le gril à feu vif.';

  @override
  String get recipeStep_local_2_2 =>
      'Faites cuire 5 à 6 minutes de chaque côté.';

  @override
  String get recipeStep_local_2_3 => 'Laissez reposer 3 minutes.';

  @override
  String get recipeStep_local_2_4 =>
      'Servez émincé sur le mesclun avec du citron.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_3_0 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Lait d\'amande';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Yaourt grec';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Graines de chia';

  @override
  String get recipeIngQty_local_3_3 => '1 c. à s.';

  @override
  String get recipeIng_local_3_4 => 'Miel';

  @override
  String get recipeIngQty_local_3_4 => '1 c. à c.';

  @override
  String get recipeIng_local_3_5 => 'Fruits rouges mélangés';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banane';

  @override
  String get recipeIngQty_local_3_6 => '½ pièce';

  @override
  String get recipeStep_local_3_0 =>
      'Mélangez les flocons d\'avoine, le lait, le yaourt et les graines de chia dans un bocal.';

  @override
  String get recipeStep_local_3_1 => 'Ajoutez le miel et remuez.';

  @override
  String get recipeStep_local_3_2 =>
      'Couvrez et réfrigérez toute la nuit (minimum 6 heures).';

  @override
  String get recipeStep_local_3_3 =>
      'Le matin, garnissez de rondelles de banane et de fruits rouges.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_4_0 => 'Banane surgelée';

  @override
  String get recipeIngQty_local_4_0 => '1 pièce';

  @override
  String get recipeIng_local_4_1 => 'Fruits rouges surgelés';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Lait de coco';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Graines de lin';

  @override
  String get recipeIngQty_local_4_4 => '1 c. à c.';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ pièce';

  @override
  String get recipeStep_local_4_0 =>
      'Mixez la banane, les fruits rouges et le lait de coco jusqu\'à obtenir une texture épaisse.';

  @override
  String get recipeStep_local_4_1 => 'Versez dans un bol.';

  @override
  String get recipeStep_local_4_2 =>
      'Garnissez de granola, de kiwi et de graines de lin.';

  @override
  String get recipeTitle_local_5 => 'Toast à l\'Avocat';

  @override
  String get recipeCat_local_5 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_5_0 => 'Pain complet';

  @override
  String get recipeIngQty_local_5_0 => '2 tranches';

  @override
  String get recipeIng_local_5_1 => 'Avocat mûr';

  @override
  String get recipeIngQty_local_5_1 => '1 pièce';

  @override
  String get recipeIng_local_5_2 => 'Citron';

  @override
  String get recipeIngQty_local_5_2 => 'quelques gouttes';

  @override
  String get recipeIng_local_5_3 => 'Tomates cerises';

  @override
  String get recipeIngQty_local_5_3 => '4 pièces';

  @override
  String get recipeIng_local_5_4 => 'Piment en flocons';

  @override
  String get recipeIngQty_local_5_4 => 'optionnel';

  @override
  String get recipeIng_local_5_5 => 'Fleur de sel';

  @override
  String get recipeIngQty_local_5_5 => 'une pincée';

  @override
  String get recipeStep_local_5_0 => 'Faites griller le pain.';

  @override
  String get recipeStep_local_5_1 =>
      'Écrasez l\'avocat à la fourchette, ajoutez le citron et le sel.';

  @override
  String get recipeStep_local_5_2 => 'Étalez sur les toasts.';

  @override
  String get recipeStep_local_5_3 =>
      'Garnissez de tomates coupées en deux et de piment.';

  @override
  String get recipeTitle_local_6 => 'Salade Grecque';

  @override
  String get recipeCat_local_6 => 'Déjeuner';

  @override
  String get recipeIng_local_6_0 => 'Concombre';

  @override
  String get recipeIngQty_local_6_0 => '1 pièce';

  @override
  String get recipeIng_local_6_1 => 'Tomates';

  @override
  String get recipeIngQty_local_6_1 => '2 pièces';

  @override
  String get recipeIng_local_6_2 => 'Poivron vert';

  @override
  String get recipeIngQty_local_6_2 => '1 pièce';

  @override
  String get recipeIng_local_6_3 => 'Oignon rouge';

  @override
  String get recipeIngQty_local_6_3 => '½ pièce';

  @override
  String get recipeIng_local_6_4 => 'Olives de Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Feta';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Huile d\'olive extra vierge';

  @override
  String get recipeIngQty_local_6_6 => '2 c. à s.';

  @override
  String get recipeIng_local_6_7 => 'Origan séché';

  @override
  String get recipeIngQty_local_6_7 => '½ c. à c.';

  @override
  String get recipeStep_local_6_0 =>
      'Coupez le concombre, les tomates et le poivron en morceaux.';

  @override
  String get recipeStep_local_6_1 => 'Émincez l\'oignon en fines demi-lunes.';

  @override
  String get recipeStep_local_6_2 =>
      'Mélangez le tout dans un saladier avec les olives.';

  @override
  String get recipeStep_local_6_3 => 'Ajoutez la feta par-dessus.';

  @override
  String get recipeStep_local_6_4 =>
      'Arrosez d\'huile d\'olive et saupoudrez d\'origan.';

  @override
  String get recipeTitle_local_7 => 'Pâtes au Thon';

  @override
  String get recipeCat_local_7 => 'Dîner';

  @override
  String get recipeIng_local_7_0 => 'Penne complètes';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Thon en conserve au naturel';

  @override
  String get recipeIngQty_local_7_1 => '1 boîte';

  @override
  String get recipeIng_local_7_2 => 'Tomates cerises';

  @override
  String get recipeIngQty_local_7_2 => '8 pièces';

  @override
  String get recipeIng_local_7_3 => 'Ail';

  @override
  String get recipeIngQty_local_7_3 => '2 gousses';

  @override
  String get recipeIng_local_7_4 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_7_4 => '1 c. à s.';

  @override
  String get recipeIng_local_7_5 => 'Basilic frais';

  @override
  String get recipeIngQty_local_7_5 => 'quelques feuilles';

  @override
  String get recipeIng_local_7_6 => 'Parmesan';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Faites cuire les pâtes, égouttez-les en réservant 50 ml d\'eau de cuisson.';

  @override
  String get recipeStep_local_7_1 =>
      'Faites revenir l\'ail dans l\'huile pendant 30 secondes.';

  @override
  String get recipeStep_local_7_2 =>
      'Ajoutez les tomates coupées en deux et faites cuire 3 à 4 minutes.';

  @override
  String get recipeStep_local_7_3 =>
      'Incorporez le thon égoutté et les pâtes avec l\'eau réservée.';

  @override
  String get recipeStep_local_7_4 => 'Servez avec le parmesan et le basilic.';

  @override
  String get recipeTitle_local_8 => 'Velouté de Tomates';

  @override
  String get recipeCat_local_8 => 'Déjeuner';

  @override
  String get recipeIng_local_8_0 => 'Tomates rôties en conserve';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Oignon';

  @override
  String get recipeIngQty_local_8_1 => '1 pièce';

  @override
  String get recipeIng_local_8_2 => 'Ail';

  @override
  String get recipeIngQty_local_8_2 => '3 gousses';

  @override
  String get recipeIng_local_8_3 => 'Bouillon de légumes';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Crème liquide';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_8_5 => '1 c. à s.';

  @override
  String get recipeIng_local_8_6 => 'Basilic séché';

  @override
  String get recipeIngQty_local_8_6 => '1 c. à c.';

  @override
  String get recipeIng_local_8_7 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_8_7 => 'selon goût';

  @override
  String get recipeStep_local_8_0 =>
      'Faites revenir l\'oignon et l\'ail dans l\'huile pendant 3 à 4 minutes.';

  @override
  String get recipeStep_local_8_1 =>
      'Ajoutez les tomates, le bouillon et le basilic, laissez mijoter 15 minutes.';

  @override
  String get recipeStep_local_8_2 => 'Mixez jusqu\'à obtenir un velouté lisse.';

  @override
  String get recipeStep_local_8_3 => 'Incorporez la crème et assaisonnez.';

  @override
  String get recipeStep_local_8_4 =>
      'Servez chaud avec un filet de crème et des croûtons.';

  @override
  String get recipeTitle_local_9 => 'Saumon Grillé';

  @override
  String get recipeCat_local_9 => 'Dîner';

  @override
  String get recipeIng_local_9_0 => 'Filet de saumon';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_9_1 => '1 c. à s.';

  @override
  String get recipeIng_local_9_2 => 'Citron';

  @override
  String get recipeIngQty_local_9_2 => '1 pièce';

  @override
  String get recipeIng_local_9_3 => 'Aneth frais';

  @override
  String get recipeIngQty_local_9_3 => '2 c. à s.';

  @override
  String get recipeIng_local_9_4 => 'Asperges';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_9_5 => 'selon goût';

  @override
  String get recipeStep_local_9_0 =>
      'Assaisonnez le saumon avec le sel, le poivre et le citron.';

  @override
  String get recipeStep_local_9_1 => 'Préchauffez le gril à feu vif.';

  @override
  String get recipeStep_local_9_2 =>
      'Grillez le saumon côté peau 4 minutes, retournez et poursuivez 3 minutes.';

  @override
  String get recipeStep_local_9_3 => 'Grillez les asperges 3 à 4 minutes.';

  @override
  String get recipeStep_local_9_4 =>
      'Servez le saumon sur les asperges avec l\'aneth et le citron.';

  @override
  String get recipeTitle_local_10 => 'Salade César';

  @override
  String get recipeCat_local_10 => 'Déjeuner';

  @override
  String get recipeIng_local_10_0 => 'Laitue romaine';

  @override
  String get recipeIngQty_local_10_0 => '1 grande';

  @override
  String get recipeIng_local_10_1 => 'Blanc de poulet grillé';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Croûtons';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Sauce César';

  @override
  String get recipeIngQty_local_10_4 => '2 c. à s.';

  @override
  String get recipeIng_local_10_5 => 'Citron';

  @override
  String get recipeIngQty_local_10_5 => 'quelques gouttes';

  @override
  String get recipeStep_local_10_0 => 'Lavez et déchirez la laitue.';

  @override
  String get recipeStep_local_10_1 => 'Émincez le poulet finement.';

  @override
  String get recipeStep_local_10_2 => 'Mélangez la laitue avec la sauce.';

  @override
  String get recipeStep_local_10_3 =>
      'Garnissez de poulet, de croûtons et de parmesan.';

  @override
  String get recipeStep_local_10_4 =>
      'Arrosez de citron et servez immédiatement.';

  @override
  String get recipeTitle_local_11 => 'Polenta au Fromage';

  @override
  String get recipeCat_local_11 => 'Dîner';

  @override
  String get recipeIng_local_11_0 => 'Semoule de maïs';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Eau';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Fromage telemea';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Crème aigre';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Beurre';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Sel';

  @override
  String get recipeIngQty_local_11_5 => '½ c. à c.';

  @override
  String get recipeStep_local_11_0 => 'Portez l\'eau salée à ébullition.';

  @override
  String get recipeStep_local_11_1 =>
      'Ajoutez progressivement la semoule de maïs en remuant.';

  @override
  String get recipeStep_local_11_2 =>
      'Faites cuire à feu doux pendant 20 minutes.';

  @override
  String get recipeStep_local_11_3 =>
      'Servez avec le fromage émietté, la crème et le beurre.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Déjeuner';

  @override
  String get recipeIng_local_12_0 => 'Riz complet';

  @override
  String get recipeIngQty_local_12_0 => '80 g sec';

  @override
  String get recipeIng_local_12_1 => 'Pois chiches en conserve';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocat';

  @override
  String get recipeIngQty_local_12_2 => '½ pièce';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Carotte';

  @override
  String get recipeIngQty_local_12_4 => '1 pièce';

  @override
  String get recipeIng_local_12_5 => 'Chou rouge';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Sauce tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 c. à s.';

  @override
  String get recipeIng_local_12_7 => 'Graines de sésame';

  @override
  String get recipeIngQty_local_12_7 => '1 c. à c.';

  @override
  String get recipeStep_local_12_0 => 'Faites cuire le riz.';

  @override
  String get recipeStep_local_12_1 =>
      'Râpez la carotte, coupez le chou en julienne et tranchez l\'avocat.';

  @override
  String get recipeStep_local_12_2 =>
      'Réchauffez les pois chiches avec du paprika et du sel pendant 3 minutes.';

  @override
  String get recipeStep_local_12_3 => 'Disposez le tout dans un bol.';

  @override
  String get recipeStep_local_12_4 =>
      'Arrosez de sauce tahini et parsemez de graines de sésame.';

  @override
  String get recipeTitle_local_13 => 'Pancakes Protéinés';

  @override
  String get recipeCat_local_13 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_13_0 => 'Banane mûre';

  @override
  String get recipeIngQty_local_13_0 => '1 pièce';

  @override
  String get recipeIng_local_13_1 => 'Œufs';

  @override
  String get recipeIngQty_local_13_1 => '2 pièces';

  @override
  String get recipeIng_local_13_2 => 'Whey protéine vanille';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bicarbonate de soude';

  @override
  String get recipeIngQty_local_13_4 => 'une pincée';

  @override
  String get recipeIng_local_13_5 => 'Fruits rouges mélangés';

  @override
  String get recipeIngQty_local_13_5 => 'pour garnir';

  @override
  String get recipeIng_local_13_6 => 'Sirop d\'érable';

  @override
  String get recipeIngQty_local_13_6 => '1 c. à c.';

  @override
  String get recipeStep_local_13_0 =>
      'Mixez la banane, les œufs, la protéine, les flocons d\'avoine et le bicarbonate jusqu\'à obtenir une pâte lisse.';

  @override
  String get recipeStep_local_13_1 =>
      'Faites chauffer une poêle antiadhésive à feu moyen-doux.';

  @override
  String get recipeStep_local_13_2 => 'Versez 2 c. à s. de pâte par pancake.';

  @override
  String get recipeStep_local_13_3 =>
      'Faites cuire 2 minutes (jusqu\'à l\'apparition de bulles), retournez et poursuivez 1 minute.';

  @override
  String get recipeStep_local_13_4 =>
      'Servez empilés avec les fruits rouges et le sirop d\'érable.';

  @override
  String get recipeTitle_local_14 => 'Wrap au Poulet';

  @override
  String get recipeCat_local_14 => 'Déjeuner';

  @override
  String get recipeIng_local_14_0 => 'Tortilla de blé complet';

  @override
  String get recipeIngQty_local_14_0 => '1 grande';

  @override
  String get recipeIng_local_14_1 => 'Blanc de poulet cuit';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Laitue iceberg';

  @override
  String get recipeIngQty_local_14_2 => '2 feuilles';

  @override
  String get recipeIng_local_14_3 => 'Tomates';

  @override
  String get recipeIngQty_local_14_3 => '½ pièce';

  @override
  String get recipeIng_local_14_4 => 'Yaourt grec';

  @override
  String get recipeIngQty_local_14_4 => '2 c. à s.';

  @override
  String get recipeIng_local_14_5 => 'Moutarde de Dijon';

  @override
  String get recipeIngQty_local_14_5 => '1 c. à c.';

  @override
  String get recipeIng_local_14_6 => 'Maïs en grains';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 => 'Mélangez le yaourt avec la moutarde.';

  @override
  String get recipeStep_local_14_1 => 'Étalez sur la tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Ajoutez la laitue, le poulet, les tomates et le maïs.';

  @override
  String get recipeStep_local_14_3 => 'Roulez bien serré.';

  @override
  String get recipeStep_local_14_4 => 'Coupez en diagonale et servez.';

  @override
  String get recipeTitle_local_15 => 'Bol de Quinoa';

  @override
  String get recipeCat_local_15 => 'Dîner';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g sec';

  @override
  String get recipeIng_local_15_1 => 'Patate douce';

  @override
  String get recipeIngQty_local_15_1 => '1 moyenne';

  @override
  String get recipeIng_local_15_2 => 'Épinards frais';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Pois chiches en conserve';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Tomates séchées';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_15_5 => '1 c. à s.';

  @override
  String get recipeIng_local_15_6 => 'Citron';

  @override
  String get recipeIngQty_local_15_6 => '½ pièce';

  @override
  String get recipeIng_local_15_7 => 'Graines de courge';

  @override
  String get recipeIngQty_local_15_7 => '1 c. à s.';

  @override
  String get recipeStep_local_15_0 =>
      'Faites cuire le quinoa pendant 15 minutes.';

  @override
  String get recipeStep_local_15_1 =>
      'Coupez la patate douce en dés et faites-la rôtir à 200 °C pendant 15 minutes avec l\'huile.';

  @override
  String get recipeStep_local_15_2 =>
      'Réchauffez les pois chiches avec du paprika.';

  @override
  String get recipeStep_local_15_3 => 'Disposez le tout dans un bol.';

  @override
  String get recipeStep_local_15_4 =>
      'Arrosez d\'huile d\'olive et de citron, parsemez de graines de courge.';

  @override
  String get profileBmi => 'IMC';

  @override
  String get profileBmiSubtitle => 'Indice de masse corporelle';

  @override
  String get profileBmiUnderweight => 'Insuffisance pondérale';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Surpoids';

  @override
  String get profileBmiObese => 'Obèse';

  @override
  String get homeLongevityScore => 'Score de longévité';

  @override
  String homeBiologicalAge(int age) {
    return 'Votre corps a $age ans';
  }

  @override
  String get homeLongevityMotivationHigh => 'Excellent ! Continuez comme ça !';

  @override
  String get homeLongevityMotivationMedium => 'Bons progrès, continuez !';

  @override
  String get homeLongevityMotivationLow => 'Chaque pas compte !';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Vous ajoutez $years ans à votre vie';
  }

  @override
  String homeStreakDays(int count) {
    return '$count jours';
  }

  @override
  String get profileBadge200Meals => '200 repas';

  @override
  String get profileBadge365Days => '365 jours';

  @override
  String get profileBadgeHealthyBmi => 'IMC sain';

  @override
  String get wellnessAiGuidance => 'Conseils personnalisés';

  @override
  String get aiGuidanceLowCalories =>
      'Vous n\'avez pas assez mangé aujourd\'hui. N\'oubliez pas de nourrir votre corps !';

  @override
  String get aiGuidanceHighCalories =>
      'Vous avez un peu dépassé l\'objectif. Demain est un nouveau jour !';

  @override
  String get aiGuidanceGoodCalories =>
      'Excellent ! Vous êtes sur la bonne voie avec les calories aujourd\'hui.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count jours consécutifs ! Vos habitudes construisent la longévité.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Tous les exercices terminés ! Votre score de longévité augmente.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Il vous reste des exercices à faire aujourd\'hui. Chaque mouvement compte !';

  @override
  String get aiGuidanceHydration =>
      'N\'oubliez pas l\'eau ! L\'hydratation est la clé de l\'énergie.';

  @override
  String get aiGuidanceWalk =>
      'Une marche de 15 min après manger réduit la glycémie de 30%.';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String get languageSelectionSubtitle =>
      'Vous pouvez changer ceci plus tard dans les paramètres';

  @override
  String get offlineBanner => 'Pas de connexion internet';

  @override
  String get onboardingDietaryTitle => 'Préférences alimentaires ?';

  @override
  String get onboardingDietarySubtitle =>
      'Nous adapterons les recettes et conseils pour vous';

  @override
  String get onboardingDietaryNone => 'Aucune restriction';

  @override
  String get onboardingDietaryVegetarian => 'Végétarien';

  @override
  String get onboardingDietaryVegan => 'Végan';

  @override
  String get onboardingDietaryPescatarian => 'Pescatarien';

  @override
  String get onboardingDietaryKeto => 'Kéto';

  @override
  String get onboardingDietaryPaleo => 'Paléo';

  @override
  String get onboardingWaterTitle => 'Objectif d\'eau quotidien';

  @override
  String get onboardingWaterSubtitle => 'Combien de verres d\'eau par jour ?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count verres';
  }

  @override
  String get onboardingMealsTitle => 'Repas par jour';

  @override
  String get onboardingMealsSubtitle =>
      'Combien de repas prenez-vous habituellement ?';

  @override
  String onboardingMealsCount(int count) {
    return '$count repas';
  }

  @override
  String get onboardingNotifTitle => 'Restez motivé';

  @override
  String get onboardingNotifSubtitle =>
      'Recevez des rappels doux pour les repas, l\'eau et les exercices';

  @override
  String get onboardingNotifEnable => 'Activer les notifications';

  @override
  String get onboardingNotifSkip => 'Peut-être plus tard';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Choux farcis)';

  @override
  String get recipeCat_local_16 => 'Dîner';

  @override
  String get recipeIng_local_16_0 => 'Feuilles de chou aigre';

  @override
  String get recipeIngQty_local_16_0 => '8 pièces';

  @override
  String get recipeIng_local_16_1 => 'Viande hachée mélangée';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Riz';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Oignon';

  @override
  String get recipeIngQty_local_16_3 => '1 pièce';

  @override
  String get recipeIng_local_16_4 => 'Concentré de tomates';

  @override
  String get recipeIngQty_local_16_4 => '2 c. à s.';

  @override
  String get recipeIng_local_16_5 => 'Crème aigre';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_16_6 => 'selon goût';

  @override
  String get recipeStep_local_16_0 =>
      'Préparez la farce en mélangeant la viande hachée avec le riz cuit, l\'oignon finement coupé, le sel et le poivre.';

  @override
  String get recipeStep_local_16_1 =>
      'Déposez une cuillerée de farce sur chaque feuille de chou et roulez fermement en repliant les extrémités.';

  @override
  String get recipeStep_local_16_2 =>
      'Disposez les rouleaux en couches dans une cocotte, en ajoutant le concentré de tomates dilué dans l\'eau entre les couches.';

  @override
  String get recipeStep_local_16_3 =>
      'Couvrez et laissez mijoter à feu doux pendant 2 heures, en vérifiant le niveau de liquide régulièrement.';

  @override
  String get recipeStep_local_16_4 =>
      'Servez chaud avec la crème aigre par-dessus.';

  @override
  String get recipeTitle_local_17 => 'Ciorba de Burta (Soupe de tripes)';

  @override
  String get recipeCat_local_17 => 'Déjeuner';

  @override
  String get recipeIng_local_17_0 => 'Tripes de bœuf';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Oignon';

  @override
  String get recipeIngQty_local_17_1 => '1 pièce';

  @override
  String get recipeIng_local_17_2 => 'Carotte';

  @override
  String get recipeIngQty_local_17_2 => '1 pièce';

  @override
  String get recipeIng_local_17_3 => 'Ail';

  @override
  String get recipeIngQty_local_17_3 => '4 gousses';

  @override
  String get recipeIng_local_17_4 => 'Crème aigre';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Jaunes d\'œufs';

  @override
  String get recipeIngQty_local_17_5 => '2 pièces';

  @override
  String get recipeIng_local_17_6 => 'Vinaigre';

  @override
  String get recipeIngQty_local_17_6 => '2 c. à s.';

  @override
  String get recipeIng_local_17_7 => 'Piments forts';

  @override
  String get recipeIngQty_local_17_7 => 'selon goût';

  @override
  String get recipeStep_local_17_0 =>
      'Faites bouillir les tripes nettoyées dans de l\'eau salée pendant 2 à 3 heures jusqu\'à ce qu\'elles soient tendres.';

  @override
  String get recipeStep_local_17_1 =>
      'Coupez les tripes cuites en fines lanières.';

  @override
  String get recipeStep_local_17_2 =>
      'Faites revenir l\'oignon coupé en dés et la carotte râpée, ajoutez au bouillon de tripes.';

  @override
  String get recipeStep_local_17_3 =>
      'Laissez mijoter 15 minutes, puis ajoutez les lanières de tripes.';

  @override
  String get recipeStep_local_17_4 =>
      'Mélangez les jaunes d\'œufs avec la crème aigre et le vinaigre, tempérez avec du bouillon chaud, puis incorporez à la soupe.';

  @override
  String get recipeStep_local_17_5 =>
      'Servez chaud avec des piments forts et du vinaigre supplémentaire à côté.';

  @override
  String get recipeTitle_local_18 => 'Ardei Umpluti (Poivrons farcis)';

  @override
  String get recipeCat_local_18 => 'Dîner';

  @override
  String get recipeIng_local_18_0 => 'Poivrons';

  @override
  String get recipeIngQty_local_18_0 => '4 pièces';

  @override
  String get recipeIng_local_18_1 => 'Mélange de viande hachée porc et bœuf';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Riz';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Oignon';

  @override
  String get recipeIngQty_local_18_3 => '1 pièce';

  @override
  String get recipeIng_local_18_4 => 'Tomates en conserve';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Crème aigre';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Persil frais';

  @override
  String get recipeIngQty_local_18_6 => 'une poignée';

  @override
  String get recipeStep_local_18_0 =>
      'Évidez les poivrons en retirant les graines et les membranes.';

  @override
  String get recipeStep_local_18_1 =>
      'Mélangez la viande hachée avec le riz cuit, l\'oignon coupé en dés, le persil haché, le sel et le poivre.';

  @override
  String get recipeStep_local_18_2 =>
      'Farcissez chaque poivron avec la préparation et placez-les debout dans une cocotte.';

  @override
  String get recipeStep_local_18_3 =>
      'Versez les tomates en conserve sur les poivrons, ajoutez de l\'eau à mi-hauteur et laissez mijoter 45 minutes.';

  @override
  String get recipeStep_local_18_4 => 'Servez avec la crème aigre par-dessus.';

  @override
  String get recipeTitle_local_19 => 'Energy Balls';

  @override
  String get recipeCat_local_19 => 'Collation';

  @override
  String get recipeIng_local_19_0 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Beurre de cacahuète';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Miel';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Pépites de chocolat noir';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Graines de chia';

  @override
  String get recipeIngQty_local_19_4 => '1 c. à s.';

  @override
  String get recipeIng_local_19_5 => 'Flocons de noix de coco';

  @override
  String get recipeIngQty_local_19_5 => 'pour l\'enrobage';

  @override
  String get recipeStep_local_19_0 =>
      'Mélangez les flocons d\'avoine, le beurre de cacahuète, le miel, les pépites de chocolat et les graines de chia dans un bol.';

  @override
  String get recipeStep_local_19_1 =>
      'Réfrigérez le mélange pendant 15 minutes jusqu\'à ce qu\'il soit ferme.';

  @override
  String get recipeStep_local_19_2 =>
      'Formez des petites boules avec les mains humides.';

  @override
  String get recipeStep_local_19_3 =>
      'Roulez chaque boule dans les flocons de noix de coco et réfrigérez au moins 30 minutes.';

  @override
  String get recipeTitle_local_20 => 'Bol de Saumon Teriyaki';

  @override
  String get recipeCat_local_20 => 'Dîner';

  @override
  String get recipeIng_local_20_0 => 'Filet de saumon';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Sauce soja';

  @override
  String get recipeIngQty_local_20_1 => '2 c. à s.';

  @override
  String get recipeIng_local_20_2 => 'Miel';

  @override
  String get recipeIngQty_local_20_2 => '1 c. à s.';

  @override
  String get recipeIng_local_20_3 => 'Huile de sésame';

  @override
  String get recipeIngQty_local_20_3 => '1 c. à c.';

  @override
  String get recipeIng_local_20_4 => 'Brocoli vapeur';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Riz jasmin';

  @override
  String get recipeIngQty_local_20_5 => '100 g sec';

  @override
  String get recipeIng_local_20_6 => 'Graines de sésame';

  @override
  String get recipeIngQty_local_20_6 => '1 c. à c.';

  @override
  String get recipeStep_local_20_0 =>
      'Mélangez la sauce soja, le miel et l\'huile de sésame pour préparer la sauce teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Faites mariner le saumon dans la moitié de la sauce pendant 10 minutes.';

  @override
  String get recipeStep_local_20_2 =>
      'Faites cuire le riz selon les instructions, faites cuire le brocoli à la vapeur.';

  @override
  String get recipeStep_local_20_3 =>
      'Poêlez le saumon 3 à 4 minutes de chaque côté en le badigeonnant du reste de sauce.';

  @override
  String get recipeStep_local_20_4 =>
      'Servez dans un bol avec le riz et le brocoli, parsemé de graines de sésame.';

  @override
  String get recipeTitle_local_21 => 'Gaspacho';

  @override
  String get recipeCat_local_21 => 'Déjeuner';

  @override
  String get recipeIng_local_21_0 => 'Tomates mûres';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Concombre';

  @override
  String get recipeIngQty_local_21_1 => '1 pièce';

  @override
  String get recipeIng_local_21_2 => 'Poivron rouge';

  @override
  String get recipeIngQty_local_21_2 => '1 pièce';

  @override
  String get recipeIng_local_21_3 => 'Ail';

  @override
  String get recipeIngQty_local_21_3 => '1 gousse';

  @override
  String get recipeIng_local_21_4 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_21_4 => '2 c. à s.';

  @override
  String get recipeIng_local_21_5 => 'Vinaigre de xérès';

  @override
  String get recipeIngQty_local_21_5 => '1 c. à s.';

  @override
  String get recipeStep_local_21_0 =>
      'Coupez grossièrement les tomates, le concombre et le poivron.';

  @override
  String get recipeStep_local_21_1 =>
      'Mixez tous les légumes avec l\'ail, l\'huile d\'olive et le vinaigre jusqu\'à obtenir une texture lisse.';

  @override
  String get recipeStep_local_21_2 =>
      'Assaisonnez avec le sel et le poivre, réfrigérez au moins 1 heure.';

  @override
  String get recipeStep_local_21_3 =>
      'Servez froid avec un filet d\'huile d\'olive et des dés de concombre par-dessus.';

  @override
  String get recipeTitle_local_22 => 'Sauté de Dinde';

  @override
  String get recipeCat_local_22 => 'Dîner';

  @override
  String get recipeIng_local_22_0 => 'Blanc de dinde';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Poivrons mélangés';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Fleurettes de brocoli';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Sauce soja';

  @override
  String get recipeIngQty_local_22_3 => '2 c. à s.';

  @override
  String get recipeIng_local_22_4 => 'Gingembre';

  @override
  String get recipeIngQty_local_22_4 => '1 c. à c. râpé';

  @override
  String get recipeIng_local_22_5 => 'Ail';

  @override
  String get recipeIngQty_local_22_5 => '2 gousses';

  @override
  String get recipeIng_local_22_6 => 'Riz complet';

  @override
  String get recipeIngQty_local_22_6 => '100 g sec';

  @override
  String get recipeStep_local_22_0 =>
      'Faites cuire le riz complet selon les instructions.';

  @override
  String get recipeStep_local_22_1 =>
      'Émincez la dinde, faites-la sauter dans un wok chaud pendant 3 à 4 minutes.';

  @override
  String get recipeStep_local_22_2 =>
      'Ajoutez les poivrons émincés, le brocoli, l\'ail haché et le gingembre râpé, faites cuire 4 minutes.';

  @override
  String get recipeStep_local_22_3 =>
      'Versez la sauce soja et mélangez bien pour enrober.';

  @override
  String get recipeStep_local_22_4 => 'Servez le sauté sur le riz complet.';

  @override
  String get recipeTitle_local_23 => 'Omelette aux Blancs d\'Œufs';

  @override
  String get recipeCat_local_23 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_23_0 => 'Blancs d\'œufs';

  @override
  String get recipeIngQty_local_23_0 => '5 pièces';

  @override
  String get recipeIng_local_23_1 => 'Épinards frais';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Champignons';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Fromage allégé';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Tomates cerises';

  @override
  String get recipeIngQty_local_23_4 => '4 pièces';

  @override
  String get recipeIng_local_23_5 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_23_5 => 'selon goût';

  @override
  String get recipeStep_local_23_0 =>
      'Fouettez les blancs d\'œufs avec le sel et le poivre jusqu\'à ce qu\'ils soient légèrement mousseux.';

  @override
  String get recipeStep_local_23_1 =>
      'Faites revenir les champignons émincés et les épinards dans une poêle antiadhésive pendant 2 minutes.';

  @override
  String get recipeStep_local_23_2 =>
      'Versez les blancs d\'œufs et faites cuire à feu moyen-doux jusqu\'à ce qu\'ils soient presque pris.';

  @override
  String get recipeStep_local_23_3 =>
      'Ajoutez les tomates coupées en deux et le fromage, pliez et servez immédiatement.';

  @override
  String get recipeTitle_local_24 => 'Côtelettes d\'Agneau aux Herbes';

  @override
  String get recipeCat_local_24 => 'Dîner';

  @override
  String get recipeIng_local_24_0 => 'Côtelettes d\'agneau';

  @override
  String get recipeIngQty_local_24_0 => '4 pièces';

  @override
  String get recipeIng_local_24_1 => 'Romarin frais';

  @override
  String get recipeIngQty_local_24_1 => '2 brins';

  @override
  String get recipeIng_local_24_2 => 'Thym frais';

  @override
  String get recipeIngQty_local_24_2 => '2 brins';

  @override
  String get recipeIng_local_24_3 => 'Ail';

  @override
  String get recipeIngQty_local_24_3 => '3 gousses';

  @override
  String get recipeIng_local_24_4 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_24_4 => '2 c. à s.';

  @override
  String get recipeIng_local_24_5 => 'Citron';

  @override
  String get recipeIngQty_local_24_5 => '1 pièce';

  @override
  String get recipeIng_local_24_6 => 'Patate douce';

  @override
  String get recipeIngQty_local_24_6 => '1 moyenne';

  @override
  String get recipeIng_local_24_7 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_24_7 => 'selon goût';

  @override
  String get recipeStep_local_24_0 =>
      'Frottez les côtelettes d\'agneau avec l\'huile d\'olive, l\'ail haché, le romarin et le thym ciselés, le sel et le poivre.';

  @override
  String get recipeStep_local_24_1 =>
      'Laissez mariner à température ambiante pendant 20 minutes.';

  @override
  String get recipeStep_local_24_2 =>
      'Pendant ce temps, coupez la patate douce en dés et faites-la rôtir à 200 °C pendant 20 minutes.';

  @override
  String get recipeStep_local_24_3 =>
      'Faites chauffer une poêle en fonte à feu vif. Saisissez les côtelettes 3 minutes de chaque côté pour une cuisson saignante.';

  @override
  String get recipeStep_local_24_4 =>
      'Laissez reposer la viande 5 minutes avant de servir.';

  @override
  String get recipeStep_local_24_5 =>
      'Dressez avec la patate douce rôtie et un filet de citron.';

  @override
  String get recipeTitle_local_25 => 'Smoothie Banane-Avoine';

  @override
  String get recipeCat_local_25 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_25_0 => 'Banane mûre';

  @override
  String get recipeIngQty_local_25_0 => '1 pièce';

  @override
  String get recipeIng_local_25_1 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Lait';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Cannelle';

  @override
  String get recipeIngQty_local_25_3 => '½ c. à c.';

  @override
  String get recipeIng_local_25_4 => 'Miel';

  @override
  String get recipeIngQty_local_25_4 => '1 c. à c.';

  @override
  String get recipeIng_local_25_5 => 'Glaçons';

  @override
  String get recipeIngQty_local_25_5 => '4 pièces';

  @override
  String get recipeStep_local_25_0 =>
      'Mettez la banane, les flocons d\'avoine, le lait, la cannelle et le miel dans un mixeur.';

  @override
  String get recipeStep_local_25_1 =>
      'Ajoutez les glaçons et mixez à puissance maximale pendant 45 secondes jusqu\'à obtenir une texture lisse.';

  @override
  String get recipeStep_local_25_2 => 'Versez dans un grand verre.';

  @override
  String get recipeStep_local_25_3 =>
      'Saupoudrez d\'un peu de cannelle et servez immédiatement.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Moussaka roumaine)';

  @override
  String get recipeCat_local_26 => 'Dîner';

  @override
  String get recipeIng_local_26_0 => 'Pommes de terre';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Bœuf haché';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Oignon';

  @override
  String get recipeIngQty_local_26_2 => '1 pièce';

  @override
  String get recipeIng_local_26_3 => 'Œufs';

  @override
  String get recipeIngQty_local_26_3 => '3 pièces';

  @override
  String get recipeIng_local_26_4 => 'Crème aigre';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Tomates en conserve';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Beurre';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Aneth frais';

  @override
  String get recipeIngQty_local_26_7 => 'une poignée';

  @override
  String get recipeStep_local_26_0 =>
      'Épluchez et coupez les pommes de terre en fines rondelles, faites-les précuire 5 minutes.';

  @override
  String get recipeStep_local_26_1 =>
      'Faites revenir le bœuf haché avec l\'oignon coupé en dés, ajoutez les tomates en conserve, assaisonnez et laissez mijoter 10 minutes.';

  @override
  String get recipeStep_local_26_2 =>
      'Beurrez un plat à gratin, disposez en alternant des couches de pommes de terre et de sauce à la viande.';

  @override
  String get recipeStep_local_26_3 =>
      'Battez les œufs avec la crème aigre et versez sur la dernière couche.';

  @override
  String get recipeStep_local_26_4 =>
      'Enfournez à 180 °C pendant 35 à 40 minutes jusqu\'à ce que le dessus soit doré.';

  @override
  String get recipeStep_local_26_5 =>
      'Laissez reposer 5 minutes, garnissez d\'aneth frais et servez.';

  @override
  String get recipeTitle_local_27 => 'Bol de Yaourt Grec';

  @override
  String get recipeCat_local_27 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_27_0 => 'Yaourt grec';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Miel';

  @override
  String get recipeIngQty_local_27_1 => '1 c. à s.';

  @override
  String get recipeIng_local_27_2 => 'Noix';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Fruits rouges frais';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Versez le yaourt dans un bol.';

  @override
  String get recipeStep_local_27_1 =>
      'Garnissez de granola, de noix et de fruits rouges frais.';

  @override
  String get recipeStep_local_27_2 =>
      'Arrosez de miel et servez immédiatement.';

  @override
  String get recipeTitle_local_28 => 'Bol de Poulet Tikka';

  @override
  String get recipeCat_local_28 => 'Déjeuner';

  @override
  String get recipeIng_local_28_0 => 'Cuisse de poulet';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Marinade au yaourt grec';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Mélange d\'épices tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 c. à s.';

  @override
  String get recipeIng_local_28_3 => 'Riz basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g sec';

  @override
  String get recipeIng_local_28_4 => 'Concombre';

  @override
  String get recipeIngQty_local_28_4 => '½ pièce';

  @override
  String get recipeIng_local_28_5 => 'Oignon rouge';

  @override
  String get recipeIngQty_local_28_5 => '¼ pièce';

  @override
  String get recipeIng_local_28_6 => 'Coriandre fraîche';

  @override
  String get recipeIngQty_local_28_6 => 'une poignée';

  @override
  String get recipeStep_local_28_0 =>
      'Faites mariner le poulet coupé en dés dans le yaourt et les épices tikka pendant au moins 30 minutes.';

  @override
  String get recipeStep_local_28_1 =>
      'Faites cuire le riz basmati selon les instructions.';

  @override
  String get recipeStep_local_28_2 =>
      'Grillez ou poêlez le poulet mariné pendant 6 à 8 minutes jusqu\'à ce qu\'il soit bien doré.';

  @override
  String get recipeStep_local_28_3 =>
      'Coupez le concombre et l\'oignon rouge en dés pour une salade rapide.';

  @override
  String get recipeStep_local_28_4 =>
      'Composez le bol avec le riz, le poulet, la salade et la coriandre fraîche.';

  @override
  String get recipeTitle_local_29 => 'Toast Caprese';

  @override
  String get recipeCat_local_29 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_29_0 => 'Pain au levain';

  @override
  String get recipeIngQty_local_29_0 => '2 tranches';

  @override
  String get recipeIng_local_29_1 => 'Mozzarella fraîche';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Tomates mûres';

  @override
  String get recipeIngQty_local_29_2 => '1 grande';

  @override
  String get recipeIng_local_29_3 => 'Basilic frais';

  @override
  String get recipeIngQty_local_29_3 => '4 feuilles';

  @override
  String get recipeIng_local_29_4 => 'Glaçage balsamique';

  @override
  String get recipeIngQty_local_29_4 => '1 c. à s.';

  @override
  String get recipeIng_local_29_5 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_29_5 => '1 c. à c.';

  @override
  String get recipeStep_local_29_0 =>
      'Faites griller le pain au levain jusqu\'à ce qu\'il soit doré et croustillant.';

  @override
  String get recipeStep_local_29_1 =>
      'Coupez la mozzarella et les tomates en rondelles régulières.';

  @override
  String get recipeStep_local_29_2 =>
      'Disposez les rondelles de tomate et de mozzarella sur les toasts, ajoutez les feuilles de basilic.';

  @override
  String get recipeStep_local_29_3 =>
      'Arrosez de glaçage balsamique et d\'huile d\'olive, assaisonnez de sel.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Ragoût de Porc Roumain)';

  @override
  String get recipeCat_local_30 => 'Dîner';

  @override
  String get recipeIng_local_30_0 => 'Épaule de porc';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Saucisse fumée';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Sauce tomate';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Poivron rouge';

  @override
  String get recipeIngQty_local_30_3 => '1 pièce';

  @override
  String get recipeIng_local_30_4 => 'Ail';

  @override
  String get recipeIngQty_local_30_4 => '4 gousses';

  @override
  String get recipeIng_local_30_5 => 'Paprika';

  @override
  String get recipeIngQty_local_30_5 => '1 c. à s.';

  @override
  String get recipeIng_local_30_6 => 'Œufs';

  @override
  String get recipeIngQty_local_30_6 => '2 pièces';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'pour servir';

  @override
  String get recipeStep_local_30_0 =>
      'Coupez le porc en cubes et faites-les dorer dans une cocotte à feu vif.';

  @override
  String get recipeStep_local_30_1 =>
      'Ajoutez la saucisse émincée, le poivron coupé en dés et l\'ail haché, faites cuire 5 minutes.';

  @override
  String get recipeStep_local_30_2 =>
      'Incorporez la sauce tomate et le paprika, ajoutez de l\'eau pour couvrir et laissez mijoter 30 minutes.';

  @override
  String get recipeStep_local_30_3 =>
      'Dans les 5 dernières minutes, faites frire les œufs au plat dans une poêle séparée.';

  @override
  String get recipeStep_local_30_4 =>
      'Servez le ragoût sur la polenta, garni des œufs au plat.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl aux Fruits Rouges';

  @override
  String get recipeCat_local_31 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_31_0 => 'Fruits rouges surgelés';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Banane surgelée';

  @override
  String get recipeIngQty_local_31_1 => '1 pce';

  @override
  String get recipeIng_local_31_2 => 'Lait d\'amande';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Graines de chia';

  @override
  String get recipeIngQty_local_31_4 => '1 c. à c.';

  @override
  String get recipeIng_local_31_5 => 'Miel';

  @override
  String get recipeIngQty_local_31_5 => '1 c. à c.';

  @override
  String get recipeStep_local_31_0 =>
      'Mixe les fruits rouges, la banane et le lait d\'amande en crème épaisse.';

  @override
  String get recipeStep_local_31_1 => 'Verse dans un bol large.';

  @override
  String get recipeStep_local_31_2 =>
      'Décore avec granola, graines de chia et un filet de miel.';

  @override
  String get recipeStep_local_31_3 =>
      'Sers immédiatement pour garder la texture crémeuse.';

  @override
  String get recipeTitle_local_32 => 'Velouté de Potiron';

  @override
  String get recipeCat_local_32 => 'Déjeuner';

  @override
  String get recipeIng_local_32_0 => 'Potiron';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Oignon';

  @override
  String get recipeIngQty_local_32_1 => '1 pce';

  @override
  String get recipeIng_local_32_2 => 'Ail';

  @override
  String get recipeIngQty_local_32_2 => '2 gousses';

  @override
  String get recipeIng_local_32_3 => 'Bouillon de légumes';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Crème liquide';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_32_5 => '1 c. à s.';

  @override
  String get recipeIng_local_32_6 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_32_6 => 'à volonté';

  @override
  String get recipeStep_local_32_0 =>
      'Épluche et coupe le potiron en dés. Hache l\'oignon et l\'ail.';

  @override
  String get recipeStep_local_32_1 =>
      'Fais revenir l\'oignon et l\'ail dans l\'huile 3 minutes.';

  @override
  String get recipeStep_local_32_2 =>
      'Ajoute le potiron et le bouillon, cuis 20 minutes.';

  @override
  String get recipeStep_local_32_3 =>
      'Mixe le tout, ajoute la crème et assaisonne.';

  @override
  String get recipeStep_local_32_4 =>
      'Sers chaud avec des graines de courge grillées.';

  @override
  String get recipeTitle_local_33 => 'Bowl Quinoa-Avocat';

  @override
  String get recipeCat_local_33 => 'Déjeuner';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (sec)';

  @override
  String get recipeIng_local_33_1 => 'Avocat';

  @override
  String get recipeIngQty_local_33_1 => '1 pce';

  @override
  String get recipeIng_local_33_2 => 'Tomates cerises';

  @override
  String get recipeIngQty_local_33_2 => '8 pces';

  @override
  String get recipeIng_local_33_3 => 'Maïs en conserve';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Haricots noirs en conserve';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Citron vert';

  @override
  String get recipeIngQty_local_33_5 => '½ pce';

  @override
  String get recipeIng_local_33_6 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_33_6 => '1 c. à s.';

  @override
  String get recipeStep_local_33_0 =>
      'Cuis le quinoa selon les instructions et laisse refroidir.';

  @override
  String get recipeStep_local_33_1 =>
      'Coupe l\'avocat en tranches et les tomates en deux.';

  @override
  String get recipeStep_local_33_2 =>
      'Monte le bol : quinoa, avocat, tomates, maïs et haricots noirs.';

  @override
  String get recipeStep_local_33_3 =>
      'Arrose de jus de citron vert et d\'huile d\'olive.';

  @override
  String get recipeTitle_local_34 => 'Pancakes Protéinés à la Banane';

  @override
  String get recipeCat_local_34 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_34_0 => 'Banane mûre';

  @override
  String get recipeIngQty_local_34_0 => '1 grande';

  @override
  String get recipeIng_local_34_1 => 'Œufs';

  @override
  String get recipeIngQty_local_34_1 => '2 pces';

  @override
  String get recipeIng_local_34_2 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Protéine whey';

  @override
  String get recipeIngQty_local_34_3 => '1 dose (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Cannelle';

  @override
  String get recipeIngQty_local_34_4 => '½ c. à c.';

  @override
  String get recipeIng_local_34_5 => 'Huile de coco';

  @override
  String get recipeIngQty_local_34_5 => 'pour la poêle';

  @override
  String get recipeStep_local_34_0 =>
      'Écrase la banane et mélange avec les œufs, l\'avoine, la protéine et la cannelle.';

  @override
  String get recipeStep_local_34_1 =>
      'Chauffe une poêle antiadhésive avec de l\'huile de coco à feu moyen.';

  @override
  String get recipeStep_local_34_2 =>
      'Verse 2-3 cuillères de pâte et cuis 2 minutes par côté.';

  @override
  String get recipeStep_local_34_3 =>
      'Sers avec des fruits frais et un filet de miel ou sirop d\'érable.';

  @override
  String get recipeTitle_local_35 => 'Wrap au Houmous et Légumes';

  @override
  String get recipeCat_local_35 => 'Déjeuner';

  @override
  String get recipeIng_local_35_0 => 'Tortilla complète';

  @override
  String get recipeIngQty_local_35_0 => '1 grande';

  @override
  String get recipeIng_local_35_1 => 'Houmous';

  @override
  String get recipeIngQty_local_35_1 => '3 c. à s.';

  @override
  String get recipeIng_local_35_2 => 'Concombre';

  @override
  String get recipeIngQty_local_35_2 => '½ pce';

  @override
  String get recipeIng_local_35_3 => 'Carotte';

  @override
  String get recipeIngQty_local_35_3 => '1 pce';

  @override
  String get recipeIng_local_35_4 => 'Salade verte';

  @override
  String get recipeIngQty_local_35_4 => 'quelques feuilles';

  @override
  String get recipeIng_local_35_5 => 'Tomates séchées';

  @override
  String get recipeIngQty_local_35_5 => '3 pces';

  @override
  String get recipeStep_local_35_0 => 'Étale le houmous sur la tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Râpe la carotte, coupe le concombre en bâtonnets, hache les tomates.';

  @override
  String get recipeStep_local_35_2 =>
      'Dispose les légumes et la salade sur la tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Roule fermement, coupe en diagonale et sers.';

  @override
  String get recipeTitle_local_36 => 'Salade César au Poulet';

  @override
  String get recipeCat_local_36 => 'Déjeuner';

  @override
  String get recipeIng_local_36_0 => 'Blanc de poulet';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Laitue romaine';

  @override
  String get recipeIngQty_local_36_1 => '1 pce';

  @override
  String get recipeIng_local_36_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Croûtons complets';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Yaourt grec';

  @override
  String get recipeIngQty_local_36_4 => '2 c. à s.';

  @override
  String get recipeIng_local_36_5 => 'Citron';

  @override
  String get recipeIngQty_local_36_5 => '½ pce';

  @override
  String get recipeIng_local_36_6 => 'Ail';

  @override
  String get recipeIngQty_local_36_6 => '1 gousse';

  @override
  String get recipeStep_local_36_0 =>
      'Grille le poulet assaisonné, 5 min par côté.';

  @override
  String get recipeStep_local_36_1 =>
      'Prépare la sauce : mélange yaourt, jus de citron, ail et parmesan.';

  @override
  String get recipeStep_local_36_2 =>
      'Déchire la romaine en morceaux dans un saladier.';

  @override
  String get recipeStep_local_36_3 =>
      'Tranche le poulet, ajoute avec les croûtons.';

  @override
  String get recipeStep_local_36_4 => 'Verse la sauce et sers immédiatement.';

  @override
  String get recipeTitle_local_37 => 'Toast Avocat-Œuf';

  @override
  String get recipeCat_local_37 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_37_0 => 'Pain aux graines';

  @override
  String get recipeIngQty_local_37_0 => '2 tranches';

  @override
  String get recipeIng_local_37_1 => 'Avocat mûr';

  @override
  String get recipeIngQty_local_37_1 => '1 pce';

  @override
  String get recipeIng_local_37_2 => 'Œufs';

  @override
  String get recipeIngQty_local_37_2 => '2 pces';

  @override
  String get recipeIng_local_37_3 => 'Piment en flocons';

  @override
  String get recipeIngQty_local_37_3 => 'une pincée';

  @override
  String get recipeIng_local_37_4 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_37_4 => 'à volonté';

  @override
  String get recipeStep_local_37_0 =>
      'Grille le pain et prépare les œufs pochés ou au plat.';

  @override
  String get recipeStep_local_37_1 =>
      'Écrase l\'avocat sur le toast, assaisonne.';

  @override
  String get recipeStep_local_37_2 =>
      'Place les œufs dessus et saupoudre de piment.';

  @override
  String get recipeTitle_local_38 => 'Curry de Lentilles Corail';

  @override
  String get recipeCat_local_38 => 'Dîner';

  @override
  String get recipeIng_local_38_0 => 'Lentilles corail';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Lait de coco';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Oignon';

  @override
  String get recipeIngQty_local_38_2 => '1 pce';

  @override
  String get recipeIng_local_38_3 => 'Ail';

  @override
  String get recipeIngQty_local_38_3 => '3 gousses';

  @override
  String get recipeIng_local_38_4 => 'Pâte de curry';

  @override
  String get recipeIngQty_local_38_4 => '2 c. à s.';

  @override
  String get recipeIng_local_38_5 => 'Épinards frais';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Riz basmati';

  @override
  String get recipeIngQty_local_38_6 => 'pour servir';

  @override
  String get recipeStep_local_38_0 =>
      'Fais revenir l\'oignon et l\'ail émincés 3 minutes.';

  @override
  String get recipeStep_local_38_1 =>
      'Ajoute la pâte de curry et remue 1 minute.';

  @override
  String get recipeStep_local_38_2 =>
      'Ajoute les lentilles, le lait de coco et 200 ml d\'eau. Cuis 20 min.';

  @override
  String get recipeStep_local_38_3 =>
      'Ajoute les épinards, rectifie l\'assaisonnement.';

  @override
  String get recipeStep_local_38_4 =>
      'Sers sur du riz basmati avec une rondelle de citron vert.';

  @override
  String get recipeTitle_local_39 => 'Poke Bowl au Saumon';

  @override
  String get recipeCat_local_39 => 'Dîner';

  @override
  String get recipeIng_local_39_0 => 'Saumon frais (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Riz à sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (sec)';

  @override
  String get recipeIng_local_39_2 => 'Avocat';

  @override
  String get recipeIngQty_local_39_2 => '½ pce';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Concombre';

  @override
  String get recipeIngQty_local_39_4 => '½ pce';

  @override
  String get recipeIng_local_39_5 => 'Sauce soja';

  @override
  String get recipeIngQty_local_39_5 => '2 c. à s.';

  @override
  String get recipeIng_local_39_6 => 'Graines de sésame';

  @override
  String get recipeIngQty_local_39_6 => '1 c. à c.';

  @override
  String get recipeStep_local_39_0 =>
      'Cuis le riz à sushi et laisse refroidir. Assaisonne au vinaigre de riz.';

  @override
  String get recipeStep_local_39_1 =>
      'Coupe le saumon en cubes de 2 cm, marine 5 min dans la sauce soja.';

  @override
  String get recipeStep_local_39_2 =>
      'Tranche l\'avocat et le concombre finement.';

  @override
  String get recipeStep_local_39_3 =>
      'Monte le bol : riz, saumon, avocat, concombre, edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Parsème de sésame et arrose de sauce soja.';

  @override
  String get recipeTitle_local_40 => 'Pudding de Chia à la Mangue';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Graines de chia';

  @override
  String get recipeIngQty_local_40_0 => '3 c. à s.';

  @override
  String get recipeIng_local_40_1 => 'Lait de coco';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Mangue mûre';

  @override
  String get recipeIngQty_local_40_2 => '½ pce';

  @override
  String get recipeIng_local_40_3 => 'Miel';

  @override
  String get recipeIngQty_local_40_3 => '1 c. à c.';

  @override
  String get recipeIng_local_40_4 => 'Vanille';

  @override
  String get recipeIngQty_local_40_4 => '½ c. à c. extrait';

  @override
  String get recipeStep_local_40_0 =>
      'Mélange les graines de chia avec le lait de coco, le miel et la vanille.';

  @override
  String get recipeStep_local_40_1 =>
      'Couvre et réfrigère au moins 4 heures ou toute la nuit.';

  @override
  String get recipeStep_local_40_2 =>
      'Coupe la mangue en dés et décore avant de servir.';

  @override
  String get recipeTitle_local_41 => 'Pâtes Complètes au Pesto de Basilic';

  @override
  String get recipeCat_local_41 => 'Dîner';

  @override
  String get recipeIng_local_41_0 => 'Pâtes complètes';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Basilic frais';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pignons de pin';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Huile d\'olive vierge extra';

  @override
  String get recipeIngQty_local_41_4 => '3 c. à s.';

  @override
  String get recipeIng_local_41_5 => 'Ail';

  @override
  String get recipeIngQty_local_41_5 => '1 gousse';

  @override
  String get recipeStep_local_41_0 =>
      'Cuis les pâtes al dente selon les instructions.';

  @override
  String get recipeStep_local_41_1 =>
      'Prépare le pesto : mixe basilic, pignons, parmesan, ail et huile.';

  @override
  String get recipeStep_local_41_2 =>
      'Égoutte les pâtes, garde 2-3 c. à s. d\'eau de cuisson.';

  @override
  String get recipeStep_local_41_3 =>
      'Mélange les pâtes avec le pesto et l\'eau pour une texture crémeuse.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta Tomates-Basilic';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Baguette rustique';

  @override
  String get recipeIngQty_local_42_0 => '½ pce';

  @override
  String get recipeIng_local_42_1 => 'Tomates mûres';

  @override
  String get recipeIngQty_local_42_1 => '3 grande';

  @override
  String get recipeIng_local_42_2 => 'Basilic frais';

  @override
  String get recipeIngQty_local_42_2 => 'quelques feuilles';

  @override
  String get recipeIng_local_42_3 => 'Ail';

  @override
  String get recipeIngQty_local_42_3 => '1 gousse';

  @override
  String get recipeIng_local_42_4 => 'Huile d\'olive vierge extra';

  @override
  String get recipeIngQty_local_42_4 => '2 c. à s.';

  @override
  String get recipeIng_local_42_5 => 'Fleur de sel';

  @override
  String get recipeIngQty_local_42_5 => 'une pincée';

  @override
  String get recipeStep_local_42_0 =>
      'Coupe la baguette en tranches de 2 cm et grille-les.';

  @override
  String get recipeStep_local_42_1 =>
      'Coupe les tomates en dés, mélange avec le basilic, l\'huile et le sel.';

  @override
  String get recipeStep_local_42_2 =>
      'Frotte chaque tranche de pain avec l\'ail.';

  @override
  String get recipeStep_local_42_3 =>
      'Garnis de tomates et sers immédiatement.';

  @override
  String get recipeTitle_local_43 => 'Chili con Carne Sain';

  @override
  String get recipeCat_local_43 => 'Dîner';

  @override
  String get recipeIng_local_43_0 => 'Bœuf haché maigre';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Haricots rouges en conserve';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Tomates concassées';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Oignon';

  @override
  String get recipeIngQty_local_43_3 => '1 pce';

  @override
  String get recipeIng_local_43_4 => 'Poivron rouge';

  @override
  String get recipeIngQty_local_43_4 => '1 pce';

  @override
  String get recipeIng_local_43_5 => 'Ail';

  @override
  String get recipeIngQty_local_43_5 => '3 gousses';

  @override
  String get recipeIng_local_43_6 => 'Cumin';

  @override
  String get recipeIngQty_local_43_6 => '1 c. à c.';

  @override
  String get recipeIng_local_43_7 => 'Paprika fumé';

  @override
  String get recipeIngQty_local_43_7 => '1 c. à c.';

  @override
  String get recipeStep_local_43_0 =>
      'Fais revenir la viande à feu vif, retire l\'excès de gras.';

  @override
  String get recipeStep_local_43_1 =>
      'Fais revenir l\'oignon, le poivron et l\'ail 3-4 min.';

  @override
  String get recipeStep_local_43_2 =>
      'Remets la viande, ajoute les tomates, le cumin et le paprika.';

  @override
  String get recipeStep_local_43_3 =>
      'Ajoute les haricots et 100 ml d\'eau, mijote 25 min.';

  @override
  String get recipeStep_local_43_4 =>
      'Assaisonne et sers avec du yaourt grec ou de l\'avocat.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats Pomme-Cannelle';

  @override
  String get recipeCat_local_44 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_44_0 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Lait d\'amande';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Pomme';

  @override
  String get recipeIngQty_local_44_2 => '1 pce';

  @override
  String get recipeIng_local_44_3 => 'Yaourt grec';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Cannelle';

  @override
  String get recipeIngQty_local_44_4 => '½ c. à c.';

  @override
  String get recipeIng_local_44_5 => 'Miel';

  @override
  String get recipeIngQty_local_44_5 => '1 c. à c.';

  @override
  String get recipeStep_local_44_0 =>
      'Mélange avoine, lait d\'amande, yaourt, cannelle et miel dans un bocal.';

  @override
  String get recipeStep_local_44_1 =>
      'Couvre et réfrigère toute la nuit (min. 6 heures).';

  @override
  String get recipeStep_local_44_2 =>
      'Le matin, râpe la pomme dessus et ajoute de la cannelle.';

  @override
  String get recipeTitle_local_45 => 'Poulet Grillé aux Légumes';

  @override
  String get recipeCat_local_45 => 'Dîner';

  @override
  String get recipeIng_local_45_0 => 'Blanc de poulet';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Courgette';

  @override
  String get recipeIngQty_local_45_1 => '1 pce';

  @override
  String get recipeIng_local_45_2 => 'Poivron';

  @override
  String get recipeIngQty_local_45_2 => '1 pce';

  @override
  String get recipeIng_local_45_3 => 'Champignons';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Huile d\'olive';

  @override
  String get recipeIngQty_local_45_4 => '2 c. à s.';

  @override
  String get recipeIng_local_45_5 => 'Romarin frais';

  @override
  String get recipeIngQty_local_45_5 => '1 brin';

  @override
  String get recipeIng_local_45_6 => 'Sel et poivre';

  @override
  String get recipeIngQty_local_45_6 => 'à volonté';

  @override
  String get recipeStep_local_45_0 =>
      'Marine le poulet avec l\'huile, le romarin, sel et poivre 10 min.';

  @override
  String get recipeStep_local_45_1 => 'Coupe les légumes pour le grill.';

  @override
  String get recipeStep_local_45_2 =>
      'Grille le poulet 6 min par côté à feu moyen-vif.';

  @override
  String get recipeStep_local_45_3 => 'Grille les légumes huilés 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Sers le poulet tranché avec les légumes grillés.';

  @override
  String get recipeTitle_local_46 => 'Huevos Rancheros Sains';

  @override
  String get recipeCat_local_46 => 'Petit-déjeuner';

  @override
  String get recipeIng_local_46_0 => 'Œufs';

  @override
  String get recipeIngQty_local_46_0 => '3 pces';

  @override
  String get recipeIng_local_46_1 => 'Tortillas de maïs';

  @override
  String get recipeIngQty_local_46_1 => '2 pces';

  @override
  String get recipeIng_local_46_2 => 'Coulis de tomates';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Haricots noirs en conserve';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocat';

  @override
  String get recipeIngQty_local_46_4 => '½ pce';

  @override
  String get recipeIng_local_46_5 => 'Coriandre fraîche';

  @override
  String get recipeIngQty_local_46_5 => 'quelques feuilles';

  @override
  String get recipeIng_local_46_6 => 'Cumin';

  @override
  String get recipeIngQty_local_46_6 => '½ c. à c.';

  @override
  String get recipeStep_local_46_0 =>
      'Chauffe le coulis avec le cumin et les haricots à feu moyen.';

  @override
  String get recipeStep_local_46_1 =>
      'Fais 3 puits dans la sauce et casse un œuf dans chacun.';

  @override
  String get recipeStep_local_46_2 =>
      'Couvre et cuis 5-7 min jusqu\'à la coagulation.';

  @override
  String get recipeStep_local_46_3 =>
      'Chauffe les tortillas au grill ou à la poêle sèche.';

  @override
  String get recipeStep_local_46_4 =>
      'Sers les œufs en sauce sur les tortillas, avec avocat et coriandre.';

  @override
  String get recipeTitle_local_47 => 'Salade de Thon aux Haricots';

  @override
  String get recipeCat_local_47 => 'Déjeuner';

  @override
  String get recipeIng_local_47_0 => 'Thon au naturel (conserve)';

  @override
  String get recipeIngQty_local_47_0 => '1 boîte (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Haricots blancs en conserve';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Oignon rouge';

  @override
  String get recipeIngQty_local_47_2 => '½ pce';

  @override
  String get recipeIng_local_47_3 => 'Tomates';

  @override
  String get recipeIngQty_local_47_3 => '2 pces';

  @override
  String get recipeIng_local_47_4 => 'Persil frais';

  @override
  String get recipeIngQty_local_47_4 => '2 c. à s. haché';

  @override
  String get recipeIng_local_47_5 => 'Huile d\'olive et citron';

  @override
  String get recipeIngQty_local_47_5 => '1 c. à s. de chaque';

  @override
  String get recipeStep_local_47_0 =>
      'Égoutte le thon et les haricots, mets-les dans un saladier.';

  @override
  String get recipeStep_local_47_1 =>
      'Coupe l\'oignon en fines rondelles et les tomates en dés.';

  @override
  String get recipeStep_local_47_2 =>
      'Combine le tout, ajoute persil, huile et jus de citron.';

  @override
  String get recipeStep_local_47_3 =>
      'Mélange délicatement, assaisonne et sers.';

  @override
  String get recipeTitle_local_48 => 'Falafels au Four avec Sauce Tahini';

  @override
  String get recipeCat_local_48 => 'Dîner';

  @override
  String get recipeIng_local_48_0 => 'Pois chiches en conserve';

  @override
  String get recipeIngQty_local_48_0 => '400 g (égouttés)';

  @override
  String get recipeIng_local_48_1 => 'Oignon';

  @override
  String get recipeIngQty_local_48_1 => '½ pce';

  @override
  String get recipeIng_local_48_2 => 'Ail';

  @override
  String get recipeIngQty_local_48_2 => '2 gousses';

  @override
  String get recipeIng_local_48_3 => 'Persil frais';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Cumin';

  @override
  String get recipeIngQty_local_48_4 => '1 c. à c.';

  @override
  String get recipeIng_local_48_5 => 'Farine de pois chiches';

  @override
  String get recipeIngQty_local_48_5 => '2 c. à s.';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 c. à s.';

  @override
  String get recipeStep_local_48_0 =>
      'Préchauffe le four à 200°C. Mixe pois chiches, oignon, ail, persil et cumin.';

  @override
  String get recipeStep_local_48_1 =>
      'Mixe en pâte grossière, ajoute la farine.';

  @override
  String get recipeStep_local_48_2 =>
      'Forme des boulettes et place-les sur une plaque avec papier cuisson.';

  @override
  String get recipeStep_local_48_3 =>
      'Cuis 25 min au four, retourne à mi-cuisson.';

  @override
  String get recipeStep_local_48_4 =>
      'Prépare la sauce tahini avec eau et citron, sers avec les falafels.';

  @override
  String get recipeTitle_local_49 => 'Granola Maison';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Flocons d\'avoine';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Miel';

  @override
  String get recipeIngQty_local_49_1 => '3 c. à s.';

  @override
  String get recipeIng_local_49_2 => 'Huile de coco';

  @override
  String get recipeIngQty_local_49_2 => '2 c. à s.';

  @override
  String get recipeIng_local_49_3 => 'Amandes';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Graines de tournesol';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Raisins secs';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Préchauffe le four à 160°C. Mélange avoine, amandes et graines.';

  @override
  String get recipeStep_local_49_1 =>
      'Chauffe le miel avec l\'huile de coco et verse sur le mélange sec.';

  @override
  String get recipeStep_local_49_2 =>
      'Étale sur une plaque et cuis 20 min en remuant à mi-cuisson.';

  @override
  String get recipeStep_local_49_3 =>
      'Laisse refroidir, ajoute les raisins et conserve en bocal hermétique.';

  @override
  String get recipeTitle_local_50 => 'Risotto aux Champignons';

  @override
  String get recipeCat_local_50 => 'Dîner';

  @override
  String get recipeIng_local_50_0 => 'Riz arborio';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Champignons de Paris';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Oignon';

  @override
  String get recipeIngQty_local_50_2 => '1 pce';

  @override
  String get recipeIng_local_50_3 => 'Vin blanc sec';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Bouillon de légumes';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (chaud)';

  @override
  String get recipeIng_local_50_5 => 'Parmesan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Beurre';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Fais revenir l\'oignon émincé dans le beurre 3 min. Ajoute les champignons 5 min.';

  @override
  String get recipeStep_local_50_1 =>
      'Ajoute le riz et fais-le nacrer 2 min en remuant.';

  @override
  String get recipeStep_local_50_2 =>
      'Verse le vin blanc et remue jusqu\'à absorption.';

  @override
  String get recipeStep_local_50_3 =>
      'Ajoute le bouillon louche par louche en remuant, 18-20 min.';

  @override
  String get recipeStep_local_50_4 =>
      'Retire du feu, incorpore le parmesan et sers aussitôt.';

  @override
  String get socialFollowers => 'Abonnés';

  @override
  String get socialFollowing => 'Abonnements';

  @override
  String get socialStreak => 'Série';

  @override
  String get socialFollow => 'Suivre';

  @override
  String get socialUnfollow => 'Ne plus suivre';

  @override
  String get socialUserRecipes => 'Recettes de l\'utilisateur';

  @override
  String get socialCommunity => 'Communauté';

  @override
  String get socialMyRecipes => 'Mes recettes';

  @override
  String get socialSearchUsers => 'Trouver des personnes';

  @override
  String get socialSearchHint => 'Rechercher par nom...';

  @override
  String get socialNoUsers => 'Aucun utilisateur trouvé';

  @override
  String get socialFollowersList => 'Abonnés';

  @override
  String get socialFollowingList => 'Abonnements';

  @override
  String get socialNoFollowers => 'Aucun abonné pour le moment';

  @override
  String get socialNoFollowing => 'Aucun abonnement';

  @override
  String get socialPublicRecipe => 'Recette publique';

  @override
  String get socialPublicRecipeDesc => 'Visible par la communauté';

  @override
  String get socialCommunityRecipes => 'Recettes de la communauté';

  @override
  String get socialNoCommunityRecipes =>
      'Aucune recette communautaire pour le moment';

  @override
  String get socialComingSoon => 'Recettes communautaires bientot disponibles';

  @override
  String get socialComingSoonDesc =>
      'Partage et decouvre des recettes de la communaute Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count abonnés';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count abonnements';
  }

  @override
  String get notifSettingsTitle => 'Paramètres de notification';

  @override
  String get notifMealReminders => 'Rappels de repas';

  @override
  String get notifMealRemindersDesc =>
      'Recevez une notification à l\'heure de vos repas';

  @override
  String get notifWaterReminders => 'Rappels d\'hydratation';

  @override
  String get notifWaterRemindersDesc =>
      'Un rappel toutes les 2 heures pour boire de l\'eau';

  @override
  String get notifDailySummary => 'Résumé quotidien';

  @override
  String get notifDailySummaryDesc => 'Recevez un résumé à 20h00';

  @override
  String get notifBreakfastTime => 'Heure du petit-déjeuner';

  @override
  String get notifLunchTime => 'Heure du déjeuner';

  @override
  String get notifDinnerTime => 'Heure du dîner';

  @override
  String get notifSnackTime => 'Heure du goûter';

  @override
  String get notifMealReminderTitle => 'C\'est l\'heure de manger !';

  @override
  String get notifMealReminderBody =>
      'N\'oubliez pas d\'enregistrer votre repas.';

  @override
  String get notifWaterReminderTitle => 'Buvez de l\'eau !';

  @override
  String get notifWaterReminderBody => 'Un verre d\'eau vous garde en forme.';

  @override
  String get notifDailySummaryTitle => 'Votre résumé quotidien';

  @override
  String get notifDailySummaryBody =>
      'Consultez vos progrès du jour dans Calora Ai !';

  @override
  String get achievementUnlockedTitle => 'Succès débloqué !';

  @override
  String get achievementFirstMeal => 'Premier repas enregistré';

  @override
  String get achievementStreak7 => '7 jours consécutifs';

  @override
  String get achievementStreak30 => '30 jours consécutifs';

  @override
  String get achievementMeals100 => '100 repas enregistrés';

  @override
  String get achievementFirstRecipe => 'Première recette créée';

  @override
  String get achievementFirstFollow => 'Premier ami suivi';

  @override
  String get achievementWellnessComplete => 'Bien-être complété';

  @override
  String get achievementWeightGoal => 'Objectif de poids atteint';

  @override
  String get reportsTitle => 'Rapports';

  @override
  String get reportsWeekly => 'Hebdomadaire';

  @override
  String get reportsMonthly => 'Mensuel';

  @override
  String get reportsAverageCalories => 'Cal. moyennes';

  @override
  String get reportsTotalMeals => 'Repas enregistrés';

  @override
  String get reportsDaysLogged => 'Jours enregistrés';

  @override
  String get reportsBestDay => 'Meilleur jour';

  @override
  String get reportsCaloriesPerDay => 'Calories / jour';

  @override
  String get reportsMacroBreakdown => 'Macronutriments';

  @override
  String get reportsVsPreviousWeek => 'vs. semaine précédente';

  @override
  String get reportsVsPreviousMonth => 'vs. mois précédent';

  @override
  String get reportsNoData => 'Pas assez de données';

  @override
  String get reportsViewReports => 'Voir les rapports';

  @override
  String get reportsInsights => 'Observations';

  @override
  String get insightWeekendMore => 'Vous mangez plus le week-end';

  @override
  String get insightProteinLow =>
      'L\'apport en protéines est en dessous de l\'objectif';

  @override
  String get insightGreatConsistency => 'Excellente régularité !';

  @override
  String get insightCaloriesOnTarget =>
      'Calories dans l\'objectif -- continuez !';

  @override
  String get insightCaloriesOver =>
      'Légèrement au-dessus de l\'objectif calorique';

  @override
  String get insightFatHigh =>
      'L\'apport en lipides est au-dessus de l\'objectif';

  @override
  String get insightImprovingTrend =>
      'Tendance en amélioration vs. période précédente';

  @override
  String get insightLowLogging =>
      'Essayez d\'enregistrer vos repas plus régulièrement';

  @override
  String get wellnessStreakExplanation =>
      'Jours consécutifs où vous avez enregistré des repas';

  @override
  String get wellnessStreakTip =>
      'Enregistrez vos repas chaque jour pour construire votre série';

  @override
  String get wellnessExerciseExplanation =>
      'Exercices de bien-être complétés aujourd\'hui';

  @override
  String get wellnessExerciseTip =>
      'Complétez tous les exercices quotidiens pour un score maximum';

  @override
  String get wellnessNutritionExplanation =>
      'Proximité avec votre objectif calorique';

  @override
  String get wellnessNutritionTip =>
      'Restez entre 90-110% de votre objectif quotidien';

  @override
  String get wellnessConsistencyExplanation =>
      'Régularité du suivi à long terme';

  @override
  String get wellnessConsistencyTip =>
      'Plus votre série est longue, plus ce score augmente';

  @override
  String get wellnessWhatIsLongevity =>
      'Qu\'est-ce que le Score de Longévité ?';

  @override
  String get wellnessTapToLearnMore => 'Appuyez pour en savoir plus';

  @override
  String get wellnessInfoWellnessTitle => 'Engagement bien-être';

  @override
  String get wellnessInfoWellnessDesc =>
      'Votre Score de Longévité reflète votre régularité à suivre vos repas, compléter des exercices et maintenir vos objectifs nutritionnels. C\'est votre note quotidienne de bien-être.';

  @override
  String get wellnessInfoBioAgeTitle => 'Âge biologique';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Selon votre score, nous estimons un âge biologique plus jeune que votre âge réel. Score plus élevé = plus d\'années soustraites.';

  @override
  String get wellnessInfoBreakdownTitle => 'Répartition des catégories';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutrition (25pts) + Hydratation (15pts) + Mouvement (25pts) + Récupération (15pts) + Constance (20pts) = 100 points. Moyenne sur 7 jours.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years ans';
  }

  @override
  String get wellnessScoreHydration => 'Hydratation';

  @override
  String get wellnessScoreMovement => 'Mouvement';

  @override
  String get wellnessScoreRecovery => 'Récupération';

  @override
  String get wellnessHydrationExplanation =>
      'Consommation d\'eau quotidienne vs objectif';

  @override
  String get wellnessHydrationTip => 'Buvez au moins 8 verres d\'eau par jour';

  @override
  String get wellnessMovementExplanation =>
      'Pas Apple Health + exercices complétés';

  @override
  String get wellnessMovementExplanationNoHK =>
      'Exercices complétés aujourd\'hui';

  @override
  String get wellnessMovementTip =>
      'Visez 8 000 pas et complétez tous les exercices';

  @override
  String get wellnessRecoveryExplanation =>
      'Fréquence cardiaque au repos + VFC Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Un bon sommeil et la gestion du stress améliorent la récupération';

  @override
  String get wellnessConnectAppleHealth => 'Connecter Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Obtenez pas, fréquence cardiaque et VFC pour un score plus précis';

  @override
  String get wellnessBuildingScore => 'Construction de votre score';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days sur 7 jours enregistrés. Continuez pour débloquer votre score!';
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
      'Nous mangeons pour vivre, pas vivre pour manger';

  @override
  String get proverbValetudobonum => 'La santé est le plus grand bien';

  @override
  String get proverbNaturaNonFacit =>
      'La nature ne fait pas de sauts, le progrès est graduel';

  @override
  String get proverbViresAcquirit => 'Elle gagne en force en avançant';

  @override
  String get proverbAnimaSana => 'Une âme saine dans un corps sain';

  @override
  String get proverbQuiBeneBibit => 'Qui boit bien, dort bien';

  @override
  String get proverbMediceCura => 'Médecin, guéris-toi toi-même';

  @override
  String get proverbNonEstVivere =>
      'Vivre n\'est pas la vie, mais être en bonne santé';

  @override
  String get proverbSanusPerAquam => 'La santé par l\'eau';

  @override
  String get proverbSimiliaSimilibus => 'Le semblable guérit le semblable';

  @override
  String get proverbVitaBrevis => 'La vie est courte, l\'art est long';

  @override
  String get proverbMensAgitat => 'L\'esprit met la matière en mouvement';

  @override
  String get proverbLaborOmniaVincit => 'Le travail vainc tout';

  @override
  String get proverbCitiusAltiusFortius => 'Plus vite, plus haut, plus fort';

  @override
  String get proverbCibusEstMedicina => 'Que ta nourriture soit ton médicament';

  @override
  String get proverbVincitQuiPatitur => 'Celui qui persévère gagne';

  @override
  String get proverbTempusFugit => 'Le temps passe, bouge aujourd\'hui';

  @override
  String get proverbCarpeDiem => 'Profite du jour présent';

  @override
  String get profileChangeName => 'Changer le nom';

  @override
  String get profileYourName => 'Ton nom';

  @override
  String get profileGoalLabel => 'Objectif';

  @override
  String get profileGoalQuestion => 'Quel est ton objectif ?';

  @override
  String get profilePlanRecalculate =>
      'Ton plan sera recalculé automatiquement';

  @override
  String get profileAlreadyThere => 'Tu y es déjà !';

  @override
  String get profileEstimateMonth => '~1 mois';

  @override
  String profileEstimateMonths(int count) {
    return '~$count mois';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Ton poids actuel : $weight kg';
  }

  @override
  String get profileTargetWeight => 'Poids cible (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Estimation : $estimate';
  }

  @override
  String get profileNewPlan => 'Ton nouveau plan';

  @override
  String get profileKcalPerDay => 'kcal / jour';

  @override
  String get profileTips => 'Conseils';

  @override
  String get profileConfirmGoal => 'Confirmer l\'objectif';

  @override
  String get goalDescSlabesc =>
      'Déficit calorique de ~500 kcal/jour. Focus sur les protéines pour préserver la masse musculaire.';

  @override
  String get goalDescMentin =>
      'Calories au niveau TDEE. Équilibre des macros pour la stabilité.';

  @override
  String get goalDescMasa =>
      'Surplus calorique de ~300 kcal/jour. Protéines élevées + musculation.';

  @override
  String get goalDescRemodelare =>
      'Calories au niveau TDEE avec protéines élevées. Remplacer la graisse par du muscle.';

  @override
  String get goalDescLongevitate =>
      'Léger déficit calorique (~200 kcal). Régime anti-inflammatoire, riche en nutriments.';

  @override
  String get goalDescPerformanta =>
      'Surplus calorique de ~400 kcal/jour. Glucides élevés pour l\'énergie et la récupération.';

  @override
  String get goalTipSlabesc1 => 'Petits repas fréquents';

  @override
  String get goalTipSlabesc2 => 'Protéines à chaque repas';

  @override
  String get goalTipSlabesc3 => 'Hydratation 2-3L/jour';

  @override
  String get goalTipMentin1 => 'Constance quotidienne';

  @override
  String get goalTipMentin2 => 'Variété alimentaire';

  @override
  String get goalTipMentin3 => 'Sport modéré';

  @override
  String get goalTipMasa1 => 'Post-entraînement : protéines + glucides';

  @override
  String get goalTipMasa2 => 'Sommeil 7-8h pour la récupération';

  @override
  String get goalTipMasa3 => 'Entraînement progressif';

  @override
  String get goalTipRemodelare1 => 'Musculation 4x/semaine';

  @override
  String get goalTipRemodelare2 => 'Protéines 2g/kg de poids';

  @override
  String get goalTipRemodelare3 => 'Patience — prend 3-6 mois';

  @override
  String get goalTipLongevitate1 => 'Légumes colorés chaque jour';

  @override
  String get goalTipLongevitate2 => 'Poisson gras 2x/semaine';

  @override
  String get goalTipLongevitate3 => 'Marche 30 min/jour';

  @override
  String get goalTipPerformanta1 => 'Glucides avant l\'entraînement';

  @override
  String get goalTipPerformanta2 => 'Récupération active';

  @override
  String get goalTipPerformanta3 => 'Périodisation nutritionnelle';

  @override
  String get authPasswordNeedsUppercase =>
      'Le mot de passe doit contenir au moins une majuscule';

  @override
  String get authPasswordNeedsNumber =>
      'Le mot de passe doit contenir au moins un chiffre';

  @override
  String get authPasswordNeedsSpecial =>
      'Le mot de passe doit contenir au moins un caractère spécial';

  @override
  String get authSignInWithApple => 'Continuer avec Apple';

  @override
  String get authSignInWithGoogle => 'Continuer avec Google';

  @override
  String get authOrDivider => 'ou';

  @override
  String get authLegalNotice =>
      'En vous connectant, vous acceptez notre Politique de Confidentialité et nos Conditions d\'Utilisation.';

  @override
  String get profilePrivacyPolicy => 'Politique de confidentialité';

  @override
  String get profileDeleteAccount => 'Supprimer le compte';

  @override
  String get profileDeleteAccountTitle => 'Supprimer le compte ?';

  @override
  String get profileDeleteAccountConfirm =>
      'Cette action supprimera définitivement votre compte et toutes vos données. Cette action est irréversible.';

  @override
  String get profileDeleteAccountAction => 'Supprimer';

  @override
  String get privacyPolicyTitle => 'Politique de Confidentialité';

  @override
  String get privacyLastUpdated => 'Dernière mise à jour : Mars 2026';

  @override
  String get privacySection1Title => '1. Informations collectées';

  @override
  String get privacySection1Body =>
      'Nous collectons les informations que vous fournissez : nom, email, âge, poids, taille, sexe, objectifs alimentaires et photos de repas. Nous collectons aussi des données Apple Health (pas, fréquence cardiaque, VFC) si vous accordez la permission.';

  @override
  String get privacySection2Title => '2. Utilisation des informations';

  @override
  String get privacySection2Body =>
      'Vos données servent à : calculer vos objectifs personnalisés, suivre votre progression nutritionnelle, calculer votre score de longévité et fournir des conseils alimentaires IA. Nous ne vendons pas vos données.';

  @override
  String get privacySection3Title => '3. Stockage et sécurité';

  @override
  String get privacySection3Body =>
      'Vos données sont stockées de manière sécurisée sur Supabase avec des politiques de sécurité au niveau des lignes. Toutes les transmissions sont chiffrées via HTTPS/TLS.';

  @override
  String get privacySection4Title => '4. Intégration Apple Health';

  @override
  String get privacySection4Body =>
      'Si vous connectez Apple Health, nous lisons les pas, la fréquence cardiaque au repos, le VFC et l\'énergie active. Ces données ne sont pas partagées avec des tiers.';

  @override
  String get privacySection5Title => '5. Vos droits';

  @override
  String get privacySection5Body =>
      'Vous pouvez supprimer votre compte et toutes les données associées à tout moment depuis les paramètres. Vous pouvez révoquer les permissions Apple Health depuis les Réglages iOS.';

  @override
  String get privacySection6Title => '6. Conservation des données';

  @override
  String get privacySection6Body =>
      'Vos données sont conservées tant que votre compte est actif. À la suppression du compte, toutes les données sont définitivement supprimées sous 30 jours.';

  @override
  String get privacyContact =>
      'Questions ? Contactez-nous : support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Sommeil';

  @override
  String get wellnessSleepExplanation =>
      'Durée et qualité du sommeil de la nuit dernière';

  @override
  String get wellnessSleepTip =>
      'Vise 7 à 9 heures de sommeil pour une récupération optimale';

  @override
  String get sleepTrackingTitle => 'Sommeil';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Pas encore de données de sommeil';

  @override
  String get sleepLogManually => 'Enregistrer le sommeil';

  @override
  String get sleepFromAppleWatch => 'Depuis l\'Apple Watch';

  @override
  String get sleepDebtTitle => 'Dette de sommeil';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h restantes';
  }

  @override
  String get sleepNoDebt => 'Félicitations ! Pas de dette de sommeil';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Récupération en ~$nights nuits';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Moyenne sur 7 jours : ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Zone optimale : 7-9 heures';

  @override
  String get sleepDialogTitle => 'Combien d\'heures as-tu dormi cette nuit ?';

  @override
  String get sleepDialogSubtitle =>
      'Pas de souci, c\'est un pas vers l\'amélioration !';

  @override
  String get sleepDialogSave => 'Enregistrer';

  @override
  String get sleepDialogCancel => 'Annuler';

  @override
  String sleepDialogHours(String hours) {
    return '$hours heures';
  }

  @override
  String get sleepQualityGreat => 'Sommeil excellent !';

  @override
  String get sleepQualityGood => 'Bien dormi !';

  @override
  String get sleepQualityFair => 'Tu peux faire mieux';

  @override
  String get sleepQualityPoor => 'Tu as besoin de plus de sommeil';

  @override
  String get sleepTipBedtime => 'Couche-toi à la même heure chaque jour';

  @override
  String get sleepTipNoPhone => 'Pas de téléphone 30 min avant le coucher';

  @override
  String get sleepTipTemperature => 'Température de la chambre : 18-20°C';

  @override
  String get sleepSaved => 'Sommeil enregistré avec succès !';

  @override
  String get privacySleepData =>
      'Si tu connectes Apple Health, nous lisons aussi les données de sommeil pour calculer ton score de récupération et ta dette de sommeil.';

  @override
  String get paywallTitle => 'Libère tout ton potentiel';

  @override
  String get paywallSubtitle => 'Accède à toutes les fonctionnalités premium';

  @override
  String get levelBeginner => 'Débutant';

  @override
  String get levelWarrior => 'Guerrier';

  @override
  String get levelChampion => 'Champion';

  @override
  String get levelLegend => 'Légende';

  @override
  String levelUp(String level) {
    return 'Tu as atteint le niveau $level !';
  }

  @override
  String get dailyMissions => 'Missions du jour';

  @override
  String missionScanMeals(int count) {
    return 'Scanne $count repas';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Bois $count verres d\'eau';
  }

  @override
  String get missionStayUnder => 'Reste sous ta limite de calories';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Je veux perdre du poids';

  @override
  String get onboardingGoalMuscle => 'Je veux prendre du muscle';

  @override
  String get onboardingGoalMaintain => 'Je veux maintenir mon poids';

  @override
  String get onboardingAboutTitle => 'Quelques détails sur toi';

  @override
  String get onboardingPlanReady => 'Ton plan est prêt !';

  @override
  String get onboardingStartNow => 'Commencer maintenant';

  @override
  String get scanLimitReached => 'Limite de scans gratuits atteinte';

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
    return '$count scans restants';
  }

  @override
  String get scansUnlimited => 'Scans illimités';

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
  String get gymWorkouts => 'Entraînements';

  @override
  String get gymNewWorkout => 'Nouvel Entraînement';

  @override
  String get gymFromTemplate => 'Depuis un Modèle';

  @override
  String get gymDiscoverPrograms => 'Découvrir les Programmes';

  @override
  String get gymWorkoutHistory => 'Historique des Entraînements';

  @override
  String gymWorkoutCount(Object count) {
    return '$count entraînements';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days jours consécutifs';
  }

  @override
  String get gymFinish => 'Terminer';

  @override
  String get gymDiscard => 'Abandonner';

  @override
  String get gymDiscardTitle => 'Abandonner l\'entraînement ?';

  @override
  String get gymDiscardMessage =>
      'Toute la progression de cet entraînement sera perdue.';

  @override
  String get gymContinue => 'Continuer';

  @override
  String get gymWorkoutSummary => 'Résumé de l\'entraînement';

  @override
  String get gymDuration => 'Durée';

  @override
  String get gymTotalVolume => 'Volume total';

  @override
  String get gymCompletedSets => 'Séries complétées';

  @override
  String get gymRecords => 'Records';

  @override
  String get gymSave => 'Enregistrer';

  @override
  String get gymContinueWorkout => 'Continuer l\'entraînement';

  @override
  String get gymAddExercise => 'Ajouter un Exercice';

  @override
  String get gymAddExercises => 'Ajoute des exercices pour commencer';

  @override
  String get gymAddSet => 'Ajouter une série';

  @override
  String get gymAddNote => 'Ajouter une note';

  @override
  String get gymDeleteExercise => 'Supprimer l\'exercice';

  @override
  String get gymTapToComplete => 'Appuie pour compléter';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Précédent : ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Compléter la Série';

  @override
  String get gymWeight => 'POIDS (KG)';

  @override
  String get gymReps => 'RÉPÉTITIONS';

  @override
  String get gymSets => 'SÉRIES';

  @override
  String get gymWorkoutName => 'Nom de l\'entraînement';

  @override
  String gymPersonalRecords(Object count) {
    return '$count record(s) personnel(s) battu(s) !';
  }

  @override
  String get gymRestTimer => 'Repos';

  @override
  String get gymSkip => 'Passer';

  @override
  String get gymSet => 'SÉRIE';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'RÉP';

  @override
  String get pickerTitle => 'Choisir des Exercices';

  @override
  String get pickerReset => 'Réinitialiser';

  @override
  String get pickerSearch => 'Rechercher des exercices...';

  @override
  String get pickerAdd => 'Ajouter';

  @override
  String pickerSelected(Object count) {
    return '$count exercice(s) sélectionné(s)';
  }

  @override
  String get pickerAll => 'Tous';

  @override
  String get pickerChest => 'Poitrine';

  @override
  String get pickerBack => 'Dos';

  @override
  String get pickerShoulders => 'Épaules';

  @override
  String get pickerBiceps => 'Biceps';

  @override
  String get pickerTriceps => 'Triceps';

  @override
  String get pickerLegs => 'Jambes';

  @override
  String get pickerCore => 'Abdos';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Corps entier';

  @override
  String get pickerNoResults => 'Aucun exercice trouvé';

  @override
  String get pickerTryAnother =>
      'Essaie un autre terme de recherche ou crée un nouvel exercice';

  @override
  String get pickerCreateExercise => 'Créer un Exercice';

  @override
  String get pickerExerciseName => 'Nom de l\'exercice';

  @override
  String get pickerMuscleGroup => 'Groupe musculaire';

  @override
  String get pickerEquipment => 'Équipement';

  @override
  String get pickerCreate => 'Créer';

  @override
  String get pickerBarbell => 'Barre';

  @override
  String get pickerDumbbell => 'Haltère';

  @override
  String get pickerMachine => 'Machine';

  @override
  String get pickerCable => 'Câble';

  @override
  String get pickerBodyweight => 'Poids du corps';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Élastique';

  @override
  String get leaderboardTitle => 'Classement';

  @override
  String get leaderboardLongevity => 'Longévité';

  @override
  String get leaderboardStreak => 'Série';

  @override
  String get leaderboardExercises => 'Exercices';

  @override
  String get leaderboardFriends => 'Amis';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Groupes';

  @override
  String get leaderboardPts => 'pts';

  @override
  String get leaderboardDays => 'jours';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Invite des amis pour concourir !';

  @override
  String get leaderboardEmptySubtitle =>
      'Envoie des invitations et des défis à tes amis\npour grimper dans le classement.';

  @override
  String get leaderboardInviteFriends => 'Inviter des Amis';

  @override
  String get leaderboardError => 'Erreur de chargement du classement';

  @override
  String get groupsTitle => 'Groupes';

  @override
  String get groupsCode => 'Code';

  @override
  String get groupsCreateTitle => 'Créer un Nouveau Groupe';

  @override
  String get groupsCreateSubtitle =>
      'Invite des amis et affrontez-vous ensemble.';

  @override
  String get groupsName => 'Nom du groupe';

  @override
  String get groupsNameHint => 'ex. Équipe Fitness';

  @override
  String get groupsDescription => 'Description (optionnel)';

  @override
  String get groupsDescriptionHint => 'ex. Défis hebdomadaires';

  @override
  String get groupsCreate => 'Créer';

  @override
  String get groupsJoinTitle => 'Rejoindre un Groupe';

  @override
  String get groupsJoinSubtitle => 'Entre le code d\'invitation d\'un ami.';

  @override
  String get groupsInviteCode => 'Code d\'invitation';

  @override
  String get groupsInviteCodeHint => 'ex. ABC12345';

  @override
  String get groupsJoin => 'Rejoindre';

  @override
  String get groupsError => 'Erreur de chargement des groupes';

  @override
  String groupsMembers(Object count) {
    return '$count membres';
  }

  @override
  String get groupsLeaveTitle => 'Quitter le Groupe';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Es-tu sûr de vouloir quitter \"$name\" ?\nTu peux revenir à tout moment avec le code d\'invitation.';
  }

  @override
  String get groupsCancel => 'Annuler';

  @override
  String get groupsLeave => 'Quitter';

  @override
  String get groupsDetails => 'Détails du Groupe';

  @override
  String get groupsCopied => 'Code copié !';

  @override
  String get groupsNoMembers => 'Aucun membre';

  @override
  String get groupsInviteMembers =>
      'Invite des amis avec le code d\'invitation.';

  @override
  String get groupsNoResults => 'Pas encore de résultats';

  @override
  String get groupsLeaderboardWillAppear =>
      'Le classement du groupe apparaîtra ici.';

  @override
  String get groupsCreator => 'Créateur';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Défi';

  @override
  String get challengeSteps => 'Pas';

  @override
  String get challengeCalories => 'Calories';

  @override
  String get challengeExercises => 'Exercices';

  @override
  String get challengeWater => 'Eau';

  @override
  String get challengeLeaderboard => 'Classement du Défi';

  @override
  String challengeParticipants(Object count) {
    return '$count participants';
  }

  @override
  String get challengeError => 'Erreur de chargement';

  @override
  String get challengeNotFound => 'Défi introuvable';

  @override
  String get challengeNoParticipants => 'Aucun participant pour l\'instant';

  @override
  String get challengeCompleted => 'Terminé';

  @override
  String get challengeLastDay => 'Dernier jour';

  @override
  String get challengeOneDay => '1 jour restant';

  @override
  String challengeDaysLeft(Object days) {
    return '$days jours restants';
  }

  @override
  String get challengeNewChallenge => 'Nouveau Défi';

  @override
  String get challengeNoActive => 'Aucun défi actif';

  @override
  String get challengeCreateMotivation =>
      'Crée un défi pour motiver l\'équipe.';

  @override
  String get challengeYourProgress => 'Ton Progrès';

  @override
  String get calorieRemaining => 'restantes';

  @override
  String calorieOf(Object target) {
    return 'sur $target kcal';
  }

  @override
  String get paywallTerms => 'Conditions';

  @override
  String get paywallPrivacy => 'Confidentialité';

  @override
  String get exerciseCompleted => 'Exercice terminé !';

  @override
  String get homeLeaderboardTitle => 'Classement & Défis';

  @override
  String get homeLeaderboardSubtitle => 'Affronte tes amis';

  @override
  String get challengeDefault => 'Défi';

  @override
  String get challengeFinished => 'Terminé';

  @override
  String get challengeLoadError => 'Erreur lors du chargement du défi';

  @override
  String get challengeParticipantsError =>
      'Erreur lors du chargement des participants';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% terminé';
  }

  @override
  String get challengeStreak => 'Série';

  @override
  String get challengeWorkouts => 'Entraînements';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Annuler';

  @override
  String get groupDetailChallenges => 'Défis';

  @override
  String get groupDetailChallengesError =>
      'Erreur lors du chargement des défis';

  @override
  String get groupDetailCodeCopied => 'Code copié !';

  @override
  String get groupDetailCompleted => 'Terminé';

  @override
  String get groupDetailCreateChallengeHint =>
      'Crée un défi pour motiver l\'équipe.';

  @override
  String get groupDetailCreator => 'Créateur';

  @override
  String get groupDetailInvite => 'Inviter';

  @override
  String get groupDetailInviteHint =>
      'Invite des amis avec le code d\'invitation.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Depuis $date';
  }

  @override
  String get groupDetailLeaderboard => 'Classement';

  @override
  String get groupDetailLeaderboardEmpty =>
      'Le classement du groupe apparaîtra ici.';

  @override
  String get groupDetailLeave => 'Quitter';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Es-tu sûr de vouloir quitter \"$name\" ?\nTu peux rejoindre à tout moment avec le code d\'invitation.';
  }

  @override
  String get groupDetailLeaveTitle => 'Quitter le Groupe';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count membres';
  }

  @override
  String get groupDetailMembers => 'Membres';

  @override
  String get groupDetailMembersError => 'Erreur lors du chargement des membres';

  @override
  String get groupDetailNewChallenge => 'Nouveau Défi';

  @override
  String get groupDetailNoChallenges => 'Aucun défi actif';

  @override
  String get groupDetailNoMembers => 'Aucun membre';

  @override
  String get groupDetailNoResults => 'Aucun résultat pour l\'instant';

  @override
  String get groupDetailTitle => 'Détails du Groupe';

  @override
  String get groupsCodeHint => 'ex. ABC12345';

  @override
  String get groupsCodeLabel => 'Code d\'invitation';

  @override
  String get groupsCreateGroup => 'Créer';

  @override
  String get groupsCreateNew => 'Nouveau Groupe';

  @override
  String get groupsDescriptionLabel => 'Description (facultatif)';

  @override
  String get groupsEmptySubtitle =>
      'Crée un groupe ou rejoins-en un avec un code.';

  @override
  String get groupsEmptyTitle => 'Aucun groupe pour l\'instant';

  @override
  String get groupsHaveCode => 'Tu as un code ?';

  @override
  String groupsMemberCount(Object count) {
    return '$count membres';
  }

  @override
  String get groupsNameLabel => 'Nom du groupe';

  @override
  String get groupsNewGroup => 'Nouveau Groupe';

  @override
  String get gymActiveProgram => 'Programme Actif';

  @override
  String get gymActiveWorkout => 'Entraînement Actif';

  @override
  String get gymChooseTemplate => 'Choisir un Modèle';

  @override
  String gymDaysAgo(Object days) {
    return 'il y a ${days}j';
  }

  @override
  String get gymEmptySubtitle =>
      'Commence ton premier entraînement pour suivre tes progrès.';

  @override
  String get gymEmptyTitle => 'Aucun entraînement pour l\'instant';

  @override
  String get gymMyTemplates => 'Mes Modèles';

  @override
  String get gymNameWorkout => 'Nomme ton entraînement';

  @override
  String get gymNoTemplates => 'Aucun modèle enregistré';

  @override
  String get gymStartNow => 'Commencer';

  @override
  String get gymStartWorkout => 'Démarrer l\'Entraînement';

  @override
  String get gymToday => 'aujourd\'hui';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'il y a ${weeks}sem';
  }

  @override
  String get gymYesterday => 'hier';

  @override
  String get leaderboardInviteSubtitle =>
      'Envoie des invitations et des défis à tes amis\npour grimper au classement.';

  @override
  String get leaderboardInviteTitle => 'Invite des amis à concourir !';

  @override
  String get paywallAppStoreRating => '4,8 sur l\'App Store';

  @override
  String get quoteText_mens_sana => 'Un esprit sain dans un corps sain';

  @override
  String get quoteSub_mens_sana => 'Le fondement d\'une bonne vie';

  @override
  String get quoteText_carpe_diem =>
      'Cueille le jour, ne fais pas confiance au lendemain';

  @override
  String get quoteSub_carpe_diem => 'Profite de chaque instant';

  @override
  String get quoteText_per_aspera => 'Par les épreuves jusqu\'aux étoiles';

  @override
  String get quoteSub_per_aspera => 'Les défis te rendent plus fort';

  @override
  String get quoteText_veni_vidi_vici => 'Je suis venu, j\'ai vu, j\'ai vaincu';

  @override
  String get quoteSub_veni_vidi_vici => 'La victoire appartient aux déterminés';

  @override
  String get quoteText_cibus_est_medicina => 'Que ton aliment soit ta médecine';

  @override
  String get quoteSub_cibus_est_medicina =>
      'Et tu n\'auras pas besoin de médicaments';

  @override
  String get quoteText_obstacles =>
      'L\'obstacle sur le chemin devient le chemin';

  @override
  String get quoteSub_obstacles =>
      'Ce qui entrave l\'action fait avancer l\'action';

  @override
  String get quoteText_suffer_discipline =>
      'Choisis ta souffrance : la discipline ou le regret';

  @override
  String get quoteSub_suffer_discipline =>
      'La discipline pèse des grammes, le regret pèse des tonnes';

  @override
  String get quoteText_socrates_shame => 'Quelle honte de vieillir';

  @override
  String get quoteSub_socrates_shame =>
      'Sans voir ce que ton corps peut devenir';

  @override
  String get quoteText_seneca_body =>
      'Ce n\'est pas que nous ayons peu de temps';

  @override
  String get quoteSub_seneca_body => 'C\'est que nous en perdons beaucoup';

  @override
  String get quoteText_aristotle_habit =>
      'Nous sommes ce que nous faisons de manière répétée';

  @override
  String get quoteSub_aristotle_habit =>
      'L\'excellence n\'est pas un acte, mais une habitude';

  @override
  String get quoteText_ali_impossible => 'Impossible n\'est qu\'une opinion';

  @override
  String get quoteSub_ali_impossible => 'C\'est un défi qui te fait grandir';

  @override
  String get quoteText_schwarzenegger =>
      'C\'est la dernière répétition qui fait la différence';

  @override
  String get quoteSub_schwarzenegger =>
      'Les répétitions les plus dures sont celles qui comptent';

  @override
  String get quoteText_jordan_fail =>
      'J\'ai échoué plus de 9 000 fois dans ma carrière';

  @override
  String get quoteSub_jordan_fail => 'C\'est pour cela que j\'ai réussi';

  @override
  String get quoteText_nike => 'Ton corps peut presque tout faire';

  @override
  String get quoteSub_nike => 'C\'est ton esprit qu\'il faut convaincre';

  @override
  String get quoteText_bruce_lee =>
      'Je ne crains pas celui qui a pratiqué 10 000 coups de pied';

  @override
  String get quoteSub_bruce_lee =>
      'Je crains celui qui a pratiqué un seul coup de pied 10 000 fois';

  @override
  String get quoteText_gutta_cavat => 'La goutte d\'eau creuse la pierre';

  @override
  String get quoteSub_gutta_cavat =>
      'Non par la force, mais par la persévérance';

  @override
  String get quoteText_labor_omnia_vincit =>
      'Le travail acharné vient à bout de tout';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'L\'effort constant surmonte tous les obstacles';

  @override
  String get quoteText_consistency => 'Peu importe la lenteur de tes pas';

  @override
  String get quoteSub_consistency => 'Tant que tu ne t\'arrêtes pas';

  @override
  String get quoteText_mandela => 'Cela semble toujours impossible';

  @override
  String get quoteSub_mandela => 'Jusqu\'à ce que ce soit fait';

  @override
  String get quoteText_churchill =>
      'Le succès n\'est pas final, l\'échec n\'est pas fatal';

  @override
  String get quoteSub_churchill => 'C\'est le courage de continuer qui compte';

  @override
  String get quoteText_da_vinci =>
      'La simplicité est la sophistication suprême';

  @override
  String get quoteSub_da_vinci => 'Mange simplement, vis bien';

  @override
  String get quoteText_gandhi_health => 'La santé est la véritable richesse';

  @override
  String get quoteSub_gandhi_health => 'Pas les pièces d\'or et d\'argent';

  @override
  String get quoteText_water_life =>
      'L\'eau est la force motrice de toute la nature';

  @override
  String get quoteSub_water_life => 'Chaque verre te rapproche de l\'équilibre';

  @override
  String get quoteText_sleep_power => 'Le sommeil est le meilleur des remèdes';

  @override
  String get quoteSub_sleep_power => 'Un corps reposé est un corps fort';

  @override
  String get quoteText_beginning => 'Le commencement est la moitié de tout';

  @override
  String get quoteSub_beginning =>
      'Le pas le plus difficile est le premier — tu l\'as déjà fait';

  @override
  String get workoutTitle => 'Entraîne-toi';

  @override
  String get workoutSelectProgram => 'Choisir le programme';

  @override
  String get workoutContinueWhereLeft => 'Reprends là où tu t\'es arrêté';

  @override
  String get workoutExercisesIncluded => 'Exercices inclus';

  @override
  String get workoutStartWorkout => 'Démarrer l\'entraînement';

  @override
  String get workoutCustomize => 'Personnaliser';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min estimé';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count exercices';
  }

  @override
  String get workoutPause => 'Repos';

  @override
  String get workoutSkipRest => 'Passer le repos';

  @override
  String get workoutFinishBtn => 'Terminer';

  @override
  String get workoutCompleteTitle => 'Entraînement terminé !';

  @override
  String get workoutExercises => 'Exercices';

  @override
  String get workoutSets => 'Séries';

  @override
  String get workoutVolume => 'Volume';

  @override
  String get workoutCalories => 'Calories';

  @override
  String get workoutSave => 'Sauvegarder l\'entraînement';

  @override
  String get workoutReview => 'Vérifier';

  @override
  String get workoutAddSet => 'Ajouter une série';

  @override
  String get workoutSetLabel => 'SÉRIE';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'RÉP';

  @override
  String get workoutDurationLabel => 'DURÉE';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Séries incomplètes';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Il te reste $count séries. Terminer quand même ?';
  }

  @override
  String get workoutCancel => 'Annuler';

  @override
  String get workoutDiscardTitle => 'Abandonner l\'entraînement ?';

  @override
  String get workoutDiscardMessage => 'Toute la progression sera perdue.';

  @override
  String get workoutContinue => 'Continuer';

  @override
  String get workoutDiscard => 'Abandonner';

  @override
  String get workoutChooseFirst => 'Choisis ton premier entraînement';

  @override
  String workoutMinutes(int min) {
    return '$min minutes';
  }

  @override
  String get workoutChest => 'Pectoraux';

  @override
  String get workoutBack => 'Dos';

  @override
  String get workoutLegs => 'Jambes';

  @override
  String get workoutShoulders => 'Épaules';

  @override
  String get workoutArms => 'Bras';

  @override
  String get workoutFullBody => 'Corps entier';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Personnalisé';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Crée le tien';

  @override
  String workoutWorkoutName(String name) {
    return 'Entraînement $name';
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
  String get sourcesTitle => 'Sources scientifiques';

  @override
  String get sourcesCategoryCalories => 'Calories & Métabolisme';

  @override
  String get sourcesCategoryMacros => 'Macronutriments';

  @override
  String get sourcesCategoryBmi => 'Indice de Masse Corporelle';

  @override
  String get sourcesCategoryLongevity => 'Score de longévité';

  @override
  String get sourcesCaloriesDesc =>
      'Équation standard pour calculer le Métabolisme de Base (MB), utilisée par Calora Ai pour estimer les besoins caloriques journaliers.';

  @override
  String get sourcesMacrosDesc =>
      'Les fourchettes AMDR établies par l\'Institute of Medicine, utilisées pour calculer les objectifs en protéines, glucides et lipides.';

  @override
  String get sourcesBmiDesc =>
      'Classification de l\'IMC utilisée par l\'OMS pour les catégories insuffisance pondérale, poids normal, surpoids et obésité.';

  @override
  String get sourcesLongevityTitle => 'Avertissement — Indicateur estimatif';

  @override
  String get sourcesLongevityDesc =>
      'Le score de longévité affiché dans Calora Ai est un indicateur estimatif basé sur l\'IMC, l\'activité physique et les objectifs nutritionnels. Il ne constitue pas un diagnostic médical et ne remplace pas la consultation d\'un médecin.';

  @override
  String get planCitationsHeading => 'Base scientifique';

  @override
  String get planCitationCalories =>
      '• Calories : équation Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutriments : fourchettes AMDR (NIH)';

  @override
  String get planCitationBmi => '• IMC : classification de l\'OMS';

  @override
  String get planCitationLongevityDisclaimer =>
      'Le score de longévité est un indicateur estimatif, pas un diagnostic médical. Consultez un médecin pour des conseils personnalisés.';

  @override
  String get planCitationViewAll => 'Voir toutes les sources →';

  @override
  String get restorePurchasesTitle => 'Restaurer les achats';

  @override
  String get restoreSuccess => 'Achats restaurés avec succès !';

  @override
  String get restoreNoneFound => 'Aucun achat précédent trouvé.';
}
