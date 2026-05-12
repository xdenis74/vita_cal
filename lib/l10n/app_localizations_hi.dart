// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTagline => 'अच्छा खाओ। लंबा जियो।';

  @override
  String get navHome => 'होम';

  @override
  String get navRecipes => 'रेसिपी';

  @override
  String get navWellness => 'कल्याण';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get authTagline => 'अच्छा खाओ। लंबा जियो।';

  @override
  String get authEmailHint => 'अपना ईमेल पता दर्ज करें';

  @override
  String get authEmailInvalid => 'अमान्य ईमेल पता';

  @override
  String get authPasswordHint => 'अपना पासवर्ड दर्ज करें';

  @override
  String get authPasswordMinLength =>
      'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get authSignIn => 'साइन इन करें';

  @override
  String get authSignUp => 'खाता बनाएं';

  @override
  String get authNoAccount => 'खाता नहीं है? बनाएं';

  @override
  String get authHasAccount => 'पहले से खाता है? साइन इन करें';

  @override
  String get onboardingWelcomeTitle => 'अच्छा खाओ। लंबा जियो।';

  @override
  String get onboardingStartJourney => 'यात्रा शुरू करें';

  @override
  String get onboardingTellUsAboutYou => 'अपने बारे में बताएं';

  @override
  String get onboardingPersonalizeDesc =>
      'आपकी योजना को अनुकूलित करने के लिए कुछ जानकारी चाहिए।';

  @override
  String get onboardingFirstName => 'पहला नाम';

  @override
  String get onboardingFirstNameHint => 'आपका नाम क्या है?';

  @override
  String get onboardingSex => 'लिंग';

  @override
  String get onboardingSexMale => 'पुरुष';

  @override
  String get onboardingSexFemale => 'महिला';

  @override
  String get onboardingAge => 'उम्र';

  @override
  String get onboardingWeightKg => 'वज़न (किग्रा)';

  @override
  String get onboardingHeightCm => 'ऊंचाई (सेमी)';

  @override
  String get onboardingContinue => 'जारी रखें';

  @override
  String get onboardingGoalTitle => 'आपका लक्ष्य क्या है?';

  @override
  String get onboardingActivityTitle => 'आप कितने सक्रिय हैं?';

  @override
  String get onboardingDailyPlan => 'आपकी दैनिक योजना';

  @override
  String get onboardingKcalPerDay => 'kcal / दिन';

  @override
  String get onboardingProtein => 'प्रोटीन';

  @override
  String get onboardingCarbs => 'कार्ब्स';

  @override
  String get onboardingFat => 'वसा';

  @override
  String get onboardingLetsStart => 'चलिए शुरू करते हैं!';

  @override
  String get goalLoseWeight => 'वज़न कम करें';

  @override
  String get goalMaintain => 'बनाए रखें';

  @override
  String get goalMuscle => 'मांसपेशियां बनाएं';

  @override
  String get goalRemodel => 'बॉडी रीकम्पोज़िशन';

  @override
  String get goalLongevity => 'दीर्घायु';

  @override
  String get goalPerformance => 'प्रदर्शन';

  @override
  String get activitySedentary => 'निष्क्रिय';

  @override
  String get activitySedentaryDesc => 'ऑफ़िस, कार, सोफ़ा। मैं मानता/मानती हूं।';

  @override
  String get activityLightlyActive => 'हल्की सक्रियता';

  @override
  String get activityLightlyActiveDesc => 'छोटी सैर, हल्की दैनिक गतिविधि।';

  @override
  String get activityModeratelyActive => 'मध्यम सक्रियता';

  @override
  String get activityModeratelyActiveDesc => 'सप्ताह में 3-5 बार व्यायाम।';

  @override
  String get activityVeryActive => 'बहुत सक्रिय';

  @override
  String get activityVeryActiveDesc => 'लगभग हर दिन कठिन वर्कआउट।';

  @override
  String get activityAthlete => 'एथलीट';

  @override
  String get activityAthleteDesc => 'दैनिक प्रदर्शन प्रशिक्षण।';

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get mealTypeBreakfast => 'नाश्ता';

  @override
  String get mealTypeLunch => 'दोपहर का भोजन';

  @override
  String get mealTypeDinner => 'रात का खाना';

  @override
  String get mealTypeSnack => 'स्नैक';

  @override
  String get homeCaloriesConsumed => 'kcal खपत';

  @override
  String homeRemainingCalories(int count) {
    return '$count शेष';
  }

  @override
  String get homeTodaysMeals => 'आज के भोजन';

  @override
  String get homeAdd => 'जोड़ें';

  @override
  String get homePhotographFirstMeal => 'अपने पहले भोजन की फ़ोटो लें';

  @override
  String get homeScanFood => 'अपना खाना स्कैन करें';

  @override
  String get homeDeleteMealTitle => 'भोजन हटाएं?';

  @override
  String get homeDeleteMealConfirm => 'यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String get homeLoadingMealsError => 'भोजन लोड करने में त्रुटि।';

  @override
  String get waterTitle => 'पानी';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target गिलास';
  }

  @override
  String get macroProtein => 'प्रोटीन';

  @override
  String get macroCarbs => 'कार्ब्स';

  @override
  String get macroFat => 'वसा';

  @override
  String get cameraAddMeal => 'भोजन जोड़ें';

  @override
  String get cameraPhotoOrGallery => 'अपने खाने की फ़ोटो लें या गैलरी से चुनें';

  @override
  String get cameraPhotograph => 'फ़ोटो लें';

  @override
  String get cameraOpenCamera => 'कैमरा खोलें';

  @override
  String get cameraChooseGallery => 'गैलरी से चुनें';

  @override
  String get cameraSelectExisting => 'मौजूदा फ़ोटो चुनें';

  @override
  String get cameraAnalyzing => 'Calora Ai विश्लेषण कर रहा है...';

  @override
  String get cameraIdentifying => 'खाद्य पदार्थों की पहचान हो रही है...';

  @override
  String get cameraCalculating => 'पोषक तत्वों की गणना हो रही है...';

  @override
  String get cameraAnalysisError => 'विश्लेषण त्रुटि:';

  @override
  String get analysisKilocalories => 'किलोकैलोरी';

  @override
  String get analysisProtein => 'प्रोटीन';

  @override
  String get analysisCarbs => 'कार्ब्स';

  @override
  String get analysisFat => 'वसा';

  @override
  String get analysisTipTitle => 'Calora Ai टिप';

  @override
  String get analysisMealType => 'भोजन का प्रकार';

  @override
  String get analysisAddToJournal => 'डायरी में जोड़ें';

  @override
  String get analysisMealAdded => 'भोजन सफलतापूर्वक जोड़ा गया!';

  @override
  String get analysisModify => 'संशोधित करें';

  @override
  String get analysisRetakePhoto => 'दोबारा फ़ोटो लें';

  @override
  String get analysisUserNotAuth => 'उपयोगकर्ता प्रमाणित नहीं है';

  @override
  String get recipesTitle => 'रेसिपी';

  @override
  String get recipesSearchPlaceholder => 'रेसिपी खोजें...';

  @override
  String get recipesCategoryAll => 'सभी';

  @override
  String get recipesCategoryBreakfast => 'नाश्ता';

  @override
  String get recipesCategoryLunch => 'दोपहर का भोजन';

  @override
  String get recipesCategoryDinner => 'रात का खाना';

  @override
  String get recipesCategorySnack => 'स्नैक';

  @override
  String get recipesCategoryQuick => 'झटपट';

  @override
  String get recipesCategoryVegetarian => 'शाकाहारी';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'कोई रेसिपी नहीं मिली';

  @override
  String get recipeNutritionPerServing => 'प्रति सर्विंग पोषण जानकारी';

  @override
  String get recipeIngredients => 'सामग्री';

  @override
  String get recipePreparationSteps => 'बनाने की विधि';

  @override
  String get recipeServing => 'सर्विंग';

  @override
  String get recipeServings => 'सर्विंग';

  @override
  String get recipeAddToJournalToday => 'आज की डायरी में जोड़ें';

  @override
  String get recipeAddedToJournal => 'आज की डायरी में जोड़ दिया गया!';

  @override
  String get recipeMustBeAuth => 'साइन इन करना आवश्यक है';

  @override
  String get recipeAddedFromCollection =>
      'Calora Ai संग्रह से रेसिपी जोड़ी गई।';

  @override
  String get addRecipeTitle => 'रेसिपी जोड़ें';

  @override
  String get addRecipeQuote => 'हम केवल अपने लिए नहीं जन्मे हैं';

  @override
  String get addRecipeRecipeName => 'शीर्षक';

  @override
  String get addRecipeRecipeNameHint => 'रेसिपी का नाम';

  @override
  String get addRecipePhoto => 'फ़ोटो';

  @override
  String get addRecipeChoosePhoto => 'फ़ोटो चुनें';

  @override
  String get addRecipeChangePhoto => 'फ़ोटो बदलें';

  @override
  String get addRecipeIngredients => 'सामग्री';

  @override
  String get addRecipeIngredient => 'सामग्री';

  @override
  String get addRecipeQuantity => 'मात्रा';

  @override
  String get addRecipeAddIngredient => 'सामग्री जोड़ें';

  @override
  String get addRecipeSteps => 'बनाने की विधि';

  @override
  String get addRecipeDescribeStep => 'चरण का वर्णन करें...';

  @override
  String get addRecipeAddStep => 'चरण जोड़ें';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'तैयारी का समय (मिनट)';

  @override
  String get addRecipeServingsCount => 'सर्विंग';

  @override
  String get addRecipeCaloriesPerServing => 'प्रति सर्विंग कैलोरी';

  @override
  String get addRecipeMacrosPerServing => 'प्रति सर्विंग मैक्रो';

  @override
  String get addRecipeProteinG => 'प्रोटीन (ग्रा)';

  @override
  String get addRecipeCarbsG => 'कार्ब्स (ग्रा)';

  @override
  String get addRecipeFatG => 'वसा (ग्रा)';

  @override
  String get addRecipeCategory => 'श्रेणी';

  @override
  String get addRecipeSave => 'रेसिपी सहेजें';

  @override
  String get addRecipeSuccess => 'रेसिपी सफलतापूर्वक जोड़ी गई!';

  @override
  String get addRecipeError => 'सेव करने में त्रुटि। फिर से प्रयास करें।';

  @override
  String get addRecipeAtLeastOneIngredient => 'कम से कम एक सामग्री जोड़ें।';

  @override
  String get addRecipeAtLeastOneStep => 'कम से कम एक तैयारी चरण जोड़ें।';

  @override
  String get addRecipeEnterTitle => 'शीर्षक दर्ज करें';

  @override
  String get addRecipeRequired => 'आवश्यक';

  @override
  String get wellnessExercisesForYou => 'आपके लिए व्यायाम';

  @override
  String get wellnessLongevityTips => 'लंबी उम्र के लिए सुझाव';

  @override
  String get wellnessLongevityScore => 'आपका दीर्घायु स्कोर';

  @override
  String get wellnessLongevityScoreDesc =>
      'लगातार दिनों, कैलोरी पालन और व्यायाम से गणना';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count लगातार दिन';
  }

  @override
  String get wellnessBodyRemodeling => 'बॉडी रीकम्पोज़िशन';

  @override
  String get wellnessRecommendedExercises => 'अनुशंसित व्यायाम';

  @override
  String get wellnessRomeNotBuilt => 'रोम एक दिन में नहीं बना था';

  @override
  String get exerciseStretchingName => 'सुबह की स्ट्रेचिंग';

  @override
  String get exerciseStretchingDesc =>
      'लचीलेपन और ऊर्जा के लिए 10 मिनट स्ट्रेचिंग।';

  @override
  String get exerciseSquatsName => 'स्क्वाट्स';

  @override
  String get exerciseSquatsDesc => '3 सेट × 15 रेप्स। मज़बूत शरीर की नींव।';

  @override
  String get exerciseGluteBridgeName => 'ग्लूट ब्रिज';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 सेट × 20 रेप्स। बॉडी रीकम्पोज़िशन के लिए उत्कृष्ट।';

  @override
  String get exercisePlankName => 'प्लैंक';

  @override
  String get exercisePlankDesc => '3 × 45 सेकंड। मज़बूत कोर = सुंदर मुद्रा।';

  @override
  String get exercisePostMealWalkName => 'भोजन के बाद सैर';

  @override
  String get exercisePostMealWalkDesc =>
      '15 मिनट आसान चहलकदमी। रक्त शर्करा 30% तक कम करती है।';

  @override
  String get exerciseBreathingName => '4-7-8 श्वास विधि';

  @override
  String get exerciseBreathingDesc =>
      '4 सेकंड श्वास लें, 7 सेकंड रोकें, 8 सेकंड छोड़ें। तनाव कम करती है।';

  @override
  String get tipHydrationTitle => 'सुबह का जलपान';

  @override
  String get tipHydrationDesc => 'सुबह एक गिलास पानी चयापचय को सक्रिय करता है।';

  @override
  String get tipHarvardPlateTitle => 'हार्वर्ड प्लेट';

  @override
  String get tipHarvardPlateDesc => '½ सब्ज़ियां, ¼ प्रोटीन, ¼ साबुत अनाज।';

  @override
  String get tipPostMealWalkTitle => 'भोजन के बाद सैर';

  @override
  String get tipPostMealWalkDesc =>
      '15 मिनट की सैर रक्त शर्करा 30% तक कम करती है।';

  @override
  String get tipSleepTitle => '7-8 घंटे नींद';

  @override
  String get tipSleepDesc => 'गुणवत्तापूर्ण नींद स्वास्थ्य की नींव है।';

  @override
  String get tipOmega3Title => 'ओमेगा-3';

  @override
  String get tipOmega3Desc => 'सप्ताह में 2-3 बार वसायुक्त मछली।';

  @override
  String get tipStressTitle => 'तनाव और कोर्टिसोल';

  @override
  String get tipStressDesc => 'ध्यान कोर्टिसोल और सूजन को कम करता है।';

  @override
  String get tipEatRainbowTitle => 'इंद्रधनुष खाएं';

  @override
  String get tipEatRainbowDesc => 'आपकी थाली जितनी रंगीन, उतनी स्वस्थ।';

  @override
  String get tipMuscleTitle => 'मांसपेशियां = दीर्घायु';

  @override
  String get tipMuscleDesc =>
      'मांसपेशियों का द्रव्यमान दीर्घायु का सबसे अच्छा संकेतक है।';

  @override
  String get tipSocialTitle => 'सामाजिक संबंध';

  @override
  String get tipSocialDesc => 'स्वस्थ सामाजिक संबंध जीवन प्रत्याशा बढ़ाते हैं।';

  @override
  String get tipHydrationStudy =>
      'पर्याप्त जलयोजन चयापचय, शरीर के तापमान विनियमन और अंग कार्य के लिए आवश्यक है। हल्का निर्जलीकरण भी संज्ञानात्मक और शारीरिक प्रदर्शन को प्रभावित कर सकता है।';

  @override
  String get tipHarvardPlateStudy =>
      'सब्जियों (आधी थाली), साबुत अनाज और लीन प्रोटीन से भरपूर आहार पुरानी बीमारियों के जोखिम को 25% तक कम करता है।';

  @override
  String get tipPostMealWalkStudy =>
      'भोजन के बाद केवल 2-5 मिनट की हल्की सैर रक्त शर्करा के स्पाइक को काफी कम करती है।';

  @override
  String get tipSleepStudy =>
      '1.3 मिलियन प्रतिभागियों का मेटा-विश्लेषण: 7-8 घंटे की नींद सबसे कम मृत्यु दर जोखिम से जुड़ी है।';

  @override
  String get tipOmega3Study =>
      'मछली से ओमेगा-3 फैटी एसिड का नियमित सेवन हृदय मृत्यु दर को 8% तक कम करता है।';

  @override
  String get tipStressStudy =>
      'व्यवस्थित समीक्षा दिखाती है कि माइंडफुलनेस मेडिटेशन कोर्टिसोल स्तर को काफी कम करता है।';

  @override
  String get tipEatRainbowStudy =>
      'प्रतिदिन 5 विविध फल और सब्जियां खाने से 13% कम समग्र मृत्यु दर जुड़ी थी।';

  @override
  String get tipMuscleStudy =>
      'पकड़ की ताकत सिस्टोलिक रक्तचाप की तुलना में मृत्यु दर का एक मजबूत भविष्यवक्ता है।';

  @override
  String get tipSocialStudy =>
      '308,849 प्रतिभागियों का मेटा-विश्लेषण: मजबूत सामाजिक संबंध जीवित रहने की संभावना 50% बढ़ाते हैं।';

  @override
  String get wellnessTapToReadStudy => 'अध्ययन पढ़ने के लिए टैप करें';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return '$authors द्वारा अध्ययन, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'पूरा अध्ययन पढ़ें';

  @override
  String get profileActiveDays => 'सक्रिय दिन';

  @override
  String get profileMealsLogged => 'दर्ज भोजन';

  @override
  String get profileAverageCalories => 'औसत कैलोरी';

  @override
  String get profileAchievements => 'उपलब्धियां';

  @override
  String get profileBadgeFirstStep => 'पहला कदम';

  @override
  String get profileBadge7Days => '7 लगातार दिन';

  @override
  String get profileBadge30Days => '30 दिन';

  @override
  String get profileBadge50Meals => '50 भोजन दर्ज';

  @override
  String get profileBadgeFirstRecipe => 'पहली रेसिपी';

  @override
  String get profileBadge100Days => '100 दिन';

  @override
  String get profileYourWeight => 'आपका वज़न';

  @override
  String get profileNoRecordYet => 'अभी तक कोई रिकॉर्ड नहीं';

  @override
  String get profileAddWeight => 'वज़न जोड़ें';

  @override
  String get profileWeightKgPlaceholder => 'किग्रा';

  @override
  String get profileSave => 'सहेजें';

  @override
  String get profileWeeklyCalories => 'साप्ताहिक कैलोरी';

  @override
  String get profileSettings => 'सेटिंग्स';

  @override
  String get profileDarkMode => 'डार्क मोड';

  @override
  String get profileDarkModeAutomatic =>
      'सिस्टम के साथ स्वचालित रूप से बदलता है';

  @override
  String get profileNotifications => 'सूचनाएं';

  @override
  String get profileUnits => 'इकाइयां';

  @override
  String get profileMetric => 'मीट्रिक';

  @override
  String get profileSignOut => 'साइन आउट';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonDelete => 'हटाएं';

  @override
  String get commonError => 'त्रुटि';

  @override
  String get commonSave => 'सहेजें';

  @override
  String get commonMeal => 'भोजन';

  @override
  String get commonExcellentChoice => 'बेहतरीन चुनाव!';

  @override
  String get proverbMensSana => 'स्वस्थ शरीर में स्वस्थ मन';

  @override
  String get proverbNullaDies => 'कोई दिन बिना प्रगति के नहीं';

  @override
  String get proverbGuttaCavat =>
      'बूंद-बूंद से पत्थर घिसता है, निरंतरता तीव्रता को हराती है';

  @override
  String get proverbFestinaLente =>
      'धीरे-धीरे जल्दी करो, परिणाम धीरे-धीरे आते हैं';

  @override
  String get proverbFaberEst => 'हर व्यक्ति अपने भाग्य का निर्माता है';

  @override
  String get proverbPerAspera => 'कठिनाइयों से होकर तारों तक';

  @override
  String get proverbInMedio => 'संतुलन में सद्गुण है';

  @override
  String get proverbOmulSfinteste => 'आप अपनी आदतों को मूल्य देते हैं';

  @override
  String get proverbGrijaDeAzi => 'आज की देखभाल कल के नुकसान को रोकती है';

  @override
  String get proverbCineSeScola => 'जो जल्दी उठता है, वह सफल होता है';

  @override
  String get proverbPicaturaMica => 'छोटी बूंद बड़ा पत्थर घिस देती है';

  @override
  String get cameraAddFood => 'खाना जोड़ें';

  @override
  String get cameraAddFoodDesc => 'जोड़ने का तरीका चुनें';

  @override
  String get cameraScanFood => 'खाना स्कैन करें';

  @override
  String get cameraScanFoodDesc => 'फ़ोटो लें या गैलरी से चुनें';

  @override
  String get cameraScanBarcode => 'बारकोड';

  @override
  String get cameraScanBarcodeDesc => 'उत्पाद का बारकोड स्कैन करें';

  @override
  String get cameraScanLabel => 'पोषण लेबल';

  @override
  String get cameraScanLabelDesc => 'लेबल की फ़ोटो लें';

  @override
  String get cameraManualEntry => 'मैन्युअल प्रविष्टि';

  @override
  String get cameraManualEntryDesc => 'पोषण मान दर्ज करें';

  @override
  String get cameraScanFridge => 'फ्रिज स्कैन करें';

  @override
  String get cameraScanFridgeDesc => 'सामग्री से रेसिपी खोजें';

  @override
  String get manualEntryTitle => 'मैन्युअल रूप से जोड़ें';

  @override
  String get manualEntryFoodName => 'खाने का नाम';

  @override
  String get manualEntryFoodNameHint => 'जैसे चिकन ब्रेस्ट';

  @override
  String get manualEntryEstimate => 'AI से अनुमान लगाएं';

  @override
  String get manualEntryEstimating => 'मान अनुमानित किए जा रहे हैं...';

  @override
  String get manualEntryEstimated => 'AI द्वारा अनुमानित मान';

  @override
  String get manualEntryOrManual => 'या मैन्युअल रूप से भरें';

  @override
  String get manualEntryCalories => 'कैलोरी (kcal)';

  @override
  String get manualEntryProtein => 'प्रोटीन (ग्रा)';

  @override
  String get manualEntryCarbs => 'कार्ब्स (ग्रा)';

  @override
  String get manualEntryFat => 'वसा (ग्रा)';

  @override
  String get manualEntryQuantity => 'मात्रा';

  @override
  String get manualEntryQuantityHint => 'जैसे 200 ग्राम, 1 टुकड़ा';

  @override
  String get manualEntryAdd => 'डायरी में जोड़ें';

  @override
  String get manualEntrySuccess => 'खाना सफलतापूर्वक जोड़ा गया!';

  @override
  String get manualEntryRequiredField => 'आवश्यक फ़ील्ड';

  @override
  String get manualEntryInvalidNumber => 'एक मान्य संख्या दर्ज करें';

  @override
  String get manualEntryNegativeError => 'नकारात्मक नहीं हो सकता';

  @override
  String get manualEntryHighCalorieWarning =>
      'प्रति भोजन 2000 किलो कैलोरी से अधिक';

  @override
  String get wellnessScoreStreak => 'लगातार दिन';

  @override
  String get wellnessScoreExercises => 'व्यायाम';

  @override
  String get wellnessScoreNutrition => 'पोषण';

  @override
  String get wellnessScoreConsistency => 'नियमितता';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points अंक';
  }

  @override
  String get wellnessProfileError => 'प्रोफ़ाइल लोड करने में त्रुटि।';

  @override
  String get barcodeTitle => 'बारकोड स्कैन करें';

  @override
  String get barcodePointCamera => 'कैमरा बारकोड की ओर करें';

  @override
  String get barcodeProductNotFound => 'उत्पाद नहीं मिला';

  @override
  String get barcodeProductNotFoundDesc => 'यह उत्पाद डेटाबेस में नहीं है';

  @override
  String get barcodeTryAgain => 'पुनः प्रयास करें';

  @override
  String get barcodeAddToJournal => 'डायरी में जोड़ें';

  @override
  String get barcodeNutritionPer100g => 'प्रति 100 ग्राम पोषण';

  @override
  String get barcodeServingSize => 'सर्विंग का आकार';

  @override
  String get barcodeNoNutrition => 'पोषण संबंधी जानकारी उपलब्ध नहीं है';

  @override
  String get barcodeProductAdded => 'उत्पाद सफलतापूर्वक जोड़ा गया!';

  @override
  String get barcodeServings => 'सर्विंग्स';

  @override
  String get labelScanTitle => 'लेबल स्कैन करें';

  @override
  String get labelScanDesc => 'पोषण लेबल की फ़ोटो लें';

  @override
  String get labelAnalyzing => 'पोषण लेबल पढ़ा जा रहा है...';

  @override
  String get fridgeScanTitle => 'फ्रिज स्कैन करें';

  @override
  String get fridgeScanDesc => 'अपने फ्रिज की सामग्री की फ़ोटो लें';

  @override
  String get fridgeAnalyzing => 'फ्रिज की सामग्री का विश्लेषण हो रहा है...';

  @override
  String get fridgeIdentifying => 'सामग्री की पहचान हो रही है...';

  @override
  String get fridgeFindingRecipes => 'मिलती-जुलती रेसिपी खोजी जा रही हैं...';

  @override
  String get fridgeIngredientsFound => 'पाई गई सामग्री';

  @override
  String get fridgeSuggestedRecipes => 'सुझाई गई रेसिपी';

  @override
  String get fridgeNoRecipesFound => 'कोई मिलती-जुलती रेसिपी नहीं मिली';

  @override
  String get fridgeCookThis => 'यह बनाएं';

  @override
  String fridgeServings(int count) {
    return '$count सर्विंग';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get languageSelectionTitle => 'भाषा चुनें';

  @override
  String get languageSelectionContinue => 'जारी रखें';

  @override
  String get recipeCatBreakfast => 'नाश्ता';

  @override
  String get recipeCatLunch => 'दोपहर का खाना';

  @override
  String get recipeCatDinner => 'रात का खाना';

  @override
  String get recipeCatSnack => 'स्नैक';

  @override
  String get recipeByAuthor => 'द्वारा';

  @override
  String get recipeDetailError => 'त्रुटि';

  @override
  String get recipeTitle_local_1 => 'सब्जी ऑमलेट';

  @override
  String get recipeCat_local_1 => 'नाश्ता';

  @override
  String get recipeIng_local_1_0 => 'अंडे';

  @override
  String get recipeIngQty_local_1_0 => '3';

  @override
  String get recipeIng_local_1_1 => 'लाल शिमला मिर्च';

  @override
  String get recipeIngQty_local_1_1 => '½';

  @override
  String get recipeIng_local_1_2 => 'चेरी टमाटर';

  @override
  String get recipeIngQty_local_1_2 => '5';

  @override
  String get recipeIng_local_1_3 => 'हरा प्याज';

  @override
  String get recipeIngQty_local_1_3 => '2 डंठल';

  @override
  String get recipeIng_local_1_4 => 'फ़ेटा चीज़';

  @override
  String get recipeIngQty_local_1_4 => '30 ग्राम';

  @override
  String get recipeIng_local_1_5 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_1_5 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_1_6 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_1_6 => 'स्वादानुसार';

  @override
  String get recipeStep_local_1_0 =>
      'एक कटोरे में अंडे फोड़ें, चुटकी भर नमक और काली मिर्च डालकर फेंटें।';

  @override
  String get recipeStep_local_1_1 =>
      'शिमला मिर्च और चेरी टमाटर को छोटे टुकड़ों में काटें, हरे प्याज को पतला काटें।';

  @override
  String get recipeStep_local_1_2 =>
      'नॉन-स्टिक पैन में जैतून का तेल मध्यम आँच पर गरम करें।';

  @override
  String get recipeStep_local_1_3 =>
      'फेंटे हुए अंडे डालें और 1-2 मिनट जमने दें।';

  @override
  String get recipeStep_local_1_4 =>
      'सब्जियाँ और टुकड़ों में तोड़ा फ़ेटा चीज़ डालें, ऑमलेट को मोड़ें और 2 मिनट और पकाएँ।';

  @override
  String get recipeTitle_local_2 => 'ग्रिल्ड चिकन ब्रेस्ट';

  @override
  String get recipeCat_local_2 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_2_0 => 'चिकन ब्रेस्ट';

  @override
  String get recipeIngQty_local_2_0 => '200 ग्राम';

  @override
  String get recipeIng_local_2_1 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_2_1 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_2_2 => 'लहसुन';

  @override
  String get recipeIngQty_local_2_2 => '2 कली';

  @override
  String get recipeIng_local_2_3 => 'नींबू';

  @override
  String get recipeIngQty_local_2_3 => '½';

  @override
  String get recipeIng_local_2_4 => 'सूखा ऑरेगैनो';

  @override
  String get recipeIngQty_local_2_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_2_5 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_2_5 => 'स्वादानुसार';

  @override
  String get recipeIng_local_2_6 => 'मिक्स सलाद';

  @override
  String get recipeIngQty_local_2_6 => 'परोसने के लिए';

  @override
  String get recipeStep_local_2_0 =>
      'चिकन ब्रेस्ट को तेल, कुचला लहसुन, नींबू का रस, ऑरेगैनो, नमक और काली मिर्च में 10 मिनट मैरिनेट करें।';

  @override
  String get recipeStep_local_2_1 =>
      'ग्रिल या ग्रिल पैन को तेज़ आँच पर गरम करें।';

  @override
  String get recipeStep_local_2_2 =>
      'हर तरफ 5-6 मिनट सुनहरे ग्रिल निशान आने तक पकाएँ।';

  @override
  String get recipeStep_local_2_3 => 'काटने से पहले मांस को 3 मिनट आराम दें।';

  @override
  String get recipeStep_local_2_4 =>
      'मिक्स सलाद के ऊपर कटा हुआ नींबू के साथ परोसें।';

  @override
  String get recipeTitle_local_3 => 'ओवरनाइट ओट्स';

  @override
  String get recipeCat_local_3 => 'नाश्ता';

  @override
  String get recipeIng_local_3_0 => 'ओट्स';

  @override
  String get recipeIngQty_local_3_0 => '60 ग्राम';

  @override
  String get recipeIng_local_3_1 => 'बादाम दूध';

  @override
  String get recipeIngQty_local_3_1 => '150 मिली';

  @override
  String get recipeIng_local_3_2 => 'ग्रीक योगर्ट';

  @override
  String get recipeIngQty_local_3_2 => '50 ग्राम';

  @override
  String get recipeIng_local_3_3 => 'चिया बीज';

  @override
  String get recipeIngQty_local_3_3 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_3_4 => 'शहद';

  @override
  String get recipeIngQty_local_3_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_3_5 => 'मिक्स बेरीज़';

  @override
  String get recipeIngQty_local_3_5 => '50 ग्राम';

  @override
  String get recipeIng_local_3_6 => 'केला';

  @override
  String get recipeIngQty_local_3_6 => '½';

  @override
  String get recipeStep_local_3_0 =>
      'एक जार में ओट्स, बादाम दूध, योगर्ट और चिया बीज मिलाएँ।';

  @override
  String get recipeStep_local_3_1 => 'शहद डालकर अच्छी तरह मिलाएँ।';

  @override
  String get recipeStep_local_3_2 =>
      'ढककर रात भर फ्रिज में रखें (कम से कम 6 घंटे)।';

  @override
  String get recipeStep_local_3_3 =>
      'सुबह केले के टुकड़े और मिक्स बेरीज़ डालें।';

  @override
  String get recipeTitle_local_4 => 'स्मूदी बाउल';

  @override
  String get recipeCat_local_4 => 'नाश्ता';

  @override
  String get recipeIng_local_4_0 => 'फ्रोज़न केला';

  @override
  String get recipeIngQty_local_4_0 => '1';

  @override
  String get recipeIng_local_4_1 => 'फ्रोज़न मिक्स बेरीज़';

  @override
  String get recipeIngQty_local_4_1 => '100 ग्राम';

  @override
  String get recipeIng_local_4_2 => 'नारियल दूध';

  @override
  String get recipeIngQty_local_4_2 => '80 मिली';

  @override
  String get recipeIng_local_4_3 => 'ग्रेनोला';

  @override
  String get recipeIngQty_local_4_3 => '30 ग्राम';

  @override
  String get recipeIng_local_4_4 => 'अलसी के बीज';

  @override
  String get recipeIngQty_local_4_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_4_5 => 'कीवी';

  @override
  String get recipeIngQty_local_4_5 => '½';

  @override
  String get recipeStep_local_4_0 =>
      'फ्रोज़न केला, बेरीज़ और नारियल दूध को गाढ़ा और क्रीमी होने तक ब्लेंड करें।';

  @override
  String get recipeStep_local_4_1 => 'कटोरे में डालें।';

  @override
  String get recipeStep_local_4_2 =>
      'ग्रेनोला, कीवी के टुकड़े और अलसी के बीज से सजाएँ।';

  @override
  String get recipeTitle_local_5 => 'एवोकाडो टोस्ट';

  @override
  String get recipeCat_local_5 => 'नाश्ता';

  @override
  String get recipeIng_local_5_0 => 'साबुत गेहूँ की ब्रेड';

  @override
  String get recipeIngQty_local_5_0 => '2 स्लाइस';

  @override
  String get recipeIng_local_5_1 => 'पका एवोकाडो';

  @override
  String get recipeIngQty_local_5_1 => '1';

  @override
  String get recipeIng_local_5_2 => 'नींबू';

  @override
  String get recipeIngQty_local_5_2 => 'कुछ बूँदें';

  @override
  String get recipeIng_local_5_3 => 'चेरी टमाटर';

  @override
  String get recipeIngQty_local_5_3 => '4';

  @override
  String get recipeIng_local_5_4 => 'चिली फ्लेक्स';

  @override
  String get recipeIngQty_local_5_4 => 'वैकल्पिक';

  @override
  String get recipeIng_local_5_5 => 'समुद्री नमक';

  @override
  String get recipeIngQty_local_5_5 => 'चुटकी भर';

  @override
  String get recipeStep_local_5_0 =>
      'साबुत गेहूँ की ब्रेड को कुरकुरा होने तक टोस्ट करें।';

  @override
  String get recipeStep_local_5_1 =>
      'एवोकाडो छीलकर कांटे से मैश करें, नींबू का रस और नमक मिलाएँ।';

  @override
  String get recipeStep_local_5_2 => 'टोस्ट पर एवोकाडो पेस्ट लगाएँ।';

  @override
  String get recipeStep_local_5_3 =>
      'आधे कटे चेरी टमाटर और चिली फ्लेक्स से सजाएँ।';

  @override
  String get recipeTitle_local_6 => 'ग्रीक सलाद';

  @override
  String get recipeCat_local_6 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_6_0 => 'खीरा';

  @override
  String get recipeIngQty_local_6_0 => '1';

  @override
  String get recipeIng_local_6_1 => 'टमाटर';

  @override
  String get recipeIngQty_local_6_1 => '2';

  @override
  String get recipeIng_local_6_2 => 'हरी शिमला मिर्च';

  @override
  String get recipeIngQty_local_6_2 => '1';

  @override
  String get recipeIng_local_6_3 => 'लाल प्याज';

  @override
  String get recipeIngQty_local_6_3 => '½';

  @override
  String get recipeIng_local_6_4 => 'कलामाटा जैतून';

  @override
  String get recipeIngQty_local_6_4 => '50 ग्राम';

  @override
  String get recipeIng_local_6_5 => 'फ़ेटा चीज़';

  @override
  String get recipeIngQty_local_6_5 => '80 ग्राम';

  @override
  String get recipeIng_local_6_6 => 'एक्स्ट्रा वर्जिन जैतून का तेल';

  @override
  String get recipeIngQty_local_6_6 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_6_7 => 'सूखा ऑरेगैनो';

  @override
  String get recipeIngQty_local_6_7 => '½ छोटा चम्मच';

  @override
  String get recipeStep_local_6_0 =>
      'खीरा, टमाटर और शिमला मिर्च को बड़े टुकड़ों में काटें।';

  @override
  String get recipeStep_local_6_1 =>
      'लाल प्याज को पतले अर्धचंद्राकार आकार में काटें।';

  @override
  String get recipeStep_local_6_2 =>
      'बड़े कटोरे में सब्जियाँ मिलाएँ, जैतून डालें।';

  @override
  String get recipeStep_local_6_3 =>
      'ऊपर फ़ेटा चीज़ रखें (साबुत या टुकड़ों में)।';

  @override
  String get recipeStep_local_6_4 => 'जैतून का तेल डालें और ऑरेगैनो छिड़कें।';

  @override
  String get recipeTitle_local_7 => 'ट्यूना पास्ता';

  @override
  String get recipeCat_local_7 => 'रात का खाना';

  @override
  String get recipeIng_local_7_0 => 'होल व्हीट पेने';

  @override
  String get recipeIngQty_local_7_0 => '100 ग्राम';

  @override
  String get recipeIng_local_7_1 => 'पानी में ट्यूना (डिब्बा)';

  @override
  String get recipeIngQty_local_7_1 => '1 डिब्बा';

  @override
  String get recipeIng_local_7_2 => 'चेरी टमाटर';

  @override
  String get recipeIngQty_local_7_2 => '8';

  @override
  String get recipeIng_local_7_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_7_3 => '2 कली';

  @override
  String get recipeIng_local_7_4 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_7_4 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_7_5 => 'ताज़ी तुलसी';

  @override
  String get recipeIngQty_local_7_5 => 'कुछ पत्ते';

  @override
  String get recipeIng_local_7_6 => 'पार्मेसन';

  @override
  String get recipeIngQty_local_7_6 => '15 ग्राम';

  @override
  String get recipeStep_local_7_0 =>
      'पैकेट पर दिए निर्देशों के अनुसार पास्ता उबालें।';

  @override
  String get recipeStep_local_7_1 => 'छान लें और 50 मिली उबला पानी बचा लें।';

  @override
  String get recipeStep_local_7_2 =>
      'बड़े पैन में जैतून के तेल में लहसुन को 30 सेकंड भूनें।';

  @override
  String get recipeStep_local_7_3 =>
      'आधे कटे चेरी टमाटर डालें और 3-4 मिनट पकाएँ।';

  @override
  String get recipeStep_local_7_4 =>
      'छना हुआ ट्यूना और उबला पास्ता डालें, थोड़ा उबला पानी मिलाएँ।';

  @override
  String get recipeTitle_local_8 => 'क्रीमी टमाटर सूप';

  @override
  String get recipeCat_local_8 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_8_0 => 'भुने टमाटर डिब्बाबंद';

  @override
  String get recipeIngQty_local_8_0 => '400 ग्राम';

  @override
  String get recipeIng_local_8_1 => 'प्याज';

  @override
  String get recipeIngQty_local_8_1 => '1';

  @override
  String get recipeIng_local_8_2 => 'लहसुन';

  @override
  String get recipeIngQty_local_8_2 => '3 कली';

  @override
  String get recipeIng_local_8_3 => 'सब्ज़ी का शोरबा';

  @override
  String get recipeIngQty_local_8_3 => '200 मिली';

  @override
  String get recipeIng_local_8_4 => 'खाना पकाने की क्रीम';

  @override
  String get recipeIngQty_local_8_4 => '50 मिली';

  @override
  String get recipeIng_local_8_5 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_8_5 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_8_6 => 'सूखी तुलसी';

  @override
  String get recipeIngQty_local_8_6 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_8_7 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_8_7 => 'स्वादानुसार';

  @override
  String get recipeStep_local_8_0 =>
      'कटे प्याज और लहसुन को जैतून के तेल में 3-4 मिनट भूनें।';

  @override
  String get recipeStep_local_8_1 => 'डिब्बाबंद टमाटर, शोरबा और तुलसी डालें।';

  @override
  String get recipeStep_local_8_2 => '15 मिनट उबालें।';

  @override
  String get recipeStep_local_8_3 =>
      'हैंड ब्लेंडर से चिकना होने तक ब्लेंड करें।';

  @override
  String get recipeStep_local_8_4 =>
      'क्रीम मिलाएँ, नमक और काली मिर्च से स्वाद ठीक करें।';

  @override
  String get recipeTitle_local_9 => 'ग्रिल्ड सैल्मन';

  @override
  String get recipeCat_local_9 => 'रात का खाना';

  @override
  String get recipeIng_local_9_0 => 'सैल्मन फ़िलेट';

  @override
  String get recipeIngQty_local_9_0 => '180 ग्राम';

  @override
  String get recipeIng_local_9_1 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_9_1 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_9_2 => 'नींबू';

  @override
  String get recipeIngQty_local_9_2 => '1';

  @override
  String get recipeIng_local_9_3 => 'ताज़ी सोआ';

  @override
  String get recipeIngQty_local_9_3 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_9_4 => 'शतावरी';

  @override
  String get recipeIngQty_local_9_4 => '100 ग्राम';

  @override
  String get recipeIng_local_9_5 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_9_5 => 'स्वादानुसार';

  @override
  String get recipeStep_local_9_0 =>
      'सैल्मन फ़िलेट पर नमक, काली मिर्च और नींबू का रस लगाएँ।';

  @override
  String get recipeStep_local_9_1 => 'ग्रिल को तेज़ आँच पर गरम करें।';

  @override
  String get recipeStep_local_9_2 => 'सैल्मन पर जैतून का तेल लगाएँ।';

  @override
  String get recipeStep_local_9_3 =>
      'त्वचा नीचे करके 4 मिनट ग्रिल करें, पलटकर 3 मिनट और पकाएँ।';

  @override
  String get recipeStep_local_9_4 =>
      'साथ ही तेल लगी शतावरी को 3-4 मिनट ग्रिल करें।';

  @override
  String get recipeTitle_local_10 => 'सीज़र सलाद';

  @override
  String get recipeCat_local_10 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_10_0 => 'रोमेन लेट्यूस';

  @override
  String get recipeIngQty_local_10_0 => '1 बड़ा';

  @override
  String get recipeIng_local_10_1 => 'ग्रिल्ड चिकन ब्रेस्ट';

  @override
  String get recipeIngQty_local_10_1 => '120 ग्राम';

  @override
  String get recipeIng_local_10_2 => 'पार्मेसन';

  @override
  String get recipeIngQty_local_10_2 => '30 ग्राम';

  @override
  String get recipeIng_local_10_3 => 'क्रूटॉन';

  @override
  String get recipeIngQty_local_10_3 => '30 ग्राम';

  @override
  String get recipeIng_local_10_4 => 'सीज़र ड्रेसिंग';

  @override
  String get recipeIngQty_local_10_4 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_10_5 => 'नींबू';

  @override
  String get recipeIngQty_local_10_5 => 'कुछ बूँदें';

  @override
  String get recipeStep_local_10_0 =>
      'रोमेन लेट्यूस धोकर बड़े टुकड़ों में तोड़ें।';

  @override
  String get recipeStep_local_10_1 =>
      'पका हुआ चिकन ब्रेस्ट पतली स्ट्रिप्स में काटें।';

  @override
  String get recipeStep_local_10_2 => 'लेट्यूस को सीज़र ड्रेसिंग में मिलाएँ।';

  @override
  String get recipeStep_local_10_3 =>
      'ऊपर चिकन, क्रूटॉन और कद्दूकस किया पार्मेसन रखें।';

  @override
  String get recipeStep_local_10_4 => 'कुछ बूँद नींबू डालें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_11 => 'पनीर पोलेंटा';

  @override
  String get recipeCat_local_11 => 'रात का खाना';

  @override
  String get recipeIng_local_11_0 => 'मक्के का आटा';

  @override
  String get recipeIngQty_local_11_0 => '100 ग्राम';

  @override
  String get recipeIng_local_11_1 => 'पानी';

  @override
  String get recipeIngQty_local_11_1 => '400 मिली';

  @override
  String get recipeIng_local_11_2 => 'टेलेमिया चीज़';

  @override
  String get recipeIngQty_local_11_2 => '80 ग्राम';

  @override
  String get recipeIng_local_11_3 => 'खट्टी क्रीम';

  @override
  String get recipeIngQty_local_11_3 => '50 ग्राम';

  @override
  String get recipeIng_local_11_4 => 'मक्खन';

  @override
  String get recipeIngQty_local_11_4 => '15 ग्राम';

  @override
  String get recipeIng_local_11_5 => 'नमक';

  @override
  String get recipeIngQty_local_11_5 => '½ छोटा चम्मच';

  @override
  String get recipeStep_local_11_0 => 'एक बर्तन में नमकीन पानी उबालें।';

  @override
  String get recipeStep_local_11_1 =>
      'उबलने पर, लगातार हिलाते हुए धीरे-धीरे मक्के का आटा डालें।';

  @override
  String get recipeStep_local_11_2 =>
      'धीमी आँच पर 20 मिनट बीच-बीच में हिलाते हुए पकाएँ।';

  @override
  String get recipeStep_local_11_3 =>
      'गरम पोलेंटा को टुकड़ों में तोड़े टेलेमिया चीज़, खट्टी क्रीम और मक्खन के साथ परोसें।';

  @override
  String get recipeTitle_local_12 => 'बुद्धा बाउल';

  @override
  String get recipeCat_local_12 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_12_0 => 'ब्राउन राइस';

  @override
  String get recipeIngQty_local_12_0 => '80 ग्राम (सूखा)';

  @override
  String get recipeIng_local_12_1 => 'छोले डिब्बाबंद';

  @override
  String get recipeIngQty_local_12_1 => '100 ग्राम';

  @override
  String get recipeIng_local_12_2 => 'एवोकाडो';

  @override
  String get recipeIngQty_local_12_2 => '½';

  @override
  String get recipeIng_local_12_3 => 'एडामामे';

  @override
  String get recipeIngQty_local_12_3 => '50 ग्राम';

  @override
  String get recipeIng_local_12_4 => 'गाजर';

  @override
  String get recipeIngQty_local_12_4 => '1';

  @override
  String get recipeIng_local_12_5 => 'लाल पत्तागोभी';

  @override
  String get recipeIngQty_local_12_5 => '50 ग्राम';

  @override
  String get recipeIng_local_12_6 => 'ताहिनी सॉस';

  @override
  String get recipeIngQty_local_12_6 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_12_7 => 'तिल';

  @override
  String get recipeIngQty_local_12_7 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_12_0 =>
      'पैकेट के निर्देशों के अनुसार ब्राउन राइस पकाएँ।';

  @override
  String get recipeStep_local_12_1 =>
      'गाजर कद्दूकस करें और लाल पत्तागोभी पतली काटें।';

  @override
  String get recipeStep_local_12_2 => 'एवोकाडो स्लाइस करें।';

  @override
  String get recipeStep_local_12_3 =>
      'पैन में चुटकी भर पैपरिका और नमक के साथ छोले 3 मिनट गरम करें।';

  @override
  String get recipeStep_local_12_4 =>
      'कटोरे में सजाएँ: चावल, छोले, एवोकाडो, एडामामे, गाजर, पत्तागोभी।';

  @override
  String get recipeTitle_local_13 => 'प्रोटीन पैनकेक';

  @override
  String get recipeCat_local_13 => 'नाश्ता';

  @override
  String get recipeIng_local_13_0 => 'पका केला';

  @override
  String get recipeIngQty_local_13_0 => '1';

  @override
  String get recipeIng_local_13_1 => 'अंडे';

  @override
  String get recipeIngQty_local_13_1 => '2';

  @override
  String get recipeIng_local_13_2 => 'वनीला व्हे प्रोटीन';

  @override
  String get recipeIngQty_local_13_2 => '30 ग्राम';

  @override
  String get recipeIng_local_13_3 => 'ओट्स';

  @override
  String get recipeIngQty_local_13_3 => '30 ग्राम';

  @override
  String get recipeIng_local_13_4 => 'बेकिंग सोडा';

  @override
  String get recipeIngQty_local_13_4 => 'चुटकी भर';

  @override
  String get recipeIng_local_13_5 => 'मिक्स बेरीज़';

  @override
  String get recipeIngQty_local_13_5 => 'सजावट के लिए';

  @override
  String get recipeIng_local_13_6 => 'मेपल सिरप';

  @override
  String get recipeIngQty_local_13_6 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_13_0 =>
      'केला, अंडे, प्रोटीन, ओट्स और बेकिंग सोडा को चिकना बैटर बनने तक ब्लेंड करें।';

  @override
  String get recipeStep_local_13_1 =>
      'नॉन-स्टिक पैन को मध्यम-धीमी आँच पर गरम करें।';

  @override
  String get recipeStep_local_13_2 =>
      'हर पैनकेक के लिए लगभग 2 बड़े चम्मच बैटर डालें।';

  @override
  String get recipeStep_local_13_3 =>
      'एक तरफ 2 मिनट (बुलबुले आने तक) पकाएँ, फिर पलटकर 1 मिनट पकाएँ।';

  @override
  String get recipeStep_local_13_4 =>
      'ढेर लगाकर मिक्स बेरीज़ और मेपल सिरप के साथ परोसें।';

  @override
  String get recipeTitle_local_14 => 'चिकन रैप';

  @override
  String get recipeCat_local_14 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_14_0 => 'होल व्हीट टॉर्टिला';

  @override
  String get recipeIngQty_local_14_0 => '1 बड़ी';

  @override
  String get recipeIng_local_14_1 => 'पका चिकन ब्रेस्ट';

  @override
  String get recipeIngQty_local_14_1 => '120 ग्राम';

  @override
  String get recipeIng_local_14_2 => 'आइसबर्ग लेट्यूस';

  @override
  String get recipeIngQty_local_14_2 => '2 पत्ते';

  @override
  String get recipeIng_local_14_3 => 'टमाटर';

  @override
  String get recipeIngQty_local_14_3 => '½';

  @override
  String get recipeIng_local_14_4 => 'ग्रीक योगर्ट';

  @override
  String get recipeIngQty_local_14_4 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_14_5 => 'डीजॉन मस्टर्ड';

  @override
  String get recipeIngQty_local_14_5 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_14_6 => 'मीठे मक्के के दाने';

  @override
  String get recipeIngQty_local_14_6 => '30 ग्राम';

  @override
  String get recipeStep_local_14_0 =>
      'ड्रेसिंग के लिए योगर्ट में मस्टर्ड मिलाएँ।';

  @override
  String get recipeStep_local_14_1 => 'टॉर्टिला पर ड्रेसिंग लगाएँ।';

  @override
  String get recipeStep_local_14_2 =>
      'तोड़ा हुआ लेट्यूस, कटा चिकन, टमाटर और मक्का डालें।';

  @override
  String get recipeStep_local_14_3 =>
      'किनारे पहले मोड़कर टॉर्टिला कसकर लपेटें।';

  @override
  String get recipeStep_local_14_4 => 'तिरछा काटकर परोसें।';

  @override
  String get recipeTitle_local_15 => 'क्विनोआ बाउल';

  @override
  String get recipeCat_local_15 => 'रात का खाना';

  @override
  String get recipeIng_local_15_0 => 'क्विनोआ';

  @override
  String get recipeIngQty_local_15_0 => '80 ग्राम (सूखा)';

  @override
  String get recipeIng_local_15_1 => 'शकरकंद';

  @override
  String get recipeIngQty_local_15_1 => '1 मध्यम';

  @override
  String get recipeIng_local_15_2 => 'ताज़ा पालक';

  @override
  String get recipeIngQty_local_15_2 => '50 ग्राम';

  @override
  String get recipeIng_local_15_3 => 'छोले डिब्बाबंद';

  @override
  String get recipeIngQty_local_15_3 => '80 ग्राम';

  @override
  String get recipeIng_local_15_4 => 'सूखे टमाटर';

  @override
  String get recipeIngQty_local_15_4 => '30 ग्राम';

  @override
  String get recipeIng_local_15_5 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_15_5 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_15_6 => 'नींबू';

  @override
  String get recipeIngQty_local_15_6 => '½';

  @override
  String get recipeIng_local_15_7 => 'कद्दू के बीज';

  @override
  String get recipeIngQty_local_15_7 => '1 बड़ा चम्मच';

  @override
  String get recipeStep_local_15_0 =>
      'निर्देशों के अनुसार क्विनोआ पकाएँ (आमतौर पर दोगुने पानी में 15 मिनट)।';

  @override
  String get recipeStep_local_15_1 =>
      'शकरकंद के टुकड़े करें और थोड़े तेल के साथ 200°C पर 15 मिनट भूनें।';

  @override
  String get recipeStep_local_15_2 =>
      'पैन में चुटकी भर पैपरिका के साथ छोले गरम करें।';

  @override
  String get recipeStep_local_15_3 =>
      'कटोरे में सजाएँ: क्विनोआ, शकरकंद, पालक, छोले, सूखे टमाटर।';

  @override
  String get recipeStep_local_15_4 =>
      'जैतून का तेल और नींबू का रस डालें, कद्दू के बीज छिड़कें।';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'बॉडी मास इंडेक्स';

  @override
  String get profileBmiUnderweight => 'कम वज़न';

  @override
  String get profileBmiNormal => 'सामान्य';

  @override
  String get profileBmiOverweight => 'अधिक वज़न';

  @override
  String get profileBmiObese => 'मोटापा';

  @override
  String get homeLongevityScore => 'दीर्घायु स्कोर';

  @override
  String homeBiologicalAge(int age) {
    return 'आपके शरीर की उम्र $age साल है';
  }

  @override
  String get homeLongevityMotivationHigh => 'बेहतरीन! ऐसे ही जारी रखें!';

  @override
  String get homeLongevityMotivationMedium => 'अच्छी प्रगति, जारी रखें!';

  @override
  String get homeLongevityMotivationLow => 'हर कदम मायने रखता है!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'आप अपने जीवन में $years साल जोड़ रहे हैं';
  }

  @override
  String homeStreakDays(int count) {
    return '$count दिन';
  }

  @override
  String get profileBadge200Meals => '200 भोजन';

  @override
  String get profileBadge365Days => '365 दिन';

  @override
  String get profileBadgeHealthyBmi => 'स्वस्थ BMI';

  @override
  String get wellnessAiGuidance => 'व्यक्तिगत मार्गदर्शन';

  @override
  String get aiGuidanceLowCalories =>
      'आज आपने पर्याप्त नहीं खाया। अपने शरीर को ऊर्जा देना न भूलें!';

  @override
  String get aiGuidanceHighCalories =>
      'आज थोड़ा ज़्यादा हो गया। कल नया दिन है!';

  @override
  String get aiGuidanceGoodCalories => 'बेहतरीन! आज आप कैलोरी लक्ष्य पर हैं।';

  @override
  String aiGuidanceStreak(int count) {
    return '$count लगातार दिन! आपकी आदतें दीर्घायु बना रही हैं।';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'सभी व्यायाम पूरे हुए! आपका दीर्घायु स्कोर बढ़ रहा है।';

  @override
  String get aiGuidanceExerciseReminder =>
      'आज आपके पास अभी भी व्यायाम बाकी हैं। हर कदम मायने रखता है!';

  @override
  String get aiGuidanceHydration =>
      'पानी मत भूलिए! हाइड्रेशन ऊर्जा की कुंजी है।';

  @override
  String get aiGuidanceWalk =>
      'खाने के बाद 15 मिनट की सैर ब्लड शुगर को 30% कम करती है।';

  @override
  String get authEmailLabel => 'ईमेल';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get languageSelectionSubtitle =>
      'आप इसे बाद में सेटिंग्स में बदल सकते हैं';

  @override
  String get offlineBanner => 'इंटरनेट कनेक्शन नहीं';

  @override
  String get onboardingDietaryTitle => 'आहार प्राथमिकताएं?';

  @override
  String get onboardingDietarySubtitle =>
      'हम आपके लिए व्यंजन और सुझाव तैयार करेंगे';

  @override
  String get onboardingDietaryNone => 'कोई प्रतिबंध नहीं';

  @override
  String get onboardingDietaryVegetarian => 'शाकाहारी';

  @override
  String get onboardingDietaryVegan => 'वीगन';

  @override
  String get onboardingDietaryPescatarian => 'पेस्केटेरियन';

  @override
  String get onboardingDietaryKeto => 'कीटो';

  @override
  String get onboardingDietaryPaleo => 'पैलियो';

  @override
  String get onboardingWaterTitle => 'दैनिक पानी का लक्ष्य';

  @override
  String get onboardingWaterSubtitle => 'प्रति दिन कितने गिलास पानी?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count गिलास';
  }

  @override
  String get onboardingMealsTitle => 'प्रति दिन भोजन';

  @override
  String get onboardingMealsSubtitle => 'आप आमतौर पर कितनी बार खाना खाते हैं?';

  @override
  String onboardingMealsCount(int count) {
    return '$count भोजन';
  }

  @override
  String get onboardingNotifTitle => 'ट्रैक पर रहें';

  @override
  String get onboardingNotifSubtitle =>
      'भोजन, पानी और व्यायाम के लिए नर्म रिमाइंडर पाएं';

  @override
  String get onboardingNotifEnable => 'नोटिफिकेशन सक्रिय करें';

  @override
  String get onboardingNotifSkip => 'शायद बाद में';

  @override
  String get recipeTitle_local_16 => 'सरमाले (भरी पत्तागोभी रोल)';

  @override
  String get recipeCat_local_16 => 'रात का खाना';

  @override
  String get recipeIng_local_16_0 => 'खट्टी पत्तागोभी के पत्ते';

  @override
  String get recipeIngQty_local_16_0 => '8 पीस';

  @override
  String get recipeIng_local_16_1 => 'मिक्स कीमा';

  @override
  String get recipeIngQty_local_16_1 => '400 ग्राम';

  @override
  String get recipeIng_local_16_2 => 'चावल';

  @override
  String get recipeIngQty_local_16_2 => '80 ग्राम';

  @override
  String get recipeIng_local_16_3 => 'प्याज';

  @override
  String get recipeIngQty_local_16_3 => '1';

  @override
  String get recipeIng_local_16_4 => 'टमाटर का पेस्ट';

  @override
  String get recipeIngQty_local_16_4 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_16_5 => 'खट्टी क्रीम';

  @override
  String get recipeIngQty_local_16_5 => '100 ग्राम';

  @override
  String get recipeIng_local_16_6 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_16_6 => 'स्वादानुसार';

  @override
  String get recipeStep_local_16_0 =>
      'कीमे को पके चावल, बारीक कटे प्याज, नमक और काली मिर्च मिलाकर भरावन तैयार करें।';

  @override
  String get recipeStep_local_16_1 =>
      'हर पत्तागोभी के पत्ते पर एक चम्मच भरावन रखें और किनारे अंदर मोड़कर कसकर लपेटें।';

  @override
  String get recipeStep_local_16_2 =>
      'भारी तले के बर्तन में रोल परत दर परत रखें, बीच में पानी मिला टमाटर पेस्ट डालें।';

  @override
  String get recipeStep_local_16_3 =>
      'ढककर धीमी आँच पर 2 घंटे पकाएँ, बीच-बीच में पानी का स्तर जाँचें।';

  @override
  String get recipeStep_local_16_4 => 'गरम परोसें, ऊपर खट्टी क्रीम डालें।';

  @override
  String get recipeTitle_local_17 => 'चोरबा दे बुर्ता (ट्राइप सूप)';

  @override
  String get recipeCat_local_17 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_17_0 => 'बीफ ट्राइप';

  @override
  String get recipeIngQty_local_17_0 => '500 ग्राम';

  @override
  String get recipeIng_local_17_1 => 'प्याज';

  @override
  String get recipeIngQty_local_17_1 => '1';

  @override
  String get recipeIng_local_17_2 => 'गाजर';

  @override
  String get recipeIngQty_local_17_2 => '1';

  @override
  String get recipeIng_local_17_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_17_3 => '4 कली';

  @override
  String get recipeIng_local_17_4 => 'खट्टी क्रीम';

  @override
  String get recipeIngQty_local_17_4 => '200 ग्राम';

  @override
  String get recipeIng_local_17_5 => 'अंडे की जर्दी';

  @override
  String get recipeIngQty_local_17_5 => '2 पीस';

  @override
  String get recipeIng_local_17_6 => 'सिरका';

  @override
  String get recipeIngQty_local_17_6 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_17_7 => 'तीखी मिर्च';

  @override
  String get recipeIngQty_local_17_7 => 'स्वादानुसार';

  @override
  String get recipeStep_local_17_0 =>
      'साफ़ किए ट्राइप को नमकीन पानी में 2-3 घंटे नरम होने तक उबालें।';

  @override
  String get recipeStep_local_17_1 => 'पके ट्राइप को पतली पट्टियों में काटें।';

  @override
  String get recipeStep_local_17_2 =>
      'कटे प्याज और कद्दूकस की गाजर भूनें, ट्राइप के शोरबे में डालें।';

  @override
  String get recipeStep_local_17_3 =>
      '15 मिनट उबालें, फिर ट्राइप की पट्टियाँ डालें।';

  @override
  String get recipeStep_local_17_4 =>
      'अंडे की जर्दी, खट्टी क्रीम और सिरका मिलाएँ, गरम शोरबे से टेम्पर करें, फिर सूप में मिलाएँ।';

  @override
  String get recipeStep_local_17_5 =>
      'गरम परोसें, साथ में तीखी मिर्च और अतिरिक्त सिरका रखें।';

  @override
  String get recipeTitle_local_18 => 'अर्देई उम्प्लुती (भरी शिमला मिर्च)';

  @override
  String get recipeCat_local_18 => 'रात का खाना';

  @override
  String get recipeIng_local_18_0 => 'शिमला मिर्च';

  @override
  String get recipeIngQty_local_18_0 => '4 पीस';

  @override
  String get recipeIng_local_18_1 => 'सूअर और गाय का मिक्स कीमा';

  @override
  String get recipeIngQty_local_18_1 => '300 ग्राम';

  @override
  String get recipeIng_local_18_2 => 'चावल';

  @override
  String get recipeIngQty_local_18_2 => '60 ग्राम';

  @override
  String get recipeIng_local_18_3 => 'प्याज';

  @override
  String get recipeIngQty_local_18_3 => '1';

  @override
  String get recipeIng_local_18_4 => 'डिब्बाबंद टमाटर';

  @override
  String get recipeIngQty_local_18_4 => '400 ग्राम';

  @override
  String get recipeIng_local_18_5 => 'खट्टी क्रीम';

  @override
  String get recipeIngQty_local_18_5 => '100 ग्राम';

  @override
  String get recipeIng_local_18_6 => 'ताज़ा अजमोद';

  @override
  String get recipeIngQty_local_18_6 => 'मुट्ठी भर';

  @override
  String get recipeStep_local_18_0 =>
      'शिमला मिर्च खोखली करें, बीज और झिल्ली हटाएँ।';

  @override
  String get recipeStep_local_18_1 =>
      'कीमे में पके चावल, कटा प्याज, कटा अजमोद, नमक और काली मिर्च मिलाएँ।';

  @override
  String get recipeStep_local_18_2 =>
      'हर शिमला मिर्च में भरावन भरें और बर्तन में खड़ा रखें।';

  @override
  String get recipeStep_local_18_3 =>
      'ऊपर डिब्बाबंद टमाटर डालें, आधा ढकने तक पानी डालें और 45 मिनट धीमी आँच पर पकाएँ।';

  @override
  String get recipeStep_local_18_4 => 'ऊपर खट्टी क्रीम डालकर परोसें।';

  @override
  String get recipeTitle_local_19 => 'एनर्जी बॉल्स';

  @override
  String get recipeCat_local_19 => 'स्नैक';

  @override
  String get recipeIng_local_19_0 => 'ओट्स';

  @override
  String get recipeIngQty_local_19_0 => '100 ग्राम';

  @override
  String get recipeIng_local_19_1 => 'पीनट बटर';

  @override
  String get recipeIngQty_local_19_1 => '60 ग्राम';

  @override
  String get recipeIng_local_19_2 => 'शहद';

  @override
  String get recipeIngQty_local_19_2 => '30 ग्राम';

  @override
  String get recipeIng_local_19_3 => 'डार्क चॉकलेट चिप्स';

  @override
  String get recipeIngQty_local_19_3 => '30 ग्राम';

  @override
  String get recipeIng_local_19_4 => 'चिया बीज';

  @override
  String get recipeIngQty_local_19_4 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_19_5 => 'नारियल के टुकड़े';

  @override
  String get recipeIngQty_local_19_5 => 'लपेटने के लिए';

  @override
  String get recipeStep_local_19_0 =>
      'एक कटोरे में ओट्स, पीनट बटर, शहद, चॉकलेट चिप्स और चिया बीज मिलाएँ।';

  @override
  String get recipeStep_local_19_1 =>
      'मिश्रण को 15 मिनट फ्रिज में रखें जब तक सख्त न हो जाए।';

  @override
  String get recipeStep_local_19_2 => 'गीले हाथों से छोटी-छोटी गोलियाँ बनाएँ।';

  @override
  String get recipeStep_local_19_3 =>
      'हर गोली को नारियल के टुकड़ों में लपेटें और कम से कम 30 मिनट फ्रिज में रखें।';

  @override
  String get recipeTitle_local_20 => 'तेरियाकी सैल्मन बाउल';

  @override
  String get recipeCat_local_20 => 'रात का खाना';

  @override
  String get recipeIng_local_20_0 => 'सैल्मन फ़िलेट';

  @override
  String get recipeIngQty_local_20_0 => '200 ग्राम';

  @override
  String get recipeIng_local_20_1 => 'सोया सॉस';

  @override
  String get recipeIngQty_local_20_1 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_20_2 => 'शहद';

  @override
  String get recipeIngQty_local_20_2 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_20_3 => 'तिल का तेल';

  @override
  String get recipeIngQty_local_20_3 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_20_4 => 'भाप में पकी ब्रोकली';

  @override
  String get recipeIngQty_local_20_4 => '100 ग्राम';

  @override
  String get recipeIng_local_20_5 => 'जैस्मिन चावल';

  @override
  String get recipeIngQty_local_20_5 => '100 ग्राम सूखा';

  @override
  String get recipeIng_local_20_6 => 'तिल';

  @override
  String get recipeIngQty_local_20_6 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_20_0 =>
      'तेरियाकी ग्लेज़ के लिए सोया सॉस, शहद और तिल का तेल मिलाएँ।';

  @override
  String get recipeStep_local_20_1 =>
      'सैल्मन को आधे ग्लेज़ में 10 मिनट मैरिनेट करें।';

  @override
  String get recipeStep_local_20_2 =>
      'पैकेट के निर्देशों के अनुसार चावल पकाएँ, ब्रोकली भाप में पकाएँ।';

  @override
  String get recipeStep_local_20_3 =>
      'सैल्मन को पैन में हर तरफ 3-4 मिनट सेंकें, बचा ग्लेज़ लगाएँ।';

  @override
  String get recipeStep_local_20_4 =>
      'कटोरे में चावल और ब्रोकली के साथ परोसें, तिल छिड़कें।';

  @override
  String get recipeTitle_local_21 => 'गज़पाचो';

  @override
  String get recipeCat_local_21 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_21_0 => 'पके टमाटर';

  @override
  String get recipeIngQty_local_21_0 => '500 ग्राम';

  @override
  String get recipeIng_local_21_1 => 'खीरा';

  @override
  String get recipeIngQty_local_21_1 => '1';

  @override
  String get recipeIng_local_21_2 => 'लाल शिमला मिर्च';

  @override
  String get recipeIngQty_local_21_2 => '1';

  @override
  String get recipeIng_local_21_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_21_3 => '1 कली';

  @override
  String get recipeIng_local_21_4 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_21_4 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_21_5 => 'शेरी सिरका';

  @override
  String get recipeIngQty_local_21_5 => '1 बड़ा चम्मच';

  @override
  String get recipeStep_local_21_0 =>
      'टमाटर, खीरा और शिमला मिर्च मोटे टुकड़ों में काटें।';

  @override
  String get recipeStep_local_21_1 =>
      'सभी सब्जियों को लहसुन, जैतून का तेल और सिरका के साथ चिकना होने तक ब्लेंड करें।';

  @override
  String get recipeStep_local_21_2 =>
      'नमक और काली मिर्च से स्वाद ठीक करें, कम से कम 1 घंटे फ्रिज में रखें।';

  @override
  String get recipeStep_local_21_3 =>
      'ठंडा परोसें, ऊपर जैतून का तेल और कटे खीरे के साथ।';

  @override
  String get recipeTitle_local_22 => 'टर्की स्टर-फ्राई';

  @override
  String get recipeCat_local_22 => 'रात का खाना';

  @override
  String get recipeIng_local_22_0 => 'टर्की ब्रेस्ट';

  @override
  String get recipeIngQty_local_22_0 => '250 ग्राम';

  @override
  String get recipeIng_local_22_1 => 'मिक्स शिमला मिर्च';

  @override
  String get recipeIngQty_local_22_1 => '200 ग्राम';

  @override
  String get recipeIng_local_22_2 => 'ब्रोकली के टुकड़े';

  @override
  String get recipeIngQty_local_22_2 => '100 ग्राम';

  @override
  String get recipeIng_local_22_3 => 'सोया सॉस';

  @override
  String get recipeIngQty_local_22_3 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_22_4 => 'अदरक';

  @override
  String get recipeIngQty_local_22_4 => '1 छोटा चम्मच कद्दूकस किया';

  @override
  String get recipeIng_local_22_5 => 'लहसुन';

  @override
  String get recipeIngQty_local_22_5 => '2 कली';

  @override
  String get recipeIng_local_22_6 => 'ब्राउन राइस';

  @override
  String get recipeIngQty_local_22_6 => '100 ग्राम सूखा';

  @override
  String get recipeStep_local_22_0 =>
      'पैकेट के निर्देशों के अनुसार ब्राउन राइस पकाएँ।';

  @override
  String get recipeStep_local_22_1 =>
      'टर्की को पट्टियों में काटें, गरम वॉक में 3-4 मिनट भूनें।';

  @override
  String get recipeStep_local_22_2 =>
      'कटी शिमला मिर्च, ब्रोकली, कुचला लहसुन और कद्दूकस किया अदरक डालें, 4 मिनट पकाएँ।';

  @override
  String get recipeStep_local_22_3 => 'सोया सॉस डालें और अच्छी तरह मिलाएँ।';

  @override
  String get recipeStep_local_22_4 => 'ब्राउन राइस के ऊपर स्टर-फ्राई परोसें।';

  @override
  String get recipeTitle_local_23 => 'अंडे की सफ़ेदी का ऑमलेट';

  @override
  String get recipeCat_local_23 => 'नाश्ता';

  @override
  String get recipeIng_local_23_0 => 'अंडे की सफ़ेदी';

  @override
  String get recipeIngQty_local_23_0 => '5 पीस';

  @override
  String get recipeIng_local_23_1 => 'ताज़ा पालक';

  @override
  String get recipeIngQty_local_23_1 => '30 ग्राम';

  @override
  String get recipeIng_local_23_2 => 'मशरूम';

  @override
  String get recipeIngQty_local_23_2 => '50 ग्राम';

  @override
  String get recipeIng_local_23_3 => 'कम वसा वाला चीज़';

  @override
  String get recipeIngQty_local_23_3 => '20 ग्राम';

  @override
  String get recipeIng_local_23_4 => 'चेरी टमाटर';

  @override
  String get recipeIngQty_local_23_4 => '4 पीस';

  @override
  String get recipeIng_local_23_5 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_23_5 => 'स्वादानुसार';

  @override
  String get recipeStep_local_23_0 =>
      'अंडे की सफ़ेदी को नमक और काली मिर्च के साथ हल्का झागदार होने तक फेंटें।';

  @override
  String get recipeStep_local_23_1 =>
      'नॉन-स्टिक पैन में कटे मशरूम और पालक 2 मिनट भूनें।';

  @override
  String get recipeStep_local_23_2 =>
      'अंडे की सफ़ेदी डालें और मध्यम-धीमी आँच पर लगभग जमने तक पकाएँ।';

  @override
  String get recipeStep_local_23_3 =>
      'आधे कटे टमाटर और चीज़ डालें, मोड़ें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_24 => 'हर्ब्स के साथ लैम्ब चॉप्स';

  @override
  String get recipeCat_local_24 => 'रात का खाना';

  @override
  String get recipeIng_local_24_0 => 'लैम्ब चॉप्स';

  @override
  String get recipeIngQty_local_24_0 => '4 पीस';

  @override
  String get recipeIng_local_24_1 => 'ताज़ा रोज़मेरी';

  @override
  String get recipeIngQty_local_24_1 => '2 टहनी';

  @override
  String get recipeIng_local_24_2 => 'ताज़ा थाइम';

  @override
  String get recipeIngQty_local_24_2 => '2 टहनी';

  @override
  String get recipeIng_local_24_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_24_3 => '3 कली';

  @override
  String get recipeIng_local_24_4 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_24_4 => '2 बड़े चम्मच';

  @override
  String get recipeIng_local_24_5 => 'नींबू';

  @override
  String get recipeIngQty_local_24_5 => '1';

  @override
  String get recipeIng_local_24_6 => 'शकरकंद';

  @override
  String get recipeIngQty_local_24_6 => '1 मध्यम';

  @override
  String get recipeIng_local_24_7 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_24_7 => 'स्वादानुसार';

  @override
  String get recipeStep_local_24_0 =>
      'लैम्ब चॉप्स पर जैतून का तेल, कुचला लहसुन, कटी रोज़मेरी और थाइम, नमक और काली मिर्च लगाएँ।';

  @override
  String get recipeStep_local_24_1 =>
      'कमरे के तापमान पर 20 मिनट मैरिनेट होने दें।';

  @override
  String get recipeStep_local_24_2 =>
      'इस बीच, शकरकंद के टुकड़े करें और 200°C पर 20 मिनट भूनें।';

  @override
  String get recipeStep_local_24_3 =>
      'कास्ट आयरन स्किलेट को तेज़ आँच पर गरम करें। लैम्ब चॉप्स को हर तरफ 3 मिनट सेंकें (मीडियम-रेयर)।';

  @override
  String get recipeStep_local_24_4 => 'परोसने से पहले मांस को 5 मिनट आराम दें।';

  @override
  String get recipeStep_local_24_5 => 'भुने शकरकंद और नींबू निचोड़कर परोसें।';

  @override
  String get recipeTitle_local_25 => 'बनाना ओट स्मूदी';

  @override
  String get recipeCat_local_25 => 'नाश्ता';

  @override
  String get recipeIng_local_25_0 => 'पका केला';

  @override
  String get recipeIngQty_local_25_0 => '1';

  @override
  String get recipeIng_local_25_1 => 'ओट्स';

  @override
  String get recipeIngQty_local_25_1 => '30 ग्राम';

  @override
  String get recipeIng_local_25_2 => 'दूध';

  @override
  String get recipeIngQty_local_25_2 => '200 मिली';

  @override
  String get recipeIng_local_25_3 => 'दालचीनी';

  @override
  String get recipeIngQty_local_25_3 => '½ छोटा चम्मच';

  @override
  String get recipeIng_local_25_4 => 'शहद';

  @override
  String get recipeIngQty_local_25_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_25_5 => 'बर्फ के टुकड़े';

  @override
  String get recipeIngQty_local_25_5 => '4 पीस';

  @override
  String get recipeStep_local_25_0 =>
      'केला, ओट्स, दूध, दालचीनी और शहद ब्लेंडर में डालें।';

  @override
  String get recipeStep_local_25_1 =>
      'बर्फ के टुकड़े डालें और 45 सेकंड तेज़ गति पर चिकना होने तक ब्लेंड करें।';

  @override
  String get recipeStep_local_25_2 => 'लंबे गिलास में डालें।';

  @override
  String get recipeStep_local_25_3 => 'ऊपर दालचीनी छिड़कें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_26 => 'मुसाका (रोमानियन मुसाका)';

  @override
  String get recipeCat_local_26 => 'रात का खाना';

  @override
  String get recipeIng_local_26_0 => 'आलू';

  @override
  String get recipeIngQty_local_26_0 => '500 ग्राम';

  @override
  String get recipeIng_local_26_1 => 'गाय का कीमा';

  @override
  String get recipeIngQty_local_26_1 => '300 ग्राम';

  @override
  String get recipeIng_local_26_2 => 'प्याज';

  @override
  String get recipeIngQty_local_26_2 => '1';

  @override
  String get recipeIng_local_26_3 => 'अंडे';

  @override
  String get recipeIngQty_local_26_3 => '3 पीस';

  @override
  String get recipeIng_local_26_4 => 'खट्टी क्रीम';

  @override
  String get recipeIngQty_local_26_4 => '200 ग्राम';

  @override
  String get recipeIng_local_26_5 => 'डिब्बाबंद टमाटर';

  @override
  String get recipeIngQty_local_26_5 => '200 ग्राम';

  @override
  String get recipeIng_local_26_6 => 'मक्खन';

  @override
  String get recipeIngQty_local_26_6 => '20 ग्राम';

  @override
  String get recipeIng_local_26_7 => 'ताज़ा सोआ';

  @override
  String get recipeIngQty_local_26_7 => 'मुट्ठी भर';

  @override
  String get recipeStep_local_26_0 =>
      'आलू छीलकर पतले काटें, 5 मिनट हल्का उबालें।';

  @override
  String get recipeStep_local_26_1 =>
      'कीमे को कटे प्याज के साथ भूनें, डिब्बाबंद टमाटर डालें, मसाला डालकर 10 मिनट पकाएँ।';

  @override
  String get recipeStep_local_26_2 =>
      'बेकिंग डिश में मक्खन लगाएँ, आलू और कीमे की सॉस बारी-बारी से परत लगाएँ।';

  @override
  String get recipeStep_local_26_3 =>
      'अंडे और खट्टी क्रीम फेंटें, ऊपरी परत पर डालें।';

  @override
  String get recipeStep_local_26_4 =>
      '180°C पर 35-40 मिनट ऊपर से सुनहरा होने तक बेक करें।';

  @override
  String get recipeStep_local_26_5 =>
      '5 मिनट ठंडा होने दें, ताज़े सोआ से सजाकर परोसें।';

  @override
  String get recipeTitle_local_27 => 'ग्रीक योगर्ट बाउल';

  @override
  String get recipeCat_local_27 => 'नाश्ता';

  @override
  String get recipeIng_local_27_0 => 'ग्रीक योगर्ट';

  @override
  String get recipeIngQty_local_27_0 => '200 ग्राम';

  @override
  String get recipeIng_local_27_1 => 'शहद';

  @override
  String get recipeIngQty_local_27_1 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_27_2 => 'अखरोट';

  @override
  String get recipeIngQty_local_27_2 => '20 ग्राम';

  @override
  String get recipeIng_local_27_3 => 'ताज़ी बेरीज़';

  @override
  String get recipeIngQty_local_27_3 => '50 ग्राम';

  @override
  String get recipeIng_local_27_4 => 'ग्रेनोला';

  @override
  String get recipeIngQty_local_27_4 => '20 ग्राम';

  @override
  String get recipeStep_local_27_0 => 'कटोरे में योगर्ट डालें।';

  @override
  String get recipeStep_local_27_1 =>
      'ऊपर ग्रेनोला, अखरोट और ताज़ी बेरीज़ रखें।';

  @override
  String get recipeStep_local_27_2 => 'शहद डालें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_28 => 'चिकन टिक्का बाउल';

  @override
  String get recipeCat_local_28 => 'दोपहर का खाना';

  @override
  String get recipeIng_local_28_0 => 'चिकन जाँघ';

  @override
  String get recipeIngQty_local_28_0 => '200 ग्राम';

  @override
  String get recipeIng_local_28_1 => 'ग्रीक योगर्ट मैरिनेड';

  @override
  String get recipeIngQty_local_28_1 => '50 ग्राम';

  @override
  String get recipeIng_local_28_2 => 'टिक्का मसाला मिक्स';

  @override
  String get recipeIngQty_local_28_2 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_28_3 => 'बासमती चावल';

  @override
  String get recipeIngQty_local_28_3 => '100 ग्राम सूखा';

  @override
  String get recipeIng_local_28_4 => 'खीरा';

  @override
  String get recipeIngQty_local_28_4 => '½';

  @override
  String get recipeIng_local_28_5 => 'लाल प्याज';

  @override
  String get recipeIngQty_local_28_5 => '¼';

  @override
  String get recipeIng_local_28_6 => 'ताज़ा हरा धनिया';

  @override
  String get recipeIngQty_local_28_6 => 'मुट्ठी भर';

  @override
  String get recipeStep_local_28_0 =>
      'कटे चिकन को योगर्ट और टिक्का मसाले में कम से कम 30 मिनट मैरिनेट करें।';

  @override
  String get recipeStep_local_28_1 =>
      'पैकेट के निर्देशों के अनुसार बासमती चावल पकाएँ।';

  @override
  String get recipeStep_local_28_2 =>
      'मैरिनेट किए चिकन को ग्रिल या पैन में 6-8 मिनट तक सुनहरा होने तक पकाएँ।';

  @override
  String get recipeStep_local_28_3 =>
      'खीरा और लाल प्याज काटकर त्वरित सलाद बनाएँ।';

  @override
  String get recipeStep_local_28_4 =>
      'कटोरे में चावल, चिकन, सलाद और ताज़ा हरा धनिया सजाएँ।';

  @override
  String get recipeTitle_local_29 => 'कैप्रेसे टोस्ट';

  @override
  String get recipeCat_local_29 => 'नाश्ता';

  @override
  String get recipeIng_local_29_0 => 'सॉरडो ब्रेड';

  @override
  String get recipeIngQty_local_29_0 => '2 स्लाइस';

  @override
  String get recipeIng_local_29_1 => 'ताज़ा मोज़ेरेला';

  @override
  String get recipeIngQty_local_29_1 => '100 ग्राम';

  @override
  String get recipeIng_local_29_2 => 'पके टमाटर';

  @override
  String get recipeIngQty_local_29_2 => '1 बड़ा';

  @override
  String get recipeIng_local_29_3 => 'ताज़ी तुलसी';

  @override
  String get recipeIngQty_local_29_3 => '4 पत्ते';

  @override
  String get recipeIng_local_29_4 => 'बालसमिक ग्लेज़';

  @override
  String get recipeIngQty_local_29_4 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_29_5 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_29_5 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_29_0 =>
      'सॉरडो ब्रेड को सुनहरा और कुरकुरा होने तक टोस्ट करें।';

  @override
  String get recipeStep_local_29_1 =>
      'मोज़ेरेला और टमाटर को समान गोल टुकड़ों में काटें।';

  @override
  String get recipeStep_local_29_2 =>
      'टोस्ट पर टमाटर और मोज़ेरेला की परत लगाएँ, तुलसी के पत्ते रखें।';

  @override
  String get recipeStep_local_29_3 =>
      'बालसमिक ग्लेज़ और जैतून का तेल डालें, नमक छिड़कें।';

  @override
  String get recipeTitle_local_30 => 'तोकीतुरा (रोमानियन पोर्क स्टू)';

  @override
  String get recipeCat_local_30 => 'रात का खाना';

  @override
  String get recipeIng_local_30_0 => 'सूअर का कंधा';

  @override
  String get recipeIngQty_local_30_0 => '400 ग्राम';

  @override
  String get recipeIng_local_30_1 => 'स्मोक्ड सॉसेज';

  @override
  String get recipeIngQty_local_30_1 => '100 ग्राम';

  @override
  String get recipeIng_local_30_2 => 'टमाटर सॉस';

  @override
  String get recipeIngQty_local_30_2 => '200 ग्राम';

  @override
  String get recipeIng_local_30_3 => 'लाल शिमला मिर्च';

  @override
  String get recipeIngQty_local_30_3 => '1';

  @override
  String get recipeIng_local_30_4 => 'लहसुन';

  @override
  String get recipeIngQty_local_30_4 => '4 कली';

  @override
  String get recipeIng_local_30_5 => 'पैपरिका';

  @override
  String get recipeIngQty_local_30_5 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_30_6 => 'अंडे';

  @override
  String get recipeIngQty_local_30_6 => '2 पीस';

  @override
  String get recipeIng_local_30_7 => 'पोलेंटा';

  @override
  String get recipeIngQty_local_30_7 => 'परोसने के लिए';

  @override
  String get recipeStep_local_30_0 =>
      'सूअर के मांस के टुकड़े करें और भारी बर्तन में तेज़ आँच पर भूनें।';

  @override
  String get recipeStep_local_30_1 =>
      'कटा सॉसेज, कटी शिमला मिर्च और कुचला लहसुन डालें, 5 मिनट पकाएँ।';

  @override
  String get recipeStep_local_30_2 =>
      'टमाटर सॉस और पैपरिका डालें, ढकने तक पानी डालें और 30 मिनट धीमी आँच पर पकाएँ।';

  @override
  String get recipeStep_local_30_3 =>
      'अंतिम 5 मिनट में अलग पैन में अंडे सनी-साइड अप तलें।';

  @override
  String get recipeStep_local_30_4 =>
      'पोलेंटा के ऊपर स्टू और तले अंडे के साथ परोसें।';

  @override
  String get recipeTitle_local_31 => 'बेरी स्मूदी बाउल';

  @override
  String get recipeCat_local_31 => 'नाश्ता';

  @override
  String get recipeIng_local_31_0 => 'फ्रोज़न मिक्स बेरी';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'फ्रोज़न केला';

  @override
  String get recipeIngQty_local_31_1 => '1 ';

  @override
  String get recipeIng_local_31_2 => 'बादाम का दूध';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'ग्रेनोला';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'चिया बीज';

  @override
  String get recipeIngQty_local_31_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_31_5 => 'शहद';

  @override
  String get recipeIngQty_local_31_5 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_31_0 =>
      'फ्रोज़न बेरी, केला और बादाम का दूध गाढ़ा ब्लेंड करें।';

  @override
  String get recipeStep_local_31_1 => 'चौड़े बाउल में डालें।';

  @override
  String get recipeStep_local_31_2 => 'ग्रेनोला, चिया बीज और शहद से सजाएं।';

  @override
  String get recipeStep_local_31_3 => 'तुरंत परोसें।';

  @override
  String get recipeTitle_local_32 => 'कद्दू का सूप';

  @override
  String get recipeCat_local_32 => 'दोपहर';

  @override
  String get recipeIng_local_32_0 => 'कद्दू';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'प्याज़';

  @override
  String get recipeIngQty_local_32_1 => '1 ';

  @override
  String get recipeIng_local_32_2 => 'लहसुन';

  @override
  String get recipeIngQty_local_32_2 => '2 कलियाँ';

  @override
  String get recipeIng_local_32_3 => 'सब्ज़ी का स्टॉक';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'क्रीम';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_32_5 => '1 बड़ा चम्मच';

  @override
  String get recipeIng_local_32_6 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_32_6 => 'स्वादानुसार';

  @override
  String get recipeStep_local_32_0 =>
      'कद्दू छीलकर काटें। प्याज़ और लहसुन बारीक काटें।';

  @override
  String get recipeStep_local_32_1 =>
      'जैतून के तेल में प्याज़ और लहसुन 3 मिनट भूनें।';

  @override
  String get recipeStep_local_32_2 => 'कद्दू और स्टॉक डालें, 20 मिनट पकाएं।';

  @override
  String get recipeStep_local_32_3 => 'ब्लेंड करें, क्रीम और मसाले डालें।';

  @override
  String get recipeStep_local_32_4 => 'भुने कद्दू के बीजों के साथ गरम परोसें।';

  @override
  String get recipeTitle_local_33 => 'क्विनोआ एवोकाडो बाउल';

  @override
  String get recipeCat_local_33 => 'दोपहर';

  @override
  String get recipeIng_local_33_0 => 'क्विनोआ';

  @override
  String get recipeIngQty_local_33_0 => '80 g (सूखा)';

  @override
  String get recipeIng_local_33_1 => 'एवोकाडो';

  @override
  String get recipeIngQty_local_33_1 => '1 ';

  @override
  String get recipeIng_local_33_2 => 'चेरी टमाटर';

  @override
  String get recipeIngQty_local_33_2 => '8 ';

  @override
  String get recipeIng_local_33_3 => 'मक्का (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'काली बीन्स (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'नीबू';

  @override
  String get recipeIngQty_local_33_5 => '½ ';

  @override
  String get recipeIng_local_33_6 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_33_6 => '1 बड़ा चम्मच';

  @override
  String get recipeStep_local_33_0 => 'क्विनोआ पकाकर ठंडा करें।';

  @override
  String get recipeStep_local_33_1 => 'एवोकाडो स्लाइस और टमाटर आधे काटें।';

  @override
  String get recipeStep_local_33_2 =>
      'बाउल में सजाएं: क्विनोआ, एवोकाडो, टमाटर, मक्का और बीन्स।';

  @override
  String get recipeStep_local_33_3 => 'नींबू और जैतून के तेल से सीज़न करें।';

  @override
  String get recipeTitle_local_34 => 'केला प्रोटीन पैनकेक';

  @override
  String get recipeCat_local_34 => 'नाश्ता';

  @override
  String get recipeIng_local_34_0 => 'पका केला';

  @override
  String get recipeIngQty_local_34_0 => '1 बड़ा';

  @override
  String get recipeIng_local_34_1 => 'अंडे';

  @override
  String get recipeIngQty_local_34_1 => '2 ';

  @override
  String get recipeIng_local_34_2 => 'ओट्स';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'व्हे प्रोटीन';

  @override
  String get recipeIngQty_local_34_3 => '1 स्कूप (30 g)';

  @override
  String get recipeIng_local_34_4 => 'दालचीनी';

  @override
  String get recipeIngQty_local_34_4 => '½ छोटा चम्मच';

  @override
  String get recipeIng_local_34_5 => 'नारियल तेल';

  @override
  String get recipeIngQty_local_34_5 => 'पैन के लिए';

  @override
  String get recipeStep_local_34_0 =>
      'केला मैश करें, अंडे, ओट्स, प्रोटीन और दालचीनी मिलाएं।';

  @override
  String get recipeStep_local_34_1 => 'नारियल तेल से पैन गर्म करें।';

  @override
  String get recipeStep_local_34_2 =>
      '2-3 चम्मच बैटर डालें, दोनों तरफ 2 मिनट पकाएं।';

  @override
  String get recipeStep_local_34_3 => 'ताज़े फल और शहद के साथ परोसें।';

  @override
  String get recipeTitle_local_35 => 'हमस और सब्ज़ी रैप';

  @override
  String get recipeCat_local_35 => 'दोपहर';

  @override
  String get recipeIng_local_35_0 => 'होल व्हीट टॉर्टिला';

  @override
  String get recipeIngQty_local_35_0 => '1 बड़ा';

  @override
  String get recipeIng_local_35_1 => 'हमस';

  @override
  String get recipeIngQty_local_35_1 => '3 बड़ा चम्मच';

  @override
  String get recipeIng_local_35_2 => 'खीरा';

  @override
  String get recipeIngQty_local_35_2 => '½ ';

  @override
  String get recipeIng_local_35_3 => 'गाजर';

  @override
  String get recipeIngQty_local_35_3 => '1 ';

  @override
  String get recipeIng_local_35_4 => 'सलाद पत्ता';

  @override
  String get recipeIngQty_local_35_4 => 'कुछ पत्तियाँ';

  @override
  String get recipeIng_local_35_5 => 'सूखे टमाटर';

  @override
  String get recipeIngQty_local_35_5 => '3 ';

  @override
  String get recipeStep_local_35_0 => 'हमस टॉर्टिला पर फैलाएं।';

  @override
  String get recipeStep_local_35_1 => 'गाजर कद्दूकस करें, खीरा काटें।';

  @override
  String get recipeStep_local_35_2 => 'सब्ज़ियाँ और सलाद टॉर्टिला पर रखें।';

  @override
  String get recipeStep_local_35_3 => 'कसकर रोल करें, तिरछा काटें।';

  @override
  String get recipeTitle_local_36 => 'चिकन सीज़र सलाद';

  @override
  String get recipeCat_local_36 => 'दोपहर';

  @override
  String get recipeIng_local_36_0 => 'चिकन ब्रेस्ट';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'रोमेन लेट्यूस';

  @override
  String get recipeIngQty_local_36_1 => '1 ';

  @override
  String get recipeIng_local_36_2 => 'पार्मेज़ान';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'होल व्हीट क्रूटों';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'ग्रीक योगर्ट';

  @override
  String get recipeIngQty_local_36_4 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_36_5 => 'नींबू';

  @override
  String get recipeIngQty_local_36_5 => '½ ';

  @override
  String get recipeIng_local_36_6 => 'लहसुन';

  @override
  String get recipeIngQty_local_36_6 => '1 कली';

  @override
  String get recipeStep_local_36_0 =>
      'मसालेदार चिकन को दोनों तरफ 5 मिनट ग्रिल करें।';

  @override
  String get recipeStep_local_36_1 =>
      'ड्रेसिंग: योगर्ट, नींबू, लहसुन और पार्मेज़ान मिलाएं।';

  @override
  String get recipeStep_local_36_2 => 'सलाद पत्ते तोड़कर बाउल में रखें।';

  @override
  String get recipeStep_local_36_3 => 'चिकन काटें, क्रूटों के साथ डालें।';

  @override
  String get recipeStep_local_36_4 => 'ड्रेसिंग डालें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_37 => 'एवोकाडो एग टोस्ट';

  @override
  String get recipeCat_local_37 => 'नाश्ता';

  @override
  String get recipeIng_local_37_0 => 'बीज वाला ब्रेड';

  @override
  String get recipeIngQty_local_37_0 => '2 स्लाइस';

  @override
  String get recipeIng_local_37_1 => 'पका एवोकाडो';

  @override
  String get recipeIngQty_local_37_1 => '1 ';

  @override
  String get recipeIng_local_37_2 => 'अंडे';

  @override
  String get recipeIngQty_local_37_2 => '2 ';

  @override
  String get recipeIng_local_37_3 => 'चिली फ्लेक्स';

  @override
  String get recipeIngQty_local_37_3 => 'चुटकी';

  @override
  String get recipeIng_local_37_4 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_37_4 => 'स्वादानुसार';

  @override
  String get recipeStep_local_37_0 => 'ब्रेड टोस्ट करें और अंडे तैयार करें।';

  @override
  String get recipeStep_local_37_1 => 'टोस्ट पर एवोकाडो मैश करें, सीज़न करें।';

  @override
  String get recipeStep_local_37_2 => 'ऊपर अंडे रखें और चिली फ्लेक्स छिड़कें।';

  @override
  String get recipeTitle_local_38 => 'लाल मसूर दाल करी';

  @override
  String get recipeCat_local_38 => 'रात का खाना';

  @override
  String get recipeIng_local_38_0 => 'लाल मसूर दाल';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'नारियल का दूध';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'प्याज़';

  @override
  String get recipeIngQty_local_38_2 => '1 ';

  @override
  String get recipeIng_local_38_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_38_3 => '3 कलियाँ';

  @override
  String get recipeIng_local_38_4 => 'करी पेस्ट';

  @override
  String get recipeIngQty_local_38_4 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_38_5 => 'ताज़ा पालक';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'बासमती चावल';

  @override
  String get recipeIngQty_local_38_6 => 'परोसने के लिए';

  @override
  String get recipeStep_local_38_0 => 'प्याज़ और लहसुन 3 मिनट भूनें।';

  @override
  String get recipeStep_local_38_1 => 'करी पेस्ट डालें और 1 मिनट हिलाएं।';

  @override
  String get recipeStep_local_38_2 =>
      'दाल, नारियल का दूध और 200 मिली पानी डालें। 20 मिनट पकाएं।';

  @override
  String get recipeStep_local_38_3 => 'पालक डालें, नमक सही करें।';

  @override
  String get recipeStep_local_38_4 => 'बासमती चावल पर नींबू के साथ परोसें।';

  @override
  String get recipeTitle_local_39 => 'सैल्मन पोके बाउल';

  @override
  String get recipeCat_local_39 => 'रात का खाना';

  @override
  String get recipeIng_local_39_0 => 'ताज़ा सैल्मन (साशिमी)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'सुशी चावल';

  @override
  String get recipeIngQty_local_39_1 => '100 g (सूखा)';

  @override
  String get recipeIng_local_39_2 => 'एवोकाडो';

  @override
  String get recipeIngQty_local_39_2 => '½ ';

  @override
  String get recipeIng_local_39_3 => 'एडमामे';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'खीरा';

  @override
  String get recipeIngQty_local_39_4 => '½ ';

  @override
  String get recipeIng_local_39_5 => 'सोय सॉस';

  @override
  String get recipeIngQty_local_39_5 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_39_6 => 'तिल';

  @override
  String get recipeIngQty_local_39_6 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_39_0 =>
      'सुशी चावल पकाकर ठंडा करें। सिरके से सीज़न करें।';

  @override
  String get recipeStep_local_39_1 =>
      'सैल्मन 2 सेमी के टुकड़ों में काटें, 5 मिनट सोय सॉस में मैरिनेट करें।';

  @override
  String get recipeStep_local_39_2 => 'एवोकाडो और खीरा पतला काटें।';

  @override
  String get recipeStep_local_39_3 =>
      'बाउल में सजाएं: चावल, सैल्मन, एवोकाडो, खीरा, एडमामे।';

  @override
  String get recipeStep_local_39_4 => 'तिल छिड़कें और सोय सॉस डालें।';

  @override
  String get recipeTitle_local_40 => 'चिया मैंगो पुडिंग';

  @override
  String get recipeCat_local_40 => 'स्नैक';

  @override
  String get recipeIng_local_40_0 => 'चिया बीज';

  @override
  String get recipeIngQty_local_40_0 => '3 बड़ा चम्मच';

  @override
  String get recipeIng_local_40_1 => 'नारियल का दूध';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'पका आम';

  @override
  String get recipeIngQty_local_40_2 => '½ ';

  @override
  String get recipeIng_local_40_3 => 'शहद';

  @override
  String get recipeIngQty_local_40_3 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_40_4 => 'वेनिला';

  @override
  String get recipeIngQty_local_40_4 => '½ छोटा चम्मच एसेंस';

  @override
  String get recipeStep_local_40_0 =>
      'चिया बीज को नारियल का दूध, शहद और वेनिला से मिलाएं।';

  @override
  String get recipeStep_local_40_1 => 'ढककर कम से कम 4 घंटे फ्रिज में रखें।';

  @override
  String get recipeStep_local_40_2 => 'आम काटकर परोसने से पहले सजाएं।';

  @override
  String get recipeTitle_local_41 => 'होल व्हीट पास्ता तुलसी पेस्टो';

  @override
  String get recipeCat_local_41 => 'रात का खाना';

  @override
  String get recipeIng_local_41_0 => 'होल व्हीट पास्ता';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'ताज़ी तुलसी';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'पार्मेज़ान';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'पाइन नट्स';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'एक्स्ट्रा वर्जिन ऑलिव ऑयल';

  @override
  String get recipeIngQty_local_41_4 => '3 बड़ा चम्मच';

  @override
  String get recipeIng_local_41_5 => 'लहसुन';

  @override
  String get recipeIngQty_local_41_5 => '1 कली';

  @override
  String get recipeStep_local_41_0 => 'पास्ता अल डेंटे पकाएं।';

  @override
  String get recipeStep_local_41_1 =>
      'पेस्टो बनाएं: तुलसी, पाइन नट्स, पार्मेज़ान, लहसुन और तेल ब्लेंड करें।';

  @override
  String get recipeStep_local_41_2 => 'पास्ता छानें, 2-3 चम्मच पानी बचाएं।';

  @override
  String get recipeStep_local_41_3 =>
      'पास्ता में पेस्टो और पानी मिलाकर क्रीमी बनाएं।';

  @override
  String get recipeTitle_local_42 => 'टमाटर तुलसी ब्रुस्केटा';

  @override
  String get recipeCat_local_42 => 'स्नैक';

  @override
  String get recipeIng_local_42_0 => 'रस्टिक बैगेट';

  @override
  String get recipeIngQty_local_42_0 => '½ ';

  @override
  String get recipeIng_local_42_1 => 'पके टमाटर';

  @override
  String get recipeIngQty_local_42_1 => '3 बड़ा';

  @override
  String get recipeIng_local_42_2 => 'ताज़ी तुलसी';

  @override
  String get recipeIngQty_local_42_2 => 'कुछ पत्तियाँ';

  @override
  String get recipeIng_local_42_3 => 'लहसुन';

  @override
  String get recipeIngQty_local_42_3 => '1 कली';

  @override
  String get recipeIng_local_42_4 => 'एक्स्ट्रा वर्जिन ऑलिव ऑयल';

  @override
  String get recipeIngQty_local_42_4 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_42_5 => 'समुद्री नमक';

  @override
  String get recipeIngQty_local_42_5 => 'चुटकी';

  @override
  String get recipeStep_local_42_0 => 'बैगेट 2 सेमी में काटकर टोस्ट करें।';

  @override
  String get recipeStep_local_42_1 => 'टमाटर काटें, तुलसी, तेल और नमक मिलाएं।';

  @override
  String get recipeStep_local_42_2 => 'हर स्लाइस पर लहसुन रगड़ें।';

  @override
  String get recipeStep_local_42_3 => 'टमाटर का मिश्रण रखें और तुरंत परोसें।';

  @override
  String get recipeTitle_local_43 => 'स्वस्थ चिली कॉन कार्ने';

  @override
  String get recipeCat_local_43 => 'रात का खाना';

  @override
  String get recipeIng_local_43_0 => 'लीन बीफ़ कीमा';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'राजमा (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'टमाटर प्यूरी';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'प्याज़';

  @override
  String get recipeIngQty_local_43_3 => '1 ';

  @override
  String get recipeIng_local_43_4 => 'लाल शिमला मिर्च';

  @override
  String get recipeIngQty_local_43_4 => '1 ';

  @override
  String get recipeIng_local_43_5 => 'लहसुन';

  @override
  String get recipeIngQty_local_43_5 => '3 कलियाँ';

  @override
  String get recipeIng_local_43_6 => 'जीरा';

  @override
  String get recipeIngQty_local_43_6 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_43_7 => 'स्मोक्ड पैप्रिका';

  @override
  String get recipeIngQty_local_43_7 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_43_0 =>
      'कीमा तेज़ आंच पर भूनें, अतिरिक्त तेल निकालें।';

  @override
  String get recipeStep_local_43_1 =>
      'प्याज़, शिमला मिर्च और लहसुन 3-4 मिनट भूनें।';

  @override
  String get recipeStep_local_43_2 =>
      'कीमा वापस डालें, टमाटर, जीरा और पैप्रिका डालें।';

  @override
  String get recipeStep_local_43_3 =>
      'बीन्स और 100 मिली पानी डालें, 25 मिनट पकाएं।';

  @override
  String get recipeStep_local_43_4 => 'योगर्ट या एवोकाडो के साथ परोसें।';

  @override
  String get recipeTitle_local_44 => 'सेब दालचीनी ओवरनाइट ओट्स';

  @override
  String get recipeCat_local_44 => 'नाश्ता';

  @override
  String get recipeIng_local_44_0 => 'ओट्स';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'बादाम का दूध';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'सेब';

  @override
  String get recipeIngQty_local_44_2 => '1 ';

  @override
  String get recipeIng_local_44_3 => 'ग्रीक योगर्ट';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'दालचीनी';

  @override
  String get recipeIngQty_local_44_4 => '½ छोटा चम्मच';

  @override
  String get recipeIng_local_44_5 => 'शहद';

  @override
  String get recipeIngQty_local_44_5 => '1 छोटा चम्मच';

  @override
  String get recipeStep_local_44_0 =>
      'ओट्स, बादाम का दूध, योगर्ट, दालचीनी और शहद जार में मिलाएं।';

  @override
  String get recipeStep_local_44_1 =>
      'ढककर रात भर फ्रिज में रखें (कम से कम 6 घंटे)।';

  @override
  String get recipeStep_local_44_2 =>
      'सुबह सेब कद्दूकस करें और दालचीनी छिड़कें।';

  @override
  String get recipeTitle_local_45 => 'ग्रिल्ड चिकन ब्रेस्ट और सब्ज़ियाँ';

  @override
  String get recipeCat_local_45 => 'रात का खाना';

  @override
  String get recipeIng_local_45_0 => 'चिकन ब्रेस्ट';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'ज़ुकीनी';

  @override
  String get recipeIngQty_local_45_1 => '1 ';

  @override
  String get recipeIng_local_45_2 => 'शिमला मिर्च';

  @override
  String get recipeIngQty_local_45_2 => '1 ';

  @override
  String get recipeIng_local_45_3 => 'मशरूम';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'जैतून का तेल';

  @override
  String get recipeIngQty_local_45_4 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_45_5 => 'ताज़ा रोज़मेरी';

  @override
  String get recipeIngQty_local_45_5 => '1 टहनी';

  @override
  String get recipeIng_local_45_6 => 'नमक और काली मिर्च';

  @override
  String get recipeIngQty_local_45_6 => 'स्वादानुसार';

  @override
  String get recipeStep_local_45_0 =>
      'चिकन को तेल, रोज़मेरी, नमक और काली मिर्च में 10 मिनट मैरिनेट करें।';

  @override
  String get recipeStep_local_45_1 => 'सब्ज़ियाँ ग्रिल के लिए काटें।';

  @override
  String get recipeStep_local_45_2 => 'चिकन दोनों तरफ 6 मिनट ग्रिल करें।';

  @override
  String get recipeStep_local_45_3 =>
      'सब्ज़ियों पर तेल लगाकर 4-5 मिनट ग्रिल करें।';

  @override
  String get recipeStep_local_45_4 =>
      'कटे चिकन को ग्रिल्ड सब्ज़ियों के साथ परोसें।';

  @override
  String get recipeTitle_local_46 => 'स्वस्थ ह्यूवोस रान्चेरोस';

  @override
  String get recipeCat_local_46 => 'नाश्ता';

  @override
  String get recipeIng_local_46_0 => 'अंडे';

  @override
  String get recipeIngQty_local_46_0 => '3 ';

  @override
  String get recipeIng_local_46_1 => 'कॉर्न टॉर्टिला';

  @override
  String get recipeIngQty_local_46_1 => '2 ';

  @override
  String get recipeIng_local_46_2 => 'टमाटर प्यूरी';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'काली बीन्स (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'एवोकाडो';

  @override
  String get recipeIngQty_local_46_4 => '½ ';

  @override
  String get recipeIng_local_46_5 => 'ताज़ा धनिया';

  @override
  String get recipeIngQty_local_46_5 => 'कुछ पत्तियाँ';

  @override
  String get recipeIng_local_46_6 => 'जीरा';

  @override
  String get recipeIngQty_local_46_6 => '½ छोटा चम्मच';

  @override
  String get recipeStep_local_46_0 =>
      'टमाटर प्यूरी को जीरे और बीन्स के साथ गर्म करें।';

  @override
  String get recipeStep_local_46_1 => '3 गड्ढे बनाएं और हर एक में अंडा तोड़ें।';

  @override
  String get recipeStep_local_46_2 => 'ढककर 5-7 मिनट पकाएं।';

  @override
  String get recipeStep_local_46_3 => 'टॉर्टिला गर्म करें।';

  @override
  String get recipeStep_local_46_4 =>
      'टॉर्टिला पर अंडे और सॉस, एवोकाडो और धनिया के साथ परोसें।';

  @override
  String get recipeTitle_local_47 => 'टूना बीन सलाद';

  @override
  String get recipeCat_local_47 => 'दोपहर';

  @override
  String get recipeIng_local_47_0 => 'पानी में टूना (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_47_0 => '1 डिब्बा (160 g)';

  @override
  String get recipeIng_local_47_1 => 'सफ़ेद बीन्स (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'लाल प्याज़';

  @override
  String get recipeIngQty_local_47_2 => '½ ';

  @override
  String get recipeIng_local_47_3 => 'टमाटर';

  @override
  String get recipeIngQty_local_47_3 => '2 ';

  @override
  String get recipeIng_local_47_4 => 'ताज़ा अजमोद';

  @override
  String get recipeIngQty_local_47_4 => '2 बड़ा चम्मच कटा हुआ';

  @override
  String get recipeIng_local_47_5 => 'जैतून का तेल और नींबू';

  @override
  String get recipeIngQty_local_47_5 => '1 बड़ा चम्मच प्रत्येक';

  @override
  String get recipeStep_local_47_0 => 'टूना और बीन्स का पानी निकालें।';

  @override
  String get recipeStep_local_47_1 => 'प्याज़ पतला और टमाटर काटें।';

  @override
  String get recipeStep_local_47_2 => 'सब मिलाएं, अजमोद, तेल और नींबू डालें।';

  @override
  String get recipeStep_local_47_3 => 'हल्के हाथ से मिलाएं, सीज़न करें।';

  @override
  String get recipeTitle_local_48 => 'ओवन फ़लाफ़ेल तहिनी सॉस';

  @override
  String get recipeCat_local_48 => 'रात का खाना';

  @override
  String get recipeIng_local_48_0 => 'छोले (डिब्बाबंद)';

  @override
  String get recipeIngQty_local_48_0 => '400 g (छना हुआ)';

  @override
  String get recipeIng_local_48_1 => 'प्याज़';

  @override
  String get recipeIngQty_local_48_1 => '½ ';

  @override
  String get recipeIng_local_48_2 => 'लहसुन';

  @override
  String get recipeIngQty_local_48_2 => '2 कलियाँ';

  @override
  String get recipeIng_local_48_3 => 'ताज़ा अजमोद';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'जीरा';

  @override
  String get recipeIngQty_local_48_4 => '1 छोटा चम्मच';

  @override
  String get recipeIng_local_48_5 => 'बेसन';

  @override
  String get recipeIngQty_local_48_5 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_48_6 => 'तहिनी';

  @override
  String get recipeIngQty_local_48_6 => '2 बड़ा चम्मच';

  @override
  String get recipeStep_local_48_0 =>
      'ओवन 200°C पर गर्म करें। छोले, प्याज़, लहसुन, अजमोद और जीरा ब्लेंड करें।';

  @override
  String get recipeStep_local_48_1 => 'मोटा पेस्ट बनाएं, बेसन मिलाएं।';

  @override
  String get recipeStep_local_48_2 =>
      'अखरोट के आकार की गोलियां बनाकर बेकिंग शीट पर रखें।';

  @override
  String get recipeStep_local_48_3 => '25 मिनट बेक करें, बीच में पलटें।';

  @override
  String get recipeStep_local_48_4 =>
      'तहिनी सॉस पानी और नींबू से बनाएं, फ़लाफ़ेल के साथ परोसें।';

  @override
  String get recipeTitle_local_49 => 'होममेड ग्रेनोला';

  @override
  String get recipeCat_local_49 => 'स्नैक';

  @override
  String get recipeIng_local_49_0 => 'ओट्स';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'शहद';

  @override
  String get recipeIngQty_local_49_1 => '3 बड़ा चम्मच';

  @override
  String get recipeIng_local_49_2 => 'नारियल तेल';

  @override
  String get recipeIngQty_local_49_2 => '2 बड़ा चम्मच';

  @override
  String get recipeIng_local_49_3 => 'बादाम';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'सूरजमुखी के बीज';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'किशमिश';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'ओवन 160°C पर गर्म करें। ओट्स में बादाम और बीज मिलाएं।';

  @override
  String get recipeStep_local_49_1 =>
      'शहद और नारियल तेल गर्म करें और मिश्रण पर डालें।';

  @override
  String get recipeStep_local_49_2 =>
      'ट्रे पर फैलाकर 20 मिनट बेक करें, बीच में हिलाएं।';

  @override
  String get recipeStep_local_49_3 =>
      'ठंडा करें, किशमिश डालें और एयरटाइट जार में रखें।';

  @override
  String get recipeTitle_local_50 => 'मशरूम रिज़ोटो';

  @override
  String get recipeCat_local_50 => 'रात का खाना';

  @override
  String get recipeIng_local_50_0 => 'आर्बोरियो चावल';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'मशरूम';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'प्याज़';

  @override
  String get recipeIngQty_local_50_2 => '1 ';

  @override
  String get recipeIng_local_50_3 => 'ड्राई व्हाइट वाइन';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'सब्ज़ी का स्टॉक';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (गर्म)';

  @override
  String get recipeIng_local_50_5 => 'पार्मेज़ान';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'मक्खन';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'प्याज़ को मक्खन में 3 मिनट भूनें। मशरूम डालें 5 मिनट।';

  @override
  String get recipeStep_local_50_1 => 'चावल डालें और 2 मिनट हिलाते हुए भूनें।';

  @override
  String get recipeStep_local_50_2 => 'वाइन डालें और सोखने तक हिलाएं।';

  @override
  String get recipeStep_local_50_3 =>
      'गर्म स्टॉक कड़छी-कड़छी डालें, 18-20 मिनट हिलाते रहें।';

  @override
  String get recipeStep_local_50_4 =>
      'आंच से उतारें, पार्मेज़ान मिलाएं और तुरंत परोसें।';

  @override
  String get socialFollowers => 'फ़ॉलोअर्स';

  @override
  String get socialFollowing => 'फ़ॉलोइंग';

  @override
  String get socialStreak => 'स्ट्रीक';

  @override
  String get socialFollow => 'फ़ॉलो करें';

  @override
  String get socialUnfollow => 'अनफ़ॉलो करें';

  @override
  String get socialUserRecipes => 'उपयोगकर्ता की रेसिपी';

  @override
  String get socialCommunity => 'समुदाय';

  @override
  String get socialMyRecipes => 'मेरी रेसिपी';

  @override
  String get socialSearchUsers => 'लोगों को खोजें';

  @override
  String get socialSearchHint => 'नाम से खोजें...';

  @override
  String get socialNoUsers => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get socialFollowersList => 'फ़ॉलोअर्स';

  @override
  String get socialFollowingList => 'फ़ॉलोइंग';

  @override
  String get socialNoFollowers => 'अभी तक कोई फ़ॉलोअर नहीं';

  @override
  String get socialNoFollowing => 'किसी को फ़ॉलो नहीं कर रहे';

  @override
  String get socialPublicRecipe => 'सार्वजनिक रेसिपी';

  @override
  String get socialPublicRecipeDesc => 'समुदाय को दिखाई देगी';

  @override
  String get socialCommunityRecipes => 'समुदाय की रेसिपी';

  @override
  String get socialNoCommunityRecipes => 'अभी तक कोई समुदाय रेसिपी नहीं';

  @override
  String get socialComingSoon => 'सामुदायिक रेसिपी जल्द आ रही हैं';

  @override
  String get socialComingSoonDesc =>
      'Calora Ai समुदाय से रेसिपी साझा करें और खोजें';

  @override
  String socialProfileFollowers(int count) {
    return '$count फ़ॉलोअर्स';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count फ़ॉलोइंग';
  }

  @override
  String get notifSettingsTitle => 'सूचना सेटिंग्स';

  @override
  String get notifMealReminders => 'भोजन रिमाइंडर';

  @override
  String get notifMealRemindersDesc => 'अपने भोजन के समय सूचना पाएं';

  @override
  String get notifWaterReminders => 'पानी रिमाइंडर';

  @override
  String get notifWaterRemindersDesc => 'हर 2 घंटे में पानी पीने की याद';

  @override
  String get notifDailySummary => 'दैनिक सारांश';

  @override
  String get notifDailySummaryDesc => 'रात 8:00 बजे सारांश प्राप्त करें';

  @override
  String get notifBreakfastTime => 'नाश्ते का समय';

  @override
  String get notifLunchTime => 'दोपहर के भोजन का समय';

  @override
  String get notifDinnerTime => 'रात के खाने का समय';

  @override
  String get notifSnackTime => 'स्नैक का समय';

  @override
  String get notifMealReminderTitle => 'खाने का समय हो गया!';

  @override
  String get notifMealReminderBody => 'अपना भोजन लॉग करना न भूलें।';

  @override
  String get notifWaterReminderTitle => 'पानी पिएं!';

  @override
  String get notifWaterReminderBody => 'एक गिलास पानी आपको तंदुरुस्त रखता है।';

  @override
  String get notifDailySummaryTitle => 'आपका दैनिक सारांश';

  @override
  String get notifDailySummaryBody => 'Calora Ai में आज की अपनी प्रगति देखें!';

  @override
  String get achievementUnlockedTitle => 'उपलब्धि अनलॉक!';

  @override
  String get achievementFirstMeal => 'पहला भोजन लॉग किया';

  @override
  String get achievementStreak7 => '7 दिनों की स्ट्रीक';

  @override
  String get achievementStreak30 => '30 दिनों की स्ट्रीक';

  @override
  String get achievementMeals100 => '100 भोजन लॉग किए';

  @override
  String get achievementFirstRecipe => 'पहली रेसिपी बनाई';

  @override
  String get achievementFirstFollow => 'पहला दोस्त फ़ॉलो किया';

  @override
  String get achievementWellnessComplete => 'वेलनेस पूर्ण';

  @override
  String get achievementWeightGoal => 'वजन लक्ष्य प्राप्त';

  @override
  String get reportsTitle => 'रिपोर्ट';

  @override
  String get reportsWeekly => 'साप्ताहिक';

  @override
  String get reportsMonthly => 'मासिक';

  @override
  String get reportsAverageCalories => 'औसत कैलोरी';

  @override
  String get reportsTotalMeals => 'लॉग किए गए भोजन';

  @override
  String get reportsDaysLogged => 'लॉग किए गए दिन';

  @override
  String get reportsBestDay => 'सर्वश्रेष्ठ दिन';

  @override
  String get reportsCaloriesPerDay => 'कैलोरी / दिन';

  @override
  String get reportsMacroBreakdown => 'मैक्रोन्यूट्रिएंट्स';

  @override
  String get reportsVsPreviousWeek => 'पिछले सप्ताह की तुलना में';

  @override
  String get reportsVsPreviousMonth => 'पिछले महीने की तुलना में';

  @override
  String get reportsNoData => 'पर्याप्त डेटा नहीं है';

  @override
  String get reportsViewReports => 'रिपोर्ट देखें';

  @override
  String get reportsInsights => 'इनसाइट्स';

  @override
  String get insightWeekendMore => 'आप सप्ताहांत में अधिक खाते हैं';

  @override
  String get insightProteinLow => 'प्रोटीन सेवन लक्ष्य से कम है';

  @override
  String get insightGreatConsistency => 'बेहतरीन निरंतरता!';

  @override
  String get insightCaloriesOnTarget => 'कैलोरी लक्ष्य पर है -- जारी रखें!';

  @override
  String get insightCaloriesOver => 'दैनिक कैलोरी लक्ष्य से थोड़ा अधिक';

  @override
  String get insightFatHigh => 'वसा सेवन लक्ष्य से अधिक है';

  @override
  String get insightImprovingTrend => 'पिछली अवधि की तुलना में सुधार का रुझान';

  @override
  String get insightLowLogging =>
      'भोजन को अधिक नियमित रूप से लॉग करने का प्रयास करें';

  @override
  String get wellnessStreakExplanation => 'लगातार कितने दिन भोजन दर्ज किया';

  @override
  String get wellnessStreakTip =>
      'अपनी श्रृंखला बनाने के लिए रोज भोजन दर्ज करें';

  @override
  String get wellnessExerciseExplanation => 'आज पूरे किए गए वेलनेस व्यायाम';

  @override
  String get wellnessExerciseTip =>
      'अधिकतम अंकों के लिए सभी दैनिक व्यायाम पूरे करें';

  @override
  String get wellnessNutritionExplanation => 'कैलोरी लक्ष्य से कितने करीब हैं';

  @override
  String get wellnessNutritionTip => 'अपने दैनिक लक्ष्य के 90-110% के बीच रहें';

  @override
  String get wellnessConsistencyExplanation =>
      'दीर्घकालिक ट्रैकिंग की निरंतरता';

  @override
  String get wellnessConsistencyTip => 'श्रृंखला जितनी लंबी, स्कोर उतना अधिक';

  @override
  String get wellnessWhatIsLongevity => 'दीर्घायु स्कोर क्या है?';

  @override
  String get wellnessTapToLearnMore => 'अधिक जानने के लिए टैप करें';

  @override
  String get wellnessInfoWellnessTitle => 'वेलनेस प्रतिबद्धता';

  @override
  String get wellnessInfoWellnessDesc =>
      'आपका दीर्घायु स्कोर दर्शाता है कि आप कितनी नियमितता से भोजन ट्रैक करते हैं, व्यायाम पूरे करते हैं और पोषण लक्ष्य पूरे करते हैं। यह आपकी दैनिक वेलनेस रेटिंग है।';

  @override
  String get wellnessInfoBioAgeTitle => 'जैविक आयु';

  @override
  String get wellnessInfoBioAgeDesc =>
      'आपके स्कोर के आधार पर, हम आपकी वास्तविक आयु से कम जैविक आयु का अनुमान लगाते हैं। अधिक स्कोर = अधिक वर्ष घटाए गए।';

  @override
  String get wellnessInfoBreakdownTitle => 'श्रेणी विवरण';

  @override
  String get wellnessInfoBreakdownDesc =>
      'पोषण (25 अंक) + जलयोजन (15 अंक) + गतिविधि (25 अंक) + रिकवरी (15 अंक) + निरंतरता (20 अंक) = 100 अंक। 7 दिन का औसत।';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years वर्ष';
  }

  @override
  String get wellnessScoreHydration => 'जलयोजन';

  @override
  String get wellnessScoreMovement => 'गतिविधि';

  @override
  String get wellnessScoreRecovery => 'रिकवरी';

  @override
  String get wellnessHydrationExplanation => 'दैनिक पानी का सेवन बनाम लक्ष्य';

  @override
  String get wellnessHydrationTip => 'प्रतिदिन कम से कम 8 गिलास पानी पिएं';

  @override
  String get wellnessMovementExplanation =>
      'Apple Health के कदम + पूर्ण व्यायाम';

  @override
  String get wellnessMovementExplanationNoHK => 'आज पूर्ण किए गए व्यायाम';

  @override
  String get wellnessMovementTip =>
      '8,000 कदमों का लक्ष्य रखें और सभी व्यायाम पूरे करें';

  @override
  String get wellnessRecoveryExplanation =>
      'Apple Watch से आराम की हृदय गति + HRV';

  @override
  String get wellnessRecoveryTip =>
      'अच्छी नींद और तनाव प्रबंधन रिकवरी में सुधार करते हैं';

  @override
  String get wellnessConnectAppleHealth => 'Apple Health कनेक्ट करें';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'अधिक सटीक स्कोर के लिए कदम, हृदय गति और HRV प्राप्त करें';

  @override
  String get wellnessBuildingScore => 'आपका स्कोर बन रहा है';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '7 में से $days दिन दर्ज। अपना स्कोर अनलॉक करने के लिए लॉग करते रहें!';
  }

  @override
  String get dayMon => 'सो';

  @override
  String get dayTue => 'मं';

  @override
  String get dayWed => 'बु';

  @override
  String get dayThu => 'गु';

  @override
  String get dayFri => 'शु';

  @override
  String get daySat => 'श';

  @override
  String get daySun => 'र';

  @override
  String get proverbEdimusUtVivamus => 'जीने के लिए खाओ, खाने के लिए मत जिओ';

  @override
  String get proverbValetudobonum => 'स्वास्थ्य सबसे बड़ा धन है';

  @override
  String get proverbNaturaNonFacit =>
      'प्रकृति छलांग नहीं लगाती, प्रगति क्रमिक होती है';

  @override
  String get proverbViresAcquirit => 'आगे बढ़ते हुए शक्ति प्राप्त करता है';

  @override
  String get proverbAnimaSana => 'स्वस्थ शरीर में स्वस्थ आत्मा';

  @override
  String get proverbQuiBeneBibit => 'जो अच्छा पीता है, अच्छा सोता है';

  @override
  String get proverbMediceCura => 'वैद्य, अपने आप को ठीक करो';

  @override
  String get proverbNonEstVivere => 'जीना ही जीवन नहीं, स्वस्थ रहना जीवन है';

  @override
  String get proverbSanusPerAquam => 'पानी से स्वास्थ्य';

  @override
  String get proverbSimiliaSimilibus => 'समान समान को ठीक करता है';

  @override
  String get proverbVitaBrevis => 'जीवन छोटा है, कला लंबी';

  @override
  String get proverbMensAgitat => 'मन पदार्थ को गति देता है';

  @override
  String get proverbLaborOmniaVincit => 'मेहनत सब पर विजय पाती है';

  @override
  String get proverbCitiusAltiusFortius => 'तेज़, ऊंचा, मज़बूत';

  @override
  String get proverbCibusEstMedicina => 'भोजन को अपनी दवा बनाओ';

  @override
  String get proverbVincitQuiPatitur => 'सहने वाला जीतता है';

  @override
  String get proverbTempusFugit => 'समय उड़ता है, आज ही चलो';

  @override
  String get proverbCarpeDiem => 'आज का दिन जियो';

  @override
  String get profileChangeName => 'नाम बदलें';

  @override
  String get profileYourName => 'आपका नाम';

  @override
  String get profileGoalLabel => 'लक्ष्य';

  @override
  String get profileGoalQuestion => 'आपका लक्ष्य क्या है?';

  @override
  String get profilePlanRecalculate =>
      'आपकी योजना स्वचालित रूप से पुनर्गणना होगी';

  @override
  String get profileAlreadyThere => 'आप पहले से वहाँ हैं!';

  @override
  String get profileEstimateMonth => '~1 महीना';

  @override
  String profileEstimateMonths(int count) {
    return '~$count महीने';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'आपका वर्तमान वजन: $weight किलो';
  }

  @override
  String get profileTargetWeight => 'लक्ष्य वजन (किलो)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'अनुमान: $estimate';
  }

  @override
  String get profileNewPlan => 'आपकी नई योजना';

  @override
  String get profileKcalPerDay => 'किलो कैलोरी / दिन';

  @override
  String get profileTips => 'सुझाव';

  @override
  String get profileConfirmGoal => 'लक्ष्य की पुष्टि करें';

  @override
  String get goalDescSlabesc =>
      '~500 किलो कैलोरी/दिन का कैलोरी घाटा। मांसपेशियों को बचाने के लिए उच्च प्रोटीन पर ध्यान दें।';

  @override
  String get goalDescMentin =>
      'TDEE स्तर पर कैलोरी। स्थिरता के लिए संतुलित मैक्रो।';

  @override
  String get goalDescMasa =>
      '~300 किलो कैलोरी/दिन का कैलोरी अधिशेष। उच्च प्रोटीन + शक्ति प्रशिक्षण।';

  @override
  String get goalDescRemodelare =>
      'उच्च प्रोटीन के साथ TDEE स्तर पर कैलोरी। वसा को मांसपेशियों से बदलें।';

  @override
  String get goalDescLongevitate =>
      'हल्का कैलोरी घाटा (~200 किलो कैलोरी)। एंटी-इंफ्लेमेटरी, पोषक तत्वों से भरपूर आहार।';

  @override
  String get goalDescPerformanta =>
      '~400 किलो कैलोरी/दिन का कैलोरी अधिशेष। ऊर्जा और रिकवरी के लिए उच्च कार्ब्स।';

  @override
  String get goalTipSlabesc1 => 'छोटे, बार-बार भोजन';

  @override
  String get goalTipSlabesc2 => 'हर भोजन में प्रोटीन';

  @override
  String get goalTipSlabesc3 => 'प्रतिदिन 2-3 लीटर पानी';

  @override
  String get goalTipMentin1 => 'दैनिक निरंतरता';

  @override
  String get goalTipMentin2 => 'आहार में विविधता';

  @override
  String get goalTipMentin3 => 'मध्यम व्यायाम';

  @override
  String get goalTipMasa1 => 'व्यायाम के बाद: प्रोटीन + कार्ब्स';

  @override
  String get goalTipMasa2 => 'रिकवरी के लिए 7-8 घंटे नींद';

  @override
  String get goalTipMasa3 => 'क्रमिक प्रशिक्षण';

  @override
  String get goalTipRemodelare1 => 'सप्ताह में 4 बार शक्ति प्रशिक्षण';

  @override
  String get goalTipRemodelare2 => 'शरीर के वजन के प्रति किलो 2 ग्राम प्रोटीन';

  @override
  String get goalTipRemodelare3 => 'धैर्य — 3-6 महीने लगते हैं';

  @override
  String get goalTipLongevitate1 => 'रोजाना रंग-बिरंगी सब्जियां';

  @override
  String get goalTipLongevitate2 => 'सप्ताह में 2 बार वसायुक्त मछली';

  @override
  String get goalTipLongevitate3 => 'रोजाना 30 मिनट पैदल चलें';

  @override
  String get goalTipPerformanta1 => 'व्यायाम से पहले कार्ब्स';

  @override
  String get goalTipPerformanta2 => 'सक्रिय रिकवरी';

  @override
  String get goalTipPerformanta3 => 'पोषण अवधिकरण';

  @override
  String get authPasswordNeedsUppercase =>
      'पासवर्ड में कम से कम एक बड़ा अक्षर होना चाहिए';

  @override
  String get authPasswordNeedsNumber =>
      'पासवर्ड में कम से कम एक अंक होना चाहिए';

  @override
  String get authPasswordNeedsSpecial =>
      'पासवर्ड में कम से कम एक विशेष वर्ण होना चाहिए';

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
  String get wellnessScoreSleep => 'नींद';

  @override
  String get wellnessSleepExplanation => 'कल रात की नींद की अवधि और गुणवत्ता';

  @override
  String get wellnessSleepTip =>
      'बेहतर रिकवरी के लिए 7-9 घंटे सोने का लक्ष्य रखें';

  @override
  String get sleepTrackingTitle => 'नींद';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'अभी तक नींद का डेटा नहीं है';

  @override
  String get sleepLogManually => 'नींद रिकॉर्ड करें';

  @override
  String get sleepFromAppleWatch => 'Apple Watch से';

  @override
  String get sleepDebtTitle => 'नींद का कर्ज़';

  @override
  String sleepDebtHours(String hours) {
    return '$hours घंटे बाकी';
  }

  @override
  String get sleepNoDebt => 'बधाई! कोई नींद का कर्ज़ नहीं';

  @override
  String sleepRecoveryEstimate(int nights) {
    return '~$nights रातों में रिकवरी';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7 दिन का औसत: $hours घंटे';
  }

  @override
  String get sleepOptimalRange => 'इष्टतम सीमा: 7-9 घंटे';

  @override
  String get sleepDialogTitle => 'कल रात कितने घंटे सोए?';

  @override
  String get sleepDialogSubtitle => 'चिंता मत करो, यह सुधार की ओर एक कदम है!';

  @override
  String get sleepDialogSave => 'सेव करें';

  @override
  String get sleepDialogCancel => 'रद्द करें';

  @override
  String sleepDialogHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String get sleepQualityGreat => 'बेहतरीन नींद!';

  @override
  String get sleepQualityGood => 'अच्छी नींद!';

  @override
  String get sleepQualityFair => 'और बेहतर हो सकती है';

  @override
  String get sleepQualityPoor => 'आपको और नींद की ज़रूरत है';

  @override
  String get sleepTipBedtime => 'हर दिन एक ही समय पर सोएं';

  @override
  String get sleepTipNoPhone => 'सोने से 30 मिनट पहले फ़ोन नहीं';

  @override
  String get sleepTipTemperature => 'कमरे का तापमान: 18-20°C';

  @override
  String get sleepSaved => 'नींद सफलतापूर्वक सेव हो गई!';

  @override
  String get privacySleepData =>
      'Apple Health से कनेक्ट करने पर, हम रिकवरी स्कोर और नींद के कर्ज़ की गणना के लिए नींद का डेटा भी पढ़ते हैं।';

  @override
  String get paywallTitle => 'अपनी पूरी क्षमता अनलॉक करें';

  @override
  String get paywallSubtitle => 'सभी प्रीमियम सुविधाएं पाएं';

  @override
  String get levelBeginner => 'शुरुआती';

  @override
  String get levelWarrior => 'योद्धा';

  @override
  String get levelChampion => 'चैंपियन';

  @override
  String get levelLegend => 'लीजेंड';

  @override
  String levelUp(String level) {
    return 'आप लेवल $level पर पहुँच गए!';
  }

  @override
  String get dailyMissions => 'दैनिक मिशन';

  @override
  String missionScanMeals(int count) {
    return '$count भोजन स्कैन करें';
  }

  @override
  String missionDrinkWater(int count) {
    return '$count गिलास पानी पिएं';
  }

  @override
  String get missionStayUnder => 'कैलोरी सीमा के अंदर रहें';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'मैं वज़न कम करना चाहता/चाहती हूँ';

  @override
  String get onboardingGoalMuscle => 'मैं मांसपेशियाँ बनाना चाहता/चाहती हूँ';

  @override
  String get onboardingGoalMaintain => 'मैं वज़न बनाए रखना चाहता/चाहती हूँ';

  @override
  String get onboardingAboutTitle => 'आपके बारे में कुछ जानकारी';

  @override
  String get onboardingPlanReady => 'आपकी योजना तैयार है!';

  @override
  String get onboardingStartNow => 'अभी शुरू करें';

  @override
  String get scanLimitReached => 'मुफ़्त स्कैन की सीमा पूरी हो गई';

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
    return '$count स्कैन शेष';
  }

  @override
  String get scansUnlimited => 'असीमित स्कैन';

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
  String get gymWorkouts => 'वर्कआउट';

  @override
  String get gymNewWorkout => 'नया वर्कआउट';

  @override
  String get gymFromTemplate => 'टेम्पलेट से';

  @override
  String get gymDiscoverPrograms => 'प्रोग्राम खोजें';

  @override
  String get gymWorkoutHistory => 'वर्कआउट इतिहास';

  @override
  String gymWorkoutCount(Object count) {
    return '$count वर्कआउट';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume किग्रा';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days दिन की स्ट्रीक';
  }

  @override
  String get gymFinish => 'समाप्त करें';

  @override
  String get gymDiscard => 'हटाएं';

  @override
  String get gymDiscardTitle => 'वर्कआउट हटाएं?';

  @override
  String get gymDiscardMessage => 'इस वर्कआउट की सारी प्रगति खो जाएगी।';

  @override
  String get gymContinue => 'जारी रखें';

  @override
  String get gymWorkoutSummary => 'वर्कआउट सारांश';

  @override
  String get gymDuration => 'अवधि';

  @override
  String get gymTotalVolume => 'कुल वॉल्यूम';

  @override
  String get gymCompletedSets => 'पूरे किए गए सेट';

  @override
  String get gymRecords => 'रिकॉर्ड';

  @override
  String get gymSave => 'सहेजें';

  @override
  String get gymContinueWorkout => 'वर्कआउट जारी रखें';

  @override
  String get gymAddExercise => 'एक्सरसाइज़ जोड़ें';

  @override
  String get gymAddExercises => 'शुरू करने के लिए एक्सरसाइज़ जोड़ें';

  @override
  String get gymAddSet => 'सेट जोड़ें';

  @override
  String get gymAddNote => 'नोट जोड़ें';

  @override
  String get gymDeleteExercise => 'एक्सरसाइज़ हटाएं';

  @override
  String get gymTapToComplete => 'पूरा करने के लिए टैप करें';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'पिछला: $weightकिग्रा × $reps';
  }

  @override
  String get gymCompleteSet => 'सेट पूरा करें';

  @override
  String get gymWeight => 'वज़न (किग्रा)';

  @override
  String get gymReps => 'रेप्स';

  @override
  String get gymSets => 'सेट्स';

  @override
  String get gymWorkoutName => 'वर्कआउट का नाम';

  @override
  String gymPersonalRecords(Object count) {
    return '$count व्यक्तिगत रिकॉर्ड टूटे!';
  }

  @override
  String get gymRestTimer => 'आराम';

  @override
  String get gymSkip => 'छोड़ें';

  @override
  String get gymSet => 'सेट';

  @override
  String get gymKg => 'किग्रा';

  @override
  String get gymRep => 'रेप';

  @override
  String get pickerTitle => 'एक्सरसाइज़ चुनें';

  @override
  String get pickerReset => 'रीसेट';

  @override
  String get pickerSearch => 'एक्सरसाइज़ खोजें...';

  @override
  String get pickerAdd => 'जोड़ें';

  @override
  String pickerSelected(Object count) {
    return '$count एक्सरसाइज़ चुनी गई';
  }

  @override
  String get pickerAll => 'सभी';

  @override
  String get pickerChest => 'छाती';

  @override
  String get pickerBack => 'पीठ';

  @override
  String get pickerShoulders => 'कंधे';

  @override
  String get pickerBiceps => 'बाइसेप्स';

  @override
  String get pickerTriceps => 'ट्राइसेप्स';

  @override
  String get pickerLegs => 'पैर';

  @override
  String get pickerCore => 'कोर';

  @override
  String get pickerCardio => 'कार्डियो';

  @override
  String get pickerFullBody => 'पूरा शरीर';

  @override
  String get pickerNoResults => 'कोई एक्सरसाइज़ नहीं मिली';

  @override
  String get pickerTryAnother => 'कोई और शब्द खोजें या नई एक्सरसाइज़ बनाएं';

  @override
  String get pickerCreateExercise => 'एक्सरसाइज़ बनाएं';

  @override
  String get pickerExerciseName => 'एक्सरसाइज़ का नाम';

  @override
  String get pickerMuscleGroup => 'मांसपेशी समूह';

  @override
  String get pickerEquipment => 'उपकरण';

  @override
  String get pickerCreate => 'बनाएं';

  @override
  String get pickerBarbell => 'बारबेल';

  @override
  String get pickerDumbbell => 'डंबल';

  @override
  String get pickerMachine => 'मशीन';

  @override
  String get pickerCable => 'केबल';

  @override
  String get pickerBodyweight => 'बॉडीवेट';

  @override
  String get pickerKettlebell => 'केटलबेल';

  @override
  String get pickerBand => 'बैंड';

  @override
  String get leaderboardTitle => 'लीडरबोर्ड';

  @override
  String get leaderboardLongevity => 'दीर्घायु';

  @override
  String get leaderboardStreak => 'स्ट्रीक';

  @override
  String get leaderboardExercises => 'एक्सरसाइज़';

  @override
  String get leaderboardFriends => 'दोस्त';

  @override
  String get leaderboardGlobal => 'ग्लोबल';

  @override
  String get leaderboardGroups => 'ग्रुप';

  @override
  String get leaderboardPts => 'अंक';

  @override
  String get leaderboardDays => 'दिन';

  @override
  String get leaderboardMin => 'मिनट';

  @override
  String get leaderboardEmpty =>
      'प्रतिस्पर्धा के लिए दोस्तों को आमंत्रित करें!';

  @override
  String get leaderboardEmptySubtitle =>
      'दोस्तों को निमंत्रण और चुनौतियां भेजें\nलीडरबोर्ड में ऊपर चढ़ने के लिए।';

  @override
  String get leaderboardInviteFriends => 'दोस्तों को आमंत्रित करें';

  @override
  String get leaderboardError => 'लीडरबोर्ड लोड करने में त्रुटि';

  @override
  String get groupsTitle => 'ग्रुप';

  @override
  String get groupsCode => 'कोड';

  @override
  String get groupsCreateTitle => 'नया ग्रुप बनाएं';

  @override
  String get groupsCreateSubtitle =>
      'दोस्तों को बुलाएं और साथ में प्रतिस्पर्धा करें।';

  @override
  String get groupsName => 'ग्रुप का नाम';

  @override
  String get groupsNameHint => 'जैसे फिटनेस टीम';

  @override
  String get groupsDescription => 'विवरण (वैकल्पिक)';

  @override
  String get groupsDescriptionHint => 'जैसे साप्ताहिक चुनौतियां';

  @override
  String get groupsCreate => 'बनाएं';

  @override
  String get groupsJoinTitle => 'ग्रुप में शामिल हों';

  @override
  String get groupsJoinSubtitle => 'किसी दोस्त का आमंत्रण कोड डालें।';

  @override
  String get groupsInviteCode => 'आमंत्रण कोड';

  @override
  String get groupsInviteCodeHint => 'जैसे ABC12345';

  @override
  String get groupsJoin => 'शामिल हों';

  @override
  String get groupsError => 'ग्रुप लोड करने में त्रुटि';

  @override
  String groupsMembers(Object count) {
    return '$count सदस्य';
  }

  @override
  String get groupsLeaveTitle => 'ग्रुप छोड़ें';

  @override
  String groupsLeaveMessage(Object name) {
    return 'क्या आप वाकई \"$name\" छोड़ना चाहते हैं?\nआप कभी भी आमंत्रण कोड से वापस आ सकते हैं।';
  }

  @override
  String get groupsCancel => 'रद्द करें';

  @override
  String get groupsLeave => 'छोड़ें';

  @override
  String get groupsDetails => 'ग्रुप विवरण';

  @override
  String get groupsCopied => 'कोड कॉपी हो गया!';

  @override
  String get groupsNoMembers => 'कोई सदस्य नहीं';

  @override
  String get groupsInviteMembers => 'आमंत्रण कोड से दोस्तों को बुलाएं।';

  @override
  String get groupsNoResults => 'अभी तक कोई परिणाम नहीं';

  @override
  String get groupsLeaderboardWillAppear => 'ग्रुप का लीडरबोर्ड यहां दिखेगा।';

  @override
  String get groupsCreator => 'निर्माता';

  @override
  String get groupsAdmin => 'एडमिन';

  @override
  String get challengeTitle => 'चुनौती';

  @override
  String get challengeSteps => 'कदम';

  @override
  String get challengeCalories => 'कैलोरी';

  @override
  String get challengeExercises => 'एक्सरसाइज़';

  @override
  String get challengeWater => 'पानी';

  @override
  String get challengeLeaderboard => 'चुनौती लीडरबोर्ड';

  @override
  String challengeParticipants(Object count) {
    return '$count प्रतिभागी';
  }

  @override
  String get challengeError => 'लोड करने में त्रुटि';

  @override
  String get challengeNotFound => 'चुनौती नहीं मिली';

  @override
  String get challengeNoParticipants => 'अभी कोई प्रतिभागी नहीं';

  @override
  String get challengeCompleted => 'पूरा हुआ';

  @override
  String get challengeLastDay => 'आखिरी दिन';

  @override
  String get challengeOneDay => '1 दिन बाकी';

  @override
  String challengeDaysLeft(Object days) {
    return '$days दिन बाकी';
  }

  @override
  String get challengeNewChallenge => 'नई चुनौती';

  @override
  String get challengeNoActive => 'कोई सक्रिय चुनौती नहीं';

  @override
  String get challengeCreateMotivation =>
      'टीम को प्रेरित करने के लिए चुनौती बनाएं।';

  @override
  String get challengeYourProgress => 'आपकी प्रगति';

  @override
  String get calorieRemaining => 'शेष';

  @override
  String calorieOf(Object target) {
    return '$target kcal में से';
  }

  @override
  String get paywallTerms => 'शर्तें';

  @override
  String get paywallPrivacy => 'गोपनीयता';

  @override
  String get exerciseCompleted => 'एक्सरसाइज़ पूरी हो गई!';

  @override
  String get homeLeaderboardTitle => 'लीडरबोर्ड और चुनौतियां';

  @override
  String get homeLeaderboardSubtitle => 'अपने दोस्तों से प्रतिस्पर्धा करें';

  @override
  String get challengeDefault => 'चुनौती';

  @override
  String get challengeFinished => 'पूरा हुआ';

  @override
  String get challengeLoadError => 'चुनौती लोड करने में त्रुटि';

  @override
  String get challengeParticipantsError =>
      'प्रतिभागियों को लोड करने में त्रुटि';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% पूरा';
  }

  @override
  String get challengeStreak => 'लगातार';

  @override
  String get challengeWorkouts => 'वर्कआउट';

  @override
  String get groupDetailAdmin => 'एडमिन';

  @override
  String get groupDetailCancel => 'रद्द करें';

  @override
  String get groupDetailChallenges => 'चुनौतियां';

  @override
  String get groupDetailChallengesError => 'चुनौतियां लोड करने में त्रुटि';

  @override
  String get groupDetailCodeCopied => 'कोड कॉपी हो गया!';

  @override
  String get groupDetailCompleted => 'पूरा हुआ';

  @override
  String get groupDetailCreateChallengeHint =>
      'टीम को प्रेरित करने के लिए एक चुनौती बनाएं।';

  @override
  String get groupDetailCreator => 'निर्माता';

  @override
  String get groupDetailInvite => 'आमंत्रित करें';

  @override
  String get groupDetailInviteHint =>
      'आमंत्रण कोड से दोस्तों को आमंत्रित करें।';

  @override
  String groupDetailJoinedDate(Object date) {
    return '$date से';
  }

  @override
  String get groupDetailLeaderboard => 'लीडरबोर्ड';

  @override
  String get groupDetailLeaderboardEmpty => 'ग्रुप लीडरबोर्ड यहां दिखेगा।';

  @override
  String get groupDetailLeave => 'छोड़ें';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'क्या आप वाकई \"$name\" छोड़ना चाहते हैं?\nआमंत्रण कोड से कभी भी फिर से जुड़ सकते हैं।';
  }

  @override
  String get groupDetailLeaveTitle => 'ग्रुप छोड़ें';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count सदस्य';
  }

  @override
  String get groupDetailMembers => 'सदस्य';

  @override
  String get groupDetailMembersError => 'सदस्यों को लोड करने में त्रुटि';

  @override
  String get groupDetailNewChallenge => 'नई चुनौती';

  @override
  String get groupDetailNoChallenges => 'कोई सक्रिय चुनौती नहीं';

  @override
  String get groupDetailNoMembers => 'कोई सदस्य नहीं';

  @override
  String get groupDetailNoResults => 'अभी तक कोई परिणाम नहीं';

  @override
  String get groupDetailTitle => 'ग्रुप विवरण';

  @override
  String get groupsCodeHint => 'जैसे ABC12345';

  @override
  String get groupsCodeLabel => 'आमंत्रण कोड';

  @override
  String get groupsCreateGroup => 'बनाएं';

  @override
  String get groupsCreateNew => 'नया ग्रुप';

  @override
  String get groupsDescriptionLabel => 'विवरण (वैकल्पिक)';

  @override
  String get groupsEmptySubtitle =>
      'एक ग्रुप बनाएं या कोड से किसी में शामिल हों।';

  @override
  String get groupsEmptyTitle => 'अभी तक कोई ग्रुप नहीं';

  @override
  String get groupsHaveCode => 'कोड है?';

  @override
  String groupsMemberCount(Object count) {
    return '$count सदस्य';
  }

  @override
  String get groupsNameLabel => 'ग्रुप का नाम';

  @override
  String get groupsNewGroup => 'नया ग्रुप';

  @override
  String get gymActiveProgram => 'सक्रिय प्रोग्राम';

  @override
  String get gymActiveWorkout => 'सक्रिय वर्कआउट';

  @override
  String get gymChooseTemplate => 'टेम्पलेट चुनें';

  @override
  String gymDaysAgo(Object days) {
    return '$days दिन पहले';
  }

  @override
  String get gymEmptySubtitle =>
      'प्रगति ट्रैक करने के लिए पहला वर्कआउट शुरू करें।';

  @override
  String get gymEmptyTitle => 'अभी तक कोई वर्कआउट नहीं';

  @override
  String get gymMyTemplates => 'मेरे टेम्पलेट';

  @override
  String get gymNameWorkout => 'अपने वर्कआउट का नाम दें';

  @override
  String get gymNoTemplates => 'कोई सहेजा हुआ टेम्पलेट नहीं';

  @override
  String get gymStartNow => 'अभी शुरू करें';

  @override
  String get gymStartWorkout => 'वर्कआउट शुरू करें';

  @override
  String get gymToday => 'आज';

  @override
  String gymWeeksAgo(Object weeks) {
    return '$weeks हफ्ते पहले';
  }

  @override
  String get gymYesterday => 'कल';

  @override
  String get leaderboardInviteSubtitle =>
      'लीडरबोर्ड में ऊपर चढ़ने के लिए\nदोस्तों को आमंत्रण और चुनौतियां भेजें।';

  @override
  String get leaderboardInviteTitle =>
      'प्रतिस्पर्धा के लिए दोस्तों को आमंत्रित करें!';

  @override
  String get paywallAppStoreRating => 'App Store पर 4.8';

  @override
  String get quoteText_mens_sana => 'स्वस्थ शरीर में स्वस्थ मन';

  @override
  String get quoteSub_mens_sana => 'अच्छे जीवन की नींव';

  @override
  String get quoteText_carpe_diem => 'आज का दिन जी लो, कल पर भरोसा मत करो';

  @override
  String get quoteSub_carpe_diem => 'हर पल का सदुपयोग करो';

  @override
  String get quoteText_per_aspera => 'कठिनाइयों से होकर सितारों तक';

  @override
  String get quoteSub_per_aspera => 'चुनौतियाँ तुम्हें मज़बूत बनाती हैं';

  @override
  String get quoteText_veni_vidi_vici => 'मैं आया, मैंने देखा, मैंने जीता';

  @override
  String get quoteSub_veni_vidi_vici => 'जीत दृढ़ निश्चयी की होती है';

  @override
  String get quoteText_cibus_est_medicina => 'भोजन को अपनी दवा बनाओ';

  @override
  String get quoteSub_cibus_est_medicina =>
      'और तुम्हें दवा की ज़रूरत नहीं पड़ेगी';

  @override
  String get quoteText_obstacles => 'रास्ते की बाधा ही रास्ता बन जाती है';

  @override
  String get quoteSub_obstacles => 'कर्म में बाधा कर्म को आगे बढ़ाती है';

  @override
  String get quoteText_suffer_discipline =>
      'अपनी पीड़ा चुनो: अनुशासन या पछतावा';

  @override
  String get quoteSub_suffer_discipline =>
      'अनुशासन का वज़न ग्राम होता है, पछतावे का टन';

  @override
  String get quoteText_socrates_shame => 'बूढ़ा होना कितनी शर्म की बात है';

  @override
  String get quoteSub_socrates_shame =>
      'यह देखे बिना कि तुम्हारा शरीर क्या बन सकता है';

  @override
  String get quoteText_seneca_body => 'ऐसा नहीं कि हमारे पास कम समय है';

  @override
  String get quoteSub_seneca_body => 'बल्कि हम उसका बहुत बर्बाद करते हैं';

  @override
  String get quoteText_aristotle_habit => 'हम वही हैं जो हम बार-बार करते हैं';

  @override
  String get quoteSub_aristotle_habit => 'उत्कृष्टता कोई कार्य नहीं, एक आदत है';

  @override
  String get quoteText_ali_impossible => 'असंभव बस एक राय है';

  @override
  String get quoteSub_ali_impossible => 'यह एक चुनौती है जो तुम्हें बढ़ाती है';

  @override
  String get quoteText_schwarzenegger => 'आखिरी दोहराव में ही विकास होता है';

  @override
  String get quoteSub_schwarzenegger => 'सबसे कठिन दोहराव ही मायने रखते हैं';

  @override
  String get quoteText_jordan_fail =>
      'मैं अपने करियर में 9,000 से ज़्यादा बार असफल हुआ';

  @override
  String get quoteSub_jordan_fail => 'इसीलिए मैं सफल हुआ';

  @override
  String get quoteText_nike => 'तुम्हारा शरीर लगभग कुछ भी कर सकता है';

  @override
  String get quoteSub_nike => 'तुम्हें अपने मन को समझाना होगा';

  @override
  String get quoteText_bruce_lee =>
      'मुझे उससे डर नहीं जिसने 10,000 किक अभ्यास किए';

  @override
  String get quoteSub_bruce_lee =>
      'मुझे उससे डर है जिसने एक किक 10,000 बार अभ्यास किया';

  @override
  String get quoteText_gutta_cavat => 'बूँद-बूँद से पत्थर घिसता है';

  @override
  String get quoteSub_gutta_cavat => 'ताक़त से नहीं, लगन से';

  @override
  String get quoteText_labor_omnia_vincit => 'कड़ी मेहनत सब कुछ जीत लेती है';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'लगातार प्रयास हर बाधा को पार करता है';

  @override
  String get quoteText_consistency =>
      'इससे कोई फ़र्क़ नहीं कि तुम कितनी धीमी गति से चलो';

  @override
  String get quoteSub_consistency => 'बस रुकना मत';

  @override
  String get quoteText_mandela => 'हमेशा असंभव लगता है';

  @override
  String get quoteSub_mandela => 'जब तक हो नहीं जाता';

  @override
  String get quoteText_churchill => 'सफलता अंतिम नहीं, असफलता घातक नहीं';

  @override
  String get quoteSub_churchill => 'जो मायने रखता है वह जारी रखने का साहस है';

  @override
  String get quoteText_da_vinci => 'सरलता परम परिष्कार है';

  @override
  String get quoteSub_da_vinci => 'सादा खाओ, अच्छा जीओ';

  @override
  String get quoteText_gandhi_health => 'स्वास्थ्य ही असली धन है';

  @override
  String get quoteSub_gandhi_health => 'सोने-चाँदी के टुकड़े नहीं';

  @override
  String get quoteText_water_life => 'पानी प्रकृति की सारी शक्ति का स्रोत है';

  @override
  String get quoteSub_water_life => 'हर गिलास तुम्हें संतुलन के क़रीब लाता है';

  @override
  String get quoteText_sleep_power => 'नींद सबसे अच्छी दवा है';

  @override
  String get quoteSub_sleep_power => 'आराम किया शरीर मज़बूत शरीर है';

  @override
  String get quoteText_beginning => 'शुरुआत आधी सफलता है';

  @override
  String get quoteSub_beginning =>
      'सबसे कठिन क़दम पहला है — तुमने वह पहले ही उठा लिया';

  @override
  String get workoutTitle => 'ट्रेन करें';

  @override
  String get workoutSelectProgram => 'प्रोग्राम चुनें';

  @override
  String get workoutContinueWhereLeft => 'जहाँ छोड़ा था वहीं से जारी रखें';

  @override
  String get workoutExercisesIncluded => 'शामिल एक्सरसाइज़';

  @override
  String get workoutStartWorkout => 'वर्कआउट शुरू करें';

  @override
  String get workoutCustomize => 'कस्टमाइज़ करें';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min मिनट अनुमानित';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count एक्सरसाइज़';
  }

  @override
  String get workoutPause => 'आराम';

  @override
  String get workoutSkipRest => 'आराम छोड़ें';

  @override
  String get workoutFinishBtn => 'समाप्त';

  @override
  String get workoutCompleteTitle => 'वर्कआउट पूरा!';

  @override
  String get workoutExercises => 'एक्सरसाइज़';

  @override
  String get workoutSets => 'सेट्स';

  @override
  String get workoutVolume => 'वॉल्यूम';

  @override
  String get workoutCalories => 'कैलोरी';

  @override
  String get workoutSave => 'वर्कआउट सेव करें';

  @override
  String get workoutReview => 'समीक्षा';

  @override
  String get workoutAddSet => 'सेट जोड़ें';

  @override
  String get workoutSetLabel => 'सेट';

  @override
  String get workoutKgLabel => 'किग्रा';

  @override
  String get workoutRepLabel => 'रेप';

  @override
  String get workoutDurationLabel => 'अवधि';

  @override
  String get workoutMinLabel => 'मिनट';

  @override
  String get workoutUnfinishedTitle => 'अधूरे सेट';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'आपके $count सेट बाक़ी हैं। फिर भी ख़त्म करें?';
  }

  @override
  String get workoutCancel => 'रद्द करें';

  @override
  String get workoutDiscardTitle => 'वर्कआउट हटाएं?';

  @override
  String get workoutDiscardMessage => 'सारी प्रगति खो जाएगी।';

  @override
  String get workoutContinue => 'जारी रखें';

  @override
  String get workoutDiscard => 'हटाएं';

  @override
  String get workoutChooseFirst => 'अपना पहला वर्कआउट चुनें';

  @override
  String workoutMinutes(int min) {
    return '$min मिनट';
  }

  @override
  String get workoutChest => 'छाती';

  @override
  String get workoutBack => 'पीठ';

  @override
  String get workoutLegs => 'पैर';

  @override
  String get workoutShoulders => 'कंधे';

  @override
  String get workoutArms => 'बाज़ू';

  @override
  String get workoutFullBody => 'पूरा शरीर';

  @override
  String get workoutCardio => 'कार्डियो';

  @override
  String get workoutCustom => 'कस्टम';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'अपना बनाएं';

  @override
  String workoutWorkoutName(String name) {
    return '$name वर्कआउट';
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
  String get sourcesTitle => 'वैज्ञानिक स्रोत';

  @override
  String get sourcesCategoryCalories => 'कैलोरी और चयापचय';

  @override
  String get sourcesCategoryMacros => 'मैक्रोन्यूट्रिएंट्स';

  @override
  String get sourcesCategoryBmi => 'बॉडी मास इंडेक्स';

  @override
  String get sourcesCategoryLongevity => 'दीर्घायु स्कोर';

  @override
  String get sourcesCaloriesDesc =>
      'बेसल मेटाबॉलिक रेट (BMR) की गणना के लिए मानक समीकरण, जिसका उपयोग Calora Ai दैनिक कैलोरी आवश्यकताओं का अनुमान लगाने के लिए करता है।';

  @override
  String get sourcesMacrosDesc =>
      'Institute of Medicine द्वारा स्थापित AMDR रेंज, जिनका उपयोग प्रोटीन, कार्बोहाइड्रेट और वसा के लक्ष्यों की गणना के लिए किया जाता है।';

  @override
  String get sourcesBmiDesc =>
      'WHO द्वारा उपयोग किया जाने वाला BMI वर्गीकरण, जो कम वजन, सामान्य, अधिक वजन और मोटापे की श्रेणियों को परिभाषित करता है।';

  @override
  String get sourcesLongevityTitle => 'अस्वीकरण — अनुमानित संकेतक';

  @override
  String get sourcesLongevityDesc =>
      'Calora Ai में दिखाया गया दीर्घायु स्कोर BMI, शारीरिक गतिविधि और पोषण संबंधी लक्ष्यों पर आधारित एक अनुमानित संकेतक है। यह किसी चिकित्सीय निदान का प्रतिनिधित्व नहीं करता और डॉक्टर से परामर्श का विकल्प नहीं है।';

  @override
  String get planCitationsHeading => 'वैज्ञानिक आधार';

  @override
  String get planCitationCalories =>
      '• कैलोरी: Mifflin-St Jeor समीकरण (PMID 2305711)';

  @override
  String get planCitationMacros => '• मैक्रोन्यूट्रिएंट्स: AMDR रेंज (NIH)';

  @override
  String get planCitationBmi => '• BMI: WHO वर्गीकरण';

  @override
  String get planCitationLongevityDisclaimer =>
      'दीर्घायु स्कोर एक अनुमानित संकेतक है, न कि चिकित्सीय निदान। व्यक्तिगत सलाह के लिए किसी डॉक्टर से परामर्श लें।';

  @override
  String get planCitationViewAll => 'सभी स्रोत देखें →';

  @override
  String get restorePurchasesTitle => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get restoreSuccess => 'खरीदारी सफलतापूर्वक पुनर्स्थापित हो गई!';

  @override
  String get restoreNoneFound => 'कोई पिछली खरीदारी नहीं मिली।';
}
