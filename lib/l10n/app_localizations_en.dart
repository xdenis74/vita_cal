// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTagline => 'Eat well. Live long.';

  @override
  String get navHome => 'Home';

  @override
  String get navRecipes => 'Recipes';

  @override
  String get navWellness => 'Wellness';

  @override
  String get navProfile => 'Profile';

  @override
  String get authTagline => 'Eat well. Live long.';

  @override
  String get authEmailHint => 'Enter your email address';

  @override
  String get authEmailInvalid => 'Invalid email address';

  @override
  String get authPasswordHint => 'Enter your password';

  @override
  String get authPasswordMinLength => 'Password must be at least 6 characters';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authSignUp => 'Create account';

  @override
  String get authNoAccount => 'Don\'t have an account? Create one';

  @override
  String get authHasAccount => 'Already have an account? Sign in';

  @override
  String get onboardingWelcomeTitle => 'Eat well. Live long.';

  @override
  String get onboardingStartJourney => 'Start the journey';

  @override
  String get onboardingTellUsAboutYou => 'Tell us about yourself';

  @override
  String get onboardingPersonalizeDesc =>
      'We need a few details to personalize your plan.';

  @override
  String get onboardingFirstName => 'First name';

  @override
  String get onboardingFirstNameHint => 'What\'s your name?';

  @override
  String get onboardingSex => 'Sex';

  @override
  String get onboardingSexMale => 'Male';

  @override
  String get onboardingSexFemale => 'Female';

  @override
  String get onboardingAge => 'Age';

  @override
  String get onboardingWeightKg => 'Weight (kg)';

  @override
  String get onboardingHeightCm => 'Height (cm)';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingGoalTitle => 'What\'s your goal?';

  @override
  String get onboardingActivityTitle => 'How active are you?';

  @override
  String get onboardingDailyPlan => 'Your daily plan';

  @override
  String get onboardingKcalPerDay => 'kcal / day';

  @override
  String get onboardingProtein => 'Protein';

  @override
  String get onboardingCarbs => 'Carbs';

  @override
  String get onboardingFat => 'Fat';

  @override
  String get onboardingLetsStart => 'Let\'s start!';

  @override
  String get goalLoseWeight => 'Lose weight';

  @override
  String get goalMaintain => 'Maintain';

  @override
  String get goalMuscle => 'Build muscle';

  @override
  String get goalRemodel => 'Body recomposition';

  @override
  String get goalLongevity => 'Longevity';

  @override
  String get goalPerformance => 'Performance';

  @override
  String get activitySedentary => 'Sedentary';

  @override
  String get activitySedentaryDesc => 'Office, car, couch. I admit it.';

  @override
  String get activityLightlyActive => 'Lightly active';

  @override
  String get activityLightlyActiveDesc => 'Short walks, light daily movement.';

  @override
  String get activityModeratelyActive => 'Moderately active';

  @override
  String get activityModeratelyActiveDesc => 'Exercise 3-5 times a week.';

  @override
  String get activityVeryActive => 'Very active';

  @override
  String get activityVeryActiveDesc => 'Intense workouts almost daily.';

  @override
  String get activityAthlete => 'Athlete';

  @override
  String get activityAthleteDesc => 'Daily performance training.';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get mealTypeBreakfast => 'Breakfast';

  @override
  String get mealTypeLunch => 'Lunch';

  @override
  String get mealTypeDinner => 'Dinner';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String get homeCaloriesConsumed => 'kcal consumed';

  @override
  String homeRemainingCalories(int count) {
    return '$count remaining';
  }

  @override
  String get homeTodaysMeals => 'Today\'s meals';

  @override
  String get homeAdd => 'Add';

  @override
  String get homePhotographFirstMeal => 'Photograph your first meal';

  @override
  String get homeScanFood => 'Scan your food';

  @override
  String get homeDeleteMealTitle => 'Delete meal?';

  @override
  String get homeDeleteMealConfirm => 'This action cannot be undone.';

  @override
  String get homeLoadingMealsError => 'Error loading meals.';

  @override
  String get waterTitle => 'Water';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target glasses';
  }

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Carbs';

  @override
  String get macroFat => 'Fat';

  @override
  String get cameraAddMeal => 'Add a meal';

  @override
  String get cameraPhotoOrGallery =>
      'Take a photo or choose a picture of your food';

  @override
  String get cameraPhotograph => 'Take a photo';

  @override
  String get cameraOpenCamera => 'Open camera';

  @override
  String get cameraChooseGallery => 'Choose from gallery';

  @override
  String get cameraSelectExisting => 'Select an existing photo';

  @override
  String get cameraAnalyzing => 'Calora Ai is analyzing...';

  @override
  String get cameraIdentifying => 'Identifying foods...';

  @override
  String get cameraCalculating => 'Calculating nutrients...';

  @override
  String get cameraAnalysisError => 'Analysis error:';

  @override
  String get analysisKilocalories => 'kilocalories';

  @override
  String get analysisProtein => 'Protein';

  @override
  String get analysisCarbs => 'Carbs';

  @override
  String get analysisFat => 'Fat';

  @override
  String get analysisTipTitle => 'Calora Ai Tip';

  @override
  String get analysisMealType => 'Meal type';

  @override
  String get analysisAddToJournal => 'Add to journal';

  @override
  String get analysisMealAdded => 'Meal added successfully!';

  @override
  String get analysisModify => 'Modify';

  @override
  String get analysisRetakePhoto => 'Retake photo';

  @override
  String get analysisUserNotAuth => 'User not authenticated';

  @override
  String get recipesTitle => 'Recipes';

  @override
  String get recipesSearchPlaceholder => 'Search recipes...';

  @override
  String get recipesCategoryAll => 'All';

  @override
  String get recipesCategoryBreakfast => 'Breakfast';

  @override
  String get recipesCategoryLunch => 'Lunch';

  @override
  String get recipesCategoryDinner => 'Dinner';

  @override
  String get recipesCategorySnack => 'Snack';

  @override
  String get recipesCategoryQuick => 'Quick';

  @override
  String get recipesCategoryVegetarian => 'Vegetarian';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'No recipes found';

  @override
  String get recipeNutritionPerServing => 'Nutrition per serving';

  @override
  String get recipeIngredients => 'Ingredients';

  @override
  String get recipePreparationSteps => 'Preparation steps';

  @override
  String get recipeServing => 'serving';

  @override
  String get recipeServings => 'servings';

  @override
  String get recipeAddToJournalToday => 'Add to today\'s journal';

  @override
  String get recipeAddedToJournal => 'Added to today\'s journal!';

  @override
  String get recipeMustBeAuth => 'You must be signed in';

  @override
  String get recipeAddedFromCollection =>
      'Recipe added from Calora Ai collection.';

  @override
  String get addRecipeTitle => 'Add recipe';

  @override
  String get addRecipeQuote => 'We were not born for ourselves alone';

  @override
  String get addRecipeRecipeName => 'Title';

  @override
  String get addRecipeRecipeNameHint => 'Recipe name';

  @override
  String get addRecipePhoto => 'Photo';

  @override
  String get addRecipeChoosePhoto => 'Choose a photo';

  @override
  String get addRecipeChangePhoto => 'Change photo';

  @override
  String get addRecipeIngredients => 'Ingredients';

  @override
  String get addRecipeIngredient => 'Ingredient';

  @override
  String get addRecipeQuantity => 'Quantity';

  @override
  String get addRecipeAddIngredient => 'Add ingredient';

  @override
  String get addRecipeSteps => 'Preparation steps';

  @override
  String get addRecipeDescribeStep => 'Describe the step...';

  @override
  String get addRecipeAddStep => 'Add step';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Prep time (min)';

  @override
  String get addRecipeServingsCount => 'Servings';

  @override
  String get addRecipeCaloriesPerServing => 'Calories per serving';

  @override
  String get addRecipeMacrosPerServing => 'Macros per serving';

  @override
  String get addRecipeProteinG => 'Protein (g)';

  @override
  String get addRecipeCarbsG => 'Carbs (g)';

  @override
  String get addRecipeFatG => 'Fat (g)';

  @override
  String get addRecipeCategory => 'Category';

  @override
  String get addRecipeSave => 'Save recipe';

  @override
  String get addRecipeSuccess => 'Recipe added successfully!';

  @override
  String get addRecipeError => 'Error saving recipe. Please try again.';

  @override
  String get addRecipeAtLeastOneIngredient => 'Add at least one ingredient.';

  @override
  String get addRecipeAtLeastOneStep => 'Add at least one preparation step.';

  @override
  String get addRecipeEnterTitle => 'Enter a title';

  @override
  String get addRecipeRequired => 'Required';

  @override
  String get wellnessExercisesForYou => 'Exercises for you';

  @override
  String get wellnessLongevityTips => 'Tips for a long life';

  @override
  String get wellnessLongevityScore => 'Your longevity score';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calculated from streak, caloric adherence and exercises';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count consecutive days';
  }

  @override
  String get wellnessBodyRemodeling => 'Body recomposition';

  @override
  String get wellnessRecommendedExercises => 'Recommended exercises';

  @override
  String get wellnessRomeNotBuilt => 'Rome wasn\'t built in a day';

  @override
  String get exerciseStretchingName => 'Morning stretching';

  @override
  String get exerciseStretchingDesc =>
      '10 minutes of stretching for flexibility and energy.';

  @override
  String get exerciseSquatsName => 'Squats';

  @override
  String get exerciseSquatsDesc =>
      '3 sets × 15 reps. The foundation of a strong body.';

  @override
  String get exerciseGluteBridgeName => 'Glute Bridge';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 sets × 20 reps. Excellent for body recomposition.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc =>
      '3 × 45 seconds. Strong core = elegant posture.';

  @override
  String get exercisePostMealWalkName => 'Post-meal walk';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minutes of easy walking. Reduces blood sugar by 30%.';

  @override
  String get exerciseBreathingName => '4-7-8 Breathing';

  @override
  String get exerciseBreathingDesc =>
      'Inhale 4s, hold 7s, exhale 8s. Reduces stress.';

  @override
  String get tipHydrationTitle => 'Morning hydration';

  @override
  String get tipHydrationDesc =>
      'A glass of water in the morning activates your metabolism.';

  @override
  String get tipHarvardPlateTitle => 'Harvard Plate';

  @override
  String get tipHarvardPlateDesc => '½ vegetables, ¼ protein, ¼ whole grains.';

  @override
  String get tipPostMealWalkTitle => 'Post-meal walk';

  @override
  String get tipPostMealWalkDesc =>
      '15 minutes of walking reduces blood sugar by 30%.';

  @override
  String get tipSleepTitle => 'Sleep 7-8h';

  @override
  String get tipSleepDesc => 'Quality sleep is the foundation of health.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Fatty fish 2-3 times a week.';

  @override
  String get tipStressTitle => 'Stress and cortisol';

  @override
  String get tipStressDesc => 'Meditation reduces cortisol and inflammation.';

  @override
  String get tipEatRainbowTitle => 'Eat the rainbow';

  @override
  String get tipEatRainbowDesc =>
      'The more colorful your plates, the healthier.';

  @override
  String get tipMuscleTitle => 'Muscle = longevity';

  @override
  String get tipMuscleDesc => 'Muscle mass is the best predictor of longevity.';

  @override
  String get tipSocialTitle => 'Social connections';

  @override
  String get tipSocialDesc =>
      'Healthy social relationships increase life expectancy.';

  @override
  String get tipHydrationStudy =>
      'Adequate hydration is essential for metabolism, body temperature regulation, and organ function. Even mild dehydration can impair cognitive and physical performance.';

  @override
  String get tipHarvardPlateStudy =>
      'A diet rich in vegetables (half the plate), whole grains, and lean protein reduces risk of chronic disease by up to 25% compared to typical Western diets.';

  @override
  String get tipPostMealWalkStudy =>
      'Just 2-5 minutes of light walking after meals significantly reduces blood glucose spikes. The effect is most pronounced after dinner and in people with insulin resistance.';

  @override
  String get tipSleepStudy =>
      'Meta-analysis of 1.3 million participants: sleeping 7-8 hours per night is associated with lowest mortality risk. Both short (<6h) and long (>9h) sleep linked to higher risk.';

  @override
  String get tipOmega3Study =>
      'Regular consumption of omega-3 fatty acids from fish (2-3 servings/week) reduces cardiovascular mortality by 8% and coronary heart disease events by 15%.';

  @override
  String get tipStressStudy =>
      'Systematic review showing mindfulness meditation significantly reduces cortisol levels, with effects comparable to some pharmacological interventions for stress.';

  @override
  String get tipEatRainbowStudy =>
      'Consuming 5 servings of diverse fruits and vegetables daily was associated with 13% lower all-cause mortality. Greater variety of colors correlates with broader phytonutrient intake.';

  @override
  String get tipMuscleStudy =>
      'Grip strength is a stronger predictor of all-cause mortality than systolic blood pressure. Maintaining muscle mass through resistance training is one of the strongest predictors of longevity.';

  @override
  String get tipSocialStudy =>
      'Meta-analysis of 308,849 participants: strong social relationships increase survival odds by 50%, comparable in magnitude to quitting smoking.';

  @override
  String get wellnessTapToReadStudy => 'Tap to read the study';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Study by $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Read full study';

  @override
  String get profileActiveDays => 'Active days';

  @override
  String get profileMealsLogged => 'Meals logged';

  @override
  String get profileAverageCalories => 'Avg. calories';

  @override
  String get profileAchievements => 'Achievements';

  @override
  String get profileBadgeFirstStep => 'First step';

  @override
  String get profileBadge7Days => '7 consecutive days';

  @override
  String get profileBadge30Days => '30 days';

  @override
  String get profileBadge50Meals => '50 meals logged';

  @override
  String get profileBadgeFirstRecipe => 'First recipe';

  @override
  String get profileBadge100Days => '100 days';

  @override
  String get profileYourWeight => 'Your weight';

  @override
  String get profileNoRecordYet => 'No records yet';

  @override
  String get profileAddWeight => 'Add weight';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Save';

  @override
  String get profileWeeklyCalories => 'Weekly calories';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileDarkMode => 'Dark mode';

  @override
  String get profileDarkModeAutomatic => 'Changes automatically with system';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileUnits => 'Units';

  @override
  String get profileMetric => 'Metric';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get profileLanguage => 'Language';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonError => 'Error';

  @override
  String get commonSave => 'Save';

  @override
  String get commonMeal => 'Meal';

  @override
  String get commonExcellentChoice => 'Excellent choice!';

  @override
  String get proverbMensSana => 'A healthy mind in a healthy body';

  @override
  String get proverbNullaDies => 'No day without progress';

  @override
  String get proverbGuttaCavat =>
      'The drop hollows the stone, consistency beats intensity';

  @override
  String get proverbFestinaLente => 'Make haste slowly, results come gradually';

  @override
  String get proverbFaberEst =>
      'Everyone is the architect of their own destiny';

  @override
  String get proverbPerAspera => 'Through hardships to the stars';

  @override
  String get proverbInMedio => 'Virtue stands in balance';

  @override
  String get proverbOmulSfinteste => 'You give value to your habits';

  @override
  String get proverbGrijaDeAzi => 'Today\'s care prevents tomorrow\'s damage';

  @override
  String get proverbCineSeScola => 'The early bird catches the worm';

  @override
  String get proverbPicaturaMica => 'The small drop hollows the great stone';

  @override
  String get cameraAddFood => 'Add food';

  @override
  String get cameraAddFoodDesc => 'Choose how to add';

  @override
  String get cameraScanFood => 'Scan food';

  @override
  String get cameraScanFoodDesc => 'Take a photo or choose from gallery';

  @override
  String get cameraScanBarcode => 'Barcode';

  @override
  String get cameraScanBarcodeDesc => 'Scan product barcode';

  @override
  String get cameraScanLabel => 'Nutrition label';

  @override
  String get cameraScanLabelDesc => 'Take a photo of the label';

  @override
  String get cameraManualEntry => 'Manual entry';

  @override
  String get cameraManualEntryDesc => 'Enter nutritional values';

  @override
  String get cameraScanFridge => 'Scan fridge';

  @override
  String get cameraScanFridgeDesc => 'Discover recipes from ingredients';

  @override
  String get manualEntryTitle => 'Add manually';

  @override
  String get manualEntryFoodName => 'What did you eat?';

  @override
  String get manualEntryFoodNameHint => 'e.g. Large shawarma, Caesar salad';

  @override
  String get manualEntryEstimate => 'Estimate with AI';

  @override
  String get manualEntryEstimating => 'Estimating values...';

  @override
  String get manualEntryEstimated => 'Values estimated by AI';

  @override
  String get manualEntryOrManual => 'or fill in manually';

  @override
  String get manualEntryCalories => 'Calories (kcal)';

  @override
  String get manualEntryProtein => 'Protein (g)';

  @override
  String get manualEntryCarbs => 'Carbs (g)';

  @override
  String get manualEntryFat => 'Fat (g)';

  @override
  String get manualEntryQuantity => 'Quantity';

  @override
  String get manualEntryQuantityHint => 'e.g. 200g, 1 piece';

  @override
  String get manualEntryAdd => 'Add to journal';

  @override
  String get manualEntrySuccess => 'Food added successfully!';

  @override
  String get manualEntryRequiredField => 'Required field';

  @override
  String get manualEntryInvalidNumber => 'Enter a valid number';

  @override
  String get manualEntryNegativeError => 'Cannot be negative';

  @override
  String get manualEntryHighCalorieWarning => 'Over 2000 kcal per meal';

  @override
  String get wellnessScoreStreak => 'Streak';

  @override
  String get wellnessScoreExercises => 'Exercises';

  @override
  String get wellnessScoreNutrition => 'Nutrition';

  @override
  String get wellnessScoreConsistency => 'Consistency';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points points';
  }

  @override
  String get wellnessProfileError => 'Error loading profile.';

  @override
  String get barcodeTitle => 'Scan barcode';

  @override
  String get barcodePointCamera => 'Point the camera at a barcode';

  @override
  String get barcodeProductNotFound => 'Product not found';

  @override
  String get barcodeProductNotFoundDesc =>
      'This product is not in the database';

  @override
  String get barcodeTryAgain => 'Try again';

  @override
  String get barcodeAddToJournal => 'Add to journal';

  @override
  String get barcodeNutritionPer100g => 'Nutrition per 100g';

  @override
  String get barcodeServingSize => 'Serving size';

  @override
  String get barcodeNoNutrition => 'Nutritional information not available';

  @override
  String get barcodeProductAdded => 'Product added successfully!';

  @override
  String get barcodeServings => 'Servings';

  @override
  String get labelScanTitle => 'Scan label';

  @override
  String get labelScanDesc => 'Take a photo of the nutrition label';

  @override
  String get labelAnalyzing => 'Reading nutrition label...';

  @override
  String get fridgeScanTitle => 'Scan fridge';

  @override
  String get fridgeScanDesc => 'Take a photo of your fridge contents';

  @override
  String get fridgeAnalyzing => 'Analyzing fridge contents...';

  @override
  String get fridgeIdentifying => 'Identifying ingredients...';

  @override
  String get fridgeFindingRecipes => 'Finding matching recipes...';

  @override
  String get fridgeIngredientsFound => 'Ingredients found';

  @override
  String get fridgeSuggestedRecipes => 'Suggested recipes';

  @override
  String get fridgeNoRecipesFound => 'No matching recipes found';

  @override
  String get fridgeCookThis => 'Cook this';

  @override
  String fridgeServings(int count) {
    return '$count servings';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Choose language';

  @override
  String get languageSelectionContinue => 'Continue';

  @override
  String get recipeCatBreakfast => 'Breakfast';

  @override
  String get recipeCatLunch => 'Lunch';

  @override
  String get recipeCatDinner => 'Dinner';

  @override
  String get recipeCatSnack => 'Snack';

  @override
  String get recipeByAuthor => 'by';

  @override
  String get recipeDetailError => 'Error';

  @override
  String get recipeTitle_local_1 => 'Vegetable Omelette';

  @override
  String get recipeCat_local_1 => 'Breakfast';

  @override
  String get recipeIng_local_1_0 => 'Eggs';

  @override
  String get recipeIngQty_local_1_0 => '3 pcs';

  @override
  String get recipeIng_local_1_1 => 'Red bell pepper';

  @override
  String get recipeIngQty_local_1_1 => '½ pc';

  @override
  String get recipeIng_local_1_2 => 'Cherry tomatoes';

  @override
  String get recipeIngQty_local_1_2 => '5 pcs';

  @override
  String get recipeIng_local_1_3 => 'Green onion';

  @override
  String get recipeIngQty_local_1_3 => '2 stalks';

  @override
  String get recipeIng_local_1_4 => 'Feta cheese';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Olive oil';

  @override
  String get recipeIngQty_local_1_5 => '1 tbsp';

  @override
  String get recipeIng_local_1_6 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_1_6 => 'to taste';

  @override
  String get recipeStep_local_1_0 =>
      'Beat the eggs in a bowl with a pinch of salt and pepper.';

  @override
  String get recipeStep_local_1_1 =>
      'Dice the bell pepper and cherry tomatoes into small cubes, thinly slice the green onion.';

  @override
  String get recipeStep_local_1_2 =>
      'Heat the oil in a non-stick pan over medium heat.';

  @override
  String get recipeStep_local_1_3 =>
      'Pour in the beaten eggs and let them set for 1-2 minutes.';

  @override
  String get recipeStep_local_1_4 =>
      'Add the vegetables and crumbled feta cheese, fold the omelette and cook for another 2 minutes.';

  @override
  String get recipeTitle_local_2 => 'Grilled Chicken Breast';

  @override
  String get recipeCat_local_2 => 'Lunch';

  @override
  String get recipeIng_local_2_0 => 'Chicken breast';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Olive oil';

  @override
  String get recipeIngQty_local_2_1 => '1 tbsp';

  @override
  String get recipeIng_local_2_2 => 'Garlic';

  @override
  String get recipeIngQty_local_2_2 => '2 cloves';

  @override
  String get recipeIng_local_2_3 => 'Lemon';

  @override
  String get recipeIngQty_local_2_3 => '½ pc';

  @override
  String get recipeIng_local_2_4 => 'Dried oregano';

  @override
  String get recipeIngQty_local_2_4 => '1 tsp';

  @override
  String get recipeIng_local_2_5 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_2_5 => 'to taste';

  @override
  String get recipeIng_local_2_6 => 'Mixed greens';

  @override
  String get recipeIngQty_local_2_6 => 'for serving';

  @override
  String get recipeStep_local_2_0 =>
      'Marinate the chicken breast with oil, pressed garlic, lemon juice, oregano, salt and pepper for 10 minutes.';

  @override
  String get recipeStep_local_2_1 =>
      'Preheat the grill or grill pan over high heat.';

  @override
  String get recipeStep_local_2_2 =>
      'Cook the chicken for 5-6 minutes on each side until golden grill marks form.';

  @override
  String get recipeStep_local_2_3 =>
      'Let the meat rest for 3 minutes before slicing.';

  @override
  String get recipeStep_local_2_4 =>
      'Serve sliced on a bed of mixed greens with a lemon wedge.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Breakfast';

  @override
  String get recipeIng_local_3_0 => 'Rolled oats';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Almond milk';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Greek yogurt';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Chia seeds';

  @override
  String get recipeIngQty_local_3_3 => '1 tbsp';

  @override
  String get recipeIng_local_3_4 => 'Honey';

  @override
  String get recipeIngQty_local_3_4 => '1 tsp';

  @override
  String get recipeIng_local_3_5 => 'Mixed berries';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banana';

  @override
  String get recipeIngQty_local_3_6 => '½ pc';

  @override
  String get recipeStep_local_3_0 =>
      'Combine rolled oats, almond milk, yogurt and chia seeds in a jar.';

  @override
  String get recipeStep_local_3_1 => 'Add the honey and stir well.';

  @override
  String get recipeStep_local_3_2 =>
      'Cover and refrigerate overnight (at least 6 hours).';

  @override
  String get recipeStep_local_3_3 =>
      'In the morning, top with banana slices and mixed berries.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Breakfast';

  @override
  String get recipeIng_local_4_0 => 'Frozen banana';

  @override
  String get recipeIngQty_local_4_0 => '1 pc';

  @override
  String get recipeIng_local_4_1 => 'Frozen mixed berries';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Coconut milk';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Flaxseeds';

  @override
  String get recipeIngQty_local_4_4 => '1 tsp';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ pc';

  @override
  String get recipeStep_local_4_0 =>
      'Blend the frozen banana, mixed berries and coconut milk until thick and creamy.';

  @override
  String get recipeStep_local_4_1 => 'Pour the mixture into a bowl.';

  @override
  String get recipeStep_local_4_2 =>
      'Top with granola, kiwi slices and flaxseeds.';

  @override
  String get recipeTitle_local_5 => 'Avocado Toast';

  @override
  String get recipeCat_local_5 => 'Breakfast';

  @override
  String get recipeIng_local_5_0 => 'Whole wheat bread';

  @override
  String get recipeIngQty_local_5_0 => '2 slices';

  @override
  String get recipeIng_local_5_1 => 'Ripe avocado';

  @override
  String get recipeIngQty_local_5_1 => '1 pc';

  @override
  String get recipeIng_local_5_2 => 'Lemon';

  @override
  String get recipeIngQty_local_5_2 => 'a few drops';

  @override
  String get recipeIng_local_5_3 => 'Cherry tomatoes';

  @override
  String get recipeIngQty_local_5_3 => '4 pcs';

  @override
  String get recipeIng_local_5_4 => 'Chili flakes';

  @override
  String get recipeIngQty_local_5_4 => 'optional';

  @override
  String get recipeIng_local_5_5 => 'Sea salt';

  @override
  String get recipeIngQty_local_5_5 => 'a pinch';

  @override
  String get recipeStep_local_5_0 =>
      'Toast the whole wheat bread slices until crispy.';

  @override
  String get recipeStep_local_5_1 =>
      'Peel the avocado and mash it with a fork, add lemon juice and salt.';

  @override
  String get recipeStep_local_5_2 =>
      'Spread the avocado mash on the toasted bread.';

  @override
  String get recipeStep_local_5_3 =>
      'Top with halved cherry tomatoes and chili flakes.';

  @override
  String get recipeTitle_local_6 => 'Greek Salad';

  @override
  String get recipeCat_local_6 => 'Lunch';

  @override
  String get recipeIng_local_6_0 => 'Cucumbers';

  @override
  String get recipeIngQty_local_6_0 => '1 pc';

  @override
  String get recipeIng_local_6_1 => 'Tomatoes';

  @override
  String get recipeIngQty_local_6_1 => '2 pcs';

  @override
  String get recipeIng_local_6_2 => 'Green bell pepper';

  @override
  String get recipeIngQty_local_6_2 => '1 pc';

  @override
  String get recipeIng_local_6_3 => 'Red onion';

  @override
  String get recipeIngQty_local_6_3 => '½ pc';

  @override
  String get recipeIng_local_6_4 => 'Kalamata olives';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Feta cheese';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Extra virgin olive oil';

  @override
  String get recipeIngQty_local_6_6 => '2 tbsp';

  @override
  String get recipeIng_local_6_7 => 'Dried oregano';

  @override
  String get recipeIngQty_local_6_7 => '½ tsp';

  @override
  String get recipeStep_local_6_0 =>
      'Cut the cucumbers, tomatoes and bell pepper into large chunks.';

  @override
  String get recipeStep_local_6_1 =>
      'Slice the red onion into thin half-moons.';

  @override
  String get recipeStep_local_6_2 =>
      'Combine the vegetables in a large bowl, add the olives.';

  @override
  String get recipeStep_local_6_3 =>
      'Place the feta cheese on top (whole block or crumbled).';

  @override
  String get recipeStep_local_6_4 =>
      'Drizzle with olive oil and sprinkle with oregano.';

  @override
  String get recipeTitle_local_7 => 'Tuna Pasta';

  @override
  String get recipeCat_local_7 => 'Dinner';

  @override
  String get recipeIng_local_7_0 => 'Whole wheat penne';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Canned tuna in water';

  @override
  String get recipeIngQty_local_7_1 => '1 can';

  @override
  String get recipeIng_local_7_2 => 'Cherry tomatoes';

  @override
  String get recipeIngQty_local_7_2 => '8 pcs';

  @override
  String get recipeIng_local_7_3 => 'Garlic';

  @override
  String get recipeIngQty_local_7_3 => '2 cloves';

  @override
  String get recipeIng_local_7_4 => 'Olive oil';

  @override
  String get recipeIngQty_local_7_4 => '1 tbsp';

  @override
  String get recipeIng_local_7_5 => 'Fresh basil';

  @override
  String get recipeIngQty_local_7_5 => 'a few leaves';

  @override
  String get recipeIng_local_7_6 => 'Parmesan';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Cook the pasta according to package directions. Drain and reserve 50 ml of the cooking water.';

  @override
  String get recipeStep_local_7_1 =>
      'In a large pan, sauté the garlic in olive oil for 30 seconds.';

  @override
  String get recipeStep_local_7_2 =>
      'Add the halved cherry tomatoes and cook for 3-4 minutes.';

  @override
  String get recipeStep_local_7_3 =>
      'Add the drained tuna and cooked pasta, plus a splash of the cooking water.';

  @override
  String get recipeStep_local_7_4 =>
      'Serve topped with grated Parmesan and fresh basil.';

  @override
  String get recipeTitle_local_8 => 'Creamy Tomato Soup';

  @override
  String get recipeCat_local_8 => 'Lunch';

  @override
  String get recipeIng_local_8_0 => 'Canned roasted tomatoes';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Onion';

  @override
  String get recipeIngQty_local_8_1 => '1 pc';

  @override
  String get recipeIng_local_8_2 => 'Garlic';

  @override
  String get recipeIngQty_local_8_2 => '3 cloves';

  @override
  String get recipeIng_local_8_3 => 'Vegetable broth';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Cooking cream';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Olive oil';

  @override
  String get recipeIngQty_local_8_5 => '1 tbsp';

  @override
  String get recipeIng_local_8_6 => 'Dried basil';

  @override
  String get recipeIngQty_local_8_6 => '1 tsp';

  @override
  String get recipeIng_local_8_7 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_8_7 => 'to taste';

  @override
  String get recipeStep_local_8_0 =>
      'Sauté the diced onion and garlic in olive oil for 3-4 minutes.';

  @override
  String get recipeStep_local_8_1 =>
      'Add the canned tomatoes, broth and basil. Simmer for 15 minutes.';

  @override
  String get recipeStep_local_8_2 =>
      'Blend everything with an immersion blender until smooth.';

  @override
  String get recipeStep_local_8_3 =>
      'Stir in the cream and season with salt and pepper.';

  @override
  String get recipeStep_local_8_4 =>
      'Serve hot with a swirl of cream and croutons.';

  @override
  String get recipeTitle_local_9 => 'Grilled Salmon';

  @override
  String get recipeCat_local_9 => 'Dinner';

  @override
  String get recipeIng_local_9_0 => 'Salmon fillet';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Olive oil';

  @override
  String get recipeIngQty_local_9_1 => '1 tbsp';

  @override
  String get recipeIng_local_9_2 => 'Lemon';

  @override
  String get recipeIngQty_local_9_2 => '1 pc';

  @override
  String get recipeIng_local_9_3 => 'Fresh dill';

  @override
  String get recipeIngQty_local_9_3 => '2 tbsp';

  @override
  String get recipeIng_local_9_4 => 'Asparagus';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_9_5 => 'to taste';

  @override
  String get recipeStep_local_9_0 =>
      'Season the salmon fillet with salt, pepper and lemon juice.';

  @override
  String get recipeStep_local_9_1 =>
      'Preheat the grill to high heat. Brush the salmon with olive oil.';

  @override
  String get recipeStep_local_9_2 =>
      'Grill the salmon skin-side down for 4 minutes, then flip and cook for another 3 minutes.';

  @override
  String get recipeStep_local_9_3 =>
      'Meanwhile, grill the asparagus brushed with oil for 3-4 minutes.';

  @override
  String get recipeStep_local_9_4 =>
      'Serve the salmon over the asparagus with fresh dill and a lemon wedge.';

  @override
  String get recipeTitle_local_10 => 'Caesar Salad';

  @override
  String get recipeCat_local_10 => 'Lunch';

  @override
  String get recipeIng_local_10_0 => 'Romaine lettuce';

  @override
  String get recipeIngQty_local_10_0 => '1 large head';

  @override
  String get recipeIng_local_10_1 => 'Grilled chicken breast';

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
  String get recipeIng_local_10_4 => 'Caesar dressing';

  @override
  String get recipeIngQty_local_10_4 => '2 tbsp';

  @override
  String get recipeIng_local_10_5 => 'Lemon';

  @override
  String get recipeIngQty_local_10_5 => 'a few drops';

  @override
  String get recipeStep_local_10_0 =>
      'Wash and tear the romaine lettuce into large pieces.';

  @override
  String get recipeStep_local_10_1 =>
      'Slice the cooked chicken breast into thin strips.';

  @override
  String get recipeStep_local_10_2 =>
      'Toss the lettuce with the Caesar dressing.';

  @override
  String get recipeStep_local_10_3 =>
      'Top with the chicken, croutons and grated Parmesan.';

  @override
  String get recipeStep_local_10_4 =>
      'Drizzle with a few drops of lemon juice and serve immediately.';

  @override
  String get recipeTitle_local_11 => 'Polenta with Cheese';

  @override
  String get recipeCat_local_11 => 'Dinner';

  @override
  String get recipeIng_local_11_0 => 'Cornmeal';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Water';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Telemea cheese';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Sour cream';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Butter';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Salt';

  @override
  String get recipeIngQty_local_11_5 => '½ tsp';

  @override
  String get recipeStep_local_11_0 =>
      'Bring the salted water to a boil in a pot.';

  @override
  String get recipeStep_local_11_1 =>
      'When boiling, gradually add the cornmeal while stirring continuously.';

  @override
  String get recipeStep_local_11_2 =>
      'Cook on low heat for 20 minutes, stirring occasionally.';

  @override
  String get recipeStep_local_11_3 =>
      'Serve the hot polenta with crumbled telemea cheese, sour cream and a knob of butter on top.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Lunch';

  @override
  String get recipeIng_local_12_0 => 'Brown rice';

  @override
  String get recipeIngQty_local_12_0 => '80 g (dry)';

  @override
  String get recipeIng_local_12_1 => 'Canned chickpeas';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Avocado';

  @override
  String get recipeIngQty_local_12_2 => '½ pc';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Carrot';

  @override
  String get recipeIngQty_local_12_4 => '1 pc';

  @override
  String get recipeIng_local_12_5 => 'Red cabbage';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Tahini sauce';

  @override
  String get recipeIngQty_local_12_6 => '2 tbsp';

  @override
  String get recipeIng_local_12_7 => 'Sesame seeds';

  @override
  String get recipeIngQty_local_12_7 => '1 tsp';

  @override
  String get recipeStep_local_12_0 =>
      'Cook the brown rice according to package directions.';

  @override
  String get recipeStep_local_12_1 =>
      'Grate the carrot and julienne the red cabbage. Slice the avocado.';

  @override
  String get recipeStep_local_12_2 =>
      'Warm the chickpeas in a pan with a pinch of paprika and salt for 3 minutes.';

  @override
  String get recipeStep_local_12_3 =>
      'Arrange everything in a bowl: rice, chickpeas, avocado, edamame, carrot, cabbage.';

  @override
  String get recipeStep_local_12_4 =>
      'Drizzle with tahini sauce and sprinkle with sesame seeds.';

  @override
  String get recipeTitle_local_13 => 'Protein Pancakes';

  @override
  String get recipeCat_local_13 => 'Breakfast';

  @override
  String get recipeIng_local_13_0 => 'Ripe banana';

  @override
  String get recipeIngQty_local_13_0 => '1 pc';

  @override
  String get recipeIng_local_13_1 => 'Eggs';

  @override
  String get recipeIngQty_local_13_1 => '2 pcs';

  @override
  String get recipeIng_local_13_2 => 'Vanilla whey protein';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Rolled oats';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Baking soda';

  @override
  String get recipeIngQty_local_13_4 => 'a pinch';

  @override
  String get recipeIng_local_13_5 => 'Mixed berries';

  @override
  String get recipeIngQty_local_13_5 => 'for topping';

  @override
  String get recipeIng_local_13_6 => 'Maple syrup';

  @override
  String get recipeIngQty_local_13_6 => '1 tsp';

  @override
  String get recipeStep_local_13_0 =>
      'Blend the banana, eggs, protein powder, oats and baking soda until you get a smooth batter.';

  @override
  String get recipeStep_local_13_1 =>
      'Heat a non-stick pan over medium-low heat.';

  @override
  String get recipeStep_local_13_2 =>
      'Pour about 2 tablespoons of batter for each pancake.';

  @override
  String get recipeStep_local_13_3 =>
      'Cook for 2 minutes on one side (until bubbles form), then flip for 1 minute.';

  @override
  String get recipeStep_local_13_4 =>
      'Serve stacked with mixed berries and a drizzle of maple syrup.';

  @override
  String get recipeTitle_local_14 => 'Chicken Wrap';

  @override
  String get recipeCat_local_14 => 'Lunch';

  @override
  String get recipeIng_local_14_0 => 'Whole wheat tortilla';

  @override
  String get recipeIngQty_local_14_0 => '1 large';

  @override
  String get recipeIng_local_14_1 => 'Cooked chicken breast';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Iceberg lettuce';

  @override
  String get recipeIngQty_local_14_2 => '2 leaves';

  @override
  String get recipeIng_local_14_3 => 'Tomatoes';

  @override
  String get recipeIngQty_local_14_3 => '½ pc';

  @override
  String get recipeIng_local_14_4 => 'Greek yogurt';

  @override
  String get recipeIngQty_local_14_4 => '2 tbsp';

  @override
  String get recipeIng_local_14_5 => 'Dijon mustard';

  @override
  String get recipeIngQty_local_14_5 => '1 tsp';

  @override
  String get recipeIng_local_14_6 => 'Sweet corn kernels';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Mix the yogurt with the mustard for the dressing.';

  @override
  String get recipeStep_local_14_1 => 'Spread the dressing on the tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Add the torn lettuce, sliced chicken, sliced tomatoes and corn.';

  @override
  String get recipeStep_local_14_3 =>
      'Roll the tortilla tightly, folding in the ends first.';

  @override
  String get recipeStep_local_14_4 => 'Cut diagonally in half and serve.';

  @override
  String get recipeTitle_local_15 => 'Quinoa Bowl';

  @override
  String get recipeCat_local_15 => 'Dinner';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (dry)';

  @override
  String get recipeIng_local_15_1 => 'Sweet potato';

  @override
  String get recipeIngQty_local_15_1 => '1 medium';

  @override
  String get recipeIng_local_15_2 => 'Fresh spinach';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Canned chickpeas';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Sun-dried tomatoes';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Olive oil';

  @override
  String get recipeIngQty_local_15_5 => '1 tbsp';

  @override
  String get recipeIng_local_15_6 => 'Lemon';

  @override
  String get recipeIngQty_local_15_6 => '½ pc';

  @override
  String get recipeIng_local_15_7 => 'Pumpkin seeds';

  @override
  String get recipeIngQty_local_15_7 => '1 tbsp';

  @override
  String get recipeStep_local_15_0 =>
      'Cook the quinoa according to package directions (usually 15 minutes in double the water).';

  @override
  String get recipeStep_local_15_1 =>
      'Dice the sweet potato and roast at 200°C for 15 minutes with a little oil.';

  @override
  String get recipeStep_local_15_2 =>
      'Warm the chickpeas in a pan with a pinch of paprika.';

  @override
  String get recipeStep_local_15_3 =>
      'Arrange in a bowl: quinoa, sweet potato, spinach, chickpeas, sun-dried tomatoes.';

  @override
  String get recipeStep_local_15_4 =>
      'Drizzle with olive oil and lemon juice, sprinkle with pumpkin seeds.';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'Body Mass Index';

  @override
  String get profileBmiUnderweight => 'Underweight';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Overweight';

  @override
  String get profileBmiObese => 'Obese';

  @override
  String get homeLongevityScore => 'Longevity Score';

  @override
  String homeBiologicalAge(int age) {
    return 'Your body is $age years old';
  }

  @override
  String get homeLongevityMotivationHigh => 'Excellent! Keep it up!';

  @override
  String get homeLongevityMotivationMedium => 'Good progress, keep going!';

  @override
  String get homeLongevityMotivationLow => 'Every step counts!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'You\'re adding $years years to your life';
  }

  @override
  String homeStreakDays(int count) {
    return '$count days';
  }

  @override
  String get profileBadge200Meals => '200 meals';

  @override
  String get profileBadge365Days => '365 days';

  @override
  String get profileBadgeHealthyBmi => 'Healthy BMI';

  @override
  String get wellnessAiGuidance => 'Personalized guidance';

  @override
  String get aiGuidanceLowCalories =>
      'You haven\'t eaten much today. Remember to fuel your body!';

  @override
  String get aiGuidanceHighCalories =>
      'You\'ve slightly exceeded your target. Tomorrow is a new day!';

  @override
  String get aiGuidanceGoodCalories =>
      'Excellent! You\'re on track with your calories today.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count consecutive days! Your habits are building longevity.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'All exercises completed! Your longevity score is rising.';

  @override
  String get aiGuidanceExerciseReminder =>
      'You still have exercises to do today. Every movement counts!';

  @override
  String get aiGuidanceHydration =>
      'Don\'t forget water! Hydration is the key to energy.';

  @override
  String get aiGuidanceWalk =>
      'A 15 min post-meal walk reduces blood sugar by 30%.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get languageSelectionSubtitle =>
      'You can change this later in settings';

  @override
  String get offlineBanner => 'No internet connection';

  @override
  String get onboardingDietaryTitle => 'Any dietary preferences?';

  @override
  String get onboardingDietarySubtitle =>
      'We\'ll tailor recipes and tips for you';

  @override
  String get onboardingDietaryNone => 'No restrictions';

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
  String get onboardingWaterTitle => 'Daily water goal';

  @override
  String get onboardingWaterSubtitle => 'How many glasses of water per day?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count glasses';
  }

  @override
  String get onboardingMealsTitle => 'Meals per day';

  @override
  String get onboardingMealsSubtitle => 'How many meals do you usually eat?';

  @override
  String onboardingMealsCount(int count) {
    return '$count meals';
  }

  @override
  String get onboardingNotifTitle => 'Stay on track';

  @override
  String get onboardingNotifSubtitle =>
      'Get gentle reminders for meals, water and exercises';

  @override
  String get onboardingNotifEnable => 'Enable notifications';

  @override
  String get onboardingNotifSkip => 'Maybe later';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Stuffed Cabbage Rolls)';

  @override
  String get recipeCat_local_16 => 'Dinner';

  @override
  String get recipeIng_local_16_0 => 'Sour cabbage leaves';

  @override
  String get recipeIngQty_local_16_0 => '8 pcs';

  @override
  String get recipeIng_local_16_1 => 'Mixed ground meat';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Rice';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Onion';

  @override
  String get recipeIngQty_local_16_3 => '1 pc';

  @override
  String get recipeIng_local_16_4 => 'Tomato paste';

  @override
  String get recipeIngQty_local_16_4 => '2 tbsp';

  @override
  String get recipeIng_local_16_5 => 'Sour cream';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_16_6 => 'to taste';

  @override
  String get recipeStep_local_16_0 =>
      'Prepare the filling by mixing ground meat with cooked rice, finely diced onion, salt and pepper.';

  @override
  String get recipeStep_local_16_1 =>
      'Place a spoonful of filling on each cabbage leaf and roll tightly, tucking in the ends.';

  @override
  String get recipeStep_local_16_2 =>
      'Layer the rolls in a heavy pot, adding tomato paste mixed with water between layers.';

  @override
  String get recipeStep_local_16_3 =>
      'Cover and simmer on low heat for 2 hours, checking the liquid level periodically.';

  @override
  String get recipeStep_local_16_4 => 'Serve hot with sour cream on top.';

  @override
  String get recipeTitle_local_17 => 'Ciorba de Burta (Tripe Soup)';

  @override
  String get recipeCat_local_17 => 'Lunch';

  @override
  String get recipeIng_local_17_0 => 'Beef tripe';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Onion';

  @override
  String get recipeIngQty_local_17_1 => '1 pc';

  @override
  String get recipeIng_local_17_2 => 'Carrot';

  @override
  String get recipeIngQty_local_17_2 => '1 pc';

  @override
  String get recipeIng_local_17_3 => 'Garlic';

  @override
  String get recipeIngQty_local_17_3 => '4 cloves';

  @override
  String get recipeIng_local_17_4 => 'Sour cream';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Egg yolks';

  @override
  String get recipeIngQty_local_17_5 => '2 pcs';

  @override
  String get recipeIng_local_17_6 => 'Vinegar';

  @override
  String get recipeIngQty_local_17_6 => '2 tbsp';

  @override
  String get recipeIng_local_17_7 => 'Hot peppers';

  @override
  String get recipeIngQty_local_17_7 => 'to taste';

  @override
  String get recipeStep_local_17_0 =>
      'Boil the cleaned tripe in salted water for 2-3 hours until tender.';

  @override
  String get recipeStep_local_17_1 => 'Cut the cooked tripe into thin strips.';

  @override
  String get recipeStep_local_17_2 =>
      'Sauté diced onion and grated carrot, add to the tripe broth.';

  @override
  String get recipeStep_local_17_3 =>
      'Simmer for 15 minutes, then add the tripe strips.';

  @override
  String get recipeStep_local_17_4 =>
      'Mix egg yolks with sour cream and vinegar, temper with hot broth, then stir into the soup.';

  @override
  String get recipeStep_local_17_5 =>
      'Serve hot with hot peppers and extra vinegar on the side.';

  @override
  String get recipeTitle_local_18 => 'Ardei Umpluti (Stuffed Bell Peppers)';

  @override
  String get recipeCat_local_18 => 'Dinner';

  @override
  String get recipeIng_local_18_0 => 'Bell peppers';

  @override
  String get recipeIngQty_local_18_0 => '4 pcs';

  @override
  String get recipeIng_local_18_1 => 'Ground pork and beef mix';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Rice';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Onion';

  @override
  String get recipeIngQty_local_18_3 => '1 pc';

  @override
  String get recipeIng_local_18_4 => 'Canned tomatoes';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Sour cream';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Fresh parsley';

  @override
  String get recipeIngQty_local_18_6 => 'a handful';

  @override
  String get recipeStep_local_18_0 =>
      'Hollow out the peppers, removing seeds and membranes.';

  @override
  String get recipeStep_local_18_1 =>
      'Mix ground meat with cooked rice, diced onion, chopped parsley, salt and pepper.';

  @override
  String get recipeStep_local_18_2 =>
      'Stuff each pepper with the filling and place upright in a pot.';

  @override
  String get recipeStep_local_18_3 =>
      'Pour canned tomatoes over the peppers, add water to half cover, and simmer for 45 minutes.';

  @override
  String get recipeStep_local_18_4 => 'Serve with sour cream on top.';

  @override
  String get recipeTitle_local_19 => 'Energy Balls';

  @override
  String get recipeCat_local_19 => 'Snack';

  @override
  String get recipeIng_local_19_0 => 'Rolled oats';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Peanut butter';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Honey';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Dark chocolate chips';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Chia seeds';

  @override
  String get recipeIngQty_local_19_4 => '1 tbsp';

  @override
  String get recipeIng_local_19_5 => 'Coconut flakes';

  @override
  String get recipeIngQty_local_19_5 => 'for rolling';

  @override
  String get recipeStep_local_19_0 =>
      'Mix oats, peanut butter, honey, chocolate chips and chia seeds in a bowl.';

  @override
  String get recipeStep_local_19_1 =>
      'Refrigerate the mixture for 15 minutes until firm.';

  @override
  String get recipeStep_local_19_2 =>
      'Roll into bite-sized balls using wet hands.';

  @override
  String get recipeStep_local_19_3 =>
      'Roll each ball in coconut flakes and refrigerate for at least 30 minutes.';

  @override
  String get recipeTitle_local_20 => 'Teriyaki Salmon Bowl';

  @override
  String get recipeCat_local_20 => 'Dinner';

  @override
  String get recipeIng_local_20_0 => 'Salmon fillet';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Soy sauce';

  @override
  String get recipeIngQty_local_20_1 => '2 tbsp';

  @override
  String get recipeIng_local_20_2 => 'Honey';

  @override
  String get recipeIngQty_local_20_2 => '1 tbsp';

  @override
  String get recipeIng_local_20_3 => 'Sesame oil';

  @override
  String get recipeIngQty_local_20_3 => '1 tsp';

  @override
  String get recipeIng_local_20_4 => 'Steamed broccoli';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Jasmine rice';

  @override
  String get recipeIngQty_local_20_5 => '100 g dry';

  @override
  String get recipeIng_local_20_6 => 'Sesame seeds';

  @override
  String get recipeIngQty_local_20_6 => '1 tsp';

  @override
  String get recipeStep_local_20_0 =>
      'Mix soy sauce, honey and sesame oil for the teriyaki glaze.';

  @override
  String get recipeStep_local_20_1 =>
      'Marinate the salmon in half the glaze for 10 minutes.';

  @override
  String get recipeStep_local_20_2 =>
      'Cook the rice according to package directions, steam the broccoli.';

  @override
  String get recipeStep_local_20_3 =>
      'Pan-sear the salmon for 3-4 minutes each side, brushing with remaining glaze.';

  @override
  String get recipeStep_local_20_4 =>
      'Serve in a bowl with rice and broccoli, sprinkled with sesame seeds.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Lunch';

  @override
  String get recipeIng_local_21_0 => 'Ripe tomatoes';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Cucumber';

  @override
  String get recipeIngQty_local_21_1 => '1 pc';

  @override
  String get recipeIng_local_21_2 => 'Red bell pepper';

  @override
  String get recipeIngQty_local_21_2 => '1 pc';

  @override
  String get recipeIng_local_21_3 => 'Garlic';

  @override
  String get recipeIngQty_local_21_3 => '1 clove';

  @override
  String get recipeIng_local_21_4 => 'Olive oil';

  @override
  String get recipeIngQty_local_21_4 => '2 tbsp';

  @override
  String get recipeIng_local_21_5 => 'Sherry vinegar';

  @override
  String get recipeIngQty_local_21_5 => '1 tbsp';

  @override
  String get recipeStep_local_21_0 =>
      'Roughly chop tomatoes, cucumber and bell pepper.';

  @override
  String get recipeStep_local_21_1 =>
      'Blend all vegetables with garlic, olive oil and vinegar until smooth.';

  @override
  String get recipeStep_local_21_2 =>
      'Season with salt and pepper, refrigerate for at least 1 hour.';

  @override
  String get recipeStep_local_21_3 =>
      'Serve cold with a drizzle of olive oil and diced cucumber on top.';

  @override
  String get recipeTitle_local_22 => 'Turkey Stir-Fry';

  @override
  String get recipeCat_local_22 => 'Dinner';

  @override
  String get recipeIng_local_22_0 => 'Turkey breast';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Mixed bell peppers';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Broccoli florets';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Soy sauce';

  @override
  String get recipeIngQty_local_22_3 => '2 tbsp';

  @override
  String get recipeIng_local_22_4 => 'Ginger';

  @override
  String get recipeIngQty_local_22_4 => '1 tsp grated';

  @override
  String get recipeIng_local_22_5 => 'Garlic';

  @override
  String get recipeIngQty_local_22_5 => '2 cloves';

  @override
  String get recipeIng_local_22_6 => 'Brown rice';

  @override
  String get recipeIngQty_local_22_6 => '100 g dry';

  @override
  String get recipeStep_local_22_0 =>
      'Cook brown rice according to package directions.';

  @override
  String get recipeStep_local_22_1 =>
      'Slice turkey into strips, stir-fry in a hot wok for 3-4 minutes.';

  @override
  String get recipeStep_local_22_2 =>
      'Add sliced peppers, broccoli, minced garlic and grated ginger, cook for 4 minutes.';

  @override
  String get recipeStep_local_22_3 =>
      'Pour soy sauce over and toss to coat evenly.';

  @override
  String get recipeStep_local_22_4 => 'Serve the stir-fry over brown rice.';

  @override
  String get recipeTitle_local_23 => 'Egg White Omelette';

  @override
  String get recipeCat_local_23 => 'Breakfast';

  @override
  String get recipeIng_local_23_0 => 'Egg whites';

  @override
  String get recipeIngQty_local_23_0 => '5 pcs';

  @override
  String get recipeIng_local_23_1 => 'Fresh spinach';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Mushrooms';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Low-fat cheese';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Cherry tomatoes';

  @override
  String get recipeIngQty_local_23_4 => '4 pcs';

  @override
  String get recipeIng_local_23_5 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_23_5 => 'to taste';

  @override
  String get recipeStep_local_23_0 =>
      'Whisk egg whites with salt and pepper until slightly frothy.';

  @override
  String get recipeStep_local_23_1 =>
      'Sauté sliced mushrooms and spinach in a non-stick pan for 2 minutes.';

  @override
  String get recipeStep_local_23_2 =>
      'Pour in the egg whites and cook on medium-low heat until almost set.';

  @override
  String get recipeStep_local_23_3 =>
      'Add halved tomatoes and cheese, fold and serve immediately.';

  @override
  String get recipeTitle_local_24 => 'Lamb Chops with Herbs';

  @override
  String get recipeCat_local_24 => 'Dinner';

  @override
  String get recipeIng_local_24_0 => 'Lamb chops';

  @override
  String get recipeIngQty_local_24_0 => '4 pcs';

  @override
  String get recipeIng_local_24_1 => 'Fresh rosemary';

  @override
  String get recipeIngQty_local_24_1 => '2 sprigs';

  @override
  String get recipeIng_local_24_2 => 'Fresh thyme';

  @override
  String get recipeIngQty_local_24_2 => '2 sprigs';

  @override
  String get recipeIng_local_24_3 => 'Garlic';

  @override
  String get recipeIngQty_local_24_3 => '3 cloves';

  @override
  String get recipeIng_local_24_4 => 'Olive oil';

  @override
  String get recipeIngQty_local_24_4 => '2 tbsp';

  @override
  String get recipeIng_local_24_5 => 'Lemon';

  @override
  String get recipeIngQty_local_24_5 => '1 pc';

  @override
  String get recipeIng_local_24_6 => 'Sweet potato';

  @override
  String get recipeIngQty_local_24_6 => '1 medium';

  @override
  String get recipeIng_local_24_7 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_24_7 => 'to taste';

  @override
  String get recipeStep_local_24_0 =>
      'Rub lamb chops with olive oil, minced garlic, chopped rosemary and thyme, salt and pepper.';

  @override
  String get recipeStep_local_24_1 =>
      'Let marinate at room temperature for 20 minutes.';

  @override
  String get recipeStep_local_24_2 =>
      'Meanwhile, dice sweet potato and roast at 200C for 20 minutes.';

  @override
  String get recipeStep_local_24_3 =>
      'Heat a cast iron skillet to high. Sear lamb chops 3 minutes per side for medium-rare.';

  @override
  String get recipeStep_local_24_4 =>
      'Rest the meat for 5 minutes before serving.';

  @override
  String get recipeStep_local_24_5 =>
      'Plate with roasted sweet potato and a squeeze of lemon.';

  @override
  String get recipeTitle_local_25 => 'Banana Oat Smoothie';

  @override
  String get recipeCat_local_25 => 'Breakfast';

  @override
  String get recipeIng_local_25_0 => 'Ripe banana';

  @override
  String get recipeIngQty_local_25_0 => '1 pc';

  @override
  String get recipeIng_local_25_1 => 'Rolled oats';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Milk';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Cinnamon';

  @override
  String get recipeIngQty_local_25_3 => '1/2 tsp';

  @override
  String get recipeIng_local_25_4 => 'Honey';

  @override
  String get recipeIngQty_local_25_4 => '1 tsp';

  @override
  String get recipeIng_local_25_5 => 'Ice cubes';

  @override
  String get recipeIngQty_local_25_5 => '4 pcs';

  @override
  String get recipeStep_local_25_0 =>
      'Add banana, oats, milk, cinnamon and honey to a blender.';

  @override
  String get recipeStep_local_25_1 =>
      'Add ice cubes and blend on high for 45 seconds until smooth.';

  @override
  String get recipeStep_local_25_2 => 'Pour into a tall glass.';

  @override
  String get recipeStep_local_25_3 =>
      'Top with a sprinkle of cinnamon and serve immediately.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Romanian Moussaka)';

  @override
  String get recipeCat_local_26 => 'Dinner';

  @override
  String get recipeIng_local_26_0 => 'Potatoes';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Ground beef';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Onion';

  @override
  String get recipeIngQty_local_26_2 => '1 pc';

  @override
  String get recipeIng_local_26_3 => 'Eggs';

  @override
  String get recipeIngQty_local_26_3 => '3 pcs';

  @override
  String get recipeIng_local_26_4 => 'Sour cream';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Canned tomatoes';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Butter';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Fresh dill';

  @override
  String get recipeIngQty_local_26_7 => 'a handful';

  @override
  String get recipeStep_local_26_0 =>
      'Peel and slice potatoes thinly, parboil for 5 minutes.';

  @override
  String get recipeStep_local_26_1 =>
      'Brown ground beef with diced onion, add canned tomatoes, season and simmer 10 minutes.';

  @override
  String get recipeStep_local_26_2 =>
      'Grease a baking dish with butter, layer potatoes and meat sauce alternately.';

  @override
  String get recipeStep_local_26_3 =>
      'Beat eggs with sour cream, pour over the top layer.';

  @override
  String get recipeStep_local_26_4 =>
      'Bake at 180C for 35-40 minutes until golden on top.';

  @override
  String get recipeStep_local_26_5 =>
      'Let rest 5 minutes, garnish with fresh dill and serve.';

  @override
  String get recipeTitle_local_27 => 'Greek Yogurt Bowl';

  @override
  String get recipeCat_local_27 => 'Breakfast';

  @override
  String get recipeIng_local_27_0 => 'Greek yogurt';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Honey';

  @override
  String get recipeIngQty_local_27_1 => '1 tbsp';

  @override
  String get recipeIng_local_27_2 => 'Walnuts';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Fresh berries';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Spoon yogurt into a bowl.';

  @override
  String get recipeStep_local_27_1 =>
      'Top with granola, walnuts and fresh berries.';

  @override
  String get recipeStep_local_27_2 =>
      'Drizzle with honey and serve immediately.';

  @override
  String get recipeTitle_local_28 => 'Chicken Tikka Bowl';

  @override
  String get recipeCat_local_28 => 'Lunch';

  @override
  String get recipeIng_local_28_0 => 'Chicken thigh';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Greek yogurt marinade';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Tikka spice mix';

  @override
  String get recipeIngQty_local_28_2 => '1 tbsp';

  @override
  String get recipeIng_local_28_3 => 'Basmati rice';

  @override
  String get recipeIngQty_local_28_3 => '100 g dry';

  @override
  String get recipeIng_local_28_4 => 'Cucumber';

  @override
  String get recipeIngQty_local_28_4 => '1/2 pc';

  @override
  String get recipeIng_local_28_5 => 'Red onion';

  @override
  String get recipeIngQty_local_28_5 => '1/4 pc';

  @override
  String get recipeIng_local_28_6 => 'Fresh cilantro';

  @override
  String get recipeIngQty_local_28_6 => 'a handful';

  @override
  String get recipeStep_local_28_0 =>
      'Marinate diced chicken in yogurt and tikka spices for at least 30 minutes.';

  @override
  String get recipeStep_local_28_1 =>
      'Cook basmati rice according to package directions.';

  @override
  String get recipeStep_local_28_2 =>
      'Grill or pan-fry marinated chicken for 6-8 minutes until charred.';

  @override
  String get recipeStep_local_28_3 =>
      'Dice cucumber and red onion for a quick salad.';

  @override
  String get recipeStep_local_28_4 =>
      'Assemble the bowl with rice, chicken, salad and fresh cilantro.';

  @override
  String get recipeTitle_local_29 => 'Caprese Toast';

  @override
  String get recipeCat_local_29 => 'Breakfast';

  @override
  String get recipeIng_local_29_0 => 'Sourdough bread';

  @override
  String get recipeIngQty_local_29_0 => '2 slices';

  @override
  String get recipeIng_local_29_1 => 'Fresh mozzarella';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Ripe tomatoes';

  @override
  String get recipeIngQty_local_29_2 => '1 large';

  @override
  String get recipeIng_local_29_3 => 'Fresh basil';

  @override
  String get recipeIngQty_local_29_3 => '4 leaves';

  @override
  String get recipeIng_local_29_4 => 'Balsamic glaze';

  @override
  String get recipeIngQty_local_29_4 => '1 tbsp';

  @override
  String get recipeIng_local_29_5 => 'Olive oil';

  @override
  String get recipeIngQty_local_29_5 => '1 tsp';

  @override
  String get recipeStep_local_29_0 =>
      'Toast the sourdough bread until golden and crispy.';

  @override
  String get recipeStep_local_29_1 =>
      'Slice mozzarella and tomatoes into even rounds.';

  @override
  String get recipeStep_local_29_2 =>
      'Layer tomato and mozzarella on toast, add basil leaves.';

  @override
  String get recipeStep_local_29_3 =>
      'Drizzle with balsamic glaze and olive oil, season with salt.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Romanian Pork Stew)';

  @override
  String get recipeCat_local_30 => 'Dinner';

  @override
  String get recipeIng_local_30_0 => 'Pork shoulder';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Smoked sausage';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Tomato sauce';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Red bell pepper';

  @override
  String get recipeIngQty_local_30_3 => '1 pc';

  @override
  String get recipeIng_local_30_4 => 'Garlic';

  @override
  String get recipeIngQty_local_30_4 => '4 cloves';

  @override
  String get recipeIng_local_30_5 => 'Paprika';

  @override
  String get recipeIngQty_local_30_5 => '1 tbsp';

  @override
  String get recipeIng_local_30_6 => 'Eggs';

  @override
  String get recipeIngQty_local_30_6 => '2 pcs';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'for serving';

  @override
  String get recipeStep_local_30_0 =>
      'Cut pork into cubes and brown in a heavy pot over high heat.';

  @override
  String get recipeStep_local_30_1 =>
      'Add sliced sausage, diced bell pepper and minced garlic, cook for 5 minutes.';

  @override
  String get recipeStep_local_30_2 =>
      'Stir in tomato sauce and paprika, add water to cover, and simmer for 30 minutes.';

  @override
  String get recipeStep_local_30_3 =>
      'In the last 5 minutes, fry eggs sunny-side up in a separate pan.';

  @override
  String get recipeStep_local_30_4 =>
      'Serve the stew over polenta, topped with fried eggs.';

  @override
  String get recipeTitle_local_31 => 'Berry Smoothie Bowl';

  @override
  String get recipeCat_local_31 => 'Breakfast';

  @override
  String get recipeIng_local_31_0 => 'Frozen mixed berries';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Frozen banana';

  @override
  String get recipeIngQty_local_31_1 => '1 pc';

  @override
  String get recipeIng_local_31_2 => 'Almond milk';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Chia seeds';

  @override
  String get recipeIngQty_local_31_4 => '1 tsp';

  @override
  String get recipeIng_local_31_5 => 'Honey';

  @override
  String get recipeIngQty_local_31_5 => '1 tsp';

  @override
  String get recipeStep_local_31_0 =>
      'Blend the frozen berries, banana and almond milk until thick and creamy.';

  @override
  String get recipeStep_local_31_1 => 'Pour the mixture into a wide bowl.';

  @override
  String get recipeStep_local_31_2 =>
      'Top with granola, chia seeds and a drizzle of honey.';

  @override
  String get recipeStep_local_31_3 =>
      'Serve immediately to keep the creamy texture.';

  @override
  String get recipeTitle_local_32 => 'Creamy Pumpkin Soup';

  @override
  String get recipeCat_local_32 => 'Lunch';

  @override
  String get recipeIng_local_32_0 => 'Pumpkin';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Onion';

  @override
  String get recipeIngQty_local_32_1 => '1 pc';

  @override
  String get recipeIng_local_32_2 => 'Garlic';

  @override
  String get recipeIngQty_local_32_2 => '2 cloves';

  @override
  String get recipeIng_local_32_3 => 'Vegetable broth';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Cooking cream';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Olive oil';

  @override
  String get recipeIngQty_local_32_5 => '1 tbsp';

  @override
  String get recipeIng_local_32_6 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_32_6 => 'to taste';

  @override
  String get recipeStep_local_32_0 =>
      'Peel the pumpkin and cut into cubes. Dice the onion and garlic finely.';

  @override
  String get recipeStep_local_32_1 =>
      'Sauté onion and garlic in olive oil for 3 minutes.';

  @override
  String get recipeStep_local_32_2 =>
      'Add the pumpkin and broth, simmer for 20 minutes until tender.';

  @override
  String get recipeStep_local_32_3 =>
      'Blend with an immersion blender, stir in cream and season.';

  @override
  String get recipeStep_local_32_4 =>
      'Serve hot topped with toasted pumpkin seeds.';

  @override
  String get recipeTitle_local_33 => 'Quinoa and Avocado Bowl';

  @override
  String get recipeCat_local_33 => 'Lunch';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (dry)';

  @override
  String get recipeIng_local_33_1 => 'Avocado';

  @override
  String get recipeIngQty_local_33_1 => '1 pc';

  @override
  String get recipeIng_local_33_2 => 'Cherry tomatoes';

  @override
  String get recipeIngQty_local_33_2 => '8 pcs';

  @override
  String get recipeIng_local_33_3 => 'Canned sweet corn';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Canned black beans';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Lime';

  @override
  String get recipeIngQty_local_33_5 => '½ pc';

  @override
  String get recipeIng_local_33_6 => 'Olive oil';

  @override
  String get recipeIngQty_local_33_6 => '1 tbsp';

  @override
  String get recipeStep_local_33_0 =>
      'Cook quinoa according to package directions and let it cool.';

  @override
  String get recipeStep_local_33_1 =>
      'Slice the avocado and halve the cherry tomatoes.';

  @override
  String get recipeStep_local_33_2 =>
      'Arrange in a bowl: quinoa, avocado, tomatoes, corn and black beans.';

  @override
  String get recipeStep_local_33_3 =>
      'Drizzle with lime juice and olive oil, season to taste.';

  @override
  String get recipeTitle_local_34 => 'Protein Banana Crepes';

  @override
  String get recipeCat_local_34 => 'Breakfast';

  @override
  String get recipeIng_local_34_0 => 'Ripe banana';

  @override
  String get recipeIngQty_local_34_0 => '1 large';

  @override
  String get recipeIng_local_34_1 => 'Eggs';

  @override
  String get recipeIngQty_local_34_1 => '2 pcs';

  @override
  String get recipeIng_local_34_2 => 'Rolled oats';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Whey protein';

  @override
  String get recipeIngQty_local_34_3 => '1 scoop (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Cinnamon';

  @override
  String get recipeIngQty_local_34_4 => '½ tsp';

  @override
  String get recipeIng_local_34_5 => 'Coconut oil';

  @override
  String get recipeIngQty_local_34_5 => 'for pan';

  @override
  String get recipeStep_local_34_0 =>
      'Mash the banana and mix with eggs, oats, protein powder and cinnamon.';

  @override
  String get recipeStep_local_34_1 =>
      'Heat a non-stick pan with a little coconut oil over medium heat.';

  @override
  String get recipeStep_local_34_2 =>
      'Pour 2-3 tablespoons of batter and cook 2 minutes each side.';

  @override
  String get recipeStep_local_34_3 =>
      'Serve with fresh fruit and a drizzle of honey or maple syrup.';

  @override
  String get recipeTitle_local_35 => 'Hummus and Veggie Wrap';

  @override
  String get recipeCat_local_35 => 'Lunch';

  @override
  String get recipeIng_local_35_0 => 'Whole wheat tortilla';

  @override
  String get recipeIngQty_local_35_0 => '1 large';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 tbsp';

  @override
  String get recipeIng_local_35_2 => 'Cucumber';

  @override
  String get recipeIngQty_local_35_2 => '½ pc';

  @override
  String get recipeIng_local_35_3 => 'Carrot';

  @override
  String get recipeIngQty_local_35_3 => '1 pc';

  @override
  String get recipeIng_local_35_4 => 'Mixed greens';

  @override
  String get recipeIngQty_local_35_4 => 'a few leaves';

  @override
  String get recipeIng_local_35_5 => 'Sun-dried tomatoes';

  @override
  String get recipeIngQty_local_35_5 => '3 pcs';

  @override
  String get recipeStep_local_35_0 => 'Spread hummus evenly on the tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Grate the carrot, julienne the cucumber and chop the sun-dried tomatoes.';

  @override
  String get recipeStep_local_35_2 =>
      'Arrange the vegetables and greens on the tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Roll tightly, cut in half diagonally and serve.';

  @override
  String get recipeTitle_local_36 => 'Caesar Salad with Chicken';

  @override
  String get recipeCat_local_36 => 'Lunch';

  @override
  String get recipeIng_local_36_0 => 'Chicken breast';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Romaine lettuce';

  @override
  String get recipeIngQty_local_36_1 => '1 head';

  @override
  String get recipeIng_local_36_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Whole wheat croutons';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Greek yogurt';

  @override
  String get recipeIngQty_local_36_4 => '2 tbsp';

  @override
  String get recipeIng_local_36_5 => 'Lemon';

  @override
  String get recipeIngQty_local_36_5 => '½ pc';

  @override
  String get recipeIng_local_36_6 => 'Garlic';

  @override
  String get recipeIngQty_local_36_6 => '1 clove';

  @override
  String get recipeStep_local_36_0 =>
      'Grill the seasoned chicken breast for 5 minutes each side.';

  @override
  String get recipeStep_local_36_1 =>
      'Make the dressing: mix Greek yogurt with lemon juice, pressed garlic and grated Parmesan.';

  @override
  String get recipeStep_local_36_2 =>
      'Tear the romaine lettuce into pieces and place in a large bowl.';

  @override
  String get recipeStep_local_36_3 =>
      'Slice the chicken into strips, add to the salad with croutons.';

  @override
  String get recipeStep_local_36_4 =>
      'Pour the dressing, toss gently and serve immediately.';

  @override
  String get recipeTitle_local_37 => 'Avocado and Egg Toast';

  @override
  String get recipeCat_local_37 => 'Breakfast';

  @override
  String get recipeIng_local_37_0 => 'Seeded bread';

  @override
  String get recipeIngQty_local_37_0 => '2 slices';

  @override
  String get recipeIng_local_37_1 => 'Ripe avocado';

  @override
  String get recipeIngQty_local_37_1 => '1 pc';

  @override
  String get recipeIng_local_37_2 => 'Eggs';

  @override
  String get recipeIngQty_local_37_2 => '2 pcs';

  @override
  String get recipeIng_local_37_3 => 'Chili flakes';

  @override
  String get recipeIngQty_local_37_3 => 'a pinch';

  @override
  String get recipeIng_local_37_4 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_37_4 => 'to taste';

  @override
  String get recipeStep_local_37_0 =>
      'Toast the bread and prepare the eggs poached or sunny-side up.';

  @override
  String get recipeStep_local_37_1 =>
      'Mash the avocado on the toasted bread, season with salt and pepper.';

  @override
  String get recipeStep_local_37_2 =>
      'Place the eggs on top, sprinkle with chili flakes and serve.';

  @override
  String get recipeTitle_local_38 => 'Red Lentil Curry';

  @override
  String get recipeCat_local_38 => 'Dinner';

  @override
  String get recipeIng_local_38_0 => 'Red lentils';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Coconut milk';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Onion';

  @override
  String get recipeIngQty_local_38_2 => '1 pc';

  @override
  String get recipeIng_local_38_3 => 'Garlic';

  @override
  String get recipeIngQty_local_38_3 => '3 cloves';

  @override
  String get recipeIng_local_38_4 => 'Curry paste';

  @override
  String get recipeIngQty_local_38_4 => '2 tbsp';

  @override
  String get recipeIng_local_38_5 => 'Fresh spinach';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Basmati rice';

  @override
  String get recipeIngQty_local_38_6 => 'for serving';

  @override
  String get recipeStep_local_38_0 =>
      'Sauté finely diced onion and garlic in a little oil for 3 minutes.';

  @override
  String get recipeStep_local_38_1 =>
      'Add the curry paste and stir for 1 minute.';

  @override
  String get recipeStep_local_38_2 =>
      'Add the rinsed lentils, coconut milk and 200 ml water. Simmer for 20 minutes.';

  @override
  String get recipeStep_local_38_3 =>
      'Stir in the fresh spinach until wilted, season with salt.';

  @override
  String get recipeStep_local_38_4 =>
      'Serve over cooked basmati rice with a lime wedge.';

  @override
  String get recipeTitle_local_39 => 'Salmon Poke Bowl';

  @override
  String get recipeCat_local_39 => 'Dinner';

  @override
  String get recipeIng_local_39_0 => 'Fresh salmon (sashimi grade)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Sushi rice';

  @override
  String get recipeIngQty_local_39_1 => '100 g (dry)';

  @override
  String get recipeIng_local_39_2 => 'Avocado';

  @override
  String get recipeIngQty_local_39_2 => '½ pc';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Cucumber';

  @override
  String get recipeIngQty_local_39_4 => '½ pc';

  @override
  String get recipeIng_local_39_5 => 'Soy sauce';

  @override
  String get recipeIngQty_local_39_5 => '2 tbsp';

  @override
  String get recipeIng_local_39_6 => 'Sesame seeds';

  @override
  String get recipeIngQty_local_39_6 => '1 tsp';

  @override
  String get recipeStep_local_39_0 =>
      'Cook the sushi rice and let it cool. Season with a little rice vinegar.';

  @override
  String get recipeStep_local_39_1 =>
      'Cut the fresh salmon into 2 cm cubes and marinate in soy sauce for 5 minutes.';

  @override
  String get recipeStep_local_39_2 => 'Thinly slice the avocado and cucumber.';

  @override
  String get recipeStep_local_39_3 =>
      'Arrange in a bowl: rice, marinated salmon, avocado, cucumber and edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Sprinkle with sesame seeds and drizzle with remaining soy sauce.';

  @override
  String get recipeTitle_local_40 => 'Chia Pudding with Mango';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Chia seeds';

  @override
  String get recipeIngQty_local_40_0 => '3 tbsp';

  @override
  String get recipeIng_local_40_1 => 'Coconut milk';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Ripe mango';

  @override
  String get recipeIngQty_local_40_2 => '½ pc';

  @override
  String get recipeIng_local_40_3 => 'Honey';

  @override
  String get recipeIngQty_local_40_3 => '1 tsp';

  @override
  String get recipeIng_local_40_4 => 'Vanilla';

  @override
  String get recipeIngQty_local_40_4 => '½ tsp extract';

  @override
  String get recipeStep_local_40_0 =>
      'Mix chia seeds with coconut milk, honey and vanilla.';

  @override
  String get recipeStep_local_40_1 =>
      'Cover and refrigerate for at least 4 hours or overnight.';

  @override
  String get recipeStep_local_40_2 =>
      'Dice the mango and top the pudding before serving.';

  @override
  String get recipeTitle_local_41 => 'Whole Wheat Pasta with Basil Pesto';

  @override
  String get recipeCat_local_41 => 'Dinner';

  @override
  String get recipeIng_local_41_0 => 'Whole wheat pasta';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Fresh basil';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pine nuts';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Extra virgin olive oil';

  @override
  String get recipeIngQty_local_41_4 => '3 tbsp';

  @override
  String get recipeIng_local_41_5 => 'Garlic';

  @override
  String get recipeIngQty_local_41_5 => '1 clove';

  @override
  String get recipeStep_local_41_0 =>
      'Cook the pasta al dente according to package directions.';

  @override
  String get recipeStep_local_41_1 =>
      'Make pesto: blend basil, pine nuts, Parmesan, garlic and olive oil.';

  @override
  String get recipeStep_local_41_2 =>
      'Drain the pasta, reserving 2-3 tablespoons of cooking water.';

  @override
  String get recipeStep_local_41_3 =>
      'Toss the pasta with pesto and cooking water for a creamy consistency.';

  @override
  String get recipeTitle_local_42 => 'Tomato and Basil Bruschetta';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Rustic baguette';

  @override
  String get recipeIngQty_local_42_0 => '½ pc';

  @override
  String get recipeIng_local_42_1 => 'Ripe tomatoes';

  @override
  String get recipeIngQty_local_42_1 => '3 large';

  @override
  String get recipeIng_local_42_2 => 'Fresh basil';

  @override
  String get recipeIngQty_local_42_2 => 'a few leaves';

  @override
  String get recipeIng_local_42_3 => 'Garlic';

  @override
  String get recipeIngQty_local_42_3 => '1 clove';

  @override
  String get recipeIng_local_42_4 => 'Extra virgin olive oil';

  @override
  String get recipeIngQty_local_42_4 => '2 tbsp';

  @override
  String get recipeIng_local_42_5 => 'Sea salt';

  @override
  String get recipeIngQty_local_42_5 => 'a pinch';

  @override
  String get recipeStep_local_42_0 =>
      'Slice the baguette into 2 cm rounds and toast in the oven or on a grill.';

  @override
  String get recipeStep_local_42_1 =>
      'Dice the tomatoes finely, mix with chopped basil, olive oil and salt.';

  @override
  String get recipeStep_local_42_2 => 'Rub garlic on each toasted bread slice.';

  @override
  String get recipeStep_local_42_3 =>
      'Top with the tomato mixture and serve immediately.';

  @override
  String get recipeTitle_local_43 => 'Healthy Chili con Carne';

  @override
  String get recipeCat_local_43 => 'Dinner';

  @override
  String get recipeIng_local_43_0 => 'Lean ground beef';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Canned kidney beans';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Crushed tomatoes';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Onion';

  @override
  String get recipeIngQty_local_43_3 => '1 pc';

  @override
  String get recipeIng_local_43_4 => 'Red bell pepper';

  @override
  String get recipeIngQty_local_43_4 => '1 pc';

  @override
  String get recipeIng_local_43_5 => 'Garlic';

  @override
  String get recipeIngQty_local_43_5 => '3 cloves';

  @override
  String get recipeIng_local_43_6 => 'Cumin';

  @override
  String get recipeIngQty_local_43_6 => '1 tsp';

  @override
  String get recipeIng_local_43_7 => 'Smoked paprika';

  @override
  String get recipeIngQty_local_43_7 => '1 tsp';

  @override
  String get recipeStep_local_43_0 =>
      'Brown the ground beef in a large pot over high heat, then drain excess fat.';

  @override
  String get recipeStep_local_43_1 =>
      'Sauté onion, bell pepper and garlic for 3-4 minutes in the same pot.';

  @override
  String get recipeStep_local_43_2 =>
      'Add the beef back, stir in crushed tomatoes, cumin and paprika.';

  @override
  String get recipeStep_local_43_3 =>
      'Add the beans, top with 100 ml water and simmer for 25 minutes.';

  @override
  String get recipeStep_local_43_4 =>
      'Season with salt and serve with Greek yogurt or sliced avocado.';

  @override
  String get recipeTitle_local_44 => 'Apple Cinnamon Overnight Oats';

  @override
  String get recipeCat_local_44 => 'Breakfast';

  @override
  String get recipeIng_local_44_0 => 'Rolled oats';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Almond milk';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Apple';

  @override
  String get recipeIngQty_local_44_2 => '1 pc';

  @override
  String get recipeIng_local_44_3 => 'Greek yogurt';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Cinnamon';

  @override
  String get recipeIngQty_local_44_4 => '½ tsp';

  @override
  String get recipeIng_local_44_5 => 'Honey';

  @override
  String get recipeIngQty_local_44_5 => '1 tsp';

  @override
  String get recipeStep_local_44_0 =>
      'Mix oats, almond milk, yogurt, cinnamon and honey in a jar.';

  @override
  String get recipeStep_local_44_1 =>
      'Cover and refrigerate overnight (at least 6 hours).';

  @override
  String get recipeStep_local_44_2 =>
      'In the morning, grate or dice the apple on top and sprinkle extra cinnamon.';

  @override
  String get recipeTitle_local_45 => 'Grilled Chicken Breast with Vegetables';

  @override
  String get recipeCat_local_45 => 'Dinner';

  @override
  String get recipeIng_local_45_0 => 'Chicken breast';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Zucchini';

  @override
  String get recipeIngQty_local_45_1 => '1 pc';

  @override
  String get recipeIng_local_45_2 => 'Bell pepper';

  @override
  String get recipeIngQty_local_45_2 => '1 pc';

  @override
  String get recipeIng_local_45_3 => 'Button mushrooms';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Olive oil';

  @override
  String get recipeIngQty_local_45_4 => '2 tbsp';

  @override
  String get recipeIng_local_45_5 => 'Fresh rosemary';

  @override
  String get recipeIngQty_local_45_5 => '1 sprig';

  @override
  String get recipeIng_local_45_6 => 'Salt and pepper';

  @override
  String get recipeIngQty_local_45_6 => 'to taste';

  @override
  String get recipeStep_local_45_0 =>
      'Marinate the chicken breast with oil, rosemary, salt and pepper for 10 minutes.';

  @override
  String get recipeStep_local_45_1 =>
      'Cut the vegetables into grill-ready pieces.';

  @override
  String get recipeStep_local_45_2 =>
      'Grill the chicken for 6 minutes each side over medium-high heat.';

  @override
  String get recipeStep_local_45_3 =>
      'Grill the oiled vegetables for 4-5 minutes, turning occasionally.';

  @override
  String get recipeStep_local_45_4 =>
      'Serve the sliced chicken alongside the grilled vegetables.';

  @override
  String get recipeTitle_local_46 => 'Healthy Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Breakfast';

  @override
  String get recipeIng_local_46_0 => 'Eggs';

  @override
  String get recipeIngQty_local_46_0 => '3 pcs';

  @override
  String get recipeIng_local_46_1 => 'Corn tortillas';

  @override
  String get recipeIngQty_local_46_1 => '2 pcs';

  @override
  String get recipeIng_local_46_2 => 'Crushed tomatoes';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Canned black beans';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avocado';

  @override
  String get recipeIngQty_local_46_4 => '½ pc';

  @override
  String get recipeIng_local_46_5 => 'Fresh cilantro';

  @override
  String get recipeIngQty_local_46_5 => 'a few leaves';

  @override
  String get recipeIng_local_46_6 => 'Cumin';

  @override
  String get recipeIngQty_local_46_6 => '½ tsp';

  @override
  String get recipeStep_local_46_0 =>
      'Heat the crushed tomatoes with cumin and beans in a pan over medium heat.';

  @override
  String get recipeStep_local_46_1 =>
      'Make 3 wells in the sauce and crack an egg into each one.';

  @override
  String get recipeStep_local_46_2 =>
      'Cover and cook for 5-7 minutes until the eggs are set.';

  @override
  String get recipeStep_local_46_3 =>
      'Warm the corn tortillas on a grill or in a dry pan.';

  @override
  String get recipeStep_local_46_4 =>
      'Serve the eggs and sauce over tortillas with sliced avocado and cilantro.';

  @override
  String get recipeTitle_local_47 => 'Tuna and Bean Salad';

  @override
  String get recipeCat_local_47 => 'Lunch';

  @override
  String get recipeIng_local_47_0 => 'Canned tuna in water';

  @override
  String get recipeIngQty_local_47_0 => '1 can (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Canned white beans';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Red onion';

  @override
  String get recipeIngQty_local_47_2 => '½ pc';

  @override
  String get recipeIng_local_47_3 => 'Tomatoes';

  @override
  String get recipeIngQty_local_47_3 => '2 pcs';

  @override
  String get recipeIng_local_47_4 => 'Fresh parsley';

  @override
  String get recipeIngQty_local_47_4 => '2 tbsp chopped';

  @override
  String get recipeIng_local_47_5 => 'Olive oil and lemon';

  @override
  String get recipeIngQty_local_47_5 => '1 tbsp each';

  @override
  String get recipeStep_local_47_0 =>
      'Drain the tuna and beans, place them in a large bowl.';

  @override
  String get recipeStep_local_47_1 =>
      'Thinly slice the red onion and dice the tomatoes.';

  @override
  String get recipeStep_local_47_2 =>
      'Combine everything, add parsley, olive oil and lemon juice.';

  @override
  String get recipeStep_local_47_3 =>
      'Toss gently, season with salt and pepper and serve.';

  @override
  String get recipeTitle_local_48 => 'Baked Falafel with Tahini Sauce';

  @override
  String get recipeCat_local_48 => 'Dinner';

  @override
  String get recipeIng_local_48_0 => 'Canned chickpeas';

  @override
  String get recipeIngQty_local_48_0 => '400 g (drained)';

  @override
  String get recipeIng_local_48_1 => 'Onion';

  @override
  String get recipeIngQty_local_48_1 => '½ pc';

  @override
  String get recipeIng_local_48_2 => 'Garlic';

  @override
  String get recipeIngQty_local_48_2 => '2 cloves';

  @override
  String get recipeIng_local_48_3 => 'Fresh parsley';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Cumin';

  @override
  String get recipeIngQty_local_48_4 => '1 tsp';

  @override
  String get recipeIng_local_48_5 => 'Chickpea flour';

  @override
  String get recipeIngQty_local_48_5 => '2 tbsp';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 tbsp';

  @override
  String get recipeStep_local_48_0 =>
      'Preheat oven to 200°C. Place chickpeas, onion, garlic, parsley and cumin in a food processor.';

  @override
  String get recipeStep_local_48_1 =>
      'Pulse until you get a chunky paste, stir in chickpea flour.';

  @override
  String get recipeStep_local_48_2 =>
      'Shape into walnut-sized balls and place on a lined baking sheet.';

  @override
  String get recipeStep_local_48_3 =>
      'Bake for 25 minutes, flipping halfway, until golden.';

  @override
  String get recipeStep_local_48_4 =>
      'Make tahini sauce with water and lemon, serve alongside the falafel.';

  @override
  String get recipeTitle_local_49 => 'Homemade Granola';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Rolled oats';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Honey';

  @override
  String get recipeIngQty_local_49_1 => '3 tbsp';

  @override
  String get recipeIng_local_49_2 => 'Coconut oil';

  @override
  String get recipeIngQty_local_49_2 => '2 tbsp';

  @override
  String get recipeIng_local_49_3 => 'Almonds';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Sunflower seeds';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Raisins';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Preheat oven to 160°C. Mix oats with chopped almonds and seeds.';

  @override
  String get recipeStep_local_49_1 =>
      'Warm the honey with coconut oil and pour over the dry mix.';

  @override
  String get recipeStep_local_49_2 =>
      'Spread evenly on a baking sheet and bake for 20 minutes, stirring halfway.';

  @override
  String get recipeStep_local_49_3 =>
      'Let cool completely, add raisins and store in an airtight jar.';

  @override
  String get recipeTitle_local_50 => 'Mushroom Risotto';

  @override
  String get recipeCat_local_50 => 'Dinner';

  @override
  String get recipeIng_local_50_0 => 'Arborio rice';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Button mushrooms';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Onion';

  @override
  String get recipeIngQty_local_50_2 => '1 pc';

  @override
  String get recipeIng_local_50_3 => 'Dry white wine';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Vegetable broth';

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
      'Sauté diced onion in butter for 3 minutes. Add sliced mushrooms and cook 5 minutes.';

  @override
  String get recipeStep_local_50_1 =>
      'Add the arborio rice and toast for 2 minutes, stirring continuously.';

  @override
  String get recipeStep_local_50_2 =>
      'Pour in the white wine and stir until fully absorbed.';

  @override
  String get recipeStep_local_50_3 =>
      'Add warm broth one ladle at a time, stirring frequently, for 18-20 minutes.';

  @override
  String get recipeStep_local_50_4 =>
      'Remove from heat, stir in grated Parmesan and serve immediately.';

  @override
  String get socialFollowers => 'Followers';

  @override
  String get socialFollowing => 'Following';

  @override
  String get socialStreak => 'Streak';

  @override
  String get socialFollow => 'Follow';

  @override
  String get socialUnfollow => 'Unfollow';

  @override
  String get socialUserRecipes => 'User\'s recipes';

  @override
  String get socialCommunity => 'Community';

  @override
  String get socialMyRecipes => 'My Recipes';

  @override
  String get socialSearchUsers => 'Find people';

  @override
  String get socialSearchHint => 'Search by name...';

  @override
  String get socialNoUsers => 'No users found';

  @override
  String get socialFollowersList => 'Followers';

  @override
  String get socialFollowingList => 'Following';

  @override
  String get socialNoFollowers => 'No followers yet';

  @override
  String get socialNoFollowing => 'Not following anyone';

  @override
  String get socialPublicRecipe => 'Public recipe';

  @override
  String get socialPublicRecipeDesc => 'Visible to community';

  @override
  String get socialCommunityRecipes => 'Community recipes';

  @override
  String get socialNoCommunityRecipes => 'No community recipes yet';

  @override
  String get socialComingSoon => 'Community recipes coming soon';

  @override
  String get socialComingSoonDesc =>
      'Share and discover recipes from the Calora Ai community';

  @override
  String socialProfileFollowers(int count) {
    return '$count followers';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count following';
  }

  @override
  String get notifSettingsTitle => 'Notification settings';

  @override
  String get notifMealReminders => 'Meal reminders';

  @override
  String get notifMealRemindersDesc => 'Get notified at your meal times';

  @override
  String get notifWaterReminders => 'Water reminders';

  @override
  String get notifWaterRemindersDesc =>
      'A reminder every 2 hours to drink water';

  @override
  String get notifDailySummary => 'Daily summary';

  @override
  String get notifDailySummaryDesc => 'Get a summary at 8:00 PM';

  @override
  String get notifBreakfastTime => 'Breakfast time';

  @override
  String get notifLunchTime => 'Lunch time';

  @override
  String get notifDinnerTime => 'Dinner time';

  @override
  String get notifSnackTime => 'Snack time';

  @override
  String get notifMealReminderTitle => 'Time to eat!';

  @override
  String get notifMealReminderBody => 'Don\'t forget to log your meal.';

  @override
  String get notifWaterReminderTitle => 'Drink water!';

  @override
  String get notifWaterReminderBody => 'A glass of water keeps you in shape.';

  @override
  String get notifDailySummaryTitle => 'Your daily summary';

  @override
  String get notifDailySummaryBody => 'Check your progress today in Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Achievement unlocked!';

  @override
  String get achievementFirstMeal => 'First meal logged';

  @override
  String get achievementStreak7 => '7 day streak';

  @override
  String get achievementStreak30 => '30 day streak';

  @override
  String get achievementMeals100 => '100 meals logged';

  @override
  String get achievementFirstRecipe => 'First recipe created';

  @override
  String get achievementFirstFollow => 'First friend followed';

  @override
  String get achievementWellnessComplete => 'Wellness complete';

  @override
  String get achievementWeightGoal => 'Weight goal reached';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsWeekly => 'Weekly';

  @override
  String get reportsMonthly => 'Monthly';

  @override
  String get reportsAverageCalories => 'Avg. calories';

  @override
  String get reportsTotalMeals => 'Meals logged';

  @override
  String get reportsDaysLogged => 'Days logged';

  @override
  String get reportsBestDay => 'Best day';

  @override
  String get reportsCaloriesPerDay => 'Calories / day';

  @override
  String get reportsMacroBreakdown => 'Macronutrients';

  @override
  String get reportsVsPreviousWeek => 'vs. previous week';

  @override
  String get reportsVsPreviousMonth => 'vs. previous month';

  @override
  String get reportsNoData => 'Not enough data';

  @override
  String get reportsViewReports => 'View reports';

  @override
  String get reportsInsights => 'Insights';

  @override
  String get insightWeekendMore => 'You eat more on weekends';

  @override
  String get insightProteinLow => 'Protein intake is below target';

  @override
  String get insightGreatConsistency => 'Great consistency!';

  @override
  String get insightCaloriesOnTarget => 'Calories on target -- keep it up!';

  @override
  String get insightCaloriesOver => 'Slightly exceeding daily calorie target';

  @override
  String get insightFatHigh => 'Fat intake is above target';

  @override
  String get insightImprovingTrend => 'Improving trend vs. previous period';

  @override
  String get insightLowLogging => 'Try to log meals more consistently';

  @override
  String get wellnessStreakExplanation => 'Days in a row you\'ve logged meals';

  @override
  String get wellnessStreakTip => 'Log meals every day to build your streak';

  @override
  String get wellnessExerciseExplanation =>
      'Wellness exercises completed today';

  @override
  String get wellnessExerciseTip =>
      'Complete all daily exercises for max points';

  @override
  String get wellnessNutritionExplanation => 'How close to your calorie target';

  @override
  String get wellnessNutritionTip => 'Stay within 90-110% of your daily target';

  @override
  String get wellnessConsistencyExplanation => 'Long-term tracking consistency';

  @override
  String get wellnessConsistencyTip =>
      'The longer your streak, the higher this goes';

  @override
  String get wellnessWhatIsLongevity => 'What is Longevity Score?';

  @override
  String get wellnessTapToLearnMore => 'Tap to learn more';

  @override
  String get wellnessInfoWellnessTitle => 'Overall Wellness Commitment';

  @override
  String get wellnessInfoWellnessDesc =>
      'Your Longevity Score reflects how consistently you track meals, complete exercises, and stay on target with nutrition. It is your daily wellness grade.';

  @override
  String get wellnessInfoBioAgeTitle => 'Biological Age';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Based on your score, we estimate a biological age younger than your real age. Higher scores = more years subtracted.';

  @override
  String get wellnessInfoBreakdownTitle => 'Category Breakdown';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutrition (25pts) + Hydration (15pts) + Movement (25pts) + Recovery (15pts) + Consistency (20pts) = 100 total. Based on 7-day rolling average.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years yrs';
  }

  @override
  String get wellnessScoreHydration => 'Hydration';

  @override
  String get wellnessScoreMovement => 'Movement';

  @override
  String get wellnessScoreRecovery => 'Recovery';

  @override
  String get wellnessHydrationExplanation =>
      'Daily water intake vs your target';

  @override
  String get wellnessHydrationTip =>
      'Drink at least 8 glasses of water per day';

  @override
  String get wellnessMovementExplanation =>
      'Steps from Apple Health + completed exercises';

  @override
  String get wellnessMovementExplanationNoHK => 'Completed exercises today';

  @override
  String get wellnessMovementTip =>
      'Aim for 8,000 steps and complete all exercises';

  @override
  String get wellnessRecoveryExplanation =>
      'Resting heart rate + HRV from Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Good sleep and stress management improve recovery';

  @override
  String get wellnessConnectAppleHealth => 'Connect Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Get steps, heart rate, and HRV data for a more accurate longevity score';

  @override
  String get wellnessBuildingScore => 'Building your score';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days of 7 days recorded. Keep logging to unlock your longevity score!';
  }

  @override
  String get dayMon => 'M';

  @override
  String get dayTue => 'T';

  @override
  String get dayWed => 'W';

  @override
  String get dayThu => 'T';

  @override
  String get dayFri => 'F';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'S';

  @override
  String get proverbEdimusUtVivamus => 'We eat to live, not live to eat';

  @override
  String get proverbValetudobonum => 'Health is the greatest good';

  @override
  String get proverbNaturaNonFacit =>
      'Nature does not make jumps, progress is gradual';

  @override
  String get proverbViresAcquirit => 'It gathers strength as it goes';

  @override
  String get proverbAnimaSana => 'A healthy soul in a healthy body';

  @override
  String get proverbQuiBeneBibit => 'Who drinks well, sleeps well';

  @override
  String get proverbMediceCura => 'Physician, heal thyself';

  @override
  String get proverbNonEstVivere => 'Living is not life, but being healthy is';

  @override
  String get proverbSanusPerAquam => 'Health through water';

  @override
  String get proverbSimiliaSimilibus => 'Like cures like';

  @override
  String get proverbVitaBrevis => 'Life is short, the art is long';

  @override
  String get proverbMensAgitat => 'The mind moves matter';

  @override
  String get proverbLaborOmniaVincit => 'Work conquers all';

  @override
  String get proverbCitiusAltiusFortius => 'Faster, higher, stronger';

  @override
  String get proverbCibusEstMedicina => 'Let food be your medicine';

  @override
  String get proverbVincitQuiPatitur => 'The one who endures wins';

  @override
  String get proverbTempusFugit => 'Time flies, move today';

  @override
  String get proverbCarpeDiem => 'Seize the day';

  @override
  String get profileChangeName => 'Change name';

  @override
  String get profileYourName => 'Your name';

  @override
  String get profileGoalLabel => 'Goal';

  @override
  String get profileGoalQuestion => 'What\'s your goal?';

  @override
  String get profilePlanRecalculate =>
      'Your plan will recalculate automatically';

  @override
  String get profileAlreadyThere => 'You\'re already there!';

  @override
  String get profileEstimateMonth => '~1 month';

  @override
  String profileEstimateMonths(int count) {
    return '~$count months';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Your current weight: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Target weight (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Estimate: $estimate';
  }

  @override
  String get profileNewPlan => 'Your new plan';

  @override
  String get profileKcalPerDay => 'kcal / day';

  @override
  String get profileTips => 'Tips';

  @override
  String get profileConfirmGoal => 'Confirm goal';

  @override
  String get goalDescSlabesc =>
      'Caloric deficit of ~500 kcal/day. Focus on high protein to preserve muscle mass.';

  @override
  String get goalDescMentin =>
      'Calories at TDEE level. Balanced macros for stability.';

  @override
  String get goalDescMasa =>
      'Caloric surplus of ~300 kcal/day. High protein + strength training.';

  @override
  String get goalDescRemodelare =>
      'Calories at TDEE level with high protein. Replace fat with muscle.';

  @override
  String get goalDescLongevitate =>
      'Slight caloric deficit (~200 kcal). Anti-inflammatory, nutrient-rich diet.';

  @override
  String get goalDescPerformanta =>
      'Caloric surplus of ~400 kcal/day. High carbs for energy and recovery.';

  @override
  String get goalTipSlabesc1 => 'Small, frequent meals';

  @override
  String get goalTipSlabesc2 => 'Protein at every meal';

  @override
  String get goalTipSlabesc3 => 'Hydration 2-3L/day';

  @override
  String get goalTipMentin1 => 'Daily consistency';

  @override
  String get goalTipMentin2 => 'Variety in nutrition';

  @override
  String get goalTipMentin3 => 'Moderate exercise';

  @override
  String get goalTipMasa1 => 'Post-workout: protein + carbs';

  @override
  String get goalTipMasa2 => 'Sleep 7-8h for recovery';

  @override
  String get goalTipMasa3 => 'Progressive training';

  @override
  String get goalTipRemodelare1 => 'Strength training 4x/week';

  @override
  String get goalTipRemodelare2 => 'Protein 2g/kg bodyweight';

  @override
  String get goalTipRemodelare3 => 'Patience — takes 3-6 months';

  @override
  String get goalTipLongevitate1 => 'Colorful vegetables daily';

  @override
  String get goalTipLongevitate2 => 'Fatty fish 2x/week';

  @override
  String get goalTipLongevitate3 => 'Walk 30 min/day';

  @override
  String get goalTipPerformanta1 => 'Carbs before workout';

  @override
  String get goalTipPerformanta2 => 'Active recovery';

  @override
  String get goalTipPerformanta3 => 'Nutritional periodization';

  @override
  String get authPasswordNeedsUppercase =>
      'Password must contain at least one uppercase letter';

  @override
  String get authPasswordNeedsNumber =>
      'Password must contain at least one number';

  @override
  String get authPasswordNeedsSpecial =>
      'Password must contain at least one special character';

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
      'We collect information you provide directly: name, email, age, weight, height, sex, dietary goals, and meal photos. We also collect Apple Health data (steps, heart rate, HRV) if you grant permission. Meal photos are analyzed by AI to estimate nutritional content and are not stored permanently on our servers after analysis.';

  @override
  String get privacySection2Title => '2. How We Use Your Information';

  @override
  String get privacySection2Body =>
      'Your data is used to: calculate personalized calorie and macro targets, track your nutrition and wellness progress, compute your longevity score, and provide AI-powered dietary insights. We do not sell your personal data to third parties.';

  @override
  String get privacySection3Title => '3. Data Storage & Security';

  @override
  String get privacySection3Body =>
      'Your data is stored securely on Supabase cloud infrastructure with row-level security policies. All data transmission is encrypted via HTTPS/TLS. Each user can only access their own data.';

  @override
  String get privacySection4Title => '4. Apple Health Integration';

  @override
  String get privacySection4Body =>
      'If you connect Apple Health, we read steps, resting heart rate, HRV, and active energy data. This data is used solely to calculate your longevity and movement scores. We do not share Apple Health data with any third parties.';

  @override
  String get privacySection5Title => '5. Your Rights';

  @override
  String get privacySection5Body =>
      'You can delete your account and all associated data at any time from the app settings. You can revoke Apple Health permissions from iOS Settings. You can export or request a copy of your data by contacting us.';

  @override
  String get privacySection6Title => '6. Data Retention';

  @override
  String get privacySection6Body =>
      'Your data is retained as long as your account is active. When you delete your account, all personal data is permanently removed from our systems within 30 days.';

  @override
  String get privacyContact => 'Questions? Contact us at: support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Sleep';

  @override
  String get wellnessSleepExplanation =>
      'Duration and quality of last night\'s sleep';

  @override
  String get wellnessSleepTip =>
      'Aim for 7-9 hours of sleep for optimal recovery';

  @override
  String get sleepTrackingTitle => 'Sleep';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'No sleep data yet';

  @override
  String get sleepLogManually => 'Log sleep';

  @override
  String get sleepFromAppleWatch => 'From Apple Watch';

  @override
  String get sleepDebtTitle => 'Sleep debt';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h remaining';
  }

  @override
  String get sleepNoDebt => 'Congratulations! No sleep debt';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Recovery in ~$nights nights';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7-day average: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Optimal range: 7-9 hours';

  @override
  String get sleepDialogTitle => 'How many hours did you sleep last night?';

  @override
  String get sleepDialogSubtitle =>
      'Don\'t worry, it\'s a step toward improvement!';

  @override
  String get sleepDialogSave => 'Save';

  @override
  String get sleepDialogCancel => 'Cancel';

  @override
  String sleepDialogHours(String hours) {
    return '$hours hours';
  }

  @override
  String get sleepQualityGreat => 'Excellent sleep!';

  @override
  String get sleepQualityGood => 'Slept well!';

  @override
  String get sleepQualityFair => 'Could be better';

  @override
  String get sleepQualityPoor => 'You need more sleep';

  @override
  String get sleepTipBedtime => 'Go to bed at the same time every day';

  @override
  String get sleepTipNoPhone => 'No phone 30 min before sleep';

  @override
  String get sleepTipTemperature => 'Room temperature: 18-20°C';

  @override
  String get sleepSaved => 'Sleep logged successfully!';

  @override
  String get privacySleepData =>
      'If you connect Apple Health, we also read sleep data to calculate your recovery score and sleep debt.';

  @override
  String get paywallTitle => 'Unlock your full potential';

  @override
  String get paywallSubtitle => 'Get access to all premium features';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelWarrior => 'Warrior';

  @override
  String get levelChampion => 'Champion';

  @override
  String get levelLegend => 'Legend';

  @override
  String levelUp(String level) {
    return 'You\'ve leveled up to $level!';
  }

  @override
  String get dailyMissions => 'Daily missions';

  @override
  String missionScanMeals(int count) {
    return 'Scan $count meals';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Drink $count glasses of water';
  }

  @override
  String get missionStayUnder => 'Stay under your calorie limit';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'I want to lose weight';

  @override
  String get onboardingGoalMuscle => 'I want to build muscle';

  @override
  String get onboardingGoalMaintain => 'I want to maintain';

  @override
  String get onboardingAboutTitle => 'A few details about you';

  @override
  String get onboardingPlanReady => 'Your plan is ready!';

  @override
  String get onboardingStartNow => 'Start now';

  @override
  String get scanLimitReached => 'You\'ve reached the free scan limit';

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
    return '$count scans remaining';
  }

  @override
  String get scansUnlimited => 'Unlimited scans';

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
  String get gymNewWorkout => 'New Workout';

  @override
  String get gymFromTemplate => 'From Template';

  @override
  String get gymDiscoverPrograms => 'Discover Programs';

  @override
  String get gymWorkoutHistory => 'Workout History';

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
    return '$days day streak';
  }

  @override
  String get gymFinish => 'Finish';

  @override
  String get gymDiscard => 'Discard';

  @override
  String get gymDiscardTitle => 'Discard workout?';

  @override
  String get gymDiscardMessage =>
      'All progress from this workout will be lost.';

  @override
  String get gymContinue => 'Continue';

  @override
  String get gymWorkoutSummary => 'Workout Summary';

  @override
  String get gymDuration => 'Duration';

  @override
  String get gymTotalVolume => 'Total Volume';

  @override
  String get gymCompletedSets => 'Completed Sets';

  @override
  String get gymRecords => 'Records';

  @override
  String get gymSave => 'Save';

  @override
  String get gymContinueWorkout => 'Continue workout';

  @override
  String get gymAddExercise => 'Add Exercise';

  @override
  String get gymAddExercises => 'Add exercises to start';

  @override
  String get gymAddSet => 'Add set';

  @override
  String get gymAddNote => 'Add note';

  @override
  String get gymDeleteExercise => 'Delete exercise';

  @override
  String get gymTapToComplete => 'Tap to complete';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Previous: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Complete Set';

  @override
  String get gymWeight => 'WEIGHT (KG)';

  @override
  String get gymReps => 'REPS';

  @override
  String get gymSets => 'SETS';

  @override
  String get gymWorkoutName => 'Workout name';

  @override
  String gymPersonalRecords(Object count) {
    return '$count personal record(s) broken!';
  }

  @override
  String get gymRestTimer => 'Rest';

  @override
  String get gymSkip => 'Skip';

  @override
  String get gymSet => 'SET';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'REP';

  @override
  String get pickerTitle => 'Choose Exercises';

  @override
  String get pickerReset => 'Reset';

  @override
  String get pickerSearch => 'Search exercises...';

  @override
  String get pickerAdd => 'Add';

  @override
  String pickerSelected(Object count) {
    return '$count exercise(s) selected';
  }

  @override
  String get pickerAll => 'All';

  @override
  String get pickerChest => 'Chest';

  @override
  String get pickerBack => 'Back';

  @override
  String get pickerShoulders => 'Shoulders';

  @override
  String get pickerBiceps => 'Biceps';

  @override
  String get pickerTriceps => 'Triceps';

  @override
  String get pickerLegs => 'Legs';

  @override
  String get pickerCore => 'Core';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Full Body';

  @override
  String get pickerNoResults => 'No exercises found';

  @override
  String get pickerTryAnother =>
      'Try a different search term or create a new one';

  @override
  String get pickerCreateExercise => 'Create Exercise';

  @override
  String get pickerExerciseName => 'Exercise name';

  @override
  String get pickerMuscleGroup => 'Muscle group';

  @override
  String get pickerEquipment => 'Equipment';

  @override
  String get pickerCreate => 'Create';

  @override
  String get pickerBarbell => 'Barbell';

  @override
  String get pickerDumbbell => 'Dumbbell';

  @override
  String get pickerMachine => 'Machine';

  @override
  String get pickerCable => 'Cable';

  @override
  String get pickerBodyweight => 'Bodyweight';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Band';

  @override
  String get leaderboardTitle => 'Leaderboard';

  @override
  String get leaderboardLongevity => 'Longevity';

  @override
  String get leaderboardStreak => 'Streak';

  @override
  String get leaderboardExercises => 'Exercises';

  @override
  String get leaderboardFriends => 'Friends';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Groups';

  @override
  String get leaderboardPts => 'pts';

  @override
  String get leaderboardDays => 'days';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Invite friends to compete!';

  @override
  String get leaderboardEmptySubtitle =>
      'Send invitations and challenges to friends\nto climb the leaderboard.';

  @override
  String get leaderboardInviteFriends => 'Invite Friends';

  @override
  String get leaderboardError => 'Error loading leaderboard';

  @override
  String get groupsTitle => 'Groups';

  @override
  String get groupsCode => 'Code';

  @override
  String get groupsCreateTitle => 'Create New Group';

  @override
  String get groupsCreateSubtitle => 'Invite friends and compete together.';

  @override
  String get groupsName => 'Group name';

  @override
  String get groupsNameHint => 'e.g. Fitness Team';

  @override
  String get groupsDescription => 'Description (optional)';

  @override
  String get groupsDescriptionHint => 'e.g. Weekly challenges';

  @override
  String get groupsCreate => 'Create';

  @override
  String get groupsJoinTitle => 'Join a Group';

  @override
  String get groupsJoinSubtitle => 'Enter the invite code from a friend.';

  @override
  String get groupsInviteCode => 'Invite code';

  @override
  String get groupsInviteCodeHint => 'e.g. ABC12345';

  @override
  String get groupsJoin => 'Join';

  @override
  String get groupsError => 'Error loading groups';

  @override
  String groupsMembers(Object count) {
    return '$count members';
  }

  @override
  String get groupsLeaveTitle => 'Leave Group';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Are you sure you want to leave \"$name\"?\nYou can rejoin anytime with the invite code.';
  }

  @override
  String get groupsCancel => 'Cancel';

  @override
  String get groupsLeave => 'Leave';

  @override
  String get groupsDetails => 'Group Details';

  @override
  String get groupsCopied => 'Code copied!';

  @override
  String get groupsNoMembers => 'No members';

  @override
  String get groupsInviteMembers => 'Invite friends with the invite code.';

  @override
  String get groupsNoResults => 'No results yet';

  @override
  String get groupsLeaderboardWillAppear =>
      'Group leaderboard will appear here.';

  @override
  String get groupsCreator => 'Creator';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Challenge';

  @override
  String get challengeSteps => 'Steps';

  @override
  String get challengeCalories => 'Calories';

  @override
  String get challengeExercises => 'Exercises';

  @override
  String get challengeWater => 'Water';

  @override
  String get challengeLeaderboard => 'Challenge Leaderboard';

  @override
  String challengeParticipants(Object count) {
    return '$count participants';
  }

  @override
  String get challengeError => 'Error loading';

  @override
  String get challengeNotFound => 'Challenge not found';

  @override
  String get challengeNoParticipants => 'No participants yet';

  @override
  String get challengeCompleted => 'Completed';

  @override
  String get challengeLastDay => 'Last day';

  @override
  String get challengeOneDay => '1 day left';

  @override
  String challengeDaysLeft(Object days) {
    return '$days days left';
  }

  @override
  String get challengeNewChallenge => 'New Challenge';

  @override
  String get challengeNoActive => 'No active challenges';

  @override
  String get challengeCreateMotivation =>
      'Create a challenge to motivate the team.';

  @override
  String get challengeYourProgress => 'Your Progress';

  @override
  String get calorieRemaining => 'remaining';

  @override
  String calorieOf(Object target) {
    return 'of $target kcal';
  }

  @override
  String get paywallTerms => 'Terms';

  @override
  String get paywallPrivacy => 'Privacy';

  @override
  String get exerciseCompleted => 'Exercise completed!';

  @override
  String get homeLeaderboardTitle => 'Leaderboard & Challenges';

  @override
  String get homeLeaderboardSubtitle => 'Compete with your friends';

  @override
  String get challengeDefault => 'Challenge';

  @override
  String get challengeFinished => 'Finished';

  @override
  String get challengeLoadError => 'Error loading challenge';

  @override
  String get challengeParticipantsError => 'Error loading participants';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% complete';
  }

  @override
  String get challengeStreak => 'Streak';

  @override
  String get challengeWorkouts => 'Workouts';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Cancel';

  @override
  String get groupDetailChallenges => 'Challenges';

  @override
  String get groupDetailChallengesError => 'Error loading challenges';

  @override
  String get groupDetailCodeCopied => 'Code copied!';

  @override
  String get groupDetailCompleted => 'Completed';

  @override
  String get groupDetailCreateChallengeHint =>
      'Create a challenge to motivate the team.';

  @override
  String get groupDetailCreator => 'Creator';

  @override
  String get groupDetailInvite => 'Invite';

  @override
  String get groupDetailInviteHint => 'Invite friends with the invite code.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Since $date';
  }

  @override
  String get groupDetailLeaderboard => 'Leaderboard';

  @override
  String get groupDetailLeaderboardEmpty =>
      'Group leaderboard will appear here.';

  @override
  String get groupDetailLeave => 'Leave';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Are you sure you want to leave \"$name\"?\nYou can rejoin anytime with the invite code.';
  }

  @override
  String get groupDetailLeaveTitle => 'Leave Group';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count members';
  }

  @override
  String get groupDetailMembers => 'Members';

  @override
  String get groupDetailMembersError => 'Error loading members';

  @override
  String get groupDetailNewChallenge => 'New Challenge';

  @override
  String get groupDetailNoChallenges => 'No active challenges';

  @override
  String get groupDetailNoMembers => 'No members';

  @override
  String get groupDetailNoResults => 'No results yet';

  @override
  String get groupDetailTitle => 'Group Details';

  @override
  String get groupsCodeHint => 'e.g. ABC12345';

  @override
  String get groupsCodeLabel => 'Invite code';

  @override
  String get groupsCreateGroup => 'Create';

  @override
  String get groupsCreateNew => 'New Group';

  @override
  String get groupsDescriptionLabel => 'Description (optional)';

  @override
  String get groupsEmptySubtitle => 'Create a group or join one with a code.';

  @override
  String get groupsEmptyTitle => 'No groups yet';

  @override
  String get groupsHaveCode => 'Have a code?';

  @override
  String groupsMemberCount(Object count) {
    return '$count members';
  }

  @override
  String get groupsNameLabel => 'Group name';

  @override
  String get groupsNewGroup => 'New Group';

  @override
  String get gymActiveProgram => 'Active Program';

  @override
  String get gymActiveWorkout => 'Active Workout';

  @override
  String get gymChooseTemplate => 'Choose Template';

  @override
  String gymDaysAgo(Object days) {
    return '${days}d ago';
  }

  @override
  String get gymEmptySubtitle => 'Start your first workout to track progress.';

  @override
  String get gymEmptyTitle => 'No workouts yet';

  @override
  String get gymMyTemplates => 'My Templates';

  @override
  String get gymNameWorkout => 'Name your workout';

  @override
  String get gymNoTemplates => 'No saved templates';

  @override
  String get gymStartNow => 'Start Now';

  @override
  String get gymStartWorkout => 'Start Workout';

  @override
  String get gymToday => 'today';

  @override
  String gymWeeksAgo(Object weeks) {
    return '${weeks}w ago';
  }

  @override
  String get gymYesterday => 'yesterday';

  @override
  String get leaderboardInviteSubtitle =>
      'Send invitations and challenges to friends\nto climb the leaderboard.';

  @override
  String get leaderboardInviteTitle => 'Invite friends to compete!';

  @override
  String get paywallAppStoreRating => '4.8 on App Store';

  @override
  String get quoteText_mens_sana => 'A healthy mind in a healthy body';

  @override
  String get quoteSub_mens_sana => 'The foundation of a good life';

  @override
  String get quoteText_carpe_diem =>
      'Seize the day, put very little trust in tomorrow';

  @override
  String get quoteSub_carpe_diem => 'Make the most of today';

  @override
  String get quoteText_per_aspera => 'Through hardships to the stars';

  @override
  String get quoteSub_per_aspera => 'Challenges make you stronger';

  @override
  String get quoteText_veni_vidi_vici => 'I came, I saw, I conquered';

  @override
  String get quoteSub_veni_vidi_vici => 'Victory belongs to the determined';

  @override
  String get quoteText_cibus_est_medicina => 'Let food be your medicine';

  @override
  String get quoteSub_cibus_est_medicina => 'And you won\'t need medicine';

  @override
  String get quoteText_obstacles => 'The obstacle in the path becomes the path';

  @override
  String get quoteSub_obstacles => 'The impediment to action advances action';

  @override
  String get quoteText_suffer_discipline =>
      'Choose your suffering: discipline or regret';

  @override
  String get quoteSub_suffer_discipline =>
      'Discipline weighs ounces, regret weighs tons';

  @override
  String get quoteText_socrates_shame => 'What a shame to grow old';

  @override
  String get quoteSub_socrates_shame =>
      'Without seeing what your body can become';

  @override
  String get quoteText_seneca_body =>
      'It is not that we have a short time to live';

  @override
  String get quoteSub_seneca_body => 'But that we waste much of it';

  @override
  String get quoteText_aristotle_habit => 'We are what we repeatedly do';

  @override
  String get quoteSub_aristotle_habit =>
      'Excellence is not an act, but a habit';

  @override
  String get quoteText_ali_impossible => 'Impossible is just an opinion';

  @override
  String get quoteSub_ali_impossible => 'It\'s a challenge that makes you grow';

  @override
  String get quoteText_schwarzenegger => 'The last rep is where growth happens';

  @override
  String get quoteSub_schwarzenegger =>
      'The hardest reps are the ones that count';

  @override
  String get quoteText_jordan_fail =>
      'I\'ve failed over 9,000 times in my career';

  @override
  String get quoteSub_jordan_fail => 'That is why I succeeded';

  @override
  String get quoteText_nike => 'Your body can do almost anything';

  @override
  String get quoteSub_nike => 'It\'s your mind you have to convince';

  @override
  String get quoteText_bruce_lee =>
      'I don\'t fear the man who practiced 10,000 kicks';

  @override
  String get quoteSub_bruce_lee =>
      'I fear the man who practiced one kick 10,000 times';

  @override
  String get quoteText_gutta_cavat => 'The drop hollows the stone';

  @override
  String get quoteSub_gutta_cavat => 'Not by force, but by persistence';

  @override
  String get quoteText_labor_omnia_vincit => 'Hard work conquers all';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Persistent effort overcomes any obstacle';

  @override
  String get quoteText_consistency => 'It doesn\'t matter how slowly you go';

  @override
  String get quoteSub_consistency => 'As long as you don\'t stop';

  @override
  String get quoteText_mandela => 'It always seems impossible';

  @override
  String get quoteSub_mandela => 'Until it\'s done';

  @override
  String get quoteText_churchill =>
      'Success is not final, failure is not fatal';

  @override
  String get quoteSub_churchill => 'It is the courage to continue that counts';

  @override
  String get quoteText_da_vinci => 'Simplicity is the ultimate sophistication';

  @override
  String get quoteSub_da_vinci => 'Eat simply, live well';

  @override
  String get quoteText_gandhi_health => 'Health is the real wealth';

  @override
  String get quoteSub_gandhi_health => 'Not pieces of gold and silver';

  @override
  String get quoteText_water_life => 'Water is the driving force of all nature';

  @override
  String get quoteSub_water_life => 'Every glass brings you closer to balance';

  @override
  String get quoteText_sleep_power => 'Sleep is the best medicine';

  @override
  String get quoteSub_sleep_power => 'A rested body is a strong body';

  @override
  String get quoteText_beginning => 'The beginning is half of everything';

  @override
  String get quoteSub_beginning =>
      'The hardest step is the first — you\'ve already taken it';

  @override
  String get workoutTitle => 'Train';

  @override
  String get workoutSelectProgram => 'Select program';

  @override
  String get workoutContinueWhereLeft => 'Continue where you left off';

  @override
  String get workoutExercisesIncluded => 'Exercises included';

  @override
  String get workoutStartWorkout => 'Start workout';

  @override
  String get workoutCustomize => 'Customize';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min estimated';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count exercises';
  }

  @override
  String get workoutPause => 'Rest';

  @override
  String get workoutSkipRest => 'Skip rest';

  @override
  String get workoutFinishBtn => 'Finish';

  @override
  String get workoutCompleteTitle => 'Workout complete!';

  @override
  String get workoutExercises => 'Exercises';

  @override
  String get workoutSets => 'Sets';

  @override
  String get workoutVolume => 'Volume';

  @override
  String get workoutCalories => 'Calories';

  @override
  String get workoutSave => 'Save workout';

  @override
  String get workoutReview => 'Review';

  @override
  String get workoutAddSet => 'Add set';

  @override
  String get workoutSetLabel => 'SET';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'REP';

  @override
  String get workoutDurationLabel => 'DURATION';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Incomplete sets';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'You have $count sets remaining. Finish anyway?';
  }

  @override
  String get workoutCancel => 'Cancel';

  @override
  String get workoutDiscardTitle => 'Discard workout?';

  @override
  String get workoutDiscardMessage => 'All progress will be lost.';

  @override
  String get workoutContinue => 'Continue';

  @override
  String get workoutDiscard => 'Discard';

  @override
  String get workoutChooseFirst => 'Choose your first workout';

  @override
  String workoutMinutes(int min) {
    return '$min minutes';
  }

  @override
  String get workoutChest => 'Chest';

  @override
  String get workoutBack => 'Back';

  @override
  String get workoutLegs => 'Legs';

  @override
  String get workoutShoulders => 'Shoulders';

  @override
  String get workoutArms => 'Arms';

  @override
  String get workoutFullBody => 'Full Body';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Custom';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Create your own';

  @override
  String workoutWorkoutName(String name) {
    return '$name Workout';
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
  String get sourcesTitle => 'Scientific Sources';

  @override
  String get sourcesCategoryCalories => 'Calories & Metabolism';

  @override
  String get sourcesCategoryMacros => 'Macronutrients';

  @override
  String get sourcesCategoryBmi => 'Body Mass Index';

  @override
  String get sourcesCategoryLongevity => 'Longevity Score';

  @override
  String get sourcesCaloriesDesc =>
      'Standard equation for calculating Basal Metabolic Rate (BMR), used by Calora Ai to estimate daily caloric needs.';

  @override
  String get sourcesMacrosDesc =>
      'AMDR ranges established by the Institute of Medicine, used to calculate protein, carbohydrate, and fat targets.';

  @override
  String get sourcesBmiDesc =>
      'BMI classification used by the World Health Organization for underweight, normal, overweight, and obesity categories.';

  @override
  String get sourcesLongevityTitle => 'Disclaimer — Estimative Indicator';

  @override
  String get sourcesLongevityDesc =>
      'The longevity score displayed in Calora Ai is an estimative indicator based on BMI, physical activity, and nutritional goals. It does not represent a medical diagnosis and does not replace consultation with a physician.';

  @override
  String get planCitationsHeading => 'Scientific basis';

  @override
  String get planCitationCalories =>
      '• Calories: Mifflin-St Jeor equation (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutrients: AMDR ranges (NIH)';

  @override
  String get planCitationBmi => '• BMI: WHO classification';

  @override
  String get planCitationLongevityDisclaimer =>
      'The longevity score is an estimative indicator, not a medical diagnosis. Consult a physician for personalized advice.';

  @override
  String get planCitationViewAll => 'View all sources →';

  @override
  String get restorePurchasesTitle => 'Restore Purchases';

  @override
  String get restoreSuccess => 'Purchases restored successfully!';

  @override
  String get restoreNoneFound => 'No previous purchases found.';
}
