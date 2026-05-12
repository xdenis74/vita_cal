// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTagline => 'كُل جيدًا. عِش طويلًا.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navRecipes => 'الوصفات';

  @override
  String get navWellness => 'العافية';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get authTagline => 'كُل جيدًا. عِش طويلًا.';

  @override
  String get authEmailHint => 'أدخل عنوان بريدك الإلكتروني';

  @override
  String get authEmailInvalid => 'عنوان بريد إلكتروني غير صالح';

  @override
  String get authPasswordHint => 'أدخل كلمة المرور';

  @override
  String get authPasswordMinLength =>
      'يجب أن تتكون كلمة المرور من 6 أحرف على الأقل';

  @override
  String get authSignIn => 'تسجيل الدخول';

  @override
  String get authSignUp => 'إنشاء حساب';

  @override
  String get authNoAccount => 'ليس لديك حساب؟ أنشئ واحدًا';

  @override
  String get authHasAccount => 'لديك حساب بالفعل؟ سجّل الدخول';

  @override
  String get onboardingWelcomeTitle => 'كُل جيدًا. عِش طويلًا.';

  @override
  String get onboardingStartJourney => 'ابدأ الرحلة';

  @override
  String get onboardingTellUsAboutYou => 'أخبرنا عن نفسك';

  @override
  String get onboardingPersonalizeDesc => 'نحتاج بعض التفاصيل لتخصيص خطتك.';

  @override
  String get onboardingFirstName => 'الاسم الأول';

  @override
  String get onboardingFirstNameHint => 'ما اسمك؟';

  @override
  String get onboardingSex => 'الجنس';

  @override
  String get onboardingSexMale => 'ذكر';

  @override
  String get onboardingSexFemale => 'أنثى';

  @override
  String get onboardingAge => 'العمر';

  @override
  String get onboardingWeightKg => 'الوزن (كغ)';

  @override
  String get onboardingHeightCm => 'الطول (سم)';

  @override
  String get onboardingContinue => 'متابعة';

  @override
  String get onboardingGoalTitle => 'ما هو هدفك؟';

  @override
  String get onboardingActivityTitle => 'ما مدى نشاطك؟';

  @override
  String get onboardingDailyPlan => 'خطتك اليومية';

  @override
  String get onboardingKcalPerDay => 'سعرة حرارية / يوم';

  @override
  String get onboardingProtein => 'البروتين';

  @override
  String get onboardingCarbs => 'الكربوهيدرات';

  @override
  String get onboardingFat => 'الدهون';

  @override
  String get onboardingLetsStart => 'لنبدأ!';

  @override
  String get goalLoseWeight => 'إنقاص الوزن';

  @override
  String get goalMaintain => 'الحفاظ على الوزن';

  @override
  String get goalMuscle => 'بناء العضلات';

  @override
  String get goalRemodel => 'إعادة تشكيل الجسم';

  @override
  String get goalLongevity => 'طول العمر';

  @override
  String get goalPerformance => 'الأداء';

  @override
  String get activitySedentary => 'خامل';

  @override
  String get activitySedentaryDesc => 'مكتب، سيارة، أريكة. أعترف بذلك.';

  @override
  String get activityLightlyActive => 'نشاط خفيف';

  @override
  String get activityLightlyActiveDesc => 'مشي قصير، حركة يومية خفيفة.';

  @override
  String get activityModeratelyActive => 'نشاط معتدل';

  @override
  String get activityModeratelyActiveDesc => 'تمارين ٣-٥ مرات في الأسبوع.';

  @override
  String get activityVeryActive => 'نشط جدًا';

  @override
  String get activityVeryActiveDesc => 'تمارين مكثفة شبه يومية.';

  @override
  String get activityAthlete => 'رياضي';

  @override
  String get activityAthleteDesc => 'تدريب أداء يومي.';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'مساء الخير';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get mealTypeBreakfast => 'فطور';

  @override
  String get mealTypeLunch => 'غداء';

  @override
  String get mealTypeDinner => 'عشاء';

  @override
  String get mealTypeSnack => 'وجبة خفيفة';

  @override
  String get homeCaloriesConsumed => 'سعرة حرارية مستهلكة';

  @override
  String homeRemainingCalories(int count) {
    return '$count متبقية';
  }

  @override
  String get homeTodaysMeals => 'وجبات اليوم';

  @override
  String get homeAdd => 'إضافة';

  @override
  String get homePhotographFirstMeal => 'صوّر وجبتك الأولى';

  @override
  String get homeScanFood => 'امسح طعامك';

  @override
  String get homeDeleteMealTitle => 'حذف الوجبة؟';

  @override
  String get homeDeleteMealConfirm => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get homeLoadingMealsError => 'خطأ في تحميل الوجبات.';

  @override
  String get waterTitle => 'الماء';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target أكواب';
  }

  @override
  String get macroProtein => 'البروتين';

  @override
  String get macroCarbs => 'الكربوهيدرات';

  @override
  String get macroFat => 'الدهون';

  @override
  String get cameraAddMeal => 'إضافة وجبة';

  @override
  String get cameraPhotoOrGallery => 'التقط صورة أو اختر صورة لطعامك';

  @override
  String get cameraPhotograph => 'التقط صورة';

  @override
  String get cameraOpenCamera => 'فتح الكاميرا';

  @override
  String get cameraChooseGallery => 'اختر من المعرض';

  @override
  String get cameraSelectExisting => 'اختر صورة موجودة';

  @override
  String get cameraAnalyzing => 'Calora Ai يحلّل...';

  @override
  String get cameraIdentifying => 'جارٍ تحديد الأطعمة...';

  @override
  String get cameraCalculating => 'جارٍ حساب العناصر الغذائية...';

  @override
  String get cameraAnalysisError => 'خطأ في التحليل:';

  @override
  String get analysisKilocalories => 'سعرة حرارية';

  @override
  String get analysisProtein => 'البروتين';

  @override
  String get analysisCarbs => 'الكربوهيدرات';

  @override
  String get analysisFat => 'الدهون';

  @override
  String get analysisTipTitle => 'نصيحة Calora Ai';

  @override
  String get analysisMealType => 'نوع الوجبة';

  @override
  String get analysisAddToJournal => 'أضف إلى المفكرة';

  @override
  String get analysisMealAdded => 'تمت إضافة الوجبة بنجاح!';

  @override
  String get analysisModify => 'تعديل';

  @override
  String get analysisRetakePhoto => 'إعادة التقاط الصورة';

  @override
  String get analysisUserNotAuth => 'المستخدم غير مُصادق عليه';

  @override
  String get recipesTitle => 'الوصفات';

  @override
  String get recipesSearchPlaceholder => 'البحث عن وصفات...';

  @override
  String get recipesCategoryAll => 'الكل';

  @override
  String get recipesCategoryBreakfast => 'فطور';

  @override
  String get recipesCategoryLunch => 'غداء';

  @override
  String get recipesCategoryDinner => 'عشاء';

  @override
  String get recipesCategorySnack => 'وجبة خفيفة';

  @override
  String get recipesCategoryQuick => 'سريع';

  @override
  String get recipesCategoryVegetarian => 'نباتي';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'لم يتم العثور على وصفات';

  @override
  String get recipeNutritionPerServing => 'القيمة الغذائية لكل حصة';

  @override
  String get recipeIngredients => 'المكونات';

  @override
  String get recipePreparationSteps => 'خطوات التحضير';

  @override
  String get recipeServing => 'حصة';

  @override
  String get recipeServings => 'حصص';

  @override
  String get recipeAddToJournalToday => 'أضف إلى مفكرة اليوم';

  @override
  String get recipeAddedToJournal => 'تمت الإضافة إلى مفكرة اليوم!';

  @override
  String get recipeMustBeAuth => 'يجب تسجيل الدخول';

  @override
  String get recipeAddedFromCollection =>
      'تمت إضافة الوصفة من مجموعة Calora Ai.';

  @override
  String get addRecipeTitle => 'إضافة وصفة';

  @override
  String get addRecipeQuote => 'لم نُخلق لأنفسنا فقط';

  @override
  String get addRecipeRecipeName => 'العنوان';

  @override
  String get addRecipeRecipeNameHint => 'اسم الوصفة';

  @override
  String get addRecipePhoto => 'صورة';

  @override
  String get addRecipeChoosePhoto => 'اختر صورة';

  @override
  String get addRecipeChangePhoto => 'تغيير الصورة';

  @override
  String get addRecipeIngredients => 'المكونات';

  @override
  String get addRecipeIngredient => 'مكوّن';

  @override
  String get addRecipeQuantity => 'الكمية';

  @override
  String get addRecipeAddIngredient => 'إضافة مكوّن';

  @override
  String get addRecipeSteps => 'خطوات التحضير';

  @override
  String get addRecipeDescribeStep => 'صِف الخطوة...';

  @override
  String get addRecipeAddStep => 'إضافة خطوة';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'وقت التحضير (دقيقة)';

  @override
  String get addRecipeServingsCount => 'الحصص';

  @override
  String get addRecipeCaloriesPerServing => 'السعرات لكل حصة';

  @override
  String get addRecipeMacrosPerServing => 'الماكرو لكل حصة';

  @override
  String get addRecipeProteinG => 'البروتين (غ)';

  @override
  String get addRecipeCarbsG => 'الكربوهيدرات (غ)';

  @override
  String get addRecipeFatG => 'الدهون (غ)';

  @override
  String get addRecipeCategory => 'الفئة';

  @override
  String get addRecipeSave => 'حفظ الوصفة';

  @override
  String get addRecipeSuccess => 'تمت إضافة الوصفة بنجاح!';

  @override
  String get addRecipeError => 'خطأ في الحفظ. حاول مرة أخرى.';

  @override
  String get addRecipeAtLeastOneIngredient => 'أضف مكوّنًا واحدًا على الأقل.';

  @override
  String get addRecipeAtLeastOneStep => 'أضف خطوة تحضير واحدة على الأقل.';

  @override
  String get addRecipeEnterTitle => 'أدخل عنوانًا';

  @override
  String get addRecipeRequired => 'مطلوب';

  @override
  String get wellnessExercisesForYou => 'تمارين مخصصة لك';

  @override
  String get wellnessLongevityTips => 'نصائح لحياة طويلة';

  @override
  String get wellnessLongevityScore => 'درجة طول العمر الخاصة بك';

  @override
  String get wellnessLongevityScoreDesc =>
      'محسوبة من الاستمرارية والالتزام بالسعرات والتمارين';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count يوم متتالي';
  }

  @override
  String get wellnessBodyRemodeling => 'إعادة تشكيل الجسم';

  @override
  String get wellnessRecommendedExercises => 'تمارين موصى بها';

  @override
  String get wellnessRomeNotBuilt => 'لم تُبنَ روما في يوم واحد';

  @override
  String get exerciseStretchingName => 'تمدد صباحي';

  @override
  String get exerciseStretchingDesc => '١٠ دقائق من التمدد للمرونة والطاقة.';

  @override
  String get exerciseSquatsName => 'القرفصاء';

  @override
  String get exerciseSquatsDesc => '٣ مجموعات × ١٥ تكرارًا. أساس الجسم القوي.';

  @override
  String get exerciseGluteBridgeName => 'جسر الأرداف';

  @override
  String get exerciseGluteBridgeDesc =>
      '٣ مجموعات × ٢٠ تكرارًا. ممتاز لإعادة تشكيل الجسم.';

  @override
  String get exercisePlankName => 'بلانك';

  @override
  String get exercisePlankDesc => '٣ × ٤٥ ثانية. جذع قوي = قوام أنيق.';

  @override
  String get exercisePostMealWalkName => 'المشي بعد الأكل';

  @override
  String get exercisePostMealWalkDesc =>
      '١٥ دقيقة من المشي الخفيف. يقلل سكر الدم بنسبة ٣٠٪.';

  @override
  String get exerciseBreathingName => 'تنفس ٤-٧-٨';

  @override
  String get exerciseBreathingDesc =>
      'شهيق ٤ ثوانٍ، حبس ٧ ثوانٍ، زفير ٨ ثوانٍ. يقلل التوتر.';

  @override
  String get tipHydrationTitle => 'ترطيب صباحي';

  @override
  String get tipHydrationDesc => 'كوب ماء في الصباح ينشّط الأيض.';

  @override
  String get tipHarvardPlateTitle => 'طبق هارفارد';

  @override
  String get tipHarvardPlateDesc => '½ خضروات، ¼ بروتين، ¼ حبوب كاملة.';

  @override
  String get tipPostMealWalkTitle => 'المشي بعد الأكل';

  @override
  String get tipPostMealWalkDesc =>
      '١٥ دقيقة من المشي تقلل سكر الدم بنسبة ٣٠٪.';

  @override
  String get tipSleepTitle => 'نوم ٧-٨ ساعات';

  @override
  String get tipSleepDesc => 'النوم الجيد هو أساس الصحة.';

  @override
  String get tipOmega3Title => 'أوميغا-٣';

  @override
  String get tipOmega3Desc => 'السمك الدهني ٢-٣ مرات في الأسبوع.';

  @override
  String get tipStressTitle => 'التوتر والكورتيزول';

  @override
  String get tipStressDesc => 'التأمل يقلل الكورتيزول والالتهابات.';

  @override
  String get tipEatRainbowTitle => 'كُل قوس قزح';

  @override
  String get tipEatRainbowDesc => 'كلما كانت أطباقك ملونة أكثر، كانت أكثر صحة.';

  @override
  String get tipMuscleTitle => 'العضلات = طول العمر';

  @override
  String get tipMuscleDesc => 'الكتلة العضلية هي أفضل مؤشر لطول العمر.';

  @override
  String get tipSocialTitle => 'العلاقات الاجتماعية';

  @override
  String get tipSocialDesc =>
      'العلاقات الاجتماعية الصحية تزيد متوسط العمر المتوقع.';

  @override
  String get tipHydrationStudy =>
      'الترطيب الكافي ضروري للأيض وتنظيم حرارة الجسم ووظائف الأعضاء. حتى الجفاف الخفيف يمكن أن يضعف الأداء المعرفي والجسدي.';

  @override
  String get tipHarvardPlateStudy =>
      'نظام غذائي غني بالخضروات (نصف الطبق) والحبوب الكاملة والبروتين الخالي من الدهون يقلل خطر الأمراض المزمنة بنسبة تصل إلى 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'مجرد 2-5 دقائق من المشي الخفيف بعد الوجبات تقلل بشكل كبير ارتفاعات الجلوكوز في الدم.';

  @override
  String get tipSleepStudy =>
      'تحليل تلوي لـ 1.3 مليون مشارك: النوم 7-8 ساعات مرتبط بأقل خطر وفاة.';

  @override
  String get tipOmega3Study =>
      'الاستهلاك المنتظم لأحماض أوميغا-3 الدهنية من الأسماك يقلل الوفيات القلبية الوعائية بنسبة 8%.';

  @override
  String get tipStressStudy =>
      'مراجعة منهجية تظهر أن التأمل الذهني يقلل بشكل كبير مستويات الكورتيزول.';

  @override
  String get tipEatRainbowStudy =>
      'استهلاك 5 حصص متنوعة من الفواكه والخضروات يومياً ارتبط بانخفاض 13% في الوفيات.';

  @override
  String get tipMuscleStudy =>
      'قوة القبضة هي مؤشر أقوى للوفيات من ضغط الدم الانقباضي.';

  @override
  String get tipSocialStudy =>
      'تحليل تلوي لـ 308,849 مشاركاً: العلاقات الاجتماعية القوية تزيد فرص البقاء بنسبة 50%.';

  @override
  String get wellnessTapToReadStudy => 'اضغط لقراءة الدراسة';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'دراسة بواسطة $authors، $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'اقرأ الدراسة كاملة';

  @override
  String get profileActiveDays => 'الأيام النشطة';

  @override
  String get profileMealsLogged => 'الوجبات المسجلة';

  @override
  String get profileAverageCalories => 'متوسط السعرات';

  @override
  String get profileAchievements => 'الإنجازات';

  @override
  String get profileBadgeFirstStep => 'الخطوة الأولى';

  @override
  String get profileBadge7Days => '٧ أيام متتالية';

  @override
  String get profileBadge30Days => '٣٠ يومًا';

  @override
  String get profileBadge50Meals => '٥٠ وجبة مسجلة';

  @override
  String get profileBadgeFirstRecipe => 'الوصفة الأولى';

  @override
  String get profileBadge100Days => '١٠٠ يوم';

  @override
  String get profileYourWeight => 'وزنك';

  @override
  String get profileNoRecordYet => 'لا توجد سجلات بعد';

  @override
  String get profileAddWeight => 'إضافة الوزن';

  @override
  String get profileWeightKgPlaceholder => 'كغ';

  @override
  String get profileSave => 'حفظ';

  @override
  String get profileWeeklyCalories => 'السعرات الأسبوعية';

  @override
  String get profileSettings => 'الإعدادات';

  @override
  String get profileDarkMode => 'الوضع الداكن';

  @override
  String get profileDarkModeAutomatic => 'يتغير تلقائيًا مع النظام';

  @override
  String get profileNotifications => 'الإشعارات';

  @override
  String get profileUnits => 'الوحدات';

  @override
  String get profileMetric => 'متري';

  @override
  String get profileSignOut => 'تسجيل الخروج';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonError => 'خطأ';

  @override
  String get commonSave => 'حفظ';

  @override
  String get commonMeal => 'وجبة';

  @override
  String get commonExcellentChoice => 'اختيار ممتاز!';

  @override
  String get proverbMensSana => 'العقل السليم في الجسم السليم';

  @override
  String get proverbNullaDies => 'لا يوم بلا تقدم';

  @override
  String get proverbGuttaCavat => 'القطرة تحفر الصخر، الثبات يغلب الشدة';

  @override
  String get proverbFestinaLente => 'في التأني السلامة، النتائج تأتي تدريجيًا';

  @override
  String get proverbFaberEst => 'كل إنسان صانع قدره';

  @override
  String get proverbPerAspera => 'من خلال المشقات إلى النجوم';

  @override
  String get proverbInMedio => 'الفضيلة في التوازن';

  @override
  String get proverbOmulSfinteste => 'أنت من تمنح القيمة لعاداتك';

  @override
  String get proverbGrijaDeAzi => 'اهتمام اليوم يمنع ضرر الغد';

  @override
  String get proverbCineSeScola => 'من بكّر أدرك ما طلب';

  @override
  String get proverbPicaturaMica => 'القطرة الصغيرة تحفر الصخرة الكبيرة';

  @override
  String get cameraAddFood => 'إضافة طعام';

  @override
  String get cameraAddFoodDesc => 'اختر طريقة الإضافة';

  @override
  String get cameraScanFood => 'مسح الطعام';

  @override
  String get cameraScanFoodDesc => 'التقط صورة أو اختر من المعرض';

  @override
  String get cameraScanBarcode => 'الباركود';

  @override
  String get cameraScanBarcodeDesc => 'امسح الباركود الخاص بالمنتج';

  @override
  String get cameraScanLabel => 'ملصق التغذية';

  @override
  String get cameraScanLabelDesc => 'التقط صورة للملصق';

  @override
  String get cameraManualEntry => 'إدخال يدوي';

  @override
  String get cameraManualEntryDesc => 'أدخل القيم الغذائية';

  @override
  String get cameraScanFridge => 'مسح الثلاجة';

  @override
  String get cameraScanFridgeDesc => 'اكتشف وصفات من المكونات المتاحة';

  @override
  String get manualEntryTitle => 'إضافة يدوية';

  @override
  String get manualEntryFoodName => 'اسم الطعام';

  @override
  String get manualEntryFoodNameHint => 'مثال: صدر دجاج';

  @override
  String get manualEntryEstimate => 'تقدير بالذكاء الاصطناعي';

  @override
  String get manualEntryEstimating => 'جاري تقدير القيم...';

  @override
  String get manualEntryEstimated => 'قيم مقدّرة بالذكاء الاصطناعي';

  @override
  String get manualEntryOrManual => 'أو أدخل يدوياً';

  @override
  String get manualEntryCalories => 'السعرات الحرارية (kcal)';

  @override
  String get manualEntryProtein => 'البروتين (غ)';

  @override
  String get manualEntryCarbs => 'الكربوهيدرات (غ)';

  @override
  String get manualEntryFat => 'الدهون (غ)';

  @override
  String get manualEntryQuantity => 'الكمية';

  @override
  String get manualEntryQuantityHint => 'مثال: 200غ، قطعة واحدة';

  @override
  String get manualEntryAdd => 'أضف إلى المفكرة';

  @override
  String get manualEntrySuccess => 'تمت إضافة الطعام بنجاح!';

  @override
  String get manualEntryRequiredField => 'حقل مطلوب';

  @override
  String get manualEntryInvalidNumber => 'أدخل رقمًا صحيحًا';

  @override
  String get manualEntryNegativeError => 'لا يمكن أن يكون سالبًا';

  @override
  String get manualEntryHighCalorieWarning => 'أكثر من 2000 سعرة حرارية للوجبة';

  @override
  String get wellnessScoreStreak => 'التتابع';

  @override
  String get wellnessScoreExercises => 'التمارين';

  @override
  String get wellnessScoreNutrition => 'التغذية';

  @override
  String get wellnessScoreConsistency => 'الانتظام';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points نقاط';
  }

  @override
  String get wellnessProfileError => 'خطأ في تحميل الملف الشخصي.';

  @override
  String get barcodeTitle => 'مسح الباركود';

  @override
  String get barcodePointCamera => 'وجّه الكاميرا نحو الباركود';

  @override
  String get barcodeProductNotFound => 'المنتج غير موجود';

  @override
  String get barcodeProductNotFoundDesc =>
      'هذا المنتج غير موجود في قاعدة البيانات';

  @override
  String get barcodeTryAgain => 'حاول مرة أخرى';

  @override
  String get barcodeAddToJournal => 'أضف إلى المفكرة';

  @override
  String get barcodeNutritionPer100g => 'القيم الغذائية لكل 100غ';

  @override
  String get barcodeServingSize => 'حجم الحصة';

  @override
  String get barcodeNoNutrition => 'المعلومات الغذائية غير متوفرة';

  @override
  String get barcodeProductAdded => 'تمت إضافة المنتج بنجاح!';

  @override
  String get barcodeServings => 'حصص';

  @override
  String get labelScanTitle => 'مسح الملصق';

  @override
  String get labelScanDesc => 'التقط صورة لملصق التغذية';

  @override
  String get labelAnalyzing => 'جارٍ قراءة ملصق التغذية...';

  @override
  String get fridgeScanTitle => 'مسح الثلاجة';

  @override
  String get fridgeScanDesc => 'التقط صورة لمحتويات ثلاجتك';

  @override
  String get fridgeAnalyzing => 'جارٍ تحليل محتويات الثلاجة...';

  @override
  String get fridgeIdentifying => 'جارٍ تحديد المكونات...';

  @override
  String get fridgeFindingRecipes => 'جارٍ البحث عن وصفات مناسبة...';

  @override
  String get fridgeIngredientsFound => 'المكونات المكتشفة';

  @override
  String get fridgeSuggestedRecipes => 'وصفات مقترحة';

  @override
  String get fridgeNoRecipesFound => 'لم يتم العثور على وصفات مناسبة';

  @override
  String get fridgeCookThis => 'اطبخ هذا';

  @override
  String fridgeServings(int count) {
    return '$count حصص';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count دقيقة';
  }

  @override
  String get languageSelectionTitle => 'اختر اللغة';

  @override
  String get languageSelectionContinue => 'متابعة';

  @override
  String get recipeCatBreakfast => 'فطور';

  @override
  String get recipeCatLunch => 'غداء';

  @override
  String get recipeCatDinner => 'عشاء';

  @override
  String get recipeCatSnack => 'وجبة خفيفة';

  @override
  String get recipeByAuthor => 'بواسطة';

  @override
  String get recipeDetailError => 'خطأ';

  @override
  String get recipeTitle_local_1 => 'أومليت بالخضار';

  @override
  String get recipeCat_local_1 => 'فطور';

  @override
  String get recipeIng_local_1_0 => 'بيض';

  @override
  String get recipeIngQty_local_1_0 => '3 حبات';

  @override
  String get recipeIng_local_1_1 => 'فلفل أحمر';

  @override
  String get recipeIngQty_local_1_1 => '½ حبة';

  @override
  String get recipeIng_local_1_2 => 'طماطم كرزية';

  @override
  String get recipeIngQty_local_1_2 => '5 حبات';

  @override
  String get recipeIng_local_1_3 => 'بصل أخضر';

  @override
  String get recipeIngQty_local_1_3 => '2 عود';

  @override
  String get recipeIng_local_1_4 => 'جبنة فيتا';

  @override
  String get recipeIngQty_local_1_4 => '30غ';

  @override
  String get recipeIng_local_1_5 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_1_5 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_1_6 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_1_6 => 'حسب الذوق';

  @override
  String get recipeStep_local_1_0 => 'اخفقي البيض في وعاء مع رشة ملح وفلفل.';

  @override
  String get recipeStep_local_1_1 =>
      'قطعي الفلفل والطماطم الكرزية إلى مكعبات صغيرة، والبصل الأخضر شرائح رفيعة.';

  @override
  String get recipeStep_local_1_2 =>
      'سخني الزيت في مقلاة غير لاصقة على نار متوسطة.';

  @override
  String get recipeStep_local_1_3 =>
      'اسكبي البيض المخفوق واتركيه يتماسك لمدة 1-2 دقيقة.';

  @override
  String get recipeStep_local_1_4 =>
      'أضيفي الخضار وجبنة الفيتا المفتتة، اطوي الأومليت واطهيه 2 دقيقة إضافية.';

  @override
  String get recipeTitle_local_2 => 'صدر دجاج مشوي';

  @override
  String get recipeCat_local_2 => 'غداء';

  @override
  String get recipeIng_local_2_0 => 'صدر دجاج';

  @override
  String get recipeIngQty_local_2_0 => '200غ';

  @override
  String get recipeIng_local_2_1 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_2_1 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_2_2 => 'ثوم';

  @override
  String get recipeIngQty_local_2_2 => '2 فص';

  @override
  String get recipeIng_local_2_3 => 'ليمون';

  @override
  String get recipeIngQty_local_2_3 => '½ حبة';

  @override
  String get recipeIng_local_2_4 => 'أوريغانو مجفف';

  @override
  String get recipeIngQty_local_2_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_2_5 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_2_5 => 'حسب الذوق';

  @override
  String get recipeIng_local_2_6 => 'سلطة خضراء';

  @override
  String get recipeIngQty_local_2_6 => 'للتقديم';

  @override
  String get recipeStep_local_2_0 =>
      'تبلي صدر الدجاج بالزيت والثوم المهروس وعصير الليمون والأوريغانو والملح والفلفل لمدة 10 دقائق.';

  @override
  String get recipeStep_local_2_1 => 'سخني الشواية على نار عالية.';

  @override
  String get recipeStep_local_2_2 =>
      'اشوي الدجاج 5-6 دقائق من كل جانب حتى تظهر علامات شواء ذهبية.';

  @override
  String get recipeStep_local_2_3 => 'اتركي اللحم يرتاح 3 دقائق قبل التقطيع.';

  @override
  String get recipeStep_local_2_4 =>
      'قدميه مقطعاً على فراش من السلطة الخضراء مع شريحة ليمون.';

  @override
  String get recipeTitle_local_3 => 'شوفان ليلي';

  @override
  String get recipeCat_local_3 => 'فطور';

  @override
  String get recipeIng_local_3_0 => 'شوفان';

  @override
  String get recipeIngQty_local_3_0 => '60غ';

  @override
  String get recipeIng_local_3_1 => 'حليب لوز';

  @override
  String get recipeIngQty_local_3_1 => '150مل';

  @override
  String get recipeIng_local_3_2 => 'زبادي يوناني';

  @override
  String get recipeIngQty_local_3_2 => '50غ';

  @override
  String get recipeIng_local_3_3 => 'بذور شيا';

  @override
  String get recipeIngQty_local_3_3 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_3_4 => 'عسل';

  @override
  String get recipeIngQty_local_3_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_3_5 => 'توت مشكل';

  @override
  String get recipeIngQty_local_3_5 => '50غ';

  @override
  String get recipeIng_local_3_6 => 'موز';

  @override
  String get recipeIngQty_local_3_6 => '½ حبة';

  @override
  String get recipeStep_local_3_0 =>
      'اخلطي الشوفان وحليب اللوز والزبادي وبذور الشيا في برطمان.';

  @override
  String get recipeStep_local_3_1 => 'أضيفي العسل وقلبي جيداً.';

  @override
  String get recipeStep_local_3_2 =>
      'غطي وضعي في الثلاجة طوال الليل (6 ساعات على الأقل).';

  @override
  String get recipeStep_local_3_3 =>
      'في الصباح، أضيفي شرائح الموز والتوت المشكل.';

  @override
  String get recipeTitle_local_4 => 'سموذي بول';

  @override
  String get recipeCat_local_4 => 'فطور';

  @override
  String get recipeIng_local_4_0 => 'موز مجمد';

  @override
  String get recipeIngQty_local_4_0 => '1 حبة';

  @override
  String get recipeIng_local_4_1 => 'توت مشكل مجمد';

  @override
  String get recipeIngQty_local_4_1 => '100غ';

  @override
  String get recipeIng_local_4_2 => 'حليب جوز الهند';

  @override
  String get recipeIngQty_local_4_2 => '80مل';

  @override
  String get recipeIng_local_4_3 => 'غرانولا';

  @override
  String get recipeIngQty_local_4_3 => '30غ';

  @override
  String get recipeIng_local_4_4 => 'بذور كتان';

  @override
  String get recipeIngQty_local_4_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_4_5 => 'كيوي';

  @override
  String get recipeIngQty_local_4_5 => '½ حبة';

  @override
  String get recipeStep_local_4_0 =>
      'اخلطي الموز المجمد والتوت وحليب جوز الهند حتى تحصلي على قوام كريمي سميك.';

  @override
  String get recipeStep_local_4_1 => 'اسكبي المزيج في وعاء.';

  @override
  String get recipeStep_local_4_2 =>
      'زيني بالغرانولا وشرائح الكيوي وبذور الكتان.';

  @override
  String get recipeTitle_local_5 => 'توست أفوكادو';

  @override
  String get recipeCat_local_5 => 'فطور';

  @override
  String get recipeIng_local_5_0 => 'خبز قمح كامل';

  @override
  String get recipeIngQty_local_5_0 => '2 شريحة';

  @override
  String get recipeIng_local_5_1 => 'أفوكادو ناضج';

  @override
  String get recipeIngQty_local_5_1 => '1 حبة';

  @override
  String get recipeIng_local_5_2 => 'ليمون';

  @override
  String get recipeIngQty_local_5_2 => 'بضع قطرات';

  @override
  String get recipeIng_local_5_3 => 'طماطم كرزية';

  @override
  String get recipeIngQty_local_5_3 => '4 حبات';

  @override
  String get recipeIng_local_5_4 => 'رقائق فلفل حار';

  @override
  String get recipeIngQty_local_5_4 => 'اختياري';

  @override
  String get recipeIng_local_5_5 => 'ملح بحري';

  @override
  String get recipeIngQty_local_5_5 => 'رشة';

  @override
  String get recipeStep_local_5_0 => 'حمصي شرائح الخبز حتى تصبح مقرمشة.';

  @override
  String get recipeStep_local_5_1 =>
      'قشري الأفوكادو واهرسيه بالشوكة، أضيفي عصير الليمون والملح.';

  @override
  String get recipeStep_local_5_2 => 'افردي معجون الأفوكادو على الخبز المحمص.';

  @override
  String get recipeStep_local_5_3 =>
      'زيني بنصف حبات الطماطم الكرزية ورقائق الفلفل الحار.';

  @override
  String get recipeTitle_local_6 => 'سلطة يونانية';

  @override
  String get recipeCat_local_6 => 'غداء';

  @override
  String get recipeIng_local_6_0 => 'خيار';

  @override
  String get recipeIngQty_local_6_0 => '1 حبة';

  @override
  String get recipeIng_local_6_1 => 'طماطم';

  @override
  String get recipeIngQty_local_6_1 => '2 حبة';

  @override
  String get recipeIng_local_6_2 => 'فلفل أخضر';

  @override
  String get recipeIngQty_local_6_2 => '1 حبة';

  @override
  String get recipeIng_local_6_3 => 'بصل أحمر';

  @override
  String get recipeIngQty_local_6_3 => '½ حبة';

  @override
  String get recipeIng_local_6_4 => 'زيتون كالاماتا';

  @override
  String get recipeIngQty_local_6_4 => '50غ';

  @override
  String get recipeIng_local_6_5 => 'جبنة فيتا';

  @override
  String get recipeIngQty_local_6_5 => '80غ';

  @override
  String get recipeIng_local_6_6 => 'زيت زيتون بكر';

  @override
  String get recipeIngQty_local_6_6 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_6_7 => 'أوريغانو مجفف';

  @override
  String get recipeIngQty_local_6_7 => '½ ملعقة صغيرة';

  @override
  String get recipeStep_local_6_0 =>
      'قطعي الخيار والطماطم والفلفل إلى قطع كبيرة.';

  @override
  String get recipeStep_local_6_1 =>
      'قطعي البصل الأحمر إلى شرائح رفيعة نصف دائرية.';

  @override
  String get recipeStep_local_6_2 =>
      'اخلطي الخضار في وعاء كبير وأضيفي الزيتون.';

  @override
  String get recipeStep_local_6_3 =>
      'ضعي جبنة الفيتا فوقها (قطعة كاملة أو مفتتة).';

  @override
  String get recipeStep_local_6_4 => 'رشي زيت الزيتون وانثري الأوريغانو.';

  @override
  String get recipeTitle_local_7 => 'معكرونة بالتونة';

  @override
  String get recipeCat_local_7 => 'عشاء';

  @override
  String get recipeIng_local_7_0 => 'بيني قمح كامل';

  @override
  String get recipeIngQty_local_7_0 => '100غ';

  @override
  String get recipeIng_local_7_1 => 'تونة معلبة بالماء';

  @override
  String get recipeIngQty_local_7_1 => '1 علبة';

  @override
  String get recipeIng_local_7_2 => 'طماطم كرزية';

  @override
  String get recipeIngQty_local_7_2 => '8 حبات';

  @override
  String get recipeIng_local_7_3 => 'ثوم';

  @override
  String get recipeIngQty_local_7_3 => '2 فص';

  @override
  String get recipeIng_local_7_4 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_7_4 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_7_5 => 'ريحان طازج';

  @override
  String get recipeIngQty_local_7_5 => 'بضع أوراق';

  @override
  String get recipeIng_local_7_6 => 'بارميزان';

  @override
  String get recipeIngQty_local_7_6 => '15غ';

  @override
  String get recipeStep_local_7_0 => 'اطهي المعكرونة حسب التعليمات على العلبة.';

  @override
  String get recipeStep_local_7_1 => 'صفيها واحتفظي بـ 50 مل من ماء الطهي.';

  @override
  String get recipeStep_local_7_2 =>
      'في مقلاة كبيرة، قلبي الثوم في زيت الزيتون لمدة 30 ثانية.';

  @override
  String get recipeStep_local_7_3 =>
      'أضيفي الطماطم الكرزية المقطعة نصفين واطهيها 3-4 دقائق.';

  @override
  String get recipeStep_local_7_4 =>
      'أضيفي التونة المصفاة والمعكرونة المطهية مع قليل من ماء الطهي.';

  @override
  String get recipeTitle_local_8 => 'شوربة طماطم كريمية';

  @override
  String get recipeCat_local_8 => 'غداء';

  @override
  String get recipeIng_local_8_0 => 'طماطم محمصة معلبة';

  @override
  String get recipeIngQty_local_8_0 => '400غ';

  @override
  String get recipeIng_local_8_1 => 'بصل';

  @override
  String get recipeIngQty_local_8_1 => '1 حبة';

  @override
  String get recipeIng_local_8_2 => 'ثوم';

  @override
  String get recipeIngQty_local_8_2 => '3 فصوص';

  @override
  String get recipeIng_local_8_3 => 'مرق خضار';

  @override
  String get recipeIngQty_local_8_3 => '200مل';

  @override
  String get recipeIng_local_8_4 => 'كريمة طبخ';

  @override
  String get recipeIngQty_local_8_4 => '50مل';

  @override
  String get recipeIng_local_8_5 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_8_5 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_8_6 => 'ريحان مجفف';

  @override
  String get recipeIngQty_local_8_6 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_8_7 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_8_7 => 'حسب الذوق';

  @override
  String get recipeStep_local_8_0 =>
      'قلبي البصل المفروم والثوم في زيت الزيتون لمدة 3-4 دقائق.';

  @override
  String get recipeStep_local_8_1 => 'أضيفي الطماطم المعلبة والمرق والريحان.';

  @override
  String get recipeStep_local_8_2 => 'اتركيها تغلي على نار هادئة 15 دقيقة.';

  @override
  String get recipeStep_local_8_3 =>
      'اخلطي الكل بالخلاط اليدوي حتى تصبح ناعمة.';

  @override
  String get recipeStep_local_8_4 =>
      'أضيفي الكريمة وقلبي، تبلي بالملح والفلفل.';

  @override
  String get recipeTitle_local_9 => 'سلمون مشوي';

  @override
  String get recipeCat_local_9 => 'عشاء';

  @override
  String get recipeIng_local_9_0 => 'فيليه سلمون';

  @override
  String get recipeIngQty_local_9_0 => '180غ';

  @override
  String get recipeIng_local_9_1 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_9_1 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_9_2 => 'ليمون';

  @override
  String get recipeIngQty_local_9_2 => '1 حبة';

  @override
  String get recipeIng_local_9_3 => 'شبت طازج';

  @override
  String get recipeIngQty_local_9_3 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_9_4 => 'هليون';

  @override
  String get recipeIngQty_local_9_4 => '100غ';

  @override
  String get recipeIng_local_9_5 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_9_5 => 'حسب الذوق';

  @override
  String get recipeStep_local_9_0 =>
      'تبلي فيليه السلمون بالملح والفلفل وعصير الليمون.';

  @override
  String get recipeStep_local_9_1 => 'سخني الشواية على نار عالية.';

  @override
  String get recipeStep_local_9_2 => 'ادهني السلمون بزيت الزيتون.';

  @override
  String get recipeStep_local_9_3 =>
      'اشوي السلمون بالجلد للأسفل 4 دقائق، ثم اقلبيه واطهيه 3 دقائق أخرى.';

  @override
  String get recipeStep_local_9_4 =>
      'في نفس الوقت، اشوي الهليون المدهون بالزيت 3-4 دقائق.';

  @override
  String get recipeTitle_local_10 => 'سلطة سيزر';

  @override
  String get recipeCat_local_10 => 'غداء';

  @override
  String get recipeIng_local_10_0 => 'خس روماني';

  @override
  String get recipeIngQty_local_10_0 => '1 رأس كبير';

  @override
  String get recipeIng_local_10_1 => 'صدر دجاج مشوي';

  @override
  String get recipeIngQty_local_10_1 => '120غ';

  @override
  String get recipeIng_local_10_2 => 'بارميزان';

  @override
  String get recipeIngQty_local_10_2 => '30غ';

  @override
  String get recipeIng_local_10_3 => 'خبز محمص';

  @override
  String get recipeIngQty_local_10_3 => '30غ';

  @override
  String get recipeIng_local_10_4 => 'صلصة سيزر';

  @override
  String get recipeIngQty_local_10_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_10_5 => 'ليمون';

  @override
  String get recipeIngQty_local_10_5 => 'بضع قطرات';

  @override
  String get recipeStep_local_10_0 =>
      'اغسلي الخس الروماني وقطعيه إلى قطع كبيرة.';

  @override
  String get recipeStep_local_10_1 => 'قطعي صدر الدجاج المطهي إلى شرائح رفيعة.';

  @override
  String get recipeStep_local_10_2 => 'قلبي الخس مع صلصة سيزر.';

  @override
  String get recipeStep_local_10_3 =>
      'ضعي الدجاج والخبز المحمص والبارميزان المبشور فوقها.';

  @override
  String get recipeStep_local_10_4 => 'رشي بضع قطرات ليمون وقدميها فوراً.';

  @override
  String get recipeTitle_local_11 => 'بولنتا بالجبن';

  @override
  String get recipeCat_local_11 => 'عشاء';

  @override
  String get recipeIng_local_11_0 => 'دقيق ذرة';

  @override
  String get recipeIngQty_local_11_0 => '100غ';

  @override
  String get recipeIng_local_11_1 => 'ماء';

  @override
  String get recipeIngQty_local_11_1 => '400مل';

  @override
  String get recipeIng_local_11_2 => 'جبنة تيليميا';

  @override
  String get recipeIngQty_local_11_2 => '80غ';

  @override
  String get recipeIng_local_11_3 => 'كريمة حامضة';

  @override
  String get recipeIngQty_local_11_3 => '50غ';

  @override
  String get recipeIng_local_11_4 => 'زبدة';

  @override
  String get recipeIngQty_local_11_4 => '15غ';

  @override
  String get recipeIng_local_11_5 => 'ملح';

  @override
  String get recipeIngQty_local_11_5 => '½ ملعقة صغيرة';

  @override
  String get recipeStep_local_11_0 => 'أغلي الماء المملح في قدر.';

  @override
  String get recipeStep_local_11_1 =>
      'عند الغليان، أضيفي دقيق الذرة تدريجياً مع التحريك المستمر.';

  @override
  String get recipeStep_local_11_2 =>
      'اطهي على نار هادئة 20 دقيقة مع التحريك من حين لآخر.';

  @override
  String get recipeStep_local_11_3 =>
      'قدمي البولنتا الساخنة مع الجبنة المفتتة والكريمة الحامضة وقطعة زبدة.';

  @override
  String get recipeTitle_local_12 => 'بوذا بول';

  @override
  String get recipeCat_local_12 => 'غداء';

  @override
  String get recipeIng_local_12_0 => 'أرز بني';

  @override
  String get recipeIngQty_local_12_0 => '80غ (جاف)';

  @override
  String get recipeIng_local_12_1 => 'حمص معلب';

  @override
  String get recipeIngQty_local_12_1 => '100غ';

  @override
  String get recipeIng_local_12_2 => 'أفوكادو';

  @override
  String get recipeIngQty_local_12_2 => '½ حبة';

  @override
  String get recipeIng_local_12_3 => 'إدامامي';

  @override
  String get recipeIngQty_local_12_3 => '50غ';

  @override
  String get recipeIng_local_12_4 => 'جزر';

  @override
  String get recipeIngQty_local_12_4 => '1 حبة';

  @override
  String get recipeIng_local_12_5 => 'ملفوف أحمر';

  @override
  String get recipeIngQty_local_12_5 => '50غ';

  @override
  String get recipeIng_local_12_6 => 'صلصة طحينة';

  @override
  String get recipeIngQty_local_12_6 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_12_7 => 'سمسم';

  @override
  String get recipeIngQty_local_12_7 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_12_0 => 'اطهي الأرز البني حسب التعليمات.';

  @override
  String get recipeStep_local_12_1 =>
      'ابشري الجزر وقطعي الملفوف الأحمر شرائح رفيعة.';

  @override
  String get recipeStep_local_12_2 => 'قطعي الأفوكادو شرائح.';

  @override
  String get recipeStep_local_12_3 =>
      'سخني الحمص في مقلاة مع رشة بابريكا وملح لمدة 3 دقائق.';

  @override
  String get recipeStep_local_12_4 =>
      'رتبي الكل في وعاء: أرز، حمص، أفوكادو، إدامامي، جزر، ملفوف.';

  @override
  String get recipeTitle_local_13 => 'بانكيك بروتين';

  @override
  String get recipeCat_local_13 => 'فطور';

  @override
  String get recipeIng_local_13_0 => 'موز ناضج';

  @override
  String get recipeIngQty_local_13_0 => '1 حبة';

  @override
  String get recipeIng_local_13_1 => 'بيض';

  @override
  String get recipeIngQty_local_13_1 => '2 حبة';

  @override
  String get recipeIng_local_13_2 => 'بروتين مصل اللبن فانيلا';

  @override
  String get recipeIngQty_local_13_2 => '30غ';

  @override
  String get recipeIng_local_13_3 => 'شوفان';

  @override
  String get recipeIngQty_local_13_3 => '30غ';

  @override
  String get recipeIng_local_13_4 => 'بيكربونات الصودا';

  @override
  String get recipeIngQty_local_13_4 => 'رشة';

  @override
  String get recipeIng_local_13_5 => 'توت مشكل';

  @override
  String get recipeIngQty_local_13_5 => 'للتزيين';

  @override
  String get recipeIng_local_13_6 => 'شراب القيقب';

  @override
  String get recipeIngQty_local_13_6 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_13_0 =>
      'اخلطي الموز والبيض والبروتين والشوفان وبيكربونات الصودا حتى تحصلي على عجينة ناعمة.';

  @override
  String get recipeStep_local_13_1 =>
      'سخني مقلاة غير لاصقة على نار متوسطة-هادئة.';

  @override
  String get recipeStep_local_13_2 =>
      'اسكبي حوالي 2 ملعقة كبيرة من العجينة لكل بانكيك.';

  @override
  String get recipeStep_local_13_3 =>
      'اطهي 2 دقيقة من جانب (حتى تظهر فقاعات)، ثم اقلبيه لدقيقة واحدة.';

  @override
  String get recipeStep_local_13_4 =>
      'قدميها مكدسة مع التوت المشكل وقليل من شراب القيقب.';

  @override
  String get recipeTitle_local_14 => 'راب دجاج';

  @override
  String get recipeCat_local_14 => 'غداء';

  @override
  String get recipeIng_local_14_0 => 'تورتيلا قمح كامل';

  @override
  String get recipeIngQty_local_14_0 => '1 كبيرة';

  @override
  String get recipeIng_local_14_1 => 'صدر دجاج مطهي';

  @override
  String get recipeIngQty_local_14_1 => '120غ';

  @override
  String get recipeIng_local_14_2 => 'خس آيسبرغ';

  @override
  String get recipeIngQty_local_14_2 => '2 ورقة';

  @override
  String get recipeIng_local_14_3 => 'طماطم';

  @override
  String get recipeIngQty_local_14_3 => '½ حبة';

  @override
  String get recipeIng_local_14_4 => 'زبادي يوناني';

  @override
  String get recipeIngQty_local_14_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_14_5 => 'خردل ديجون';

  @override
  String get recipeIngQty_local_14_5 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_14_6 => 'ذرة حلوة';

  @override
  String get recipeIngQty_local_14_6 => '30غ';

  @override
  String get recipeStep_local_14_0 => 'اخلطي الزبادي مع الخردل لتحضير الصلصة.';

  @override
  String get recipeStep_local_14_1 => 'افردي الصلصة على التورتيلا.';

  @override
  String get recipeStep_local_14_2 =>
      'أضيفي الخس الممزق والدجاج المقطع والطماطم والذرة.';

  @override
  String get recipeStep_local_14_3 =>
      'لفي التورتيلا بإحكام مع طي الأطراف أولاً.';

  @override
  String get recipeStep_local_14_4 => 'قطعيها قطرياً إلى نصفين وقدميها.';

  @override
  String get recipeTitle_local_15 => 'طبق كينوا';

  @override
  String get recipeCat_local_15 => 'عشاء';

  @override
  String get recipeIng_local_15_0 => 'كينوا';

  @override
  String get recipeIngQty_local_15_0 => '80غ (جافة)';

  @override
  String get recipeIng_local_15_1 => 'بطاطا حلوة';

  @override
  String get recipeIngQty_local_15_1 => '1 متوسطة';

  @override
  String get recipeIng_local_15_2 => 'سبانخ طازجة';

  @override
  String get recipeIngQty_local_15_2 => '50غ';

  @override
  String get recipeIng_local_15_3 => 'حمص معلب';

  @override
  String get recipeIngQty_local_15_3 => '80غ';

  @override
  String get recipeIng_local_15_4 => 'طماطم مجففة';

  @override
  String get recipeIngQty_local_15_4 => '30غ';

  @override
  String get recipeIng_local_15_5 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_15_5 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_15_6 => 'ليمون';

  @override
  String get recipeIngQty_local_15_6 => '½ حبة';

  @override
  String get recipeIng_local_15_7 => 'بذور يقطين';

  @override
  String get recipeIngQty_local_15_7 => '1 ملعقة كبيرة';

  @override
  String get recipeStep_local_15_0 =>
      'اطهي الكينوا حسب التعليمات (عادة 15 دقيقة في ضعف كمية الماء).';

  @override
  String get recipeStep_local_15_1 =>
      'قطعي البطاطا الحلوة مكعبات واخبزيها على 200°C لمدة 15 دقيقة مع قليل من الزيت.';

  @override
  String get recipeStep_local_15_2 => 'سخني الحمص في مقلاة مع رشة بابريكا.';

  @override
  String get recipeStep_local_15_3 =>
      'رتبي في وعاء: كينوا، بطاطا حلوة، سبانخ، حمص، طماطم مجففة.';

  @override
  String get recipeStep_local_15_4 =>
      'رشي زيت الزيتون وعصير الليمون، انثري بذور اليقطين.';

  @override
  String get profileBmi => 'مؤشر كتلة الجسم';

  @override
  String get profileBmiSubtitle => 'مؤشر كتلة الجسم';

  @override
  String get profileBmiUnderweight => 'نقص الوزن';

  @override
  String get profileBmiNormal => 'طبيعي';

  @override
  String get profileBmiOverweight => 'وزن زائد';

  @override
  String get profileBmiObese => 'سمنة';

  @override
  String get homeLongevityScore => 'نقاط طول العمر';

  @override
  String homeBiologicalAge(int age) {
    return 'جسمك بعمر $age سنة';
  }

  @override
  String get homeLongevityMotivationHigh => 'ممتاز! استمر على هذا النحو!';

  @override
  String get homeLongevityMotivationMedium => 'تقدم جيد، واصل!';

  @override
  String get homeLongevityMotivationLow => 'كل خطوة مهمة!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'أنت تضيف $years سنوات إلى حياتك';
  }

  @override
  String homeStreakDays(int count) {
    return '$count أيام';
  }

  @override
  String get profileBadge200Meals => '200 وجبة';

  @override
  String get profileBadge365Days => '365 يوماً';

  @override
  String get profileBadgeHealthyBmi => 'مؤشر كتلة جسم صحي';

  @override
  String get wellnessAiGuidance => 'إرشادات مخصصة';

  @override
  String get aiGuidanceLowCalories =>
      'لم تأكل ما يكفي اليوم. لا تنسَ تغذية جسمك!';

  @override
  String get aiGuidanceHighCalories => 'تجاوزت الهدف قليلاً. غداً يوم جديد!';

  @override
  String get aiGuidanceGoodCalories =>
      'ممتاز! أنت على المسار الصحيح مع السعرات الحرارية اليوم.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count أيام متتالية! عاداتك تبني طول العمر.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'اكتملت جميع التمارين! نقاط طول العمر في ارتفاع.';

  @override
  String get aiGuidanceExerciseReminder =>
      'لا يزال لديك تمارين لإكمالها اليوم. كل حركة مهمة!';

  @override
  String get aiGuidanceHydration => 'لا تنسَ الماء! الترطيب هو مفتاح الطاقة.';

  @override
  String get aiGuidanceWalk =>
      'المشي 15 دقيقة بعد الأكل يخفض سكر الدم بنسبة 30%.';

  @override
  String get authEmailLabel => 'البريد الإلكتروني';

  @override
  String get authPasswordLabel => 'كلمة المرور';

  @override
  String get languageSelectionSubtitle => 'يمكنك تغيير هذا لاحقًا في الإعدادات';

  @override
  String get offlineBanner => 'لا يوجد اتصال بالإنترنت';

  @override
  String get onboardingDietaryTitle => 'تفضيلات غذائية؟';

  @override
  String get onboardingDietarySubtitle => 'سنخصص الوصفات والنصائح لك';

  @override
  String get onboardingDietaryNone => 'بدون قيود';

  @override
  String get onboardingDietaryVegetarian => 'نباتي';

  @override
  String get onboardingDietaryVegan => 'نباتي صرف';

  @override
  String get onboardingDietaryPescatarian => 'بسكاتاري';

  @override
  String get onboardingDietaryKeto => 'كيتو';

  @override
  String get onboardingDietaryPaleo => 'باليو';

  @override
  String get onboardingWaterTitle => 'هدف الماء اليومي';

  @override
  String get onboardingWaterSubtitle => 'كم كوب ماء في اليوم؟';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count أكواب';
  }

  @override
  String get onboardingMealsTitle => 'الوجبات في اليوم';

  @override
  String get onboardingMealsSubtitle => 'كم وجبة تأكل عادة؟';

  @override
  String onboardingMealsCount(int count) {
    return '$count وجبات';
  }

  @override
  String get onboardingNotifTitle => 'ابقَ على المسار';

  @override
  String get onboardingNotifSubtitle =>
      'احصل على تذكيرات لطيفة للوجبات والماء والتمارين';

  @override
  String get onboardingNotifEnable => 'تفعيل الإشعارات';

  @override
  String get onboardingNotifSkip => 'ربما لاحقًا';

  @override
  String get recipeTitle_local_16 => 'لفائف الملفوف المحشية';

  @override
  String get recipeCat_local_16 => 'عشاء';

  @override
  String get recipeIng_local_16_0 => 'أوراق ملفوف مخلل';

  @override
  String get recipeIngQty_local_16_0 => '8 حبات';

  @override
  String get recipeIng_local_16_1 => 'لحم مفروم مشكل';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'أرز';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'بصل';

  @override
  String get recipeIngQty_local_16_3 => '1 حبة';

  @override
  String get recipeIng_local_16_4 => 'صلصة طماطم مركزة';

  @override
  String get recipeIngQty_local_16_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_16_5 => 'كريمة حامضة';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_16_6 => 'حسب الذوق';

  @override
  String get recipeStep_local_16_0 =>
      'حضري الحشوة بخلط اللحم المفروم مع الأرز المطبوخ والبصل المفروم ناعمًا والملح والفلفل.';

  @override
  String get recipeStep_local_16_1 =>
      'ضعي ملعقة من الحشوة على كل ورقة ملفوف ولفيها بإحكام مع طي الأطراف.';

  @override
  String get recipeStep_local_16_2 =>
      'رتبي اللفائف في قدر ثقيل وأضيفي صلصة الطماطم الممزوجة بالماء بين الطبقات.';

  @override
  String get recipeStep_local_16_3 =>
      'غطي واطهي على نار هادئة لمدة ساعتين مع مراقبة مستوى السائل.';

  @override
  String get recipeStep_local_16_4 => 'قدميها ساخنة مع الكريمة الحامضة فوقها.';

  @override
  String get recipeTitle_local_17 => 'شوربة الكرشة';

  @override
  String get recipeCat_local_17 => 'غداء';

  @override
  String get recipeIng_local_17_0 => 'كرشة بقر';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'بصل';

  @override
  String get recipeIngQty_local_17_1 => '1 حبة';

  @override
  String get recipeIng_local_17_2 => 'جزر';

  @override
  String get recipeIngQty_local_17_2 => '1 حبة';

  @override
  String get recipeIng_local_17_3 => 'ثوم';

  @override
  String get recipeIngQty_local_17_3 => '4 فصوص';

  @override
  String get recipeIng_local_17_4 => 'كريمة حامضة';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'صفار بيض';

  @override
  String get recipeIngQty_local_17_5 => '2 حبة';

  @override
  String get recipeIng_local_17_6 => 'خل';

  @override
  String get recipeIngQty_local_17_6 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_17_7 => 'فلفل حار';

  @override
  String get recipeIngQty_local_17_7 => 'حسب الذوق';

  @override
  String get recipeStep_local_17_0 =>
      'اسلقي الكرشة المنظفة في ماء مملح لمدة 2-3 ساعات حتى تصبح طرية.';

  @override
  String get recipeStep_local_17_1 => 'قطعي الكرشة المطهية إلى شرائح رفيعة.';

  @override
  String get recipeStep_local_17_2 =>
      'قلبي البصل المفروم والجزر المبشور، ثم أضيفيهما إلى مرق الكرشة.';

  @override
  String get recipeStep_local_17_3 =>
      'اتركيها تغلي 15 دقيقة، ثم أضيفي شرائح الكرشة.';

  @override
  String get recipeStep_local_17_4 =>
      'اخلطي صفار البيض مع الكريمة الحامضة والخل، أضيفي قليلًا من المرق الساخن لتدفئتها، ثم اسكبيها في الشوربة.';

  @override
  String get recipeStep_local_17_5 =>
      'قدميها ساخنة مع الفلفل الحار والخل الإضافي على الجانب.';

  @override
  String get recipeTitle_local_18 => 'فلفل محشي';

  @override
  String get recipeCat_local_18 => 'عشاء';

  @override
  String get recipeIng_local_18_0 => 'فلفل رومي';

  @override
  String get recipeIngQty_local_18_0 => '4 حبات';

  @override
  String get recipeIng_local_18_1 => 'لحم خنزير وبقر مفروم مشكل';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'أرز';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'بصل';

  @override
  String get recipeIngQty_local_18_3 => '1 حبة';

  @override
  String get recipeIng_local_18_4 => 'طماطم معلبة';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'كريمة حامضة';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'بقدونس طازج';

  @override
  String get recipeIngQty_local_18_6 => 'حفنة';

  @override
  String get recipeStep_local_18_0 => 'أفرغي الفلفل من البذور والأغشية.';

  @override
  String get recipeStep_local_18_1 =>
      'اخلطي اللحم المفروم مع الأرز المطبوخ والبصل المفروم والبقدونس المفروم والملح والفلفل.';

  @override
  String get recipeStep_local_18_2 =>
      'احشي كل حبة فلفل بالحشوة وضعيها منتصبة في قدر.';

  @override
  String get recipeStep_local_18_3 =>
      'اسكبي الطماطم المعلبة فوق الفلفل، أضيفي الماء حتى النصف، واطهي لمدة 45 دقيقة.';

  @override
  String get recipeStep_local_18_4 => 'قدميها مع الكريمة الحامضة فوقها.';

  @override
  String get recipeTitle_local_19 => 'كرات الطاقة';

  @override
  String get recipeCat_local_19 => 'وجبة خفيفة';

  @override
  String get recipeIng_local_19_0 => 'شوفان';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'زبدة فول سوداني';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'عسل';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'رقائق شوكولاتة داكنة';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'بذور شيا';

  @override
  String get recipeIngQty_local_19_4 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_19_5 => 'جوز هند مبشور';

  @override
  String get recipeIngQty_local_19_5 => 'للتغليف';

  @override
  String get recipeStep_local_19_0 =>
      'اخلطي الشوفان وزبدة الفول السوداني والعسل ورقائق الشوكولاتة وبذور الشيا في وعاء.';

  @override
  String get recipeStep_local_19_1 =>
      'ضعي الخليط في الثلاجة لمدة 15 دقيقة حتى يتماسك.';

  @override
  String get recipeStep_local_19_2 => 'شكلي كرات بحجم اللقمة بيدين مبللتين.';

  @override
  String get recipeStep_local_19_3 =>
      'غلفي كل كرة بجوز الهند المبشور وضعيها في الثلاجة لمدة 30 دقيقة على الأقل.';

  @override
  String get recipeTitle_local_20 => 'طبق سلمون تيرياكي';

  @override
  String get recipeCat_local_20 => 'عشاء';

  @override
  String get recipeIng_local_20_0 => 'فيليه سلمون';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'صلصة صويا';

  @override
  String get recipeIngQty_local_20_1 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_20_2 => 'عسل';

  @override
  String get recipeIngQty_local_20_2 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_20_3 => 'زيت سمسم';

  @override
  String get recipeIngQty_local_20_3 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_20_4 => 'بروكلي مطهو بالبخار';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'أرز ياسمين';

  @override
  String get recipeIngQty_local_20_5 => '100 g جاف';

  @override
  String get recipeIng_local_20_6 => 'سمسم';

  @override
  String get recipeIngQty_local_20_6 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_20_0 =>
      'اخلطي صلصة الصويا والعسل وزيت السمسم لتحضير صلصة التيرياكي.';

  @override
  String get recipeStep_local_20_1 =>
      'تبلي السلمون في نصف الصلصة لمدة 10 دقائق.';

  @override
  String get recipeStep_local_20_2 =>
      'اطهي الأرز حسب التعليمات، واطهي البروكلي بالبخار.';

  @override
  String get recipeStep_local_20_3 =>
      'اقلي السلمون في المقلاة 3-4 دقائق من كل جانب مع دهنه بالصلصة المتبقية.';

  @override
  String get recipeStep_local_20_4 =>
      'قدميه في وعاء مع الأرز والبروكلي ورشة سمسم.';

  @override
  String get recipeTitle_local_21 => 'غازباتشو';

  @override
  String get recipeCat_local_21 => 'غداء';

  @override
  String get recipeIng_local_21_0 => 'طماطم ناضجة';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'خيار';

  @override
  String get recipeIngQty_local_21_1 => '1 حبة';

  @override
  String get recipeIng_local_21_2 => 'فلفل أحمر';

  @override
  String get recipeIngQty_local_21_2 => '1 حبة';

  @override
  String get recipeIng_local_21_3 => 'ثوم';

  @override
  String get recipeIngQty_local_21_3 => '1 فص';

  @override
  String get recipeIng_local_21_4 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_21_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_21_5 => 'خل شيري';

  @override
  String get recipeIngQty_local_21_5 => '1 ملعقة كبيرة';

  @override
  String get recipeStep_local_21_0 =>
      'قطعي الطماطم والخيار والفلفل قطعًا كبيرة.';

  @override
  String get recipeStep_local_21_1 =>
      'اخلطي جميع الخضار مع الثوم وزيت الزيتون والخل حتى تصبح ناعمة.';

  @override
  String get recipeStep_local_21_2 =>
      'تبلي بالملح والفلفل وضعيها في الثلاجة لمدة ساعة على الأقل.';

  @override
  String get recipeStep_local_21_3 =>
      'قدميها باردة مع رشة زيت زيتون وخيار مفروم فوقها.';

  @override
  String get recipeTitle_local_22 => 'ديك رومي مقلي';

  @override
  String get recipeCat_local_22 => 'عشاء';

  @override
  String get recipeIng_local_22_0 => 'صدر ديك رومي';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'فلفل رومي مشكل';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'زهرات بروكلي';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'صلصة صويا';

  @override
  String get recipeIngQty_local_22_3 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_22_4 => 'زنجبيل';

  @override
  String get recipeIngQty_local_22_4 => '1 ملعقة صغيرة مبشور';

  @override
  String get recipeIng_local_22_5 => 'ثوم';

  @override
  String get recipeIngQty_local_22_5 => '2 فص';

  @override
  String get recipeIng_local_22_6 => 'أرز بني';

  @override
  String get recipeIngQty_local_22_6 => '100 g جاف';

  @override
  String get recipeStep_local_22_0 => 'اطهي الأرز البني حسب التعليمات.';

  @override
  String get recipeStep_local_22_1 =>
      'قطعي الديك الرومي شرائح وقلبيه في مقلاة ساخنة 3-4 دقائق.';

  @override
  String get recipeStep_local_22_2 =>
      'أضيفي الفلفل المقطع والبروكلي والثوم المفروم والزنجبيل المبشور واطهي 4 دقائق.';

  @override
  String get recipeStep_local_22_3 =>
      'اسكبي صلصة الصويا وقلبي حتى يتوزع بالتساوي.';

  @override
  String get recipeStep_local_22_4 => 'قدميه فوق الأرز البني.';

  @override
  String get recipeTitle_local_23 => 'أومليت بياض البيض';

  @override
  String get recipeCat_local_23 => 'فطور';

  @override
  String get recipeIng_local_23_0 => 'بياض بيض';

  @override
  String get recipeIngQty_local_23_0 => '5 حبات';

  @override
  String get recipeIng_local_23_1 => 'سبانخ طازجة';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'فطر';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'جبنة قليلة الدسم';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'طماطم كرزية';

  @override
  String get recipeIngQty_local_23_4 => '4 حبات';

  @override
  String get recipeIng_local_23_5 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_23_5 => 'حسب الذوق';

  @override
  String get recipeStep_local_23_0 =>
      'اخفقي بياض البيض مع الملح والفلفل حتى يصبح رغويًا قليلًا.';

  @override
  String get recipeStep_local_23_1 =>
      'قلبي الفطر المقطع والسبانخ في مقلاة غير لاصقة لمدة دقيقتين.';

  @override
  String get recipeStep_local_23_2 =>
      'اسكبي بياض البيض واطهي على نار متوسطة-هادئة حتى يتماسك تقريبًا.';

  @override
  String get recipeStep_local_23_3 =>
      'أضيفي الطماطم المقطعة نصفين والجبنة، اطوي وقدمي فورًا.';

  @override
  String get recipeTitle_local_24 => 'ريش ضأن بالأعشاب';

  @override
  String get recipeCat_local_24 => 'عشاء';

  @override
  String get recipeIng_local_24_0 => 'ريش ضأن';

  @override
  String get recipeIngQty_local_24_0 => '4 قطع';

  @override
  String get recipeIng_local_24_1 => 'إكليل جبل طازج';

  @override
  String get recipeIngQty_local_24_1 => '2 غصن';

  @override
  String get recipeIng_local_24_2 => 'زعتر طازج';

  @override
  String get recipeIngQty_local_24_2 => '2 غصن';

  @override
  String get recipeIng_local_24_3 => 'ثوم';

  @override
  String get recipeIngQty_local_24_3 => '3 فصوص';

  @override
  String get recipeIng_local_24_4 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_24_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_24_5 => 'ليمون';

  @override
  String get recipeIngQty_local_24_5 => '1 حبة';

  @override
  String get recipeIng_local_24_6 => 'بطاطا حلوة';

  @override
  String get recipeIngQty_local_24_6 => '1 متوسطة';

  @override
  String get recipeIng_local_24_7 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_24_7 => 'حسب الذوق';

  @override
  String get recipeStep_local_24_0 =>
      'ادهني ريش الضأن بزيت الزيتون والثوم المفروم وإكليل الجبل والزعتر المفرومين والملح والفلفل.';

  @override
  String get recipeStep_local_24_1 =>
      'اتركيها تتبل في درجة حرارة الغرفة لمدة 20 دقيقة.';

  @override
  String get recipeStep_local_24_2 =>
      'في هذه الأثناء، قطعي البطاطا الحلوة مكعبات واخبزيها على 200°C لمدة 20 دقيقة.';

  @override
  String get recipeStep_local_24_3 =>
      'سخني مقلاة حديد على نار عالية. اشوي الريش 3 دقائق من كل جانب للنضج المتوسط.';

  @override
  String get recipeStep_local_24_4 => 'اتركي اللحم يرتاح 5 دقائق قبل التقديم.';

  @override
  String get recipeStep_local_24_5 =>
      'قدميها مع البطاطا الحلوة المشوية وعصرة ليمون.';

  @override
  String get recipeTitle_local_25 => 'سموذي الموز والشوفان';

  @override
  String get recipeCat_local_25 => 'فطور';

  @override
  String get recipeIng_local_25_0 => 'موز ناضج';

  @override
  String get recipeIngQty_local_25_0 => '1 حبة';

  @override
  String get recipeIng_local_25_1 => 'شوفان';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'حليب';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'قرفة';

  @override
  String get recipeIngQty_local_25_3 => '½ ملعقة صغيرة';

  @override
  String get recipeIng_local_25_4 => 'عسل';

  @override
  String get recipeIngQty_local_25_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_25_5 => 'مكعبات ثلج';

  @override
  String get recipeIngQty_local_25_5 => '4 قطع';

  @override
  String get recipeStep_local_25_0 =>
      'أضيفي الموز والشوفان والحليب والقرفة والعسل إلى الخلاط.';

  @override
  String get recipeStep_local_25_1 =>
      'أضيفي مكعبات الثلج واخلطي على سرعة عالية لمدة 45 ثانية حتى يصبح ناعمًا.';

  @override
  String get recipeStep_local_25_2 => 'اسكبي في كوب طويل.';

  @override
  String get recipeStep_local_25_3 => 'رشي قليلًا من القرفة وقدميه فورًا.';

  @override
  String get recipeTitle_local_26 => 'موساكا رومانية';

  @override
  String get recipeCat_local_26 => 'عشاء';

  @override
  String get recipeIng_local_26_0 => 'بطاطس';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'لحم بقر مفروم';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'بصل';

  @override
  String get recipeIngQty_local_26_2 => '1 حبة';

  @override
  String get recipeIng_local_26_3 => 'بيض';

  @override
  String get recipeIngQty_local_26_3 => '3 حبات';

  @override
  String get recipeIng_local_26_4 => 'كريمة حامضة';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'طماطم معلبة';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'زبدة';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'شبت طازج';

  @override
  String get recipeIngQty_local_26_7 => 'حفنة';

  @override
  String get recipeStep_local_26_0 =>
      'قشري البطاطس وقطعيها شرائح رفيعة، واسلقيها جزئيًا لمدة 5 دقائق.';

  @override
  String get recipeStep_local_26_1 =>
      'حمري اللحم المفروم مع البصل المفروم، أضيفي الطماطم المعلبة، تبلي واتركيها 10 دقائق.';

  @override
  String get recipeStep_local_26_2 =>
      'ادهني صينية الفرن بالزبدة، رتبي طبقات من البطاطس وصلصة اللحم بالتناوب.';

  @override
  String get recipeStep_local_26_3 =>
      'اخفقي البيض مع الكريمة الحامضة واسكبيها فوق الطبقة العليا.';

  @override
  String get recipeStep_local_26_4 =>
      'اخبزي على 180°C لمدة 35-40 دقيقة حتى يصبح الوجه ذهبيًا.';

  @override
  String get recipeStep_local_26_5 =>
      'اتركيها ترتاح 5 دقائق، زيني بالشبت الطازج وقدميها.';

  @override
  String get recipeTitle_local_27 => 'طبق زبادي يوناني';

  @override
  String get recipeCat_local_27 => 'فطور';

  @override
  String get recipeIng_local_27_0 => 'زبادي يوناني';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'عسل';

  @override
  String get recipeIngQty_local_27_1 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_27_2 => 'جوز';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'توت طازج';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'غرانولا';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'ضعي الزبادي في وعاء.';

  @override
  String get recipeStep_local_27_1 =>
      'أضيفي الغرانولا والجوز والتوت الطازج فوقها.';

  @override
  String get recipeStep_local_27_2 => 'رشي العسل وقدميها فورًا.';

  @override
  String get recipeTitle_local_28 => 'طبق دجاج تيكا';

  @override
  String get recipeCat_local_28 => 'غداء';

  @override
  String get recipeIng_local_28_0 => 'فخذ دجاج';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'تتبيلة زبادي يوناني';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'خلطة بهارات تيكا';

  @override
  String get recipeIngQty_local_28_2 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_28_3 => 'أرز بسمتي';

  @override
  String get recipeIngQty_local_28_3 => '100 g جاف';

  @override
  String get recipeIng_local_28_4 => 'خيار';

  @override
  String get recipeIngQty_local_28_4 => '½ حبة';

  @override
  String get recipeIng_local_28_5 => 'بصل أحمر';

  @override
  String get recipeIngQty_local_28_5 => '¼ حبة';

  @override
  String get recipeIng_local_28_6 => 'كزبرة طازجة';

  @override
  String get recipeIngQty_local_28_6 => 'حفنة';

  @override
  String get recipeStep_local_28_0 =>
      'تبلي الدجاج المقطع مكعبات في الزبادي وبهارات التيكا لمدة 30 دقيقة على الأقل.';

  @override
  String get recipeStep_local_28_1 => 'اطهي أرز البسمتي حسب التعليمات.';

  @override
  String get recipeStep_local_28_2 =>
      'اشوي أو اقلي الدجاج المتبل 6-8 دقائق حتى يتحمر.';

  @override
  String get recipeStep_local_28_3 =>
      'قطعي الخيار والبصل الأحمر مكعبات لسلطة سريعة.';

  @override
  String get recipeStep_local_28_4 =>
      'رتبي الطبق بالأرز والدجاج والسلطة والكزبرة الطازجة.';

  @override
  String get recipeTitle_local_29 => 'توست كابريزي';

  @override
  String get recipeCat_local_29 => 'فطور';

  @override
  String get recipeIng_local_29_0 => 'خبز العجين المخمر';

  @override
  String get recipeIngQty_local_29_0 => '2 شريحة';

  @override
  String get recipeIng_local_29_1 => 'موزاريلا طازجة';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'طماطم ناضجة';

  @override
  String get recipeIngQty_local_29_2 => '1 كبيرة';

  @override
  String get recipeIng_local_29_3 => 'ريحان طازج';

  @override
  String get recipeIngQty_local_29_3 => '4 أوراق';

  @override
  String get recipeIng_local_29_4 => 'صلصة بلسميك';

  @override
  String get recipeIngQty_local_29_4 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_29_5 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_29_5 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_29_0 =>
      'حمصي خبز العجين المخمر حتى يصبح ذهبيًا ومقرمشًا.';

  @override
  String get recipeStep_local_29_1 => 'قطعي الموزاريلا والطماطم شرائح متساوية.';

  @override
  String get recipeStep_local_29_2 =>
      'رتبي الطماطم والموزاريلا على التوست وأضيفي أوراق الريحان.';

  @override
  String get recipeStep_local_29_3 =>
      'رشي صلصة البلسميك وزيت الزيتون وتبلي بالملح.';

  @override
  String get recipeTitle_local_30 => 'طبخة لحم خنزير رومانية';

  @override
  String get recipeCat_local_30 => 'عشاء';

  @override
  String get recipeIng_local_30_0 => 'كتف خنزير';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'نقانق مدخنة';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'صلصة طماطم';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'فلفل أحمر';

  @override
  String get recipeIngQty_local_30_3 => '1 حبة';

  @override
  String get recipeIng_local_30_4 => 'ثوم';

  @override
  String get recipeIngQty_local_30_4 => '4 فصوص';

  @override
  String get recipeIng_local_30_5 => 'بابريكا';

  @override
  String get recipeIngQty_local_30_5 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_30_6 => 'بيض';

  @override
  String get recipeIngQty_local_30_6 => '2 حبة';

  @override
  String get recipeIng_local_30_7 => 'بولنتا';

  @override
  String get recipeIngQty_local_30_7 => 'للتقديم';

  @override
  String get recipeStep_local_30_0 =>
      'قطعي لحم الخنزير مكعبات وحمريه في قدر ثقيل على نار عالية.';

  @override
  String get recipeStep_local_30_1 =>
      'أضيفي النقانق المقطعة والفلفل المفروم والثوم المفروم واطهي 5 دقائق.';

  @override
  String get recipeStep_local_30_2 =>
      'أضيفي صلصة الطماطم والبابريكا، أضيفي الماء حتى يغطي واتركيها 30 دقيقة.';

  @override
  String get recipeStep_local_30_3 =>
      'في آخر 5 دقائق، اقلي البيض في مقلاة منفصلة.';

  @override
  String get recipeStep_local_30_4 =>
      'قدمي الطبخة فوق البولنتا مع البيض المقلي.';

  @override
  String get recipeTitle_local_31 => 'وعاء سموذي التوت';

  @override
  String get recipeCat_local_31 => 'فطور';

  @override
  String get recipeIng_local_31_0 => 'توت مجمد مشكل';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'موز مجمد';

  @override
  String get recipeIngQty_local_31_1 => '1 حبة';

  @override
  String get recipeIng_local_31_2 => 'حليب اللوز';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'جرانولا';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'بذور الشيا';

  @override
  String get recipeIngQty_local_31_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_31_5 => 'عسل';

  @override
  String get recipeIngQty_local_31_5 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_31_0 =>
      'اخلط التوت المجمد والموز وحليب اللوز حتى يصبح كريميًا.';

  @override
  String get recipeStep_local_31_1 => 'اسكبه في وعاء عريض.';

  @override
  String get recipeStep_local_31_2 => 'زين بالجرانولا وبذور الشيا والعسل.';

  @override
  String get recipeStep_local_31_3 => 'قدمه فورًا.';

  @override
  String get recipeTitle_local_32 => 'شوربة اليقطين الكريمية';

  @override
  String get recipeCat_local_32 => 'غداء';

  @override
  String get recipeIng_local_32_0 => 'يقطين';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'بصل';

  @override
  String get recipeIngQty_local_32_1 => '1 حبة';

  @override
  String get recipeIng_local_32_2 => 'ثوم';

  @override
  String get recipeIngQty_local_32_2 => '2 فصوص';

  @override
  String get recipeIng_local_32_3 => 'مرق خضار';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'كريمة طبخ';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_32_5 => '1 ملعقة كبيرة';

  @override
  String get recipeIng_local_32_6 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_32_6 => 'حسب الرغبة';

  @override
  String get recipeStep_local_32_0 =>
      'قشر اليقطين وقطعه مكعبات. افرم البصل والثوم.';

  @override
  String get recipeStep_local_32_1 => 'اقلِ البصل والثوم في الزيت 3 دقائق.';

  @override
  String get recipeStep_local_32_2 => 'أضف اليقطين والمرق، اطبخ 20 دقيقة.';

  @override
  String get recipeStep_local_32_3 =>
      'اخلطه حتى يصبح ناعمًا، أضف الكريمة والتوابل.';

  @override
  String get recipeStep_local_32_4 => 'قدمه ساخنًا مع بذور اليقطين المحمصة.';

  @override
  String get recipeTitle_local_33 => 'وعاء الكينوا والأفوكادو';

  @override
  String get recipeCat_local_33 => 'غداء';

  @override
  String get recipeIng_local_33_0 => 'كينوا';

  @override
  String get recipeIngQty_local_33_0 => '80 g (جاف)';

  @override
  String get recipeIng_local_33_1 => 'أفوكادو';

  @override
  String get recipeIngQty_local_33_1 => '1 حبة';

  @override
  String get recipeIng_local_33_2 => 'طماطم كرزية';

  @override
  String get recipeIngQty_local_33_2 => '8 حبات';

  @override
  String get recipeIng_local_33_3 => 'ذرة معلبة';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'فاصوليا سوداء معلبة';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'ليمون أخضر';

  @override
  String get recipeIngQty_local_33_5 => '½ حبة';

  @override
  String get recipeIng_local_33_6 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_33_6 => '1 ملعقة كبيرة';

  @override
  String get recipeStep_local_33_0 => 'اطبخ الكينوا واتركها تبرد.';

  @override
  String get recipeStep_local_33_1 => 'قطع الأفوكادو شرائح والطماطم نصفين.';

  @override
  String get recipeStep_local_33_2 =>
      'رتب في الوعاء: كينوا، أفوكادو، طماطم، ذرة وفاصوليا.';

  @override
  String get recipeStep_local_33_3 => 'تبل بالليمون الأخضر وزيت الزيتون.';

  @override
  String get recipeTitle_local_34 => 'بان كيك الموز البروتيني';

  @override
  String get recipeCat_local_34 => 'فطور';

  @override
  String get recipeIng_local_34_0 => 'موز ناضج';

  @override
  String get recipeIngQty_local_34_0 => '1 كبيرة';

  @override
  String get recipeIng_local_34_1 => 'بيض';

  @override
  String get recipeIngQty_local_34_1 => '2 حبات';

  @override
  String get recipeIng_local_34_2 => 'شوفان';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'بروتين مصل اللبن';

  @override
  String get recipeIngQty_local_34_3 => '1 مغرفة (30 g)';

  @override
  String get recipeIng_local_34_4 => 'قرفة';

  @override
  String get recipeIngQty_local_34_4 => '½ ملعقة صغيرة';

  @override
  String get recipeIng_local_34_5 => 'زيت جوز الهند';

  @override
  String get recipeIngQty_local_34_5 => 'للقلي';

  @override
  String get recipeStep_local_34_0 =>
      'اهرس الموز واخلطه مع البيض والشوفان والبروتين والقرفة.';

  @override
  String get recipeStep_local_34_1 => 'سخن مقلاة غير لاصقة بزيت جوز الهند.';

  @override
  String get recipeStep_local_34_2 =>
      'اسكب 2-3 ملاعق من العجين واطبخ دقيقتين لكل جانب.';

  @override
  String get recipeStep_local_34_3 => 'قدمه مع الفواكه الطازجة والعسل.';

  @override
  String get recipeTitle_local_35 => 'لفائف الحمص والخضار';

  @override
  String get recipeCat_local_35 => 'غداء';

  @override
  String get recipeIng_local_35_0 => 'خبز التورتيلا الكامل';

  @override
  String get recipeIngQty_local_35_0 => '1 كبيرة';

  @override
  String get recipeIng_local_35_1 => 'حمص';

  @override
  String get recipeIngQty_local_35_1 => '3 ملعقة كبيرة';

  @override
  String get recipeIng_local_35_2 => 'خيار';

  @override
  String get recipeIngQty_local_35_2 => '½ حبة';

  @override
  String get recipeIng_local_35_3 => 'جزر';

  @override
  String get recipeIngQty_local_35_3 => '1 حبة';

  @override
  String get recipeIng_local_35_4 => 'خس';

  @override
  String get recipeIngQty_local_35_4 => 'بضع أوراق';

  @override
  String get recipeIng_local_35_5 => 'طماطم مجففة';

  @override
  String get recipeIngQty_local_35_5 => '3 حبات';

  @override
  String get recipeStep_local_35_0 => 'وزع الحمص على التورتيلا.';

  @override
  String get recipeStep_local_35_1 => 'ابشر الجزر وقطع الخيار شرائح.';

  @override
  String get recipeStep_local_35_2 => 'رتب الخضار والخس على التورتيلا.';

  @override
  String get recipeStep_local_35_3 => 'لف بإحكام وقطع بشكل مائل.';

  @override
  String get recipeTitle_local_36 => 'سلطة سيزر بالدجاج';

  @override
  String get recipeCat_local_36 => 'غداء';

  @override
  String get recipeIng_local_36_0 => 'صدر دجاج';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'خس روماني';

  @override
  String get recipeIngQty_local_36_1 => '1 رأس';

  @override
  String get recipeIng_local_36_2 => 'بارميزان';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'خبز محمص كامل';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'زبادي يوناني';

  @override
  String get recipeIngQty_local_36_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_36_5 => 'ليمون';

  @override
  String get recipeIngQty_local_36_5 => '½ حبة';

  @override
  String get recipeIng_local_36_6 => 'ثوم';

  @override
  String get recipeIngQty_local_36_6 => '1 فص';

  @override
  String get recipeStep_local_36_0 =>
      'اشوِ صدر الدجاج المتبل 5 دقائق لكل جانب.';

  @override
  String get recipeStep_local_36_1 =>
      'حضّر الصلصة: اخلط الزبادي والليمون والثوم والبارميزان.';

  @override
  String get recipeStep_local_36_2 => 'مزق الخس إلى قطع.';

  @override
  String get recipeStep_local_36_3 => 'قطع الدجاج شرائح وأضف مع الخبز المحمص.';

  @override
  String get recipeStep_local_36_4 => 'أضف الصلصة وقدم فورًا.';

  @override
  String get recipeTitle_local_37 => 'توست الأفوكادو والبيض';

  @override
  String get recipeCat_local_37 => 'فطور';

  @override
  String get recipeIng_local_37_0 => 'خبز بالبذور';

  @override
  String get recipeIngQty_local_37_0 => '2 شرائح';

  @override
  String get recipeIng_local_37_1 => 'أفوكادو ناضج';

  @override
  String get recipeIngQty_local_37_1 => '1 حبة';

  @override
  String get recipeIng_local_37_2 => 'بيض';

  @override
  String get recipeIngQty_local_37_2 => '2 حبات';

  @override
  String get recipeIng_local_37_3 => 'رقائق فلفل';

  @override
  String get recipeIngQty_local_37_3 => 'رشة';

  @override
  String get recipeIng_local_37_4 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_37_4 => 'حسب الرغبة';

  @override
  String get recipeStep_local_37_0 => 'حمّص الخبز وحضّر البيض.';

  @override
  String get recipeStep_local_37_1 => 'اهرس الأفوكادو على التوست وتبّل.';

  @override
  String get recipeStep_local_37_2 => 'ضع البيض فوقه ورش رقائق الفلفل.';

  @override
  String get recipeTitle_local_38 => 'كاري العدس الأحمر';

  @override
  String get recipeCat_local_38 => 'عشاء';

  @override
  String get recipeIng_local_38_0 => 'عدس أحمر';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'حليب جوز الهند';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'بصل';

  @override
  String get recipeIngQty_local_38_2 => '1 حبة';

  @override
  String get recipeIng_local_38_3 => 'ثوم';

  @override
  String get recipeIngQty_local_38_3 => '3 فصوص';

  @override
  String get recipeIng_local_38_4 => 'معجون كاري';

  @override
  String get recipeIngQty_local_38_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_38_5 => 'سبانخ طازجة';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'أرز بسمتي';

  @override
  String get recipeIngQty_local_38_6 => 'للتقديم';

  @override
  String get recipeStep_local_38_0 => 'اقلِ البصل والثوم 3 دقائق.';

  @override
  String get recipeStep_local_38_1 => 'أضف معجون الكاري وقلّب دقيقة.';

  @override
  String get recipeStep_local_38_2 =>
      'أضف العدس وحليب جوز الهند و200 مل ماء. اطبخ 20 دقيقة.';

  @override
  String get recipeStep_local_38_3 => 'أضف السبانخ وعدّل الملح.';

  @override
  String get recipeStep_local_38_4 => 'قدمه فوق أرز بسمتي مع شريحة ليمون.';

  @override
  String get recipeTitle_local_39 => 'بوكي بول السلمون';

  @override
  String get recipeCat_local_39 => 'عشاء';

  @override
  String get recipeIng_local_39_0 => 'سلمون طازج (ساشيمي)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'أرز سوشي';

  @override
  String get recipeIngQty_local_39_1 => '100 g (جاف)';

  @override
  String get recipeIng_local_39_2 => 'أفوكادو';

  @override
  String get recipeIngQty_local_39_2 => '½ حبة';

  @override
  String get recipeIng_local_39_3 => 'إدامامي';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'خيار';

  @override
  String get recipeIngQty_local_39_4 => '½ حبة';

  @override
  String get recipeIng_local_39_5 => 'صلصة الصويا';

  @override
  String get recipeIngQty_local_39_5 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_39_6 => 'سمسم';

  @override
  String get recipeIngQty_local_39_6 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_39_0 =>
      'اطبخ أرز السوشي واتركه يبرد. تبّل بخل الأرز.';

  @override
  String get recipeStep_local_39_1 =>
      'قطع السلمون مكعبات 2 سم وانقعه 5 دقائق في صلصة الصويا.';

  @override
  String get recipeStep_local_39_2 => 'قطع الأفوكادو والخيار شرائح رقيقة.';

  @override
  String get recipeStep_local_39_3 =>
      'رتب في الوعاء: أرز، سلمون، أفوكادو، خيار، إدامامي.';

  @override
  String get recipeStep_local_39_4 => 'رش السمسم وصلصة الصويا.';

  @override
  String get recipeTitle_local_40 => 'بودنغ الشيا بالمانجو';

  @override
  String get recipeCat_local_40 => 'وجبة خفيفة';

  @override
  String get recipeIng_local_40_0 => 'بذور الشيا';

  @override
  String get recipeIngQty_local_40_0 => '3 ملعقة كبيرة';

  @override
  String get recipeIng_local_40_1 => 'حليب جوز الهند';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'مانجو ناضجة';

  @override
  String get recipeIngQty_local_40_2 => '½ حبة';

  @override
  String get recipeIng_local_40_3 => 'عسل';

  @override
  String get recipeIngQty_local_40_3 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_40_4 => 'فانيلا';

  @override
  String get recipeIngQty_local_40_4 => '½ ملعقة صغيرة خلاصة';

  @override
  String get recipeStep_local_40_0 =>
      'اخلط بذور الشيا مع حليب جوز الهند والعسل والفانيلا.';

  @override
  String get recipeStep_local_40_1 => 'غطِّ وضع في الثلاجة 4 ساعات على الأقل.';

  @override
  String get recipeStep_local_40_2 => 'قطع المانجو مكعبات وزين قبل التقديم.';

  @override
  String get recipeTitle_local_41 => 'معكرونة كاملة بصلصة الريحان';

  @override
  String get recipeCat_local_41 => 'عشاء';

  @override
  String get recipeIng_local_41_0 => 'معكرونة كاملة';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'ريحان طازج';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'بارميزان';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'صنوبر';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'زيت زيتون بكر';

  @override
  String get recipeIngQty_local_41_4 => '3 ملعقة كبيرة';

  @override
  String get recipeIng_local_41_5 => 'ثوم';

  @override
  String get recipeIngQty_local_41_5 => '1 فص';

  @override
  String get recipeStep_local_41_0 => 'اطبخ المعكرونة حتى تصبح متماسكة.';

  @override
  String get recipeStep_local_41_1 =>
      'حضّر البيستو: اخلط الريحان والصنوبر والبارميزان والثوم والزيت.';

  @override
  String get recipeStep_local_41_2 =>
      'صفِّ المعكرونة واحتفظ بملعقتين من ماء الطبخ.';

  @override
  String get recipeStep_local_41_3 =>
      'اخلط المعكرونة مع البيستو والماء للحصول على قوام كريمي.';

  @override
  String get recipeTitle_local_42 => 'بروسكيتا الطماطم والريحان';

  @override
  String get recipeCat_local_42 => 'وجبة خفيفة';

  @override
  String get recipeIng_local_42_0 => 'خبز فرنسي ريفي';

  @override
  String get recipeIngQty_local_42_0 => '½ حبة';

  @override
  String get recipeIng_local_42_1 => 'طماطم ناضجة';

  @override
  String get recipeIngQty_local_42_1 => '3 كبيرة';

  @override
  String get recipeIng_local_42_2 => 'ريحان طازج';

  @override
  String get recipeIngQty_local_42_2 => 'بضع أوراق';

  @override
  String get recipeIng_local_42_3 => 'ثوم';

  @override
  String get recipeIngQty_local_42_3 => '1 فص';

  @override
  String get recipeIng_local_42_4 => 'زيت زيتون بكر';

  @override
  String get recipeIngQty_local_42_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_42_5 => 'ملح بحري';

  @override
  String get recipeIngQty_local_42_5 => 'رشة';

  @override
  String get recipeStep_local_42_0 => 'قطع الخبز شرائح 2 سم وحمّصها.';

  @override
  String get recipeStep_local_42_1 =>
      'قطع الطماطم مكعبات واخلط مع الريحان والزيت والملح.';

  @override
  String get recipeStep_local_42_2 => 'افرك كل شريحة بالثوم.';

  @override
  String get recipeStep_local_42_3 => 'وزع خليط الطماطم وقدم فورًا.';

  @override
  String get recipeTitle_local_43 => 'تشيلي كون كارني صحي';

  @override
  String get recipeCat_local_43 => 'عشاء';

  @override
  String get recipeIng_local_43_0 => 'لحم بقر مفروم قليل الدسم';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'فاصوليا حمراء معلبة';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'طماطم مهروسة';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'بصل';

  @override
  String get recipeIngQty_local_43_3 => '1 حبة';

  @override
  String get recipeIng_local_43_4 => 'فلفل أحمر';

  @override
  String get recipeIngQty_local_43_4 => '1 حبة';

  @override
  String get recipeIng_local_43_5 => 'ثوم';

  @override
  String get recipeIngQty_local_43_5 => '3 فصوص';

  @override
  String get recipeIng_local_43_6 => 'كمون';

  @override
  String get recipeIngQty_local_43_6 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_43_7 => 'بابريكا مدخنة';

  @override
  String get recipeIngQty_local_43_7 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_43_0 =>
      'حمّر اللحم على نار عالية وتخلص من الدهن.';

  @override
  String get recipeStep_local_43_1 => 'اقلِ البصل والفلفل والثوم 3-4 دقائق.';

  @override
  String get recipeStep_local_43_2 =>
      'أعد اللحم وأضف الطماطم والكمون والبابريكا.';

  @override
  String get recipeStep_local_43_3 =>
      'أضف الفاصوليا و100 مل ماء واطبخ 25 دقيقة.';

  @override
  String get recipeStep_local_43_4 => 'تبّل وقدم مع الزبادي أو الأفوكادو.';

  @override
  String get recipeTitle_local_44 => 'شوفان بالتفاح والقرفة';

  @override
  String get recipeCat_local_44 => 'فطور';

  @override
  String get recipeIng_local_44_0 => 'شوفان';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'حليب اللوز';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'تفاحة';

  @override
  String get recipeIngQty_local_44_2 => '1 حبة';

  @override
  String get recipeIng_local_44_3 => 'زبادي يوناني';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'قرفة';

  @override
  String get recipeIngQty_local_44_4 => '½ ملعقة صغيرة';

  @override
  String get recipeIng_local_44_5 => 'عسل';

  @override
  String get recipeIngQty_local_44_5 => '1 ملعقة صغيرة';

  @override
  String get recipeStep_local_44_0 =>
      'اخلط الشوفان وحليب اللوز والزبادي والقرفة والعسل في برطمان.';

  @override
  String get recipeStep_local_44_1 =>
      'غطِّ وضع في الثلاجة طوال الليل (6 ساعات على الأقل).';

  @override
  String get recipeStep_local_44_2 => 'في الصباح، ابشر التفاح ورش القرفة.';

  @override
  String get recipeTitle_local_45 => 'صدر دجاج مشوي مع الخضار';

  @override
  String get recipeCat_local_45 => 'عشاء';

  @override
  String get recipeIng_local_45_0 => 'صدر دجاج';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'كوسا';

  @override
  String get recipeIngQty_local_45_1 => '1 حبة';

  @override
  String get recipeIng_local_45_2 => 'فلفل';

  @override
  String get recipeIngQty_local_45_2 => '1 حبة';

  @override
  String get recipeIng_local_45_3 => 'فطر';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'زيت زيتون';

  @override
  String get recipeIngQty_local_45_4 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_45_5 => 'إكليل الجبل الطازج';

  @override
  String get recipeIngQty_local_45_5 => '1 غصن';

  @override
  String get recipeIng_local_45_6 => 'ملح وفلفل';

  @override
  String get recipeIngQty_local_45_6 => 'حسب الرغبة';

  @override
  String get recipeStep_local_45_0 =>
      'تبّل الدجاج بالزيت وإكليل الجبل والملح والفلفل 10 دقائق.';

  @override
  String get recipeStep_local_45_1 => 'قطع الخضار للشوي.';

  @override
  String get recipeStep_local_45_2 => 'اشوِ الدجاج 6 دقائق لكل جانب.';

  @override
  String get recipeStep_local_45_3 => 'اشوِ الخضار بالزيت 4-5 دقائق.';

  @override
  String get recipeStep_local_45_4 => 'قدم الدجاج المقطع مع الخضار المشوية.';

  @override
  String get recipeTitle_local_46 => 'ويفوس رانشيروس صحية';

  @override
  String get recipeCat_local_46 => 'فطور';

  @override
  String get recipeIng_local_46_0 => 'بيض';

  @override
  String get recipeIngQty_local_46_0 => '3 حبات';

  @override
  String get recipeIng_local_46_1 => 'خبز تورتيلا الذرة';

  @override
  String get recipeIngQty_local_46_1 => '2 حبات';

  @override
  String get recipeIng_local_46_2 => 'طماطم مهروسة';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'فاصوليا سوداء معلبة';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'أفوكادو';

  @override
  String get recipeIngQty_local_46_4 => '½ حبة';

  @override
  String get recipeIng_local_46_5 => 'كزبرة طازجة';

  @override
  String get recipeIngQty_local_46_5 => 'بضع أوراق';

  @override
  String get recipeIng_local_46_6 => 'كمون';

  @override
  String get recipeIngQty_local_46_6 => '½ ملعقة صغيرة';

  @override
  String get recipeStep_local_46_0 => 'سخن الطماطم مع الكمون والفاصوليا.';

  @override
  String get recipeStep_local_46_1 => 'اصنع 3 حفر واكسر بيضة في كل واحدة.';

  @override
  String get recipeStep_local_46_2 => 'غطِّ واطبخ 5-7 دقائق.';

  @override
  String get recipeStep_local_46_3 => 'سخن التورتيلا.';

  @override
  String get recipeStep_local_46_4 =>
      'قدم البيض بالصلصة على التورتيلا مع الأفوكادو والكزبرة.';

  @override
  String get recipeTitle_local_47 => 'سلطة التونة والفاصوليا';

  @override
  String get recipeCat_local_47 => 'غداء';

  @override
  String get recipeIng_local_47_0 => 'تونة في ماء (معلبة)';

  @override
  String get recipeIngQty_local_47_0 => '1 علبة (160 g)';

  @override
  String get recipeIng_local_47_1 => 'فاصوليا بيضاء معلبة';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'بصل أحمر';

  @override
  String get recipeIngQty_local_47_2 => '½ حبة';

  @override
  String get recipeIng_local_47_3 => 'طماطم';

  @override
  String get recipeIngQty_local_47_3 => '2 حبات';

  @override
  String get recipeIng_local_47_4 => 'بقدونس طازج';

  @override
  String get recipeIngQty_local_47_4 => '2 ملعقة كبيرة مفروم';

  @override
  String get recipeIng_local_47_5 => 'زيت زيتون وليمون';

  @override
  String get recipeIngQty_local_47_5 => '1 ملعقة كبيرة من كل';

  @override
  String get recipeStep_local_47_0 => 'صفِّ التونة والفاصوليا.';

  @override
  String get recipeStep_local_47_1 => 'قطع البصل شرائح والطماطم مكعبات.';

  @override
  String get recipeStep_local_47_2 =>
      'اخلط الكل وأضف البقدونس والزيت والليمون.';

  @override
  String get recipeStep_local_47_3 => 'قلّب بلطف وتبّل وقدم.';

  @override
  String get recipeTitle_local_48 => 'فلافل بالفرن مع صلصة الطحينة';

  @override
  String get recipeCat_local_48 => 'عشاء';

  @override
  String get recipeIng_local_48_0 => 'حمص معلب';

  @override
  String get recipeIngQty_local_48_0 => '400 g (مصفى)';

  @override
  String get recipeIng_local_48_1 => 'بصل';

  @override
  String get recipeIngQty_local_48_1 => '½ حبة';

  @override
  String get recipeIng_local_48_2 => 'ثوم';

  @override
  String get recipeIngQty_local_48_2 => '2 فصوص';

  @override
  String get recipeIng_local_48_3 => 'بقدونس طازج';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'كمون';

  @override
  String get recipeIngQty_local_48_4 => '1 ملعقة صغيرة';

  @override
  String get recipeIng_local_48_5 => 'طحين الحمص';

  @override
  String get recipeIngQty_local_48_5 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_48_6 => 'طحينة';

  @override
  String get recipeIngQty_local_48_6 => '2 ملعقة كبيرة';

  @override
  String get recipeStep_local_48_0 =>
      'سخن الفرن إلى 200°C. اخلط الحمص والبصل والثوم والبقدونس والكمون.';

  @override
  String get recipeStep_local_48_1 => 'اخلط حتى يصبح عجينة خشنة وأضف الطحين.';

  @override
  String get recipeStep_local_48_2 => 'شكّل كرات بحجم الجوز وضعها على ورق خبز.';

  @override
  String get recipeStep_local_48_3 => 'اخبز 25 دقيقة مع التقليب في المنتصف.';

  @override
  String get recipeStep_local_48_4 =>
      'حضّر صلصة الطحينة بالماء والليمون وقدمها مع الفلافل.';

  @override
  String get recipeTitle_local_49 => 'جرانولا منزلية';

  @override
  String get recipeCat_local_49 => 'وجبة خفيفة';

  @override
  String get recipeIng_local_49_0 => 'شوفان';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'عسل';

  @override
  String get recipeIngQty_local_49_1 => '3 ملعقة كبيرة';

  @override
  String get recipeIng_local_49_2 => 'زيت جوز الهند';

  @override
  String get recipeIngQty_local_49_2 => '2 ملعقة كبيرة';

  @override
  String get recipeIng_local_49_3 => 'لوز';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'بذور دوار الشمس';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'زبيب';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'سخن الفرن إلى 160°C. اخلط الشوفان مع اللوز والبذور.';

  @override
  String get recipeStep_local_49_1 =>
      'سخن العسل مع زيت جوز الهند واسكبه على الخليط.';

  @override
  String get recipeStep_local_49_2 =>
      'وزع على صينية واخبز 20 دقيقة مع التقليب.';

  @override
  String get recipeStep_local_49_3 =>
      'اترك ليبرد، أضف الزبيب واحفظ في وعاء محكم.';

  @override
  String get recipeTitle_local_50 => 'ريزوتو بالفطر';

  @override
  String get recipeCat_local_50 => 'عشاء';

  @override
  String get recipeIng_local_50_0 => 'أرز أربوريو';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'فطر';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'بصل';

  @override
  String get recipeIngQty_local_50_2 => '1 حبة';

  @override
  String get recipeIng_local_50_3 => 'نبيذ أبيض جاف';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'مرق خضار';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (دافئ)';

  @override
  String get recipeIng_local_50_5 => 'بارميزان';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'زبدة';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'اقلِ البصل بالزبدة 3 دقائق. أضف الفطر 5 دقائق.';

  @override
  String get recipeStep_local_50_1 => 'أضف الأرز وقلّب دقيقتين.';

  @override
  String get recipeStep_local_50_2 => 'أضف النبيذ وقلّب حتى يُمتص.';

  @override
  String get recipeStep_local_50_3 =>
      'أضف المرق الدافئ مغرفة تلو مغرفة مع التقليب 18-20 دقيقة.';

  @override
  String get recipeStep_local_50_4 =>
      'ارفع عن النار وأضف البارميزان وقدم فورًا.';

  @override
  String get socialFollowers => 'المتابعون';

  @override
  String get socialFollowing => 'المتابَعون';

  @override
  String get socialStreak => 'سلسلة';

  @override
  String get socialFollow => 'متابعة';

  @override
  String get socialUnfollow => 'إلغاء المتابعة';

  @override
  String get socialUserRecipes => 'وصفات المستخدم';

  @override
  String get socialCommunity => 'المجتمع';

  @override
  String get socialMyRecipes => 'وصفاتي';

  @override
  String get socialSearchUsers => 'البحث عن أشخاص';

  @override
  String get socialSearchHint => 'البحث بالاسم...';

  @override
  String get socialNoUsers => 'لم يتم العثور على مستخدمين';

  @override
  String get socialFollowersList => 'المتابعون';

  @override
  String get socialFollowingList => 'المتابَعون';

  @override
  String get socialNoFollowers => 'لا يوجد متابعون بعد';

  @override
  String get socialNoFollowing => 'لا تتابع أي شخص';

  @override
  String get socialPublicRecipe => 'وصفة عامة';

  @override
  String get socialPublicRecipeDesc => 'مرئية للمجتمع';

  @override
  String get socialCommunityRecipes => 'وصفات المجتمع';

  @override
  String get socialNoCommunityRecipes => 'لا توجد وصفات مجتمعية بعد';

  @override
  String get socialComingSoon => 'وصفات المجتمع قادمة قريبًا';

  @override
  String get socialComingSoonDesc => 'شارك واكتشف وصفات من مجتمع Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count متابعون';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count متابَعون';
  }

  @override
  String get notifSettingsTitle => 'إعدادات الإشعارات';

  @override
  String get notifMealReminders => 'تذكيرات الوجبات';

  @override
  String get notifMealRemindersDesc => 'احصل على إشعار في أوقات وجباتك';

  @override
  String get notifWaterReminders => 'تذكيرات شرب الماء';

  @override
  String get notifWaterRemindersDesc => 'تذكير كل ساعتين لشرب الماء';

  @override
  String get notifDailySummary => 'الملخص اليومي';

  @override
  String get notifDailySummaryDesc => 'احصل على ملخص في الساعة 8:00 مساءً';

  @override
  String get notifBreakfastTime => 'وقت الإفطار';

  @override
  String get notifLunchTime => 'وقت الغداء';

  @override
  String get notifDinnerTime => 'وقت العشاء';

  @override
  String get notifSnackTime => 'وقت الوجبة الخفيفة';

  @override
  String get notifMealReminderTitle => 'حان وقت الأكل!';

  @override
  String get notifMealReminderBody => 'لا تنسَ تسجيل وجبتك.';

  @override
  String get notifWaterReminderTitle => 'اشرب ماء!';

  @override
  String get notifWaterReminderBody => 'كوب ماء يبقيك بصحة جيدة.';

  @override
  String get notifDailySummaryTitle => 'ملخصك اليومي';

  @override
  String get notifDailySummaryBody => 'تحقق من تقدمك اليوم في Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'إنجاز جديد!';

  @override
  String get achievementFirstMeal => 'أول وجبة مسجلة';

  @override
  String get achievementStreak7 => 'سلسلة 7 أيام';

  @override
  String get achievementStreak30 => 'سلسلة 30 يومًا';

  @override
  String get achievementMeals100 => '100 وجبة مسجلة';

  @override
  String get achievementFirstRecipe => 'أول وصفة تم إنشاؤها';

  @override
  String get achievementFirstFollow => 'أول صديق تمت متابعته';

  @override
  String get achievementWellnessComplete => 'اكتمال العافية';

  @override
  String get achievementWeightGoal => 'تم بلوغ هدف الوزن';

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get reportsWeekly => 'أسبوعي';

  @override
  String get reportsMonthly => 'شهري';

  @override
  String get reportsAverageCalories => 'متوسط السعرات';

  @override
  String get reportsTotalMeals => 'الوجبات المسجلة';

  @override
  String get reportsDaysLogged => 'الأيام المسجلة';

  @override
  String get reportsBestDay => 'أفضل يوم';

  @override
  String get reportsCaloriesPerDay => 'سعرات / يوم';

  @override
  String get reportsMacroBreakdown => 'المغذيات الكبرى';

  @override
  String get reportsVsPreviousWeek => 'مقارنة بالأسبوع السابق';

  @override
  String get reportsVsPreviousMonth => 'مقارنة بالشهر السابق';

  @override
  String get reportsNoData => 'لا توجد بيانات كافية';

  @override
  String get reportsViewReports => 'عرض التقارير';

  @override
  String get reportsInsights => 'رؤى';

  @override
  String get insightWeekendMore => 'تأكل أكثر في عطلة نهاية الأسبوع';

  @override
  String get insightProteinLow => 'استهلاك البروتين أقل من الهدف';

  @override
  String get insightGreatConsistency => 'انتظام رائع!';

  @override
  String get insightCaloriesOnTarget => 'السعرات في الهدف -- استمر!';

  @override
  String get insightCaloriesOver => 'تجاوز طفيف لهدف السعرات اليومي';

  @override
  String get insightFatHigh => 'استهلاك الدهون أعلى من الهدف';

  @override
  String get insightImprovingTrend => 'اتجاه تحسن مقارنة بالفترة السابقة';

  @override
  String get insightLowLogging => 'حاول تسجيل الوجبات بانتظام أكثر';

  @override
  String get wellnessStreakExplanation => 'أيام متتالية سجلت فيها وجبات';

  @override
  String get wellnessStreakTip => 'سجل الوجبات يوميًا لبناء سلسلتك';

  @override
  String get wellnessExerciseExplanation => 'تمارين العافية المكتملة اليوم';

  @override
  String get wellnessExerciseTip =>
      'أكمل جميع التمارين اليومية للحصول على أقصى النقاط';

  @override
  String get wellnessNutritionExplanation => 'مدى قربك من هدف السعرات الحرارية';

  @override
  String get wellnessNutritionTip => 'ابقَ بين 90-110% من هدفك اليومي';

  @override
  String get wellnessConsistencyExplanation => 'ثبات التتبع على المدى الطويل';

  @override
  String get wellnessConsistencyTip => 'كلما طالت السلسلة، ارتفعت النتيجة';

  @override
  String get wellnessWhatIsLongevity => 'ما هو مؤشر طول العمر؟';

  @override
  String get wellnessTapToLearnMore => 'اضغط لمعرفة المزيد';

  @override
  String get wellnessInfoWellnessTitle => 'الالتزام بالعافية';

  @override
  String get wellnessInfoWellnessDesc =>
      'يعكس مؤشر طول العمر مدى ثباتك في تتبع الوجبات وإكمال التمارين وتحقيق أهدافك الغذائية. إنه تقييمك اليومي للعافية.';

  @override
  String get wellnessInfoBioAgeTitle => 'العمر البيولوجي';

  @override
  String get wellnessInfoBioAgeDesc =>
      'بناءً على نتيجتك، نقدّر عمرًا بيولوجيًا أصغر من عمرك الحقيقي. نتيجة أعلى = سنوات أكثر مطروحة.';

  @override
  String get wellnessInfoBreakdownTitle => 'تفصيل الفئات';

  @override
  String get wellnessInfoBreakdownDesc =>
      'التغذية (25 نقطة) + الترطيب (15 نقطة) + الحركة (25 نقطة) + التعافي (15 نقطة) + الاتساق (20 نقطة) = 100 نقطة. متوسط 7 أيام.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years سنة';
  }

  @override
  String get wellnessScoreHydration => 'الترطيب';

  @override
  String get wellnessScoreMovement => 'الحركة';

  @override
  String get wellnessScoreRecovery => 'التعافي';

  @override
  String get wellnessHydrationExplanation => 'استهلاك الماء اليومي مقابل هدفك';

  @override
  String get wellnessHydrationTip => 'اشرب 8 أكواب ماء على الأقل يوميًا';

  @override
  String get wellnessMovementExplanation =>
      'خطوات Apple Health + التمارين المكتملة';

  @override
  String get wellnessMovementExplanationNoHK => 'التمارين المكتملة اليوم';

  @override
  String get wellnessMovementTip => 'استهدف 8,000 خطوة وأكمل جميع التمارين';

  @override
  String get wellnessRecoveryExplanation =>
      'معدل ضربات القلب أثناء الراحة + HRV من Apple Watch';

  @override
  String get wellnessRecoveryTip => 'النوم الجيد وإدارة التوتر يحسنان التعافي';

  @override
  String get wellnessConnectAppleHealth => 'ربط Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'احصل على الخطوات ومعدل ضربات القلب وHRV لنتيجة أدق';

  @override
  String get wellnessBuildingScore => 'جارٍ بناء نتيجتك';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days من 7 أيام مسجلة. استمر في التسجيل لفتح نتيجتك!';
  }

  @override
  String get dayMon => 'ن';

  @override
  String get dayTue => 'ث';

  @override
  String get dayWed => 'ر';

  @override
  String get dayThu => 'خ';

  @override
  String get dayFri => 'ج';

  @override
  String get daySat => 'س';

  @override
  String get daySun => 'ح';

  @override
  String get proverbEdimusUtVivamus => 'نأكل لنعيش، لا نعيش لنأكل';

  @override
  String get proverbValetudobonum => 'الصحة أعظم نعمة';

  @override
  String get proverbNaturaNonFacit => 'الطبيعة لا تقفز، التقدم تدريجي';

  @override
  String get proverbViresAcquirit => 'تكتسب قوة كلما تقدمت';

  @override
  String get proverbAnimaSana => 'روح سليمة في جسم سليم';

  @override
  String get proverbQuiBeneBibit => 'من يشرب جيدًا، ينام جيدًا';

  @override
  String get proverbMediceCura => 'أيها الطبيب، اشفِ نفسك';

  @override
  String get proverbNonEstVivere =>
      'الحياة ليست مجرد العيش، بل أن تكون بصحة جيدة';

  @override
  String get proverbSanusPerAquam => 'الصحة من خلال الماء';

  @override
  String get proverbSimiliaSimilibus => 'المثل يعالج المثل';

  @override
  String get proverbVitaBrevis => 'الحياة قصيرة والفن طويل';

  @override
  String get proverbMensAgitat => 'العقل يحرك المادة';

  @override
  String get proverbLaborOmniaVincit => 'العمل يتغلب على كل شيء';

  @override
  String get proverbCitiusAltiusFortius => 'أسرع، أعلى، أقوى';

  @override
  String get proverbCibusEstMedicina => 'دع طعامك يكون دواءك';

  @override
  String get proverbVincitQuiPatitur => 'من يصبر ينتصر';

  @override
  String get proverbTempusFugit => 'الوقت يطير، تحرك اليوم';

  @override
  String get proverbCarpeDiem => 'اغتنم اليوم';

  @override
  String get profileChangeName => 'تغيير الاسم';

  @override
  String get profileYourName => 'اسمك';

  @override
  String get profileGoalLabel => 'الهدف';

  @override
  String get profileGoalQuestion => 'ما هو هدفك؟';

  @override
  String get profilePlanRecalculate => 'سيتم إعادة حساب خطتك تلقائياً';

  @override
  String get profileAlreadyThere => 'أنت هناك بالفعل!';

  @override
  String get profileEstimateMonth => '~شهر واحد';

  @override
  String profileEstimateMonths(int count) {
    return '~$count أشهر';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'وزنك الحالي: $weight كغ';
  }

  @override
  String get profileTargetWeight => 'الوزن المستهدف (كغ)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'التقدير: $estimate';
  }

  @override
  String get profileNewPlan => 'خطتك الجديدة';

  @override
  String get profileKcalPerDay => 'سعرة / يوم';

  @override
  String get profileTips => 'نصائح';

  @override
  String get profileConfirmGoal => 'تأكيد الهدف';

  @override
  String get goalDescSlabesc =>
      'عجز حراري ~500 سعرة/يوم. التركيز على البروتين العالي للحفاظ على الكتلة العضلية.';

  @override
  String get goalDescMentin => 'سعرات على مستوى TDEE. توازن الماكرو للاستقرار.';

  @override
  String get goalDescMasa =>
      'فائض حراري ~300 سعرة/يوم. بروتين عالي + تدريب القوة.';

  @override
  String get goalDescRemodelare =>
      'سعرات على مستوى TDEE مع بروتين عالي. استبدال الدهون بالعضلات.';

  @override
  String get goalDescLongevitate =>
      'عجز حراري طفيف (~200 سعرة). نظام غذائي مضاد للالتهابات وغني بالعناصر الغذائية.';

  @override
  String get goalDescPerformanta =>
      'فائض حراري ~400 سعرة/يوم. كربوهيدرات عالية للطاقة والتعافي.';

  @override
  String get goalTipSlabesc1 => 'وجبات صغيرة ومتكررة';

  @override
  String get goalTipSlabesc2 => 'بروتين في كل وجبة';

  @override
  String get goalTipSlabesc3 => 'شرب 2-3 لتر ماء يومياً';

  @override
  String get goalTipMentin1 => 'الاتساق اليومي';

  @override
  String get goalTipMentin2 => 'تنوع في الغذاء';

  @override
  String get goalTipMentin3 => 'رياضة معتدلة';

  @override
  String get goalTipMasa1 => 'بعد التمرين: بروتين + كربوهيدرات';

  @override
  String get goalTipMasa2 => 'نوم 7-8 ساعات للتعافي';

  @override
  String get goalTipMasa3 => 'تدريب تدريجي';

  @override
  String get goalTipRemodelare1 => 'تدريب القوة 4 مرات/أسبوع';

  @override
  String get goalTipRemodelare2 => 'بروتين 2غ/كغ من وزن الجسم';

  @override
  String get goalTipRemodelare3 => 'صبر — يستغرق 3-6 أشهر';

  @override
  String get goalTipLongevitate1 => 'خضروات ملونة يومياً';

  @override
  String get goalTipLongevitate2 => 'سمك دهني مرتين/أسبوع';

  @override
  String get goalTipLongevitate3 => 'مشي 30 دقيقة/يوم';

  @override
  String get goalTipPerformanta1 => 'كربوهيدرات قبل التمرين';

  @override
  String get goalTipPerformanta2 => 'تعافي نشط';

  @override
  String get goalTipPerformanta3 => 'دورية التغذية';

  @override
  String get authPasswordNeedsUppercase =>
      'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل';

  @override
  String get authPasswordNeedsNumber =>
      'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل';

  @override
  String get authPasswordNeedsSpecial =>
      'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل';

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
  String get wellnessScoreSleep => 'النوم';

  @override
  String get wellnessSleepExplanation => 'مدة وجودة النوم الليلة الماضية';

  @override
  String get wellnessSleepTip => 'حاول النوم 7-9 ساعات للتعافي الأمثل';

  @override
  String get sleepTrackingTitle => 'النوم';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'لا توجد بيانات نوم بعد';

  @override
  String get sleepLogManually => 'سجل النوم';

  @override
  String get sleepFromAppleWatch => 'من Apple Watch';

  @override
  String get sleepDebtTitle => 'عجز النوم';

  @override
  String sleepDebtHours(String hours) {
    return '$hours ساعات متبقية';
  }

  @override
  String get sleepNoDebt => 'مبروك! لا يوجد عجز في النوم';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'التعافي خلال ~$nights ليالٍ';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'المعدل خلال 7 أيام: $hours ساعة';
  }

  @override
  String get sleepOptimalRange => 'النطاق المثالي: 7-9 ساعات';

  @override
  String get sleepDialogTitle => 'كم ساعة نمت الليلة الماضية؟';

  @override
  String get sleepDialogSubtitle => 'لا تقلق، هذه خطوة نحو التحسن!';

  @override
  String get sleepDialogSave => 'حفظ';

  @override
  String get sleepDialogCancel => 'إلغاء';

  @override
  String sleepDialogHours(String hours) {
    return '$hours ساعات';
  }

  @override
  String get sleepQualityGreat => 'نوم ممتاز!';

  @override
  String get sleepQualityGood => 'نمت جيدًا!';

  @override
  String get sleepQualityFair => 'يمكنك أن تنام أفضل';

  @override
  String get sleepQualityPoor => 'تحتاج إلى مزيد من النوم';

  @override
  String get sleepTipBedtime => 'اخلد إلى النوم في نفس الوقت كل يوم';

  @override
  String get sleepTipNoPhone => 'لا هاتف قبل 30 دقيقة من النوم';

  @override
  String get sleepTipTemperature => 'درجة حرارة الغرفة: 18-20°C';

  @override
  String get sleepSaved => 'تم حفظ النوم بنجاح!';

  @override
  String get privacySleepData =>
      'عند ربط Apple Health، نقرأ أيضًا بيانات النوم لحساب درجة التعافي وعجز النوم.';

  @override
  String get paywallTitle => 'أطلق إمكاناتك الكاملة';

  @override
  String get paywallSubtitle => 'احصل على جميع الميزات المتقدمة';

  @override
  String get levelBeginner => 'مبتدئ';

  @override
  String get levelWarrior => 'محارب';

  @override
  String get levelChampion => 'بطل';

  @override
  String get levelLegend => 'أسطورة';

  @override
  String levelUp(String level) {
    return 'وصلت إلى المستوى $level!';
  }

  @override
  String get dailyMissions => 'المهام اليومية';

  @override
  String missionScanMeals(int count) {
    return 'امسح $count وجبات';
  }

  @override
  String missionDrinkWater(int count) {
    return 'اشرب $count أكواب ماء';
  }

  @override
  String get missionStayUnder => 'ابقَ تحت حد السعرات الحرارية';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'أريد إنقاص وزني';

  @override
  String get onboardingGoalMuscle => 'أريد بناء العضلات';

  @override
  String get onboardingGoalMaintain => 'أريد الحفاظ على وزني';

  @override
  String get onboardingAboutTitle => 'بعض التفاصيل عنك';

  @override
  String get onboardingPlanReady => 'خطتك جاهزة!';

  @override
  String get onboardingStartNow => 'ابدأ الآن';

  @override
  String get scanLimitReached => 'وصلت إلى حد المسح المجاني';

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
    return 'متبقي $count عمليات مسح';
  }

  @override
  String get scansUnlimited => 'مسح غير محدود';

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
  String get gymWorkouts => 'التمارين';

  @override
  String get gymNewWorkout => 'تمرين جديد';

  @override
  String get gymFromTemplate => 'من قالب';

  @override
  String get gymDiscoverPrograms => 'اكتشف البرامج';

  @override
  String get gymWorkoutHistory => 'سجل التمارين';

  @override
  String gymWorkoutCount(Object count) {
    return '$count تمرين';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume كغ';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days يوم متتالي';
  }

  @override
  String get gymFinish => 'إنهاء';

  @override
  String get gymDiscard => 'تجاهل';

  @override
  String get gymDiscardTitle => 'تجاهل التمرين؟';

  @override
  String get gymDiscardMessage => 'سيتم فقدان كل التقدم من هذا التمرين.';

  @override
  String get gymContinue => 'متابعة';

  @override
  String get gymWorkoutSummary => 'ملخص التمرين';

  @override
  String get gymDuration => 'المدة';

  @override
  String get gymTotalVolume => 'الحجم الكلي';

  @override
  String get gymCompletedSets => 'المجموعات المكتملة';

  @override
  String get gymRecords => 'الأرقام القياسية';

  @override
  String get gymSave => 'حفظ';

  @override
  String get gymContinueWorkout => 'متابعة التمرين';

  @override
  String get gymAddExercise => 'إضافة تمرين';

  @override
  String get gymAddExercises => 'أضف تمارين للبدء';

  @override
  String get gymAddSet => 'إضافة مجموعة';

  @override
  String get gymAddNote => 'إضافة ملاحظة';

  @override
  String get gymDeleteExercise => 'حذف التمرين';

  @override
  String get gymTapToComplete => 'اضغط للإكمال';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'السابق: $weightكغ × $reps';
  }

  @override
  String get gymCompleteSet => 'إكمال المجموعة';

  @override
  String get gymWeight => 'الوزن (كغ)';

  @override
  String get gymReps => 'التكرارات';

  @override
  String get gymSets => 'المجموعات';

  @override
  String get gymWorkoutName => 'اسم التمرين';

  @override
  String gymPersonalRecords(Object count) {
    return 'تم تحطيم $count رقم قياسي شخصي!';
  }

  @override
  String get gymRestTimer => 'راحة';

  @override
  String get gymSkip => 'تخطي';

  @override
  String get gymSet => 'مجموعة';

  @override
  String get gymKg => 'كغ';

  @override
  String get gymRep => 'تكرار';

  @override
  String get pickerTitle => 'اختر التمارين';

  @override
  String get pickerReset => 'إعادة تعيين';

  @override
  String get pickerSearch => 'ابحث عن تمارين...';

  @override
  String get pickerAdd => 'إضافة';

  @override
  String pickerSelected(Object count) {
    return '$count تمرين محدد';
  }

  @override
  String get pickerAll => 'الكل';

  @override
  String get pickerChest => 'الصدر';

  @override
  String get pickerBack => 'الظهر';

  @override
  String get pickerShoulders => 'الأكتاف';

  @override
  String get pickerBiceps => 'البايسبس';

  @override
  String get pickerTriceps => 'الترايسبس';

  @override
  String get pickerLegs => 'الأرجل';

  @override
  String get pickerCore => 'البطن';

  @override
  String get pickerCardio => 'كارديو';

  @override
  String get pickerFullBody => 'الجسم بالكامل';

  @override
  String get pickerNoResults => 'لم يتم العثور على تمارين';

  @override
  String get pickerTryAnother => 'جرب مصطلح بحث مختلف أو أنشئ تمريناً جديداً';

  @override
  String get pickerCreateExercise => 'إنشاء تمرين';

  @override
  String get pickerExerciseName => 'اسم التمرين';

  @override
  String get pickerMuscleGroup => 'المجموعة العضلية';

  @override
  String get pickerEquipment => 'المعدات';

  @override
  String get pickerCreate => 'إنشاء';

  @override
  String get pickerBarbell => 'بار حديدي';

  @override
  String get pickerDumbbell => 'دمبل';

  @override
  String get pickerMachine => 'جهاز';

  @override
  String get pickerCable => 'كابل';

  @override
  String get pickerBodyweight => 'وزن الجسم';

  @override
  String get pickerKettlebell => 'كيتل بيل';

  @override
  String get pickerBand => 'حزام مقاومة';

  @override
  String get leaderboardTitle => 'لوحة المتصدرين';

  @override
  String get leaderboardLongevity => 'طول العمر';

  @override
  String get leaderboardStreak => 'سلسلة';

  @override
  String get leaderboardExercises => 'التمارين';

  @override
  String get leaderboardFriends => 'الأصدقاء';

  @override
  String get leaderboardGlobal => 'عالمي';

  @override
  String get leaderboardGroups => 'المجموعات';

  @override
  String get leaderboardPts => 'نقاط';

  @override
  String get leaderboardDays => 'أيام';

  @override
  String get leaderboardMin => 'دقيقة';

  @override
  String get leaderboardEmpty => 'ادعُ أصدقاءك للمنافسة!';

  @override
  String get leaderboardEmptySubtitle =>
      'أرسل دعوات وتحديات لأصدقائك\nلتتصدر لوحة المتصدرين.';

  @override
  String get leaderboardInviteFriends => 'دعوة أصدقاء';

  @override
  String get leaderboardError => 'خطأ في تحميل لوحة المتصدرين';

  @override
  String get groupsTitle => 'المجموعات';

  @override
  String get groupsCode => 'الرمز';

  @override
  String get groupsCreateTitle => 'إنشاء مجموعة جديدة';

  @override
  String get groupsCreateSubtitle => 'ادعُ أصدقاءك وتنافسوا معاً.';

  @override
  String get groupsName => 'اسم المجموعة';

  @override
  String get groupsNameHint => 'مثال: فريق اللياقة';

  @override
  String get groupsDescription => 'الوصف (اختياري)';

  @override
  String get groupsDescriptionHint => 'مثال: تحديات أسبوعية';

  @override
  String get groupsCreate => 'إنشاء';

  @override
  String get groupsJoinTitle => 'انضم إلى مجموعة';

  @override
  String get groupsJoinSubtitle => 'أدخل رمز الدعوة من صديق.';

  @override
  String get groupsInviteCode => 'رمز الدعوة';

  @override
  String get groupsInviteCodeHint => 'مثال: ABC12345';

  @override
  String get groupsJoin => 'انضمام';

  @override
  String get groupsError => 'خطأ في تحميل المجموعات';

  @override
  String groupsMembers(Object count) {
    return '$count أعضاء';
  }

  @override
  String get groupsLeaveTitle => 'مغادرة المجموعة';

  @override
  String groupsLeaveMessage(Object name) {
    return 'هل أنت متأكد من مغادرة \"$name\"؟\nيمكنك الانضمام مجدداً في أي وقت برمز الدعوة.';
  }

  @override
  String get groupsCancel => 'إلغاء';

  @override
  String get groupsLeave => 'مغادرة';

  @override
  String get groupsDetails => 'تفاصيل المجموعة';

  @override
  String get groupsCopied => 'تم نسخ الرمز!';

  @override
  String get groupsNoMembers => 'لا يوجد أعضاء';

  @override
  String get groupsInviteMembers => 'ادعُ أصدقاءك برمز الدعوة.';

  @override
  String get groupsNoResults => 'لا توجد نتائج بعد';

  @override
  String get groupsLeaderboardWillAppear => 'ستظهر لوحة متصدري المجموعة هنا.';

  @override
  String get groupsCreator => 'المنشئ';

  @override
  String get groupsAdmin => 'مشرف';

  @override
  String get challengeTitle => 'التحدي';

  @override
  String get challengeSteps => 'الخطوات';

  @override
  String get challengeCalories => 'السعرات الحرارية';

  @override
  String get challengeExercises => 'التمارين';

  @override
  String get challengeWater => 'الماء';

  @override
  String get challengeLeaderboard => 'لوحة متصدري التحدي';

  @override
  String challengeParticipants(Object count) {
    return '$count مشاركين';
  }

  @override
  String get challengeError => 'خطأ في التحميل';

  @override
  String get challengeNotFound => 'التحدي غير موجود';

  @override
  String get challengeNoParticipants => 'لا يوجد مشاركين بعد';

  @override
  String get challengeCompleted => 'مكتمل';

  @override
  String get challengeLastDay => 'اليوم الأخير';

  @override
  String get challengeOneDay => 'يوم واحد متبقي';

  @override
  String challengeDaysLeft(Object days) {
    return '$days أيام متبقية';
  }

  @override
  String get challengeNewChallenge => 'تحدي جديد';

  @override
  String get challengeNoActive => 'لا توجد تحديات نشطة';

  @override
  String get challengeCreateMotivation => 'أنشئ تحدياً لتحفيز الفريق.';

  @override
  String get challengeYourProgress => 'تقدمك';

  @override
  String get calorieRemaining => 'متبقي';

  @override
  String calorieOf(Object target) {
    return 'من $target سعرة';
  }

  @override
  String get paywallTerms => 'الشروط';

  @override
  String get paywallPrivacy => 'الخصوصية';

  @override
  String get exerciseCompleted => 'تم إكمال التمرين!';

  @override
  String get homeLeaderboardTitle => 'المتصدرون والتحديات';

  @override
  String get homeLeaderboardSubtitle => 'تنافس مع أصدقائك';

  @override
  String get challengeDefault => 'تحدي';

  @override
  String get challengeFinished => 'منتهي';

  @override
  String get challengeLoadError => 'خطأ في تحميل التحدي';

  @override
  String get challengeParticipantsError => 'خطأ في تحميل المشاركين';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% مكتمل';
  }

  @override
  String get challengeStreak => 'سلسلة';

  @override
  String get challengeWorkouts => 'تمارين';

  @override
  String get groupDetailAdmin => 'مشرف';

  @override
  String get groupDetailCancel => 'إلغاء';

  @override
  String get groupDetailChallenges => 'التحديات';

  @override
  String get groupDetailChallengesError => 'خطأ في تحميل التحديات';

  @override
  String get groupDetailCodeCopied => 'تم نسخ الرمز!';

  @override
  String get groupDetailCompleted => 'مكتمل';

  @override
  String get groupDetailCreateChallengeHint => 'أنشئ تحدياً لتحفيز الفريق.';

  @override
  String get groupDetailCreator => 'المنشئ';

  @override
  String get groupDetailInvite => 'دعوة';

  @override
  String get groupDetailInviteHint => 'ادعُ أصدقاءك برمز الدعوة.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'منذ $date';
  }

  @override
  String get groupDetailLeaderboard => 'لوحة المتصدرين';

  @override
  String get groupDetailLeaderboardEmpty =>
      'ستظهر لوحة المتصدرين للمجموعة هنا.';

  @override
  String get groupDetailLeave => 'مغادرة';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'هل أنت متأكد أنك تريد مغادرة \"$name\"؟\nيمكنك الانضمام مجدداً في أي وقت برمز الدعوة.';
  }

  @override
  String get groupDetailLeaveTitle => 'مغادرة المجموعة';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count أعضاء';
  }

  @override
  String get groupDetailMembers => 'الأعضاء';

  @override
  String get groupDetailMembersError => 'خطأ في تحميل الأعضاء';

  @override
  String get groupDetailNewChallenge => 'تحدي جديد';

  @override
  String get groupDetailNoChallenges => 'لا توجد تحديات نشطة';

  @override
  String get groupDetailNoMembers => 'لا يوجد أعضاء';

  @override
  String get groupDetailNoResults => 'لا توجد نتائج بعد';

  @override
  String get groupDetailTitle => 'تفاصيل المجموعة';

  @override
  String get groupsCodeHint => 'مثال ABC12345';

  @override
  String get groupsCodeLabel => 'رمز الدعوة';

  @override
  String get groupsCreateGroup => 'إنشاء';

  @override
  String get groupsCreateNew => 'مجموعة جديدة';

  @override
  String get groupsDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get groupsEmptySubtitle => 'أنشئ مجموعة أو انضم لواحدة برمز.';

  @override
  String get groupsEmptyTitle => 'لا توجد مجموعات بعد';

  @override
  String get groupsHaveCode => 'لديك رمز؟';

  @override
  String groupsMemberCount(Object count) {
    return '$count أعضاء';
  }

  @override
  String get groupsNameLabel => 'اسم المجموعة';

  @override
  String get groupsNewGroup => 'مجموعة جديدة';

  @override
  String get gymActiveProgram => 'البرنامج النشط';

  @override
  String get gymActiveWorkout => 'التمرين النشط';

  @override
  String get gymChooseTemplate => 'اختر قالباً';

  @override
  String gymDaysAgo(Object days) {
    return 'منذ $days يوم';
  }

  @override
  String get gymEmptySubtitle => 'ابدأ أول تمرين لتتبع تقدمك.';

  @override
  String get gymEmptyTitle => 'لا توجد تمارين بعد';

  @override
  String get gymMyTemplates => 'قوالبي';

  @override
  String get gymNameWorkout => 'سمِّ تمرينك';

  @override
  String get gymNoTemplates => 'لا توجد قوالب محفوظة';

  @override
  String get gymStartNow => 'ابدأ الآن';

  @override
  String get gymStartWorkout => 'ابدأ التمرين';

  @override
  String get gymToday => 'اليوم';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'منذ $weeks أسبوع';
  }

  @override
  String get gymYesterday => 'أمس';

  @override
  String get leaderboardInviteSubtitle =>
      'أرسل دعوات وتحديات لأصدقائك\nلتتصدر لوحة المتصدرين.';

  @override
  String get leaderboardInviteTitle => 'ادعُ أصدقاءك للتنافس!';

  @override
  String get paywallAppStoreRating => '4.8 على App Store';

  @override
  String get quoteText_mens_sana => 'العقل السليم في الجسم السليم';

  @override
  String get quoteSub_mens_sana => 'أساس الحياة الجيدة';

  @override
  String get quoteText_carpe_diem => 'اغتنم اليوم ولا تثق كثيرًا بالغد';

  @override
  String get quoteSub_carpe_diem => 'استغل كل لحظة';

  @override
  String get quoteText_per_aspera => 'عبر المصاعب إلى النجوم';

  @override
  String get quoteSub_per_aspera => 'التحديات تجعلك أقوى';

  @override
  String get quoteText_veni_vidi_vici => 'أتيت، رأيت، انتصرت';

  @override
  String get quoteSub_veni_vidi_vici => 'النصر للعزيمة';

  @override
  String get quoteText_cibus_est_medicina => 'اجعل طعامك دواءك';

  @override
  String get quoteSub_cibus_est_medicina => 'ولن تحتاج إلى دواء';

  @override
  String get quoteText_obstacles => 'العائق في الطريق يصبح هو الطريق';

  @override
  String get quoteSub_obstacles => 'ما يعيق الفعل يدفع الفعل';

  @override
  String get quoteText_suffer_discipline => 'اختر معاناتك: الانضباط أو الندم';

  @override
  String get quoteSub_suffer_discipline =>
      'الانضباط يزن غرامات، الندم يزن أطنانًا';

  @override
  String get quoteText_socrates_shame => 'يا للعار أن تشيخ';

  @override
  String get quoteSub_socrates_shame => 'دون أن ترى ما يمكن أن يصبح عليه جسدك';

  @override
  String get quoteText_seneca_body => 'ليس الوقت الذي نملكه قصيرًا';

  @override
  String get quoteSub_seneca_body => 'بل إننا نضيّع الكثير منه';

  @override
  String get quoteText_aristotle_habit => 'نحن ما نفعله بشكل متكرر';

  @override
  String get quoteSub_aristotle_habit => 'التميز ليس فعلًا بل عادة';

  @override
  String get quoteText_ali_impossible => 'المستحيل مجرد رأي';

  @override
  String get quoteSub_ali_impossible => 'إنه تحدٍّ يجعلك تنمو';

  @override
  String get quoteText_schwarzenegger => 'التكرار الأخير هو حيث يحدث النمو';

  @override
  String get quoteSub_schwarzenegger => 'أصعب التكرارات هي التي تُحدث الفرق';

  @override
  String get quoteText_jordan_fail => 'فشلت أكثر من 9,000 مرة في مسيرتي';

  @override
  String get quoteSub_jordan_fail => 'لهذا السبب نجحت';

  @override
  String get quoteText_nike => 'جسدك يستطيع فعل أي شيء تقريبًا';

  @override
  String get quoteSub_nike => 'عقلك هو ما عليك إقناعه';

  @override
  String get quoteText_bruce_lee => 'لا أخشى من تدرّب على 10,000 ركلة';

  @override
  String get quoteSub_bruce_lee => 'أخشى من تدرّب على ركلة واحدة 10,000 مرة';

  @override
  String get quoteText_gutta_cavat => 'القطرة تثقب الحجر';

  @override
  String get quoteSub_gutta_cavat => 'ليس بالقوة، بل بالمثابرة';

  @override
  String get quoteText_labor_omnia_vincit => 'العمل الجاد يقهر كل شيء';

  @override
  String get quoteSub_labor_omnia_vincit => 'الجهد المستمر يتغلب على أي عقبة';

  @override
  String get quoteText_consistency => 'لا يهم كم تسير ببطء';

  @override
  String get quoteSub_consistency => 'المهم ألا تتوقف';

  @override
  String get quoteText_mandela => 'يبدو الأمر مستحيلًا دائمًا';

  @override
  String get quoteSub_mandela => 'حتى يتحقق';

  @override
  String get quoteText_churchill => 'النجاح ليس نهائيًا، والفشل ليس قاتلًا';

  @override
  String get quoteSub_churchill => 'الشجاعة في الاستمرار هي ما يهم';

  @override
  String get quoteText_da_vinci => 'البساطة هي قمة التطور';

  @override
  String get quoteSub_da_vinci => 'كل ببساطة، عش بشكل جيد';

  @override
  String get quoteText_gandhi_health => 'الصحة هي الثروة الحقيقية';

  @override
  String get quoteSub_gandhi_health => 'وليست قطع الذهب والفضة';

  @override
  String get quoteText_water_life => 'الماء هو القوة المحركة لكل الطبيعة';

  @override
  String get quoteSub_water_life => 'كل كوب يقربك من التوازن';

  @override
  String get quoteText_sleep_power => 'النوم هو أفضل دواء';

  @override
  String get quoteSub_sleep_power => 'الجسم المرتاح هو جسم قوي';

  @override
  String get quoteText_beginning => 'البداية هي نصف كل شيء';

  @override
  String get quoteSub_beginning => 'أصعب خطوة هي الأولى — وقد خطوتها بالفعل';

  @override
  String get workoutTitle => 'تدرّب';

  @override
  String get workoutSelectProgram => 'اختر البرنامج';

  @override
  String get workoutContinueWhereLeft => 'أكمل من حيث توقفت';

  @override
  String get workoutExercisesIncluded => 'التمارين المتضمنة';

  @override
  String get workoutStartWorkout => 'ابدأ التمرين';

  @override
  String get workoutCustomize => 'تخصيص';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min دقيقة تقريباً';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count تمارين';
  }

  @override
  String get workoutPause => 'استراحة';

  @override
  String get workoutSkipRest => 'تخطي الاستراحة';

  @override
  String get workoutFinishBtn => 'إنهاء';

  @override
  String get workoutCompleteTitle => 'اكتمل التمرين!';

  @override
  String get workoutExercises => 'التمارين';

  @override
  String get workoutSets => 'مجموعات';

  @override
  String get workoutVolume => 'الحجم';

  @override
  String get workoutCalories => 'السعرات';

  @override
  String get workoutSave => 'حفظ التمرين';

  @override
  String get workoutReview => 'مراجعة';

  @override
  String get workoutAddSet => 'إضافة مجموعة';

  @override
  String get workoutSetLabel => 'مجموعة';

  @override
  String get workoutKgLabel => 'كغ';

  @override
  String get workoutRepLabel => 'تكرار';

  @override
  String get workoutDurationLabel => 'المدة';

  @override
  String get workoutMinLabel => 'د';

  @override
  String get workoutUnfinishedTitle => 'مجموعات غير مكتملة';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'لديك $count مجموعات متبقية. إنهاء على أي حال؟';
  }

  @override
  String get workoutCancel => 'إلغاء';

  @override
  String get workoutDiscardTitle => 'تجاهل التمرين؟';

  @override
  String get workoutDiscardMessage => 'سيتم فقدان كل التقدم.';

  @override
  String get workoutContinue => 'متابعة';

  @override
  String get workoutDiscard => 'تجاهل';

  @override
  String get workoutChooseFirst => 'اختر تمرينك الأول';

  @override
  String workoutMinutes(int min) {
    return '$min دقائق';
  }

  @override
  String get workoutChest => 'صدر';

  @override
  String get workoutBack => 'ظهر';

  @override
  String get workoutLegs => 'أرجل';

  @override
  String get workoutShoulders => 'أكتاف';

  @override
  String get workoutArms => 'ذراعين';

  @override
  String get workoutFullBody => 'كامل الجسم';

  @override
  String get workoutCardio => 'كارديو';

  @override
  String get workoutCustom => 'مخصص';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'أنشئ تمرينك';

  @override
  String workoutWorkoutName(String name) {
    return 'تمرين $name';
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
  String get sourcesTitle => 'المصادر العلمية';

  @override
  String get sourcesCategoryCalories => 'السعرات الحرارية والتمثيل الغذائي';

  @override
  String get sourcesCategoryMacros => 'المغذيات الكبرى';

  @override
  String get sourcesCategoryBmi => 'مؤشر كتلة الجسم';

  @override
  String get sourcesCategoryLongevity => 'نقاط العمر المتوقع';

  @override
  String get sourcesCaloriesDesc =>
      'المعادلة القياسية لحساب معدل الأيض الأساسي (BMR)، تستخدمها Calora Ai لتقدير الاحتياجات اليومية من السعرات الحرارية.';

  @override
  String get sourcesMacrosDesc =>
      'نطاقات AMDR التي وضعها معهد الطب، وتُستخدم لحساب أهداف البروتين والكربوهيدرات والدهون.';

  @override
  String get sourcesBmiDesc =>
      'تصنيف BMI الذي تعتمده منظمة الصحة العالمية لفئات نقص الوزن والوزن الطبيعي وزيادة الوزن والسمنة.';

  @override
  String get sourcesLongevityTitle => 'إخلاء المسؤولية — مؤشر تقديري';

  @override
  String get sourcesLongevityDesc =>
      'نقاط العمر المتوقع المعروضة في Calora Ai هي مؤشر تقديري يستند إلى BMI والنشاط البدني والأهداف الغذائية. لا تمثل تشخيصاً طبياً ولا تغني عن استشارة الطبيب.';

  @override
  String get planCitationsHeading => 'الأساس العلمي';

  @override
  String get planCitationCalories =>
      '• السعرات الحرارية: معادلة Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• المغذيات الكبرى: نطاقات AMDR (NIH)';

  @override
  String get planCitationBmi => '• BMI: تصنيف منظمة الصحة العالمية';

  @override
  String get planCitationLongevityDisclaimer =>
      'نقاط العمر المتوقع مؤشر تقديري وليس تشخيصاً طبياً. استشر طبيبك للحصول على نصائح مخصصة.';

  @override
  String get planCitationViewAll => 'عرض جميع المصادر →';

  @override
  String get restorePurchasesTitle => 'استعادة المشتريات';

  @override
  String get restoreSuccess => 'تمت استعادة المشتريات بنجاح!';

  @override
  String get restoreNoneFound => 'لم يتم العثور على مشتريات سابقة.';
}
