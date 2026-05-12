// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTagline => '잘 먹고, 오래 살자.';

  @override
  String get navHome => '홈';

  @override
  String get navRecipes => '레시피';

  @override
  String get navWellness => '웰니스';

  @override
  String get navProfile => '프로필';

  @override
  String get authTagline => '잘 먹고, 오래 살자.';

  @override
  String get authEmailHint => '이메일 주소를 입력하세요';

  @override
  String get authEmailInvalid => '유효하지 않은 이메일 주소입니다';

  @override
  String get authPasswordHint => '비밀번호를 입력하세요';

  @override
  String get authPasswordMinLength => '비밀번호는 6자 이상이어야 합니다';

  @override
  String get authSignIn => '로그인';

  @override
  String get authSignUp => '계정 만들기';

  @override
  String get authNoAccount => '계정이 없으신가요? 만들기';

  @override
  String get authHasAccount => '이미 계정이 있으신가요? 로그인';

  @override
  String get onboardingWelcomeTitle => '잘 먹고, 오래 살자.';

  @override
  String get onboardingStartJourney => '여정 시작하기';

  @override
  String get onboardingTellUsAboutYou => '당신에 대해 알려주세요';

  @override
  String get onboardingPersonalizeDesc => '맞춤 플랜을 위해 몇 가지 정보가 필요합니다.';

  @override
  String get onboardingFirstName => '이름';

  @override
  String get onboardingFirstNameHint => '이름이 무엇인가요?';

  @override
  String get onboardingSex => '성별';

  @override
  String get onboardingSexMale => '남성';

  @override
  String get onboardingSexFemale => '여성';

  @override
  String get onboardingAge => '나이';

  @override
  String get onboardingWeightKg => '체중 (kg)';

  @override
  String get onboardingHeightCm => '키 (cm)';

  @override
  String get onboardingContinue => '계속';

  @override
  String get onboardingGoalTitle => '목표가 무엇인가요?';

  @override
  String get onboardingActivityTitle => '얼마나 활동적인가요?';

  @override
  String get onboardingDailyPlan => '일일 플랜';

  @override
  String get onboardingKcalPerDay => 'kcal / 일';

  @override
  String get onboardingProtein => '단백질';

  @override
  String get onboardingCarbs => '탄수화물';

  @override
  String get onboardingFat => '지방';

  @override
  String get onboardingLetsStart => '시작해볼까요!';

  @override
  String get goalLoseWeight => '체중 감량';

  @override
  String get goalMaintain => '유지';

  @override
  String get goalMuscle => '근육 만들기';

  @override
  String get goalRemodel => '바디 리컴포지션';

  @override
  String get goalLongevity => '장수';

  @override
  String get goalPerformance => '퍼포먼스';

  @override
  String get activitySedentary => '비활동적';

  @override
  String get activitySedentaryDesc => '사무실, 차, 소파. 인정합니다.';

  @override
  String get activityLightlyActive => '가벼운 활동';

  @override
  String get activityLightlyActiveDesc => '짧은 산책, 가벼운 일상 활동.';

  @override
  String get activityModeratelyActive => '적당한 활동';

  @override
  String get activityModeratelyActiveDesc => '주 3~5회 운동.';

  @override
  String get activityVeryActive => '매우 활동적';

  @override
  String get activityVeryActiveDesc => '거의 매일 강도 높은 운동.';

  @override
  String get activityAthlete => '운동선수';

  @override
  String get activityAthleteDesc => '매일 퍼포먼스 트레이닝.';

  @override
  String get greetingMorning => '좋은 아침이에요';

  @override
  String get greetingAfternoon => '좋은 오후예요';

  @override
  String get greetingEvening => '좋은 저녁이에요';

  @override
  String get mealTypeBreakfast => '아침';

  @override
  String get mealTypeLunch => '점심';

  @override
  String get mealTypeDinner => '저녁';

  @override
  String get mealTypeSnack => '간식';

  @override
  String get homeCaloriesConsumed => 'kcal 섭취';

  @override
  String homeRemainingCalories(int count) {
    return '$count 남음';
  }

  @override
  String get homeTodaysMeals => '오늘의 식사';

  @override
  String get homeAdd => '추가';

  @override
  String get homePhotographFirstMeal => '첫 번째 식사를 촬영하세요';

  @override
  String get homeScanFood => '음식 스캔하기';

  @override
  String get homeDeleteMealTitle => '식사를 삭제하시겠습니까?';

  @override
  String get homeDeleteMealConfirm => '이 작업은 되돌릴 수 없습니다.';

  @override
  String get homeLoadingMealsError => '식사 로딩 오류.';

  @override
  String get waterTitle => '물';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target 잔';
  }

  @override
  String get macroProtein => '단백질';

  @override
  String get macroCarbs => '탄수화물';

  @override
  String get macroFat => '지방';

  @override
  String get cameraAddMeal => '식사 추가';

  @override
  String get cameraPhotoOrGallery => '음식 사진을 찍거나 이미지를 선택하세요';

  @override
  String get cameraPhotograph => '사진 찍기';

  @override
  String get cameraOpenCamera => '카메라 열기';

  @override
  String get cameraChooseGallery => '갤러리에서 선택';

  @override
  String get cameraSelectExisting => '기존 사진 선택';

  @override
  String get cameraAnalyzing => 'Calora Ai이 분석 중...';

  @override
  String get cameraIdentifying => '음식 식별 중...';

  @override
  String get cameraCalculating => '영양소 계산 중...';

  @override
  String get cameraAnalysisError => '분석 오류:';

  @override
  String get analysisKilocalories => '킬로칼로리';

  @override
  String get analysisProtein => '단백질';

  @override
  String get analysisCarbs => '탄수화물';

  @override
  String get analysisFat => '지방';

  @override
  String get analysisTipTitle => 'Calora Ai 팁';

  @override
  String get analysisMealType => '식사 유형';

  @override
  String get analysisAddToJournal => '일지에 추가';

  @override
  String get analysisMealAdded => '식사가 성공적으로 추가되었습니다!';

  @override
  String get analysisModify => '수정';

  @override
  String get analysisRetakePhoto => '사진 다시 찍기';

  @override
  String get analysisUserNotAuth => '인증되지 않은 사용자';

  @override
  String get recipesTitle => '레시피';

  @override
  String get recipesSearchPlaceholder => '레시피 검색...';

  @override
  String get recipesCategoryAll => '전체';

  @override
  String get recipesCategoryBreakfast => '아침';

  @override
  String get recipesCategoryLunch => '점심';

  @override
  String get recipesCategoryDinner => '저녁';

  @override
  String get recipesCategorySnack => '간식';

  @override
  String get recipesCategoryQuick => '간편';

  @override
  String get recipesCategoryVegetarian => '채식';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => '레시피를 찾을 수 없습니다';

  @override
  String get recipeNutritionPerServing => '1인분 영양 정보';

  @override
  String get recipeIngredients => '재료';

  @override
  String get recipePreparationSteps => '조리 순서';

  @override
  String get recipeServing => '인분';

  @override
  String get recipeServings => '인분';

  @override
  String get recipeAddToJournalToday => '오늘의 일지에 추가';

  @override
  String get recipeAddedToJournal => '오늘의 일지에 추가되었습니다!';

  @override
  String get recipeMustBeAuth => '로그인이 필요합니다';

  @override
  String get recipeAddedFromCollection => 'Calora Ai 컬렉션에서 레시피가 추가되었습니다.';

  @override
  String get addRecipeTitle => '레시피 추가';

  @override
  String get addRecipeQuote => '우리는 자신만을 위해 태어난 것이 아니다';

  @override
  String get addRecipeRecipeName => '제목';

  @override
  String get addRecipeRecipeNameHint => '레시피 이름';

  @override
  String get addRecipePhoto => '사진';

  @override
  String get addRecipeChoosePhoto => '사진 선택';

  @override
  String get addRecipeChangePhoto => '사진 변경';

  @override
  String get addRecipeIngredients => '재료';

  @override
  String get addRecipeIngredient => '재료';

  @override
  String get addRecipeQuantity => '분량';

  @override
  String get addRecipeAddIngredient => '재료 추가';

  @override
  String get addRecipeSteps => '조리 순서';

  @override
  String get addRecipeDescribeStep => '단계를 설명하세요...';

  @override
  String get addRecipeAddStep => '단계 추가';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => '조리 시간 (분)';

  @override
  String get addRecipeServingsCount => '인분';

  @override
  String get addRecipeCaloriesPerServing => '1인분 칼로리';

  @override
  String get addRecipeMacrosPerServing => '1인분 매크로';

  @override
  String get addRecipeProteinG => '단백질 (g)';

  @override
  String get addRecipeCarbsG => '탄수화물 (g)';

  @override
  String get addRecipeFatG => '지방 (g)';

  @override
  String get addRecipeCategory => '카테고리';

  @override
  String get addRecipeSave => '레시피 저장';

  @override
  String get addRecipeSuccess => '레시피가 성공적으로 추가되었습니다!';

  @override
  String get addRecipeError => '저장 오류. 다시 시도해 주세요.';

  @override
  String get addRecipeAtLeastOneIngredient => '재료를 하나 이상 추가하세요.';

  @override
  String get addRecipeAtLeastOneStep => '조리 단계를 하나 이상 추가하세요.';

  @override
  String get addRecipeEnterTitle => '제목을 입력하세요';

  @override
  String get addRecipeRequired => '필수';

  @override
  String get wellnessExercisesForYou => '당신을 위한 운동';

  @override
  String get wellnessLongevityTips => '장수를 위한 팁';

  @override
  String get wellnessLongevityScore => '당신의 장수 점수';

  @override
  String get wellnessLongevityScoreDesc => '연속 일수, 칼로리 준수율, 운동으로 산출';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count일 연속';
  }

  @override
  String get wellnessBodyRemodeling => '바디 리컴포지션';

  @override
  String get wellnessRecommendedExercises => '추천 운동';

  @override
  String get wellnessRomeNotBuilt => '로마는 하루아침에 이루어지지 않았다';

  @override
  String get exerciseStretchingName => '아침 스트레칭';

  @override
  String get exerciseStretchingDesc => '유연성과 에너지를 위한 10분 스트레칭.';

  @override
  String get exerciseSquatsName => '스쿼트';

  @override
  String get exerciseSquatsDesc => '3세트 × 15회. 강한 몸의 기초.';

  @override
  String get exerciseGluteBridgeName => '글루트 브릿지';

  @override
  String get exerciseGluteBridgeDesc => '3세트 × 20회. 바디 리컴포지션에 탁월.';

  @override
  String get exercisePlankName => '플랭크';

  @override
  String get exercisePlankDesc => '3 × 45초. 강한 코어 = 우아한 자세.';

  @override
  String get exercisePostMealWalkName => '식후 산책';

  @override
  String get exercisePostMealWalkDesc => '15분 가벼운 걷기. 혈당을 30% 낮춥니다.';

  @override
  String get exerciseBreathingName => '4-7-8 호흡법';

  @override
  String get exerciseBreathingDesc => '4초 들이쉬고, 7초 멈추고, 8초 내쉬기. 스트레스를 줄입니다.';

  @override
  String get tipHydrationTitle => '아침 수분 보충';

  @override
  String get tipHydrationDesc => '아침에 물 한 잔은 신진대사를 활성화합니다.';

  @override
  String get tipHarvardPlateTitle => '하버드 플레이트';

  @override
  String get tipHarvardPlateDesc => '½ 채소, ¼ 단백질, ¼ 통곡물.';

  @override
  String get tipPostMealWalkTitle => '식후 산책';

  @override
  String get tipPostMealWalkDesc => '15분 걷기는 혈당을 30% 낮춥니다.';

  @override
  String get tipSleepTitle => '7~8시간 수면';

  @override
  String get tipSleepDesc => '양질의 수면은 건강의 기초입니다.';

  @override
  String get tipOmega3Title => '오메가-3';

  @override
  String get tipOmega3Desc => '등푸른 생선을 주 2~3회.';

  @override
  String get tipStressTitle => '스트레스와 코르티솔';

  @override
  String get tipStressDesc => '명상은 코르티솔과 염증을 줄입니다.';

  @override
  String get tipEatRainbowTitle => '무지개를 먹자';

  @override
  String get tipEatRainbowDesc => '접시가 다채로울수록 더 건강합니다.';

  @override
  String get tipMuscleTitle => '근육 = 장수';

  @override
  String get tipMuscleDesc => '근육량은 장수의 가장 좋은 예측 인자입니다.';

  @override
  String get tipSocialTitle => '사회적 관계';

  @override
  String get tipSocialDesc => '건강한 사회적 관계는 기대 수명을 늘립니다.';

  @override
  String get tipHydrationStudy =>
      '적절한 수분 섭취는 대사, 체온 조절, 장기 기능에 필수적입니다. 가벼운 탈수도 인지 및 신체 능력을 저하시킬 수 있습니다.';

  @override
  String get tipHarvardPlateStudy =>
      '채소(접시의 반), 통곡물, 저지방 단백질이 풍부한 식단은 만성 질환 위험을 최대 25% 줄입니다.';

  @override
  String get tipPostMealWalkStudy => '식후 2-5분의 가벼운 산책만으로도 혈당 급등을 크게 줄일 수 있습니다.';

  @override
  String get tipSleepStudy => '130만 명의 메타분석: 7-8시간 수면이 가장 낮은 사망 위험과 관련됩니다.';

  @override
  String get tipOmega3Study => '생선에서 오메가-3 지방산을 정기적으로 섭취하면 심혈관 사망률이 8% 감소합니다.';

  @override
  String get tipStressStudy => '마음챙김 명상이 코르티솔 수치를 유의하게 감소시킨다는 체계적 고찰.';

  @override
  String get tipEatRainbowStudy =>
      '매일 5가지 다양한 과일과 채소를 먹는 것이 전체 사망률 13% 감소와 관련되었습니다.';

  @override
  String get tipMuscleStudy => '악력은 수축기 혈압보다 사망률의 더 강력한 예측 인자입니다.';

  @override
  String get tipSocialStudy => '308,849명의 메타분석: 강한 사회적 관계가 생존 확률을 50% 높입니다.';

  @override
  String get wellnessTapToReadStudy => '탭하여 연구 읽기';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return '$authors의 연구, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => '전체 연구 읽기';

  @override
  String get profileActiveDays => '활동 일수';

  @override
  String get profileMealsLogged => '기록된 식사';

  @override
  String get profileAverageCalories => '평균 칼로리';

  @override
  String get profileAchievements => '업적';

  @override
  String get profileBadgeFirstStep => '첫 걸음';

  @override
  String get profileBadge7Days => '7일 연속';

  @override
  String get profileBadge30Days => '30일 달성';

  @override
  String get profileBadge50Meals => '50끼 기록';

  @override
  String get profileBadgeFirstRecipe => '첫 레시피';

  @override
  String get profileBadge100Days => '100일 달성';

  @override
  String get profileYourWeight => '내 체중';

  @override
  String get profileNoRecordYet => '아직 기록이 없습니다';

  @override
  String get profileAddWeight => '체중 추가';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => '저장';

  @override
  String get profileWeeklyCalories => '주간 칼로리';

  @override
  String get profileSettings => '설정';

  @override
  String get profileDarkMode => '다크 모드';

  @override
  String get profileDarkModeAutomatic => '시스템에 따라 자동 변경';

  @override
  String get profileNotifications => '알림';

  @override
  String get profileUnits => '단위';

  @override
  String get profileMetric => '미터법';

  @override
  String get profileSignOut => '로그아웃';

  @override
  String get profileLanguage => '언어';

  @override
  String get commonCancel => '취소';

  @override
  String get commonDelete => '삭제';

  @override
  String get commonError => '오류';

  @override
  String get commonSave => '저장';

  @override
  String get commonMeal => '식사';

  @override
  String get commonExcellentChoice => '훌륭한 선택입니다!';

  @override
  String get proverbMensSana => '건강한 몸에 건강한 정신이 깃든다';

  @override
  String get proverbNullaDies => '진보 없는 날은 없다';

  @override
  String get proverbGuttaCavat => '낙수물이 바위를 뚫는다, 꾸준함이 강도를 이긴다';

  @override
  String get proverbFestinaLente => '천천히 서둘러라, 결과는 점차 온다';

  @override
  String get proverbFaberEst => '모든 사람은 자기 운명의 설계자이다';

  @override
  String get proverbPerAspera => '고난을 통해 별에 이른다';

  @override
  String get proverbInMedio => '미덕은 균형 속에 있다';

  @override
  String get proverbOmulSfinteste => '습관에 가치를 부여하는 것은 당신입니다';

  @override
  String get proverbGrijaDeAzi => '오늘의 관심이 내일의 피해를 막는다';

  @override
  String get proverbCineSeScola => '일찍 일어나는 새가 벌레를 잡는다';

  @override
  String get proverbPicaturaMica => '작은 물방울이 큰 돌을 뚫는다';

  @override
  String get cameraAddFood => '음식 추가';

  @override
  String get cameraAddFoodDesc => '추가 방법을 선택하세요';

  @override
  String get cameraScanFood => '음식 스캔';

  @override
  String get cameraScanFoodDesc => '사진을 찍거나 갤러리에서 선택';

  @override
  String get cameraScanBarcode => '바코드';

  @override
  String get cameraScanBarcodeDesc => '제품 바코드를 스캔하세요';

  @override
  String get cameraScanLabel => '영양 성분표';

  @override
  String get cameraScanLabelDesc => '성분표 사진을 찍으세요';

  @override
  String get cameraManualEntry => '직접 입력';

  @override
  String get cameraManualEntryDesc => '영양 정보를 입력하세요';

  @override
  String get cameraScanFridge => '냉장고 스캔';

  @override
  String get cameraScanFridgeDesc => '재료로 레시피를 발견하세요';

  @override
  String get manualEntryTitle => '직접 추가';

  @override
  String get manualEntryFoodName => '음식 이름';

  @override
  String get manualEntryFoodNameHint => '예: 닭가슴살';

  @override
  String get manualEntryEstimate => 'AI로 추정';

  @override
  String get manualEntryEstimating => '값 추정 중...';

  @override
  String get manualEntryEstimated => 'AI가 추정한 값';

  @override
  String get manualEntryOrManual => '또는 직접 입력';

  @override
  String get manualEntryCalories => '칼로리 (kcal)';

  @override
  String get manualEntryProtein => '단백질 (g)';

  @override
  String get manualEntryCarbs => '탄수화물 (g)';

  @override
  String get manualEntryFat => '지방 (g)';

  @override
  String get manualEntryQuantity => '분량';

  @override
  String get manualEntryQuantityHint => '예: 200g, 1개';

  @override
  String get manualEntryAdd => '일지에 추가';

  @override
  String get manualEntrySuccess => '음식이 성공적으로 추가되었습니다!';

  @override
  String get manualEntryRequiredField => '필수 항목';

  @override
  String get manualEntryInvalidNumber => '유효한 숫자를 입력하세요';

  @override
  String get manualEntryNegativeError => '음수는 입력할 수 없습니다';

  @override
  String get manualEntryHighCalorieWarning => '한 끼 2000 kcal 이상';

  @override
  String get wellnessScoreStreak => '연속 기록';

  @override
  String get wellnessScoreExercises => '운동';

  @override
  String get wellnessScoreNutrition => '영양';

  @override
  String get wellnessScoreConsistency => '꾸준함';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points 포인트';
  }

  @override
  String get wellnessProfileError => '프로필 로드 오류.';

  @override
  String get barcodeTitle => '바코드 스캔';

  @override
  String get barcodePointCamera => '바코드에 카메라를 맞추세요';

  @override
  String get barcodeProductNotFound => '제품을 찾을 수 없습니다';

  @override
  String get barcodeProductNotFoundDesc => '이 제품은 데이터베이스에 없습니다';

  @override
  String get barcodeTryAgain => '다시 시도';

  @override
  String get barcodeAddToJournal => '일지에 추가';

  @override
  String get barcodeNutritionPer100g => '100g당 영양 정보';

  @override
  String get barcodeServingSize => '1회 제공량';

  @override
  String get barcodeNoNutrition => '영양 정보를 이용할 수 없습니다';

  @override
  String get barcodeProductAdded => '제품이 성공적으로 추가되었습니다!';

  @override
  String get barcodeServings => '인분';

  @override
  String get labelScanTitle => '성분표 스캔';

  @override
  String get labelScanDesc => '영양 성분표 사진을 찍으세요';

  @override
  String get labelAnalyzing => '영양 성분표 읽는 중...';

  @override
  String get fridgeScanTitle => '냉장고 스캔';

  @override
  String get fridgeScanDesc => '냉장고 안의 사진을 찍으세요';

  @override
  String get fridgeAnalyzing => '냉장고 내용물 분석 중...';

  @override
  String get fridgeIdentifying => '재료 식별 중...';

  @override
  String get fridgeFindingRecipes => '맞는 레시피 찾는 중...';

  @override
  String get fridgeIngredientsFound => '발견된 재료';

  @override
  String get fridgeSuggestedRecipes => '추천 레시피';

  @override
  String get fridgeNoRecipesFound => '맞는 레시피를 찾을 수 없습니다';

  @override
  String get fridgeCookThis => '요리하기';

  @override
  String fridgeServings(int count) {
    return '$count인분';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count분';
  }

  @override
  String get languageSelectionTitle => '언어 선택';

  @override
  String get languageSelectionContinue => '계속';

  @override
  String get recipeCatBreakfast => '아침';

  @override
  String get recipeCatLunch => '점심';

  @override
  String get recipeCatDinner => '저녁';

  @override
  String get recipeCatSnack => '간식';

  @override
  String get recipeByAuthor => '작성자';

  @override
  String get recipeDetailError => '오류';

  @override
  String get recipeTitle_local_1 => '야채 오믈렛';

  @override
  String get recipeCat_local_1 => '아침';

  @override
  String get recipeIng_local_1_0 => '달걀';

  @override
  String get recipeIngQty_local_1_0 => '3개';

  @override
  String get recipeIng_local_1_1 => '빨간 파프리카';

  @override
  String get recipeIngQty_local_1_1 => '½개';

  @override
  String get recipeIng_local_1_2 => '방울토마토';

  @override
  String get recipeIngQty_local_1_2 => '5개';

  @override
  String get recipeIng_local_1_3 => '대파';

  @override
  String get recipeIngQty_local_1_3 => '2줄기';

  @override
  String get recipeIng_local_1_4 => '페타 치즈';

  @override
  String get recipeIngQty_local_1_4 => '30g';

  @override
  String get recipeIng_local_1_5 => '올리브유';

  @override
  String get recipeIngQty_local_1_5 => '1큰술';

  @override
  String get recipeIng_local_1_6 => '소금과 후추';

  @override
  String get recipeIngQty_local_1_6 => '약간';

  @override
  String get recipeStep_local_1_0 => '볼에 달걀을 넣고 소금과 후추를 약간 넣어 풀어준다.';

  @override
  String get recipeStep_local_1_1 => '파프리카와 방울토마토를 작은 정육면체로, 대파를 얇게 썬다.';

  @override
  String get recipeStep_local_1_2 => '논스틱 팬에 올리브유를 중불로 가열한다.';

  @override
  String get recipeStep_local_1_3 => '풀어놓은 달걀을 부어 1-2분간 굳힌다.';

  @override
  String get recipeStep_local_1_4 => '야채와 부순 페타 치즈를 올리고 오믈렛을 접어 2분 더 익힌다.';

  @override
  String get recipeTitle_local_2 => '그릴 닭가슴살';

  @override
  String get recipeCat_local_2 => '점심';

  @override
  String get recipeIng_local_2_0 => '닭가슴살';

  @override
  String get recipeIngQty_local_2_0 => '200g';

  @override
  String get recipeIng_local_2_1 => '올리브유';

  @override
  String get recipeIngQty_local_2_1 => '1큰술';

  @override
  String get recipeIng_local_2_2 => '마늘';

  @override
  String get recipeIngQty_local_2_2 => '2쪽';

  @override
  String get recipeIng_local_2_3 => '레몬';

  @override
  String get recipeIngQty_local_2_3 => '½개';

  @override
  String get recipeIng_local_2_4 => '말린 오레가노';

  @override
  String get recipeIngQty_local_2_4 => '1작은술';

  @override
  String get recipeIng_local_2_5 => '소금과 후추';

  @override
  String get recipeIngQty_local_2_5 => '약간';

  @override
  String get recipeIng_local_2_6 => '모둠 샐러드';

  @override
  String get recipeIngQty_local_2_6 => '곁들임용';

  @override
  String get recipeStep_local_2_0 =>
      '닭가슴살을 올리브유, 다진 마늘, 레몬즙, 오레가노, 소금, 후추로 10분간 재운다.';

  @override
  String get recipeStep_local_2_1 => '그릴 또는 그릴 팬을 센 불로 예열한다.';

  @override
  String get recipeStep_local_2_2 => '양면을 각 5-6분씩 황금빛 그릴 자국이 생길 때까지 굽는다.';

  @override
  String get recipeStep_local_2_3 => '썰기 전에 3분간 고기를 쉬게 한다.';

  @override
  String get recipeStep_local_2_4 => '모둠 샐러드 위에 슬라이스하여 레몬과 함께 낸다.';

  @override
  String get recipeTitle_local_3 => '오버나이트 오츠';

  @override
  String get recipeCat_local_3 => '아침';

  @override
  String get recipeIng_local_3_0 => '귀리';

  @override
  String get recipeIngQty_local_3_0 => '60g';

  @override
  String get recipeIng_local_3_1 => '아몬드 우유';

  @override
  String get recipeIngQty_local_3_1 => '150ml';

  @override
  String get recipeIng_local_3_2 => '그릭 요거트';

  @override
  String get recipeIngQty_local_3_2 => '50g';

  @override
  String get recipeIng_local_3_3 => '치아씨';

  @override
  String get recipeIngQty_local_3_3 => '1큰술';

  @override
  String get recipeIng_local_3_4 => '꿀';

  @override
  String get recipeIngQty_local_3_4 => '1작은술';

  @override
  String get recipeIng_local_3_5 => '모둠 베리';

  @override
  String get recipeIngQty_local_3_5 => '50g';

  @override
  String get recipeIng_local_3_6 => '바나나';

  @override
  String get recipeIngQty_local_3_6 => '½개';

  @override
  String get recipeStep_local_3_0 => '병에 귀리, 아몬드 우유, 요거트, 치아씨를 넣어 섞는다.';

  @override
  String get recipeStep_local_3_1 => '꿀을 넣고 잘 섞는다.';

  @override
  String get recipeStep_local_3_2 => '덮어서 냉장고에 하룻밤(최소 6시간) 둔다.';

  @override
  String get recipeStep_local_3_3 => '아침에 바나나 슬라이스와 모둠 베리를 올린다.';

  @override
  String get recipeTitle_local_4 => '스무디 볼';

  @override
  String get recipeCat_local_4 => '아침';

  @override
  String get recipeIng_local_4_0 => '냉동 바나나';

  @override
  String get recipeIngQty_local_4_0 => '1개';

  @override
  String get recipeIng_local_4_1 => '냉동 모둠 베리';

  @override
  String get recipeIngQty_local_4_1 => '100g';

  @override
  String get recipeIng_local_4_2 => '코코넛 밀크';

  @override
  String get recipeIngQty_local_4_2 => '80ml';

  @override
  String get recipeIng_local_4_3 => '그래놀라';

  @override
  String get recipeIngQty_local_4_3 => '30g';

  @override
  String get recipeIng_local_4_4 => '아마씨';

  @override
  String get recipeIngQty_local_4_4 => '1작은술';

  @override
  String get recipeIng_local_4_5 => '키위';

  @override
  String get recipeIngQty_local_4_5 => '½개';

  @override
  String get recipeStep_local_4_0 =>
      '냉동 바나나, 베리, 코코넛 밀크를 걸쭉하고 크리미해질 때까지 블렌딩한다.';

  @override
  String get recipeStep_local_4_1 => '볼에 담는다.';

  @override
  String get recipeStep_local_4_2 => '그래놀라, 키위 슬라이스, 아마씨로 장식한다.';

  @override
  String get recipeTitle_local_5 => '아보카도 토스트';

  @override
  String get recipeCat_local_5 => '아침';

  @override
  String get recipeIng_local_5_0 => '통밀빵';

  @override
  String get recipeIngQty_local_5_0 => '2장';

  @override
  String get recipeIng_local_5_1 => '잘 익은 아보카도';

  @override
  String get recipeIngQty_local_5_1 => '1개';

  @override
  String get recipeIng_local_5_2 => '레몬';

  @override
  String get recipeIngQty_local_5_2 => '몇 방울';

  @override
  String get recipeIng_local_5_3 => '방울토마토';

  @override
  String get recipeIngQty_local_5_3 => '4개';

  @override
  String get recipeIng_local_5_4 => '칠리 플레이크';

  @override
  String get recipeIngQty_local_5_4 => '선택';

  @override
  String get recipeIng_local_5_5 => '바다소금';

  @override
  String get recipeIngQty_local_5_5 => '약간';

  @override
  String get recipeStep_local_5_0 => '통밀빵을 바삭하게 굽는다.';

  @override
  String get recipeStep_local_5_1 => '아보카도 껍질을 벗기고 포크로 으깨어 레몬즙과 소금을 넣는다.';

  @override
  String get recipeStep_local_5_2 => '토스트에 아보카도 페이스트를 바른다.';

  @override
  String get recipeStep_local_5_3 => '반으로 자른 방울토마토와 칠리 플레이크를 올린다.';

  @override
  String get recipeTitle_local_6 => '그리스 샐러드';

  @override
  String get recipeCat_local_6 => '점심';

  @override
  String get recipeIng_local_6_0 => '오이';

  @override
  String get recipeIngQty_local_6_0 => '1개';

  @override
  String get recipeIng_local_6_1 => '토마토';

  @override
  String get recipeIngQty_local_6_1 => '2개';

  @override
  String get recipeIng_local_6_2 => '청피망';

  @override
  String get recipeIngQty_local_6_2 => '1개';

  @override
  String get recipeIng_local_6_3 => '적양파';

  @override
  String get recipeIngQty_local_6_3 => '½개';

  @override
  String get recipeIng_local_6_4 => '칼라마타 올리브';

  @override
  String get recipeIngQty_local_6_4 => '50g';

  @override
  String get recipeIng_local_6_5 => '페타 치즈';

  @override
  String get recipeIngQty_local_6_5 => '80g';

  @override
  String get recipeIng_local_6_6 => '엑스트라 버진 올리브유';

  @override
  String get recipeIngQty_local_6_6 => '2큰술';

  @override
  String get recipeIng_local_6_7 => '말린 오레가노';

  @override
  String get recipeIngQty_local_6_7 => '½작은술';

  @override
  String get recipeStep_local_6_0 => '오이, 토마토, 피망을 큰 조각으로 자른다.';

  @override
  String get recipeStep_local_6_1 => '적양파를 얇은 반달 모양으로 자른다.';

  @override
  String get recipeStep_local_6_2 => '큰 볼에 야채를 섞고 올리브를 넣는다.';

  @override
  String get recipeStep_local_6_3 => '페타 치즈를 위에 올린다(통째로 또는 부셔서).';

  @override
  String get recipeStep_local_6_4 => '올리브유를 뿌리고 오레가노를 뿌린다.';

  @override
  String get recipeTitle_local_7 => '참치 파스타';

  @override
  String get recipeCat_local_7 => '저녁';

  @override
  String get recipeIng_local_7_0 => '통밀 펜네';

  @override
  String get recipeIngQty_local_7_0 => '100g';

  @override
  String get recipeIng_local_7_1 => '참치 통조림(물)';

  @override
  String get recipeIngQty_local_7_1 => '1캔';

  @override
  String get recipeIng_local_7_2 => '방울토마토';

  @override
  String get recipeIngQty_local_7_2 => '8개';

  @override
  String get recipeIng_local_7_3 => '마늘';

  @override
  String get recipeIngQty_local_7_3 => '2쪽';

  @override
  String get recipeIng_local_7_4 => '올리브유';

  @override
  String get recipeIngQty_local_7_4 => '1큰술';

  @override
  String get recipeIng_local_7_5 => '생바질';

  @override
  String get recipeIngQty_local_7_5 => '몇 장';

  @override
  String get recipeIng_local_7_6 => '파르메산 치즈';

  @override
  String get recipeIngQty_local_7_6 => '15g';

  @override
  String get recipeStep_local_7_0 => '포장 설명에 따라 파스타를 삶는다.';

  @override
  String get recipeStep_local_7_1 => '물을 빼고 삶은 물 50ml을 남긴다.';

  @override
  String get recipeStep_local_7_2 => '큰 팬에 올리브유로 마늘을 30초간 볶는다.';

  @override
  String get recipeStep_local_7_3 => '반으로 자른 방울토마토를 넣고 3-4분 익힌다.';

  @override
  String get recipeStep_local_7_4 => '물기를 뺀 참치와 삶은 파스타, 삶은 물을 약간 넣는다.';

  @override
  String get recipeTitle_local_8 => '크림 토마토 수프';

  @override
  String get recipeCat_local_8 => '점심';

  @override
  String get recipeIng_local_8_0 => '구운 토마토 통조림';

  @override
  String get recipeIngQty_local_8_0 => '400g';

  @override
  String get recipeIng_local_8_1 => '양파';

  @override
  String get recipeIngQty_local_8_1 => '1개';

  @override
  String get recipeIng_local_8_2 => '마늘';

  @override
  String get recipeIngQty_local_8_2 => '3쪽';

  @override
  String get recipeIng_local_8_3 => '채소 육수';

  @override
  String get recipeIngQty_local_8_3 => '200ml';

  @override
  String get recipeIng_local_8_4 => '요리용 크림';

  @override
  String get recipeIngQty_local_8_4 => '50ml';

  @override
  String get recipeIng_local_8_5 => '올리브유';

  @override
  String get recipeIngQty_local_8_5 => '1큰술';

  @override
  String get recipeIng_local_8_6 => '말린 바질';

  @override
  String get recipeIngQty_local_8_6 => '1작은술';

  @override
  String get recipeIng_local_8_7 => '소금과 후추';

  @override
  String get recipeIngQty_local_8_7 => '약간';

  @override
  String get recipeStep_local_8_0 => '다진 양파와 마늘을 올리브유에 3-4분 볶는다.';

  @override
  String get recipeStep_local_8_1 => '통조림 토마토, 육수, 바질을 넣고 15분간 끓인다.';

  @override
  String get recipeStep_local_8_2 => '핸드 블렌더로 부드럽게 간다.';

  @override
  String get recipeStep_local_8_3 => '크림을 넣어 섞고 소금과 후추로 간한다.';

  @override
  String get recipeStep_local_8_4 => '크림과 크루통을 곁들여 뜨겁게 낸다.';

  @override
  String get recipeTitle_local_9 => '그릴 연어';

  @override
  String get recipeCat_local_9 => '저녁';

  @override
  String get recipeIng_local_9_0 => '연어 필렛';

  @override
  String get recipeIngQty_local_9_0 => '180g';

  @override
  String get recipeIng_local_9_1 => '올리브유';

  @override
  String get recipeIngQty_local_9_1 => '1큰술';

  @override
  String get recipeIng_local_9_2 => '레몬';

  @override
  String get recipeIngQty_local_9_2 => '1개';

  @override
  String get recipeIng_local_9_3 => '생딜';

  @override
  String get recipeIngQty_local_9_3 => '2큰술';

  @override
  String get recipeIng_local_9_4 => '아스파라거스';

  @override
  String get recipeIngQty_local_9_4 => '100g';

  @override
  String get recipeIng_local_9_5 => '소금과 후추';

  @override
  String get recipeIngQty_local_9_5 => '약간';

  @override
  String get recipeStep_local_9_0 => '연어 필렛에 소금, 후추, 레몬즙으로 밑간한다.';

  @override
  String get recipeStep_local_9_1 => '그릴을 센 불로 예열한다.';

  @override
  String get recipeStep_local_9_2 => '연어에 올리브유를 바른다.';

  @override
  String get recipeStep_local_9_3 => '껍질 면을 아래로 4분 굽고, 뒤집어 3분 더 굽는다.';

  @override
  String get recipeStep_local_9_4 => '동시에 기름 바른 아스파라거스를 3-4분 굽는다.';

  @override
  String get recipeTitle_local_10 => '시저 샐러드';

  @override
  String get recipeCat_local_10 => '점심';

  @override
  String get recipeIng_local_10_0 => '로메인 상추';

  @override
  String get recipeIngQty_local_10_0 => '1통(대)';

  @override
  String get recipeIng_local_10_1 => '그릴 닭가슴살';

  @override
  String get recipeIngQty_local_10_1 => '120g';

  @override
  String get recipeIng_local_10_2 => '파르메산 치즈';

  @override
  String get recipeIngQty_local_10_2 => '30g';

  @override
  String get recipeIng_local_10_3 => '크루통';

  @override
  String get recipeIngQty_local_10_3 => '30g';

  @override
  String get recipeIng_local_10_4 => '시저 드레싱';

  @override
  String get recipeIngQty_local_10_4 => '2큰술';

  @override
  String get recipeIng_local_10_5 => '레몬';

  @override
  String get recipeIngQty_local_10_5 => '몇 방울';

  @override
  String get recipeStep_local_10_0 => '로메인 상추를 씻어 큰 조각으로 뜯는다.';

  @override
  String get recipeStep_local_10_1 => '조리된 닭가슴살을 얇게 자른다.';

  @override
  String get recipeStep_local_10_2 => '상추에 시저 드레싱을 넣어 버무린다.';

  @override
  String get recipeStep_local_10_3 => '닭고기, 크루통, 파르메산 치즈를 올린다.';

  @override
  String get recipeStep_local_10_4 => '레몬을 몇 방울 뿌려 바로 낸다.';

  @override
  String get recipeTitle_local_11 => '치즈 폴렌타';

  @override
  String get recipeCat_local_11 => '저녁';

  @override
  String get recipeIng_local_11_0 => '옥수수 가루';

  @override
  String get recipeIngQty_local_11_0 => '100g';

  @override
  String get recipeIng_local_11_1 => '물';

  @override
  String get recipeIngQty_local_11_1 => '400ml';

  @override
  String get recipeIng_local_11_2 => '텔레메아 치즈';

  @override
  String get recipeIngQty_local_11_2 => '80g';

  @override
  String get recipeIng_local_11_3 => '사워크림';

  @override
  String get recipeIngQty_local_11_3 => '50g';

  @override
  String get recipeIng_local_11_4 => '버터';

  @override
  String get recipeIngQty_local_11_4 => '15g';

  @override
  String get recipeIng_local_11_5 => '소금';

  @override
  String get recipeIngQty_local_11_5 => '½작은술';

  @override
  String get recipeStep_local_11_0 => '냄비에 소금을 넣은 물을 끓인다.';

  @override
  String get recipeStep_local_11_1 => '끓으면 옥수수 가루를 저어가며 천천히 넣는다.';

  @override
  String get recipeStep_local_11_2 => '약불에서 가끔 저어가며 20분간 익힌다.';

  @override
  String get recipeStep_local_11_3 => '뜨거운 폴렌타에 부순 텔레메아 치즈, 사워크림, 버터를 올려 낸다.';

  @override
  String get recipeTitle_local_12 => '부다 볼';

  @override
  String get recipeCat_local_12 => '점심';

  @override
  String get recipeIng_local_12_0 => '현미';

  @override
  String get recipeIngQty_local_12_0 => '80g(건조)';

  @override
  String get recipeIng_local_12_1 => '병아리콩 통조림';

  @override
  String get recipeIngQty_local_12_1 => '100g';

  @override
  String get recipeIng_local_12_2 => '아보카도';

  @override
  String get recipeIngQty_local_12_2 => '½개';

  @override
  String get recipeIng_local_12_3 => '에다마메';

  @override
  String get recipeIngQty_local_12_3 => '50g';

  @override
  String get recipeIng_local_12_4 => '당근';

  @override
  String get recipeIngQty_local_12_4 => '1개';

  @override
  String get recipeIng_local_12_5 => '적채';

  @override
  String get recipeIngQty_local_12_5 => '50g';

  @override
  String get recipeIng_local_12_6 => '타히니 소스';

  @override
  String get recipeIngQty_local_12_6 => '2큰술';

  @override
  String get recipeIng_local_12_7 => '참깨';

  @override
  String get recipeIngQty_local_12_7 => '1작은술';

  @override
  String get recipeStep_local_12_0 => '포장 설명에 따라 현미를 짓는다.';

  @override
  String get recipeStep_local_12_1 => '당근을 채 썰고 적채를 가늘게 자른다.';

  @override
  String get recipeStep_local_12_2 => '아보카도를 슬라이스한다.';

  @override
  String get recipeStep_local_12_3 => '팬에 파프리카 가루와 소금을 약간 넣고 병아리콩을 3분간 데운다.';

  @override
  String get recipeStep_local_12_4 => '볼에 담는다: 현미, 병아리콩, 아보카도, 에다마메, 당근, 적채.';

  @override
  String get recipeTitle_local_13 => '프로틴 팬케이크';

  @override
  String get recipeCat_local_13 => '아침';

  @override
  String get recipeIng_local_13_0 => '잘 익은 바나나';

  @override
  String get recipeIngQty_local_13_0 => '1개';

  @override
  String get recipeIng_local_13_1 => '달걀';

  @override
  String get recipeIngQty_local_13_1 => '2개';

  @override
  String get recipeIng_local_13_2 => '바닐라 유청 프로틴';

  @override
  String get recipeIngQty_local_13_2 => '30g';

  @override
  String get recipeIng_local_13_3 => '귀리';

  @override
  String get recipeIngQty_local_13_3 => '30g';

  @override
  String get recipeIng_local_13_4 => '베이킹 소다';

  @override
  String get recipeIngQty_local_13_4 => '약간';

  @override
  String get recipeIng_local_13_5 => '모둠 베리';

  @override
  String get recipeIngQty_local_13_5 => '토핑용';

  @override
  String get recipeIng_local_13_6 => '메이플 시럽';

  @override
  String get recipeIngQty_local_13_6 => '1작은술';

  @override
  String get recipeStep_local_13_0 =>
      '바나나, 달걀, 프로틴, 귀리, 베이킹 소다를 부드러운 반죽이 될 때까지 블렌딩한다.';

  @override
  String get recipeStep_local_13_1 => '논스틱 팬을 중약불로 가열한다.';

  @override
  String get recipeStep_local_13_2 => '팬케이크 1개당 약 2큰술의 반죽을 붓는다.';

  @override
  String get recipeStep_local_13_3 => '한 면을 2분(거품이 생길 때까지) 굽고 뒤집어 1분 굽는다.';

  @override
  String get recipeStep_local_13_4 => '쌓아서 모둠 베리와 메이플 시럽을 곁들여 낸다.';

  @override
  String get recipeTitle_local_14 => '치킨 랩';

  @override
  String get recipeCat_local_14 => '점심';

  @override
  String get recipeIng_local_14_0 => '통밀 토르티야';

  @override
  String get recipeIngQty_local_14_0 => '1장(대)';

  @override
  String get recipeIng_local_14_1 => '조리된 닭가슴살';

  @override
  String get recipeIngQty_local_14_1 => '120g';

  @override
  String get recipeIng_local_14_2 => '아이스버그 상추';

  @override
  String get recipeIngQty_local_14_2 => '2장';

  @override
  String get recipeIng_local_14_3 => '토마토';

  @override
  String get recipeIngQty_local_14_3 => '½개';

  @override
  String get recipeIng_local_14_4 => '그릭 요거트';

  @override
  String get recipeIngQty_local_14_4 => '2큰술';

  @override
  String get recipeIng_local_14_5 => '디종 머스터드';

  @override
  String get recipeIngQty_local_14_5 => '1작은술';

  @override
  String get recipeIng_local_14_6 => '옥수수 알갱이';

  @override
  String get recipeIngQty_local_14_6 => '30g';

  @override
  String get recipeStep_local_14_0 => '요거트와 머스터드를 섞어 드레싱을 만든다.';

  @override
  String get recipeStep_local_14_1 => '토르티야에 드레싱을 바른다.';

  @override
  String get recipeStep_local_14_2 => '뜯은 상추, 슬라이스 닭고기, 토마토, 옥수수를 올린다.';

  @override
  String get recipeStep_local_14_3 => '양 끝을 접어 토르티야를 단단히 만다.';

  @override
  String get recipeStep_local_14_4 => '대각선으로 반으로 잘라 낸다.';

  @override
  String get recipeTitle_local_15 => '퀴노아 볼';

  @override
  String get recipeCat_local_15 => '저녁';

  @override
  String get recipeIng_local_15_0 => '퀴노아';

  @override
  String get recipeIngQty_local_15_0 => '80g(건조)';

  @override
  String get recipeIng_local_15_1 => '고구마';

  @override
  String get recipeIngQty_local_15_1 => '1개(중)';

  @override
  String get recipeIng_local_15_2 => '생시금치';

  @override
  String get recipeIngQty_local_15_2 => '50g';

  @override
  String get recipeIng_local_15_3 => '병아리콩 통조림';

  @override
  String get recipeIngQty_local_15_3 => '80g';

  @override
  String get recipeIng_local_15_4 => '건조 토마토';

  @override
  String get recipeIngQty_local_15_4 => '30g';

  @override
  String get recipeIng_local_15_5 => '올리브유';

  @override
  String get recipeIngQty_local_15_5 => '1큰술';

  @override
  String get recipeIng_local_15_6 => '레몬';

  @override
  String get recipeIngQty_local_15_6 => '½개';

  @override
  String get recipeIng_local_15_7 => '호박씨';

  @override
  String get recipeIngQty_local_15_7 => '1큰술';

  @override
  String get recipeStep_local_15_0 => '설명에 따라 퀴노아를 삶는다(보통 2배 물에 15분).';

  @override
  String get recipeStep_local_15_1 => '고구마를 깍둑썰기하여 약간의 기름과 함께 200°C에서 15분 굽는다.';

  @override
  String get recipeStep_local_15_2 => '팬에 파프리카 가루를 약간 넣어 병아리콩을 데운다.';

  @override
  String get recipeStep_local_15_3 => '볼에 담는다: 퀴노아, 고구마, 시금치, 병아리콩, 건조 토마토.';

  @override
  String get recipeStep_local_15_4 => '올리브유와 레몬즙을 뿌리고 호박씨를 올린다.';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => '체질량지수';

  @override
  String get profileBmiUnderweight => '저체중';

  @override
  String get profileBmiNormal => '정상';

  @override
  String get profileBmiOverweight => '과체중';

  @override
  String get profileBmiObese => '비만';

  @override
  String get homeLongevityScore => '장수 점수';

  @override
  String homeBiologicalAge(int age) {
    return '당신의 몸은 $age세입니다';
  }

  @override
  String get homeLongevityMotivationHigh => '훌륭합니다! 계속 이렇게!';

  @override
  String get homeLongevityMotivationMedium => '좋은 진전이에요, 계속하세요!';

  @override
  String get homeLongevityMotivationLow => '모든 걸음이 중요합니다!';

  @override
  String homeLongevityYearsAdded(int years) {
    return '당신은 삶에 $years년을 더하고 있습니다';
  }

  @override
  String homeStreakDays(int count) {
    return '$count일';
  }

  @override
  String get profileBadge200Meals => '200끼 기록';

  @override
  String get profileBadge365Days => '365일 달성';

  @override
  String get profileBadgeHealthyBmi => '건강한 BMI';

  @override
  String get wellnessAiGuidance => '맞춤형 안내';

  @override
  String get aiGuidanceLowCalories =>
      '오늘 충분히 먹지 못했습니다. 몸에 에너지를 공급하는 것을 잊지 마세요!';

  @override
  String get aiGuidanceHighCalories => '목표를 조금 초과했습니다. 내일은 새로운 날이에요!';

  @override
  String get aiGuidanceGoodCalories => '훌륭합니다! 오늘 칼로리 목표에 맞게 가고 있어요.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count일 연속! 당신의 습관이 장수를 만들고 있습니다.';
  }

  @override
  String get aiGuidanceExerciseDone => '모든 운동 완료! 장수 점수가 올라가고 있습니다.';

  @override
  String get aiGuidanceExerciseReminder =>
      '오늘 아직 해야 할 운동이 있습니다. 모든 움직임이 중요합니다!';

  @override
  String get aiGuidanceHydration => '물을 잊지 마세요! 수분 보충은 에너지의 열쇠입니다.';

  @override
  String get aiGuidanceWalk => '식후 15분 걷기는 혈당을 30% 낮춥니다.';

  @override
  String get authEmailLabel => '이메일';

  @override
  String get authPasswordLabel => '비밀번호';

  @override
  String get languageSelectionSubtitle => '나중에 설정에서 변경할 수 있습니다';

  @override
  String get offlineBanner => '인터넷 연결 없음';

  @override
  String get onboardingDietaryTitle => '식단 선호도?';

  @override
  String get onboardingDietarySubtitle => '레시피와 팁을 맞춤형으로 제공합니다';

  @override
  String get onboardingDietaryNone => '제한 없음';

  @override
  String get onboardingDietaryVegetarian => '채식';

  @override
  String get onboardingDietaryVegan => '비건';

  @override
  String get onboardingDietaryPescatarian => '페스코';

  @override
  String get onboardingDietaryKeto => '키토';

  @override
  String get onboardingDietaryPaleo => '팔레오';

  @override
  String get onboardingWaterTitle => '일일 수분 목표';

  @override
  String get onboardingWaterSubtitle => '하루에 물 몇 잔?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count잔';
  }

  @override
  String get onboardingMealsTitle => '하루 식사 횟수';

  @override
  String get onboardingMealsSubtitle => '보통 몇 끼를 드시나요?';

  @override
  String onboardingMealsCount(int count) {
    return '$count끼';
  }

  @override
  String get onboardingNotifTitle => '꾸준히 유지하세요';

  @override
  String get onboardingNotifSubtitle => '식사, 수분, 운동에 대한 부드러운 알림을 받으세요';

  @override
  String get onboardingNotifEnable => '알림 활성화';

  @override
  String get onboardingNotifSkip => '나중에';

  @override
  String get recipeTitle_local_16 => '사르말레 (양배추 롤)';

  @override
  String get recipeCat_local_16 => '저녁';

  @override
  String get recipeIng_local_16_0 => '시큼한 양배추 잎';

  @override
  String get recipeIngQty_local_16_0 => '8장';

  @override
  String get recipeIng_local_16_1 => '혼합 다진 고기';

  @override
  String get recipeIngQty_local_16_1 => '400g';

  @override
  String get recipeIng_local_16_2 => '쌀';

  @override
  String get recipeIngQty_local_16_2 => '80g';

  @override
  String get recipeIng_local_16_3 => '양파';

  @override
  String get recipeIngQty_local_16_3 => '1개';

  @override
  String get recipeIng_local_16_4 => '토마토 페이스트';

  @override
  String get recipeIngQty_local_16_4 => '2큰술';

  @override
  String get recipeIng_local_16_5 => '사워크림';

  @override
  String get recipeIngQty_local_16_5 => '100g';

  @override
  String get recipeIng_local_16_6 => '소금과 후추';

  @override
  String get recipeIngQty_local_16_6 => '약간';

  @override
  String get recipeStep_local_16_0 =>
      '다진 고기에 익힌 쌀, 잘게 다진 양파, 소금, 후추를 섞어 속을 만든다.';

  @override
  String get recipeStep_local_16_1 => '양배추 잎에 속을 한 숟가락씩 올리고 양쪽 끝을 접으며 단단히 만다.';

  @override
  String get recipeStep_local_16_2 =>
      '두꺼운 냄비에 롤을 겹겹이 쌓고, 층마다 물에 푼 토마토 페이스트를 넣는다.';

  @override
  String get recipeStep_local_16_3 => '뚜껑을 덮고 약불에서 2시간 동안 끓이며, 수시로 물 양을 확인한다.';

  @override
  String get recipeStep_local_16_4 => '사워크림을 곁들여 뜨겁게 낸다.';

  @override
  String get recipeTitle_local_17 => '초르바 데 부르타 (양 내장 수프)';

  @override
  String get recipeCat_local_17 => '점심';

  @override
  String get recipeIng_local_17_0 => '소 양';

  @override
  String get recipeIngQty_local_17_0 => '500g';

  @override
  String get recipeIng_local_17_1 => '양파';

  @override
  String get recipeIngQty_local_17_1 => '1개';

  @override
  String get recipeIng_local_17_2 => '당근';

  @override
  String get recipeIngQty_local_17_2 => '1개';

  @override
  String get recipeIng_local_17_3 => '마늘';

  @override
  String get recipeIngQty_local_17_3 => '4쪽';

  @override
  String get recipeIng_local_17_4 => '사워크림';

  @override
  String get recipeIngQty_local_17_4 => '200g';

  @override
  String get recipeIng_local_17_5 => '달걀노른자';

  @override
  String get recipeIngQty_local_17_5 => '2개';

  @override
  String get recipeIng_local_17_6 => '식초';

  @override
  String get recipeIngQty_local_17_6 => '2큰술';

  @override
  String get recipeIng_local_17_7 => '매운 고추';

  @override
  String get recipeIngQty_local_17_7 => '약간';

  @override
  String get recipeStep_local_17_0 => '깨끗이 손질한 양을 소금물에 2-3시간 동안 부드러워질 때까지 삶는다.';

  @override
  String get recipeStep_local_17_1 => '익힌 양을 얇은 줄기 모양으로 자른다.';

  @override
  String get recipeStep_local_17_2 => '다진 양파와 간 당근을 볶고 양 육수에 넣는다.';

  @override
  String get recipeStep_local_17_3 => '15분간 끓인 후 양 줄기를 넣는다.';

  @override
  String get recipeStep_local_17_4 =>
      '달걀노른자, 사워크림, 식초를 섞고 뜨거운 육수로 온도를 맞춘 뒤 수프에 넣어 섞는다.';

  @override
  String get recipeStep_local_17_5 => '매운 고추와 식초를 곁들여 뜨겁게 낸다.';

  @override
  String get recipeTitle_local_18 => '아르데이 움플루치 (속 채운 피망)';

  @override
  String get recipeCat_local_18 => '저녁';

  @override
  String get recipeIng_local_18_0 => '피망';

  @override
  String get recipeIngQty_local_18_0 => '4개';

  @override
  String get recipeIng_local_18_1 => '돼지고기와 소고기 혼합 다짐육';

  @override
  String get recipeIngQty_local_18_1 => '300g';

  @override
  String get recipeIng_local_18_2 => '쌀';

  @override
  String get recipeIngQty_local_18_2 => '60g';

  @override
  String get recipeIng_local_18_3 => '양파';

  @override
  String get recipeIngQty_local_18_3 => '1개';

  @override
  String get recipeIng_local_18_4 => '토마토 통조림';

  @override
  String get recipeIngQty_local_18_4 => '400g';

  @override
  String get recipeIng_local_18_5 => '사워크림';

  @override
  String get recipeIngQty_local_18_5 => '100g';

  @override
  String get recipeIng_local_18_6 => '생파슬리';

  @override
  String get recipeIngQty_local_18_6 => '한 줌';

  @override
  String get recipeStep_local_18_0 => '피망 속을 파내고 씨와 막을 제거한다.';

  @override
  String get recipeStep_local_18_1 =>
      '다진 고기에 익힌 쌀, 다진 양파, 다진 파슬리, 소금, 후추를 섞는다.';

  @override
  String get recipeStep_local_18_2 => '각 피망에 속을 채우고 냄비에 세워 담는다.';

  @override
  String get recipeStep_local_18_3 =>
      '토마토 통조림을 피망 위에 붓고 물을 절반까지 채운 뒤 45분간 끓인다.';

  @override
  String get recipeStep_local_18_4 => '사워크림을 올려 낸다.';

  @override
  String get recipeTitle_local_19 => '에너지볼';

  @override
  String get recipeCat_local_19 => '간식';

  @override
  String get recipeIng_local_19_0 => '귀리';

  @override
  String get recipeIngQty_local_19_0 => '100g';

  @override
  String get recipeIng_local_19_1 => '땅콩버터';

  @override
  String get recipeIngQty_local_19_1 => '60g';

  @override
  String get recipeIng_local_19_2 => '꿀';

  @override
  String get recipeIngQty_local_19_2 => '30g';

  @override
  String get recipeIng_local_19_3 => '다크 초콜릿 칩';

  @override
  String get recipeIngQty_local_19_3 => '30g';

  @override
  String get recipeIng_local_19_4 => '치아씨';

  @override
  String get recipeIngQty_local_19_4 => '1큰술';

  @override
  String get recipeIng_local_19_5 => '코코넛 플레이크';

  @override
  String get recipeIngQty_local_19_5 => '굴리기용';

  @override
  String get recipeStep_local_19_0 => '볼에 귀리, 땅콩버터, 꿀, 초콜릿 칩, 치아씨를 넣어 섞는다.';

  @override
  String get recipeStep_local_19_1 => '혼합물을 냉장고에 15분간 넣어 단단하게 한다.';

  @override
  String get recipeStep_local_19_2 => '젖은 손으로 한 입 크기의 볼을 만든다.';

  @override
  String get recipeStep_local_19_3 => '각 볼을 코코넛 플레이크에 굴리고 최소 30분간 냉장 보관한다.';

  @override
  String get recipeTitle_local_20 => '데리야끼 연어 볼';

  @override
  String get recipeCat_local_20 => '저녁';

  @override
  String get recipeIng_local_20_0 => '연어 필렛';

  @override
  String get recipeIngQty_local_20_0 => '200g';

  @override
  String get recipeIng_local_20_1 => '간장';

  @override
  String get recipeIngQty_local_20_1 => '2큰술';

  @override
  String get recipeIng_local_20_2 => '꿀';

  @override
  String get recipeIngQty_local_20_2 => '1큰술';

  @override
  String get recipeIng_local_20_3 => '참기름';

  @override
  String get recipeIngQty_local_20_3 => '1작은술';

  @override
  String get recipeIng_local_20_4 => '찐 브로콜리';

  @override
  String get recipeIngQty_local_20_4 => '100g';

  @override
  String get recipeIng_local_20_5 => '자스민 쌀';

  @override
  String get recipeIngQty_local_20_5 => '100g(건조)';

  @override
  String get recipeIng_local_20_6 => '참깨';

  @override
  String get recipeIngQty_local_20_6 => '1작은술';

  @override
  String get recipeStep_local_20_0 => '간장, 꿀, 참기름을 섞어 데리야끼 소스를 만든다.';

  @override
  String get recipeStep_local_20_1 => '연어를 소스의 절반에 10분간 재운다.';

  @override
  String get recipeStep_local_20_2 => '포장 설명에 따라 밥을 짓고 브로콜리를 찐다.';

  @override
  String get recipeStep_local_20_3 => '연어를 팬에서 양면 각 3-4분씩 굽고, 남은 소스를 발라준다.';

  @override
  String get recipeStep_local_20_4 => '볼에 밥과 브로콜리를 담고 참깨를 뿌려 낸다.';

  @override
  String get recipeTitle_local_21 => '가스파초';

  @override
  String get recipeCat_local_21 => '점심';

  @override
  String get recipeIng_local_21_0 => '잘 익은 토마토';

  @override
  String get recipeIngQty_local_21_0 => '500g';

  @override
  String get recipeIng_local_21_1 => '오이';

  @override
  String get recipeIngQty_local_21_1 => '1개';

  @override
  String get recipeIng_local_21_2 => '빨간 파프리카';

  @override
  String get recipeIngQty_local_21_2 => '1개';

  @override
  String get recipeIng_local_21_3 => '마늘';

  @override
  String get recipeIngQty_local_21_3 => '1쪽';

  @override
  String get recipeIng_local_21_4 => '올리브유';

  @override
  String get recipeIngQty_local_21_4 => '2큰술';

  @override
  String get recipeIng_local_21_5 => '셰리 식초';

  @override
  String get recipeIngQty_local_21_5 => '1큰술';

  @override
  String get recipeStep_local_21_0 => '토마토, 오이, 파프리카를 큼직하게 자른다.';

  @override
  String get recipeStep_local_21_1 =>
      '모든 채소를 마늘, 올리브유, 식초와 함께 부드러워질 때까지 블렌딩한다.';

  @override
  String get recipeStep_local_21_2 => '소금과 후추로 간하고 최소 1시간 냉장 보관한다.';

  @override
  String get recipeStep_local_21_3 => '올리브유를 뿌리고 다진 오이를 올려 차갑게 낸다.';

  @override
  String get recipeTitle_local_22 => '칠면조 볶음';

  @override
  String get recipeCat_local_22 => '저녁';

  @override
  String get recipeIng_local_22_0 => '칠면조 가슴살';

  @override
  String get recipeIngQty_local_22_0 => '250g';

  @override
  String get recipeIng_local_22_1 => '모둠 파프리카';

  @override
  String get recipeIngQty_local_22_1 => '200g';

  @override
  String get recipeIng_local_22_2 => '브로콜리 꽃';

  @override
  String get recipeIngQty_local_22_2 => '100g';

  @override
  String get recipeIng_local_22_3 => '간장';

  @override
  String get recipeIngQty_local_22_3 => '2큰술';

  @override
  String get recipeIng_local_22_4 => '생강';

  @override
  String get recipeIngQty_local_22_4 => '간 것 1작은술';

  @override
  String get recipeIng_local_22_5 => '마늘';

  @override
  String get recipeIngQty_local_22_5 => '2쪽';

  @override
  String get recipeIng_local_22_6 => '현미';

  @override
  String get recipeIngQty_local_22_6 => '100g(건조)';

  @override
  String get recipeStep_local_22_0 => '포장 설명에 따라 현미를 짓는다.';

  @override
  String get recipeStep_local_22_1 => '칠면조를 스트립으로 잘라 뜨거운 웍에서 3-4분간 볶는다.';

  @override
  String get recipeStep_local_22_2 =>
      '슬라이스 파프리카, 브로콜리, 다진 마늘, 간 생강을 넣고 4분간 익힌다.';

  @override
  String get recipeStep_local_22_3 => '간장을 부어 골고루 버무린다.';

  @override
  String get recipeStep_local_22_4 => '현미 위에 볶음을 올려 낸다.';

  @override
  String get recipeTitle_local_23 => '달걀흰자 오믈렛';

  @override
  String get recipeCat_local_23 => '아침';

  @override
  String get recipeIng_local_23_0 => '달걀흰자';

  @override
  String get recipeIngQty_local_23_0 => '5개분';

  @override
  String get recipeIng_local_23_1 => '생시금치';

  @override
  String get recipeIngQty_local_23_1 => '30g';

  @override
  String get recipeIng_local_23_2 => '버섯';

  @override
  String get recipeIngQty_local_23_2 => '50g';

  @override
  String get recipeIng_local_23_3 => '저지방 치즈';

  @override
  String get recipeIngQty_local_23_3 => '20g';

  @override
  String get recipeIng_local_23_4 => '방울토마토';

  @override
  String get recipeIngQty_local_23_4 => '4개';

  @override
  String get recipeIng_local_23_5 => '소금과 후추';

  @override
  String get recipeIngQty_local_23_5 => '약간';

  @override
  String get recipeStep_local_23_0 => '달걀흰자에 소금과 후추를 넣고 살짝 거품이 날 때까지 풀어준다.';

  @override
  String get recipeStep_local_23_1 => '논스틱 팬에서 슬라이스한 버섯과 시금치를 2분간 볶는다.';

  @override
  String get recipeStep_local_23_2 => '달걀흰자를 부어 중약불에서 거의 굳을 때까지 익힌다.';

  @override
  String get recipeStep_local_23_3 => '반으로 자른 토마토와 치즈를 올리고 접어 바로 낸다.';

  @override
  String get recipeTitle_local_24 => '허브 양갈비';

  @override
  String get recipeCat_local_24 => '저녁';

  @override
  String get recipeIng_local_24_0 => '양갈비';

  @override
  String get recipeIngQty_local_24_0 => '4개';

  @override
  String get recipeIng_local_24_1 => '생로즈마리';

  @override
  String get recipeIngQty_local_24_1 => '2줄기';

  @override
  String get recipeIng_local_24_2 => '생타임';

  @override
  String get recipeIngQty_local_24_2 => '2줄기';

  @override
  String get recipeIng_local_24_3 => '마늘';

  @override
  String get recipeIngQty_local_24_3 => '3쪽';

  @override
  String get recipeIng_local_24_4 => '올리브유';

  @override
  String get recipeIngQty_local_24_4 => '2큰술';

  @override
  String get recipeIng_local_24_5 => '레몬';

  @override
  String get recipeIngQty_local_24_5 => '1개';

  @override
  String get recipeIng_local_24_6 => '고구마';

  @override
  String get recipeIngQty_local_24_6 => '1개(중)';

  @override
  String get recipeIng_local_24_7 => '소금과 후추';

  @override
  String get recipeIngQty_local_24_7 => '약간';

  @override
  String get recipeStep_local_24_0 =>
      '양갈비에 올리브유, 다진 마늘, 다진 로즈마리와 타임, 소금, 후추를 골고루 바른다.';

  @override
  String get recipeStep_local_24_1 => '실온에서 20분간 재운다.';

  @override
  String get recipeStep_local_24_2 => '그 사이 고구마를 깍둑썰기하여 200°C에서 20분간 굽는다.';

  @override
  String get recipeStep_local_24_3 =>
      '무쇠 팬을 센 불로 달군다. 양갈비를 양면 각 3분씩 굽는다(미디엄 레어).';

  @override
  String get recipeStep_local_24_4 => '서빙 전 5분간 고기를 쉬게 한다.';

  @override
  String get recipeStep_local_24_5 => '구운 고구마와 레몬즙을 곁들여 플레이팅한다.';

  @override
  String get recipeTitle_local_25 => '바나나 오트 스무디';

  @override
  String get recipeCat_local_25 => '아침';

  @override
  String get recipeIng_local_25_0 => '잘 익은 바나나';

  @override
  String get recipeIngQty_local_25_0 => '1개';

  @override
  String get recipeIng_local_25_1 => '귀리';

  @override
  String get recipeIngQty_local_25_1 => '30g';

  @override
  String get recipeIng_local_25_2 => '우유';

  @override
  String get recipeIngQty_local_25_2 => '200ml';

  @override
  String get recipeIng_local_25_3 => '시나몬';

  @override
  String get recipeIngQty_local_25_3 => '1/2작은술';

  @override
  String get recipeIng_local_25_4 => '꿀';

  @override
  String get recipeIngQty_local_25_4 => '1작은술';

  @override
  String get recipeIng_local_25_5 => '얼음';

  @override
  String get recipeIngQty_local_25_5 => '4개';

  @override
  String get recipeStep_local_25_0 => '블렌더에 바나나, 귀리, 우유, 시나몬, 꿀을 넣는다.';

  @override
  String get recipeStep_local_25_1 => '얼음을 넣고 45초간 강하게 블렌딩하여 부드럽게 만든다.';

  @override
  String get recipeStep_local_25_2 => '큰 잔에 따른다.';

  @override
  String get recipeStep_local_25_3 => '시나몬을 살짝 뿌려 바로 낸다.';

  @override
  String get recipeTitle_local_26 => '무사카 (루마니아식 무사카)';

  @override
  String get recipeCat_local_26 => '저녁';

  @override
  String get recipeIng_local_26_0 => '감자';

  @override
  String get recipeIngQty_local_26_0 => '500g';

  @override
  String get recipeIng_local_26_1 => '소고기 다짐육';

  @override
  String get recipeIngQty_local_26_1 => '300g';

  @override
  String get recipeIng_local_26_2 => '양파';

  @override
  String get recipeIngQty_local_26_2 => '1개';

  @override
  String get recipeIng_local_26_3 => '달걀';

  @override
  String get recipeIngQty_local_26_3 => '3개';

  @override
  String get recipeIng_local_26_4 => '사워크림';

  @override
  String get recipeIngQty_local_26_4 => '200g';

  @override
  String get recipeIng_local_26_5 => '토마토 통조림';

  @override
  String get recipeIngQty_local_26_5 => '200g';

  @override
  String get recipeIng_local_26_6 => '버터';

  @override
  String get recipeIngQty_local_26_6 => '20g';

  @override
  String get recipeIng_local_26_7 => '생딜';

  @override
  String get recipeIngQty_local_26_7 => '한 줌';

  @override
  String get recipeStep_local_26_0 => '감자 껍질을 벗기고 얇게 슬라이스하여 5분간 데친다.';

  @override
  String get recipeStep_local_26_1 =>
      '다짐육을 다진 양파와 함께 볶고, 토마토 통조림을 넣어 간을 하고 10분간 끓인다.';

  @override
  String get recipeStep_local_26_2 => '오븐 용기에 버터를 바르고 감자와 고기 소스를 번갈아 겹겹이 쌓는다.';

  @override
  String get recipeStep_local_26_3 => '달걀과 사워크림을 풀어 마지막 층 위에 붓는다.';

  @override
  String get recipeStep_local_26_4 => '180°C에서 35-40분간 윗면이 노릇해질 때까지 굽는다.';

  @override
  String get recipeStep_local_26_5 => '5분간 식힌 후 생딜을 올려 낸다.';

  @override
  String get recipeTitle_local_27 => '그릭 요거트 볼';

  @override
  String get recipeCat_local_27 => '아침';

  @override
  String get recipeIng_local_27_0 => '그릭 요거트';

  @override
  String get recipeIngQty_local_27_0 => '200g';

  @override
  String get recipeIng_local_27_1 => '꿀';

  @override
  String get recipeIngQty_local_27_1 => '1큰술';

  @override
  String get recipeIng_local_27_2 => '호두';

  @override
  String get recipeIngQty_local_27_2 => '20g';

  @override
  String get recipeIng_local_27_3 => '신선한 베리';

  @override
  String get recipeIngQty_local_27_3 => '50g';

  @override
  String get recipeIng_local_27_4 => '그래놀라';

  @override
  String get recipeIngQty_local_27_4 => '20g';

  @override
  String get recipeStep_local_27_0 => '볼에 요거트를 담는다.';

  @override
  String get recipeStep_local_27_1 => '그래놀라, 호두, 신선한 베리를 올린다.';

  @override
  String get recipeStep_local_27_2 => '꿀을 뿌려 바로 낸다.';

  @override
  String get recipeTitle_local_28 => '치킨 티카 볼';

  @override
  String get recipeCat_local_28 => '점심';

  @override
  String get recipeIng_local_28_0 => '닭다리살';

  @override
  String get recipeIngQty_local_28_0 => '200g';

  @override
  String get recipeIng_local_28_1 => '그릭 요거트 마리네이드';

  @override
  String get recipeIngQty_local_28_1 => '50g';

  @override
  String get recipeIng_local_28_2 => '티카 향신료 믹스';

  @override
  String get recipeIngQty_local_28_2 => '1큰술';

  @override
  String get recipeIng_local_28_3 => '바스마티 쌀';

  @override
  String get recipeIngQty_local_28_3 => '100g(건조)';

  @override
  String get recipeIng_local_28_4 => '오이';

  @override
  String get recipeIngQty_local_28_4 => '1/2개';

  @override
  String get recipeIng_local_28_5 => '적양파';

  @override
  String get recipeIngQty_local_28_5 => '1/4개';

  @override
  String get recipeIng_local_28_6 => '생고수';

  @override
  String get recipeIngQty_local_28_6 => '한 줌';

  @override
  String get recipeStep_local_28_0 => '깍둑 썬 닭고기를 요거트와 티카 향신료에 최소 30분간 재운다.';

  @override
  String get recipeStep_local_28_1 => '포장 설명에 따라 바스마티 쌀을 짓는다.';

  @override
  String get recipeStep_local_28_2 => '재운 닭고기를 그릴이나 팬에서 6-8분간 그을릴 때까지 익힌다.';

  @override
  String get recipeStep_local_28_3 => '오이와 적양파를 작게 썰어 간단한 샐러드를 만든다.';

  @override
  String get recipeStep_local_28_4 => '볼에 밥, 닭고기, 샐러드, 생고수를 담아 낸다.';

  @override
  String get recipeTitle_local_29 => '카프레제 토스트';

  @override
  String get recipeCat_local_29 => '아침';

  @override
  String get recipeIng_local_29_0 => '사워도우 빵';

  @override
  String get recipeIngQty_local_29_0 => '2장';

  @override
  String get recipeIng_local_29_1 => '생모짜렐라';

  @override
  String get recipeIngQty_local_29_1 => '100g';

  @override
  String get recipeIng_local_29_2 => '잘 익은 토마토';

  @override
  String get recipeIngQty_local_29_2 => '1개(대)';

  @override
  String get recipeIng_local_29_3 => '생바질';

  @override
  String get recipeIngQty_local_29_3 => '4장';

  @override
  String get recipeIng_local_29_4 => '발사믹 글레이즈';

  @override
  String get recipeIngQty_local_29_4 => '1큰술';

  @override
  String get recipeIng_local_29_5 => '올리브유';

  @override
  String get recipeIngQty_local_29_5 => '1작은술';

  @override
  String get recipeStep_local_29_0 => '사워도우 빵을 노릇하고 바삭하게 굽는다.';

  @override
  String get recipeStep_local_29_1 => '모짜렐라와 토마토를 균일한 원형으로 슬라이스한다.';

  @override
  String get recipeStep_local_29_2 => '토스트에 토마토와 모짜렐라를 올리고 바질 잎을 얹는다.';

  @override
  String get recipeStep_local_29_3 => '발사믹 글레이즈와 올리브유를 뿌리고 소금으로 간한다.';

  @override
  String get recipeTitle_local_30 => '토키투라 (루마니아식 돼지고기 스튜)';

  @override
  String get recipeCat_local_30 => '저녁';

  @override
  String get recipeIng_local_30_0 => '돼지 앞다리';

  @override
  String get recipeIngQty_local_30_0 => '400g';

  @override
  String get recipeIng_local_30_1 => '훈제 소시지';

  @override
  String get recipeIngQty_local_30_1 => '100g';

  @override
  String get recipeIng_local_30_2 => '토마토 소스';

  @override
  String get recipeIngQty_local_30_2 => '200g';

  @override
  String get recipeIng_local_30_3 => '빨간 파프리카';

  @override
  String get recipeIngQty_local_30_3 => '1개';

  @override
  String get recipeIng_local_30_4 => '마늘';

  @override
  String get recipeIngQty_local_30_4 => '4쪽';

  @override
  String get recipeIng_local_30_5 => '파프리카 가루';

  @override
  String get recipeIngQty_local_30_5 => '1큰술';

  @override
  String get recipeIng_local_30_6 => '달걀';

  @override
  String get recipeIngQty_local_30_6 => '2개';

  @override
  String get recipeIng_local_30_7 => '폴렌타';

  @override
  String get recipeIngQty_local_30_7 => '곁들임용';

  @override
  String get recipeStep_local_30_0 => '돼지고기를 깍둑 썰어 두꺼운 냄비에서 센 불로 겉면을 노릇하게 굽는다.';

  @override
  String get recipeStep_local_30_1 => '슬라이스한 소시지, 다진 파프리카, 다진 마늘을 넣고 5분간 익힌다.';

  @override
  String get recipeStep_local_30_2 =>
      '토마토 소스와 파프리카 가루를 넣고 고기가 잠길 정도로 물을 넣어 30분간 끓인다.';

  @override
  String get recipeStep_local_30_3 => '마지막 5분에 별도의 팬에서 달걀 프라이를 한다.';

  @override
  String get recipeStep_local_30_4 => '폴렌타 위에 스튜를 올리고 달걀 프라이를 얹어 낸다.';

  @override
  String get recipeTitle_local_31 => '베리 스무디 볼';

  @override
  String get recipeCat_local_31 => '아침';

  @override
  String get recipeIng_local_31_0 => '냉동 베리 믹스';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => '냉동 바나나';

  @override
  String get recipeIngQty_local_31_1 => '1개';

  @override
  String get recipeIng_local_31_2 => '아몬드 밀크';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => '그래놀라';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => '치아씨드';

  @override
  String get recipeIngQty_local_31_4 => '1작은술';

  @override
  String get recipeIng_local_31_5 => '꿀';

  @override
  String get recipeIngQty_local_31_5 => '1작은술';

  @override
  String get recipeStep_local_31_0 => '냉동 베리, 바나나, 아몬드 밀크를 진하게 블렌딩.';

  @override
  String get recipeStep_local_31_1 => '넓은 볼에 담기.';

  @override
  String get recipeStep_local_31_2 => '그래놀라, 치아씨드, 꿀로 장식.';

  @override
  String get recipeStep_local_31_3 => '바로 드세요.';

  @override
  String get recipeTitle_local_32 => '단호박 수프';

  @override
  String get recipeCat_local_32 => '점심';

  @override
  String get recipeIng_local_32_0 => '단호박';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => '양파';

  @override
  String get recipeIngQty_local_32_1 => '1개';

  @override
  String get recipeIng_local_32_2 => '마늘';

  @override
  String get recipeIngQty_local_32_2 => '2쪽';

  @override
  String get recipeIng_local_32_3 => '채소 육수';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => '생크림';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => '올리브유';

  @override
  String get recipeIngQty_local_32_5 => '1큰술';

  @override
  String get recipeIng_local_32_6 => '소금과 후추';

  @override
  String get recipeIngQty_local_32_6 => '적당량';

  @override
  String get recipeStep_local_32_0 => '단호박 껍질을 벗기고 깍둑썰기. 양파와 마늘 다지기.';

  @override
  String get recipeStep_local_32_1 => '올리브유에 양파와 마늘을 3분 볶기.';

  @override
  String get recipeStep_local_32_2 => '단호박과 육수를 넣고 20분 끓이기.';

  @override
  String get recipeStep_local_32_3 => '블렌더로 갈고 크림과 양념 추가.';

  @override
  String get recipeStep_local_32_4 => '구운 호박씨를 올려 따뜻하게 서빙.';

  @override
  String get recipeTitle_local_33 => '퀴노아 아보카도 볼';

  @override
  String get recipeCat_local_33 => '점심';

  @override
  String get recipeIng_local_33_0 => '퀴노아';

  @override
  String get recipeIngQty_local_33_0 => '80 g (건조)';

  @override
  String get recipeIng_local_33_1 => '아보카도';

  @override
  String get recipeIngQty_local_33_1 => '1개';

  @override
  String get recipeIng_local_33_2 => '방울토마토';

  @override
  String get recipeIngQty_local_33_2 => '8개';

  @override
  String get recipeIng_local_33_3 => '옥수수 통조림';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => '검은콩 통조림';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => '라임';

  @override
  String get recipeIngQty_local_33_5 => '½개';

  @override
  String get recipeIng_local_33_6 => '올리브유';

  @override
  String get recipeIngQty_local_33_6 => '1큰술';

  @override
  String get recipeStep_local_33_0 => '퀴노아를 삶아 식히기.';

  @override
  String get recipeStep_local_33_1 => '아보카도를 슬라이스하고 토마토를 반으로.';

  @override
  String get recipeStep_local_33_2 => '볼에 담기: 퀴노아, 아보카도, 토마토, 옥수수, 콩.';

  @override
  String get recipeStep_local_33_3 => '라임즙과 올리브유로 간하기.';

  @override
  String get recipeTitle_local_34 => '바나나 프로틴 팬케이크';

  @override
  String get recipeCat_local_34 => '아침';

  @override
  String get recipeIng_local_34_0 => '잘 익은 바나나';

  @override
  String get recipeIngQty_local_34_0 => '1큰';

  @override
  String get recipeIng_local_34_1 => '달걀';

  @override
  String get recipeIngQty_local_34_1 => '2개';

  @override
  String get recipeIng_local_34_2 => '오트밀';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => '유청 프로틴';

  @override
  String get recipeIngQty_local_34_3 => '1스쿱 (30 g)';

  @override
  String get recipeIng_local_34_4 => '시나몬';

  @override
  String get recipeIngQty_local_34_4 => '½작은술';

  @override
  String get recipeIng_local_34_5 => '코코넛 오일';

  @override
  String get recipeIngQty_local_34_5 => '팬용';

  @override
  String get recipeStep_local_34_0 => '바나나를 으깨고 달걀, 오트밀, 프로틴, 시나몬과 섞기.';

  @override
  String get recipeStep_local_34_1 => '코코넛 오일로 팬을 중불에 달구기.';

  @override
  String get recipeStep_local_34_2 => '반죽 2-3큰술씩 넣고 양면 2분씩 굽기.';

  @override
  String get recipeStep_local_34_3 => '신선한 과일과 꿀을 곁들여 서빙.';

  @override
  String get recipeTitle_local_35 => '허머스 야채 랩';

  @override
  String get recipeCat_local_35 => '점심';

  @override
  String get recipeIng_local_35_0 => '통밀 토르티야';

  @override
  String get recipeIngQty_local_35_0 => '1큰';

  @override
  String get recipeIng_local_35_1 => '허머스';

  @override
  String get recipeIngQty_local_35_1 => '3큰술';

  @override
  String get recipeIng_local_35_2 => '오이';

  @override
  String get recipeIngQty_local_35_2 => '½개';

  @override
  String get recipeIng_local_35_3 => '당근';

  @override
  String get recipeIngQty_local_35_3 => '1개';

  @override
  String get recipeIng_local_35_4 => '상추';

  @override
  String get recipeIngQty_local_35_4 => '몇 장';

  @override
  String get recipeIng_local_35_5 => '말린 토마토';

  @override
  String get recipeIngQty_local_35_5 => '3개';

  @override
  String get recipeStep_local_35_0 => '허머스를 토르티야에 바르기.';

  @override
  String get recipeStep_local_35_1 => '당근 갈고 오이 채썰기.';

  @override
  String get recipeStep_local_35_2 => '채소와 상추를 토르티야에 올리기.';

  @override
  String get recipeStep_local_35_3 => '단단히 말아 대각선으로 자르기.';

  @override
  String get recipeTitle_local_36 => '치킨 시저 샐러드';

  @override
  String get recipeCat_local_36 => '점심';

  @override
  String get recipeIng_local_36_0 => '닭가슴살';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => '로메인 상추';

  @override
  String get recipeIngQty_local_36_1 => '1통';

  @override
  String get recipeIng_local_36_2 => '파르메산';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => '통밀 크루통';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => '그릭 요거트';

  @override
  String get recipeIngQty_local_36_4 => '2큰술';

  @override
  String get recipeIng_local_36_5 => '레몬';

  @override
  String get recipeIngQty_local_36_5 => '½개';

  @override
  String get recipeIng_local_36_6 => '마늘';

  @override
  String get recipeIngQty_local_36_6 => '1쪽';

  @override
  String get recipeStep_local_36_0 => '양념한 닭가슴살을 양면 5분씩 굽기.';

  @override
  String get recipeStep_local_36_1 => '드레싱: 요거트, 레몬, 마늘, 파르메산 섞기.';

  @override
  String get recipeStep_local_36_2 => '상추를 찢어 볼에 담기.';

  @override
  String get recipeStep_local_36_3 => '닭고기를 채썰어 크루통과 함께 올리기.';

  @override
  String get recipeStep_local_36_4 => '드레싱을 뿌려 바로 서빙.';

  @override
  String get recipeTitle_local_37 => '아보카도 에그 토스트';

  @override
  String get recipeCat_local_37 => '아침';

  @override
  String get recipeIng_local_37_0 => '씨앗빵';

  @override
  String get recipeIngQty_local_37_0 => '2장';

  @override
  String get recipeIng_local_37_1 => '잘 익은 아보카도';

  @override
  String get recipeIngQty_local_37_1 => '1개';

  @override
  String get recipeIng_local_37_2 => '달걀';

  @override
  String get recipeIngQty_local_37_2 => '2개';

  @override
  String get recipeIng_local_37_3 => '칠리 플레이크';

  @override
  String get recipeIngQty_local_37_3 => '약간';

  @override
  String get recipeIng_local_37_4 => '소금과 후추';

  @override
  String get recipeIngQty_local_37_4 => '적당량';

  @override
  String get recipeStep_local_37_0 => '빵을 토스트하고 달걀 준비.';

  @override
  String get recipeStep_local_37_1 => '아보카도를 토스트에 으깨 바르고 간하기.';

  @override
  String get recipeStep_local_37_2 => '달걀을 올리고 칠리 플레이크 뿌리기.';

  @override
  String get recipeTitle_local_38 => '레드 렌틸 커리';

  @override
  String get recipeCat_local_38 => '저녁';

  @override
  String get recipeIng_local_38_0 => '레드 렌틸콩';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => '코코넛 밀크';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => '양파';

  @override
  String get recipeIngQty_local_38_2 => '1개';

  @override
  String get recipeIng_local_38_3 => '마늘';

  @override
  String get recipeIngQty_local_38_3 => '3쪽';

  @override
  String get recipeIng_local_38_4 => '커리 페이스트';

  @override
  String get recipeIngQty_local_38_4 => '2큰술';

  @override
  String get recipeIng_local_38_5 => '신선한 시금치';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => '바스마티 쌀';

  @override
  String get recipeIngQty_local_38_6 => '곁들임';

  @override
  String get recipeStep_local_38_0 => '양파와 마늘을 3분 볶기.';

  @override
  String get recipeStep_local_38_1 => '커리 페이스트를 넣고 1분 볶기.';

  @override
  String get recipeStep_local_38_2 => '렌틸콩, 코코넛 밀크, 물 200ml 넣고 20분 끓이기.';

  @override
  String get recipeStep_local_38_3 => '시금치를 넣고 소금으로 간하기.';

  @override
  String get recipeStep_local_38_4 => '바스마티 쌀 위에 라임과 함께 서빙.';

  @override
  String get recipeTitle_local_39 => '연어 포케 볼';

  @override
  String get recipeCat_local_39 => '저녁';

  @override
  String get recipeIng_local_39_0 => '신선한 연어 (사시미용)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => '초밥용 밥';

  @override
  String get recipeIngQty_local_39_1 => '100 g (건조)';

  @override
  String get recipeIng_local_39_2 => '아보카도';

  @override
  String get recipeIngQty_local_39_2 => '½개';

  @override
  String get recipeIng_local_39_3 => '에다마메';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => '오이';

  @override
  String get recipeIngQty_local_39_4 => '½개';

  @override
  String get recipeIng_local_39_5 => '간장';

  @override
  String get recipeIngQty_local_39_5 => '2큰술';

  @override
  String get recipeIng_local_39_6 => '참깨';

  @override
  String get recipeIngQty_local_39_6 => '1작은술';

  @override
  String get recipeStep_local_39_0 => '초밥용 밥을 짓고 식히기. 식초로 간하기.';

  @override
  String get recipeStep_local_39_1 => '연어를 2cm 큐브로 썰어 간장에 5분 재우기.';

  @override
  String get recipeStep_local_39_2 => '아보카도와 오이를 얇게 썰기.';

  @override
  String get recipeStep_local_39_3 => '볼에 담기: 밥, 연어, 아보카도, 오이, 에다마메.';

  @override
  String get recipeStep_local_39_4 => '참깨를 뿌리고 간장을 뿌리기.';

  @override
  String get recipeTitle_local_40 => '치아 망고 푸딩';

  @override
  String get recipeCat_local_40 => '간식';

  @override
  String get recipeIng_local_40_0 => '치아씨드';

  @override
  String get recipeIngQty_local_40_0 => '3큰술';

  @override
  String get recipeIng_local_40_1 => '코코넛 밀크';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => '잘 익은 망고';

  @override
  String get recipeIngQty_local_40_2 => '½개';

  @override
  String get recipeIng_local_40_3 => '꿀';

  @override
  String get recipeIngQty_local_40_3 => '1작은술';

  @override
  String get recipeIng_local_40_4 => '바닐라';

  @override
  String get recipeIngQty_local_40_4 => '½작은술 추출물';

  @override
  String get recipeStep_local_40_0 => '치아씨드를 코코넛 밀크, 꿀, 바닐라와 섞기.';

  @override
  String get recipeStep_local_40_1 => '덮어서 4시간 이상 냉장 보관.';

  @override
  String get recipeStep_local_40_2 => '망고를 깍둑썰기하여 장식.';

  @override
  String get recipeTitle_local_41 => '통밀 파스타 바질 페스토';

  @override
  String get recipeCat_local_41 => '저녁';

  @override
  String get recipeIng_local_41_0 => '통밀 파스타';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => '신선한 바질';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => '파르메산';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => '잣';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => '엑스트라 버진 올리브유';

  @override
  String get recipeIngQty_local_41_4 => '3큰술';

  @override
  String get recipeIng_local_41_5 => '마늘';

  @override
  String get recipeIngQty_local_41_5 => '1쪽';

  @override
  String get recipeStep_local_41_0 => '파스타를 알덴테로 삶기.';

  @override
  String get recipeStep_local_41_1 => '페스토 만들기: 바질, 잣, 파르메산, 마늘, 오일 블렌딩.';

  @override
  String get recipeStep_local_41_2 => '파스타 물기를 빼고 면수 2-3큰술 남기기.';

  @override
  String get recipeStep_local_41_3 => '파스타에 페스토와 면수를 섞어 크리미하게.';

  @override
  String get recipeTitle_local_42 => '토마토 바질 브루스케타';

  @override
  String get recipeCat_local_42 => '간식';

  @override
  String get recipeIng_local_42_0 => '바게트';

  @override
  String get recipeIngQty_local_42_0 => '½개';

  @override
  String get recipeIng_local_42_1 => '잘 익은 토마토';

  @override
  String get recipeIngQty_local_42_1 => '3큰';

  @override
  String get recipeIng_local_42_2 => '신선한 바질';

  @override
  String get recipeIngQty_local_42_2 => '몇 장';

  @override
  String get recipeIng_local_42_3 => '마늘';

  @override
  String get recipeIngQty_local_42_3 => '1쪽';

  @override
  String get recipeIng_local_42_4 => '엑스트라 버진 올리브유';

  @override
  String get recipeIngQty_local_42_4 => '2큰술';

  @override
  String get recipeIng_local_42_5 => '바다소금';

  @override
  String get recipeIngQty_local_42_5 => '약간';

  @override
  String get recipeStep_local_42_0 => '바게트를 2cm로 썰어 구우기.';

  @override
  String get recipeStep_local_42_1 => '토마토를 깍둑썰어 바질, 오일, 소금과 섞기.';

  @override
  String get recipeStep_local_42_2 => '각 조각에 마늘을 문지르기.';

  @override
  String get recipeStep_local_42_3 => '토마토 혼합물을 올려 바로 서빙.';

  @override
  String get recipeTitle_local_43 => '건강한 칠리 콘 카르네';

  @override
  String get recipeCat_local_43 => '저녁';

  @override
  String get recipeIng_local_43_0 => '저지방 쇠고기 다짐육';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => '강낭콩 통조림';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => '토마토 소스';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => '양파';

  @override
  String get recipeIngQty_local_43_3 => '1개';

  @override
  String get recipeIng_local_43_4 => '빨간 파프리카';

  @override
  String get recipeIngQty_local_43_4 => '1개';

  @override
  String get recipeIng_local_43_5 => '마늘';

  @override
  String get recipeIngQty_local_43_5 => '3쪽';

  @override
  String get recipeIng_local_43_6 => '큐민';

  @override
  String get recipeIngQty_local_43_6 => '1작은술';

  @override
  String get recipeIng_local_43_7 => '훈제 파프리카';

  @override
  String get recipeIngQty_local_43_7 => '1작은술';

  @override
  String get recipeStep_local_43_0 => '다짐육을 센 불에 볶고 기름 빼기.';

  @override
  String get recipeStep_local_43_1 => '양파, 파프리카, 마늘을 3-4분 볶기.';

  @override
  String get recipeStep_local_43_2 => '고기를 넣고 토마토, 큐민, 파프리카 추가.';

  @override
  String get recipeStep_local_43_3 => '콩과 물 100ml 넣고 25분 끓이기.';

  @override
  String get recipeStep_local_43_4 => '요거트나 아보카도와 함께 서빙.';

  @override
  String get recipeTitle_local_44 => '애플 시나몬 오버나이트 오트';

  @override
  String get recipeCat_local_44 => '아침';

  @override
  String get recipeIng_local_44_0 => '오트밀';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => '아몬드 밀크';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => '사과';

  @override
  String get recipeIngQty_local_44_2 => '1개';

  @override
  String get recipeIng_local_44_3 => '그릭 요거트';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => '시나몬';

  @override
  String get recipeIngQty_local_44_4 => '½작은술';

  @override
  String get recipeIng_local_44_5 => '꿀';

  @override
  String get recipeIngQty_local_44_5 => '1작은술';

  @override
  String get recipeStep_local_44_0 => '오트밀, 아몬드 밀크, 요거트, 시나몬, 꿀을 병에 섞기.';

  @override
  String get recipeStep_local_44_1 => '덮어서 하룻밤 냉장 (최소 6시간).';

  @override
  String get recipeStep_local_44_2 => '아침에 사과를 갈아 올리고 시나몬 뿌리기.';

  @override
  String get recipeTitle_local_45 => '그릴 치킨과 채소';

  @override
  String get recipeCat_local_45 => '저녁';

  @override
  String get recipeIng_local_45_0 => '닭가슴살';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => '애호박';

  @override
  String get recipeIngQty_local_45_1 => '1개';

  @override
  String get recipeIng_local_45_2 => '파프리카';

  @override
  String get recipeIngQty_local_45_2 => '1개';

  @override
  String get recipeIng_local_45_3 => '양송이';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => '올리브유';

  @override
  String get recipeIngQty_local_45_4 => '2큰술';

  @override
  String get recipeIng_local_45_5 => '신선한 로즈마리';

  @override
  String get recipeIngQty_local_45_5 => '1줄기';

  @override
  String get recipeIng_local_45_6 => '소금과 후추';

  @override
  String get recipeIngQty_local_45_6 => '적당량';

  @override
  String get recipeStep_local_45_0 => '닭고기를 오일, 로즈마리, 소금, 후추로 10분 재우기.';

  @override
  String get recipeStep_local_45_1 => '채소를 그릴용으로 썰기.';

  @override
  String get recipeStep_local_45_2 => '닭고기를 양면 6분씩 굽기.';

  @override
  String get recipeStep_local_45_3 => '오일 바른 채소를 4-5분 굽기.';

  @override
  String get recipeStep_local_45_4 => '썬 닭고기와 구운 채소를 서빙.';

  @override
  String get recipeTitle_local_46 => '건강한 우에보스 란체로스';

  @override
  String get recipeCat_local_46 => '아침';

  @override
  String get recipeIng_local_46_0 => '달걀';

  @override
  String get recipeIngQty_local_46_0 => '3개';

  @override
  String get recipeIng_local_46_1 => '옥수수 토르티야';

  @override
  String get recipeIngQty_local_46_1 => '2개';

  @override
  String get recipeIng_local_46_2 => '토마토 소스';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => '검은콩 통조림';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => '아보카도';

  @override
  String get recipeIngQty_local_46_4 => '½개';

  @override
  String get recipeIng_local_46_5 => '신선한 고수';

  @override
  String get recipeIngQty_local_46_5 => '몇 장';

  @override
  String get recipeIng_local_46_6 => '큐민';

  @override
  String get recipeIngQty_local_46_6 => '½작은술';

  @override
  String get recipeStep_local_46_0 => '토마토 소스에 큐민과 콩을 넣어 데우기.';

  @override
  String get recipeStep_local_46_1 => '3개의 홈을 만들어 달걀을 깨넣기.';

  @override
  String get recipeStep_local_46_2 => '뚜껑 덮고 5-7분 조리.';

  @override
  String get recipeStep_local_46_3 => '토르티야 데우기.';

  @override
  String get recipeStep_local_46_4 => '토르티야 위에 달걀과 소스, 아보카도, 고수 올려 서빙.';

  @override
  String get recipeTitle_local_47 => '참치 콩 샐러드';

  @override
  String get recipeCat_local_47 => '점심';

  @override
  String get recipeIng_local_47_0 => '참치 통조림 (물)';

  @override
  String get recipeIngQty_local_47_0 => '1캔 (160 g)';

  @override
  String get recipeIng_local_47_1 => '흰강낭콩 통조림';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => '적양파';

  @override
  String get recipeIngQty_local_47_2 => '½개';

  @override
  String get recipeIng_local_47_3 => '토마토';

  @override
  String get recipeIngQty_local_47_3 => '2개';

  @override
  String get recipeIng_local_47_4 => '신선한 파슬리';

  @override
  String get recipeIngQty_local_47_4 => '2큰술 다진';

  @override
  String get recipeIng_local_47_5 => '올리브유와 레몬';

  @override
  String get recipeIngQty_local_47_5 => '1큰술 각';

  @override
  String get recipeStep_local_47_0 => '참치와 콩의 물기를 빼기.';

  @override
  String get recipeStep_local_47_1 => '양파를 얇게 썰고 토마토를 깍둑썰기.';

  @override
  String get recipeStep_local_47_2 => '모두 합치고 파슬리, 오일, 레몬즙 추가.';

  @override
  String get recipeStep_local_47_3 => '가볍게 섞어 간하고 서빙.';

  @override
  String get recipeTitle_local_48 => '오븐 팔라펠과 타히니 소스';

  @override
  String get recipeCat_local_48 => '저녁';

  @override
  String get recipeIng_local_48_0 => '병아리콩 통조림';

  @override
  String get recipeIngQty_local_48_0 => '400 g (물기 제거)';

  @override
  String get recipeIng_local_48_1 => '양파';

  @override
  String get recipeIngQty_local_48_1 => '½개';

  @override
  String get recipeIng_local_48_2 => '마늘';

  @override
  String get recipeIngQty_local_48_2 => '2쪽';

  @override
  String get recipeIng_local_48_3 => '신선한 파슬리';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => '큐민';

  @override
  String get recipeIngQty_local_48_4 => '1작은술';

  @override
  String get recipeIng_local_48_5 => '병아리콩 가루';

  @override
  String get recipeIngQty_local_48_5 => '2큰술';

  @override
  String get recipeIng_local_48_6 => '타히니';

  @override
  String get recipeIngQty_local_48_6 => '2큰술';

  @override
  String get recipeStep_local_48_0 =>
      '오븐을 200°C로 예열. 병아리콩, 양파, 마늘, 파슬리, 큐민을 블렌딩.';

  @override
  String get recipeStep_local_48_1 => '거친 페이스트로 만들고 가루 추가.';

  @override
  String get recipeStep_local_48_2 => '호두 크기 볼을 만들어 베이킹 시트에 놓기.';

  @override
  String get recipeStep_local_48_3 => '25분 굽고 중간에 뒤집기.';

  @override
  String get recipeStep_local_48_4 => '타히니 소스를 물과 레몬으로 만들어 함께 서빙.';

  @override
  String get recipeTitle_local_49 => '홈메이드 그래놀라';

  @override
  String get recipeCat_local_49 => '간식';

  @override
  String get recipeIng_local_49_0 => '오트밀';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => '꿀';

  @override
  String get recipeIngQty_local_49_1 => '3큰술';

  @override
  String get recipeIng_local_49_2 => '코코넛 오일';

  @override
  String get recipeIngQty_local_49_2 => '2큰술';

  @override
  String get recipeIng_local_49_3 => '아몬드';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => '해바라기씨';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => '건포도';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 => '오븐을 160°C로 예열. 오트밀에 아몬드와 씨앗 섞기.';

  @override
  String get recipeStep_local_49_1 => '꿀과 코코넛 오일을 녹여 섞기.';

  @override
  String get recipeStep_local_49_2 => '베이킹 시트에 펴고 20분 굽기.';

  @override
  String get recipeStep_local_49_3 => '식힌 후 건포도 넣고 밀폐 용기에 보관.';

  @override
  String get recipeTitle_local_50 => '버섯 리소토';

  @override
  String get recipeCat_local_50 => '저녁';

  @override
  String get recipeIng_local_50_0 => '아르보리오 쌀';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => '양송이';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => '양파';

  @override
  String get recipeIngQty_local_50_2 => '1개';

  @override
  String get recipeIng_local_50_3 => '드라이 화이트 와인';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => '채소 육수';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (따뜻한)';

  @override
  String get recipeIng_local_50_5 => '파르메산';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => '버터';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 => '양파를 버터에 3분 볶기. 양송이 넣고 5분.';

  @override
  String get recipeStep_local_50_1 => '쌀 넣고 2분 저으며 볶기.';

  @override
  String get recipeStep_local_50_2 => '화이트 와인 넣고 흡수될 때까지 저으기.';

  @override
  String get recipeStep_local_50_3 => '따뜻한 육수를 국자로 조금씩 넣으며 18-20분 저으기.';

  @override
  String get recipeStep_local_50_4 => '불에서 내려 파르메산 넣고 바로 서빙.';

  @override
  String get socialFollowers => '팔로워';

  @override
  String get socialFollowing => '팔로잉';

  @override
  String get socialStreak => '연속 기록';

  @override
  String get socialFollow => '팔로우';

  @override
  String get socialUnfollow => '팔로우 해제';

  @override
  String get socialUserRecipes => '사용자의 레시피';

  @override
  String get socialCommunity => '커뮤니티';

  @override
  String get socialMyRecipes => '내 레시피';

  @override
  String get socialSearchUsers => '사람 찾기';

  @override
  String get socialSearchHint => '이름으로 검색...';

  @override
  String get socialNoUsers => '사용자를 찾을 수 없습니다';

  @override
  String get socialFollowersList => '팔로워';

  @override
  String get socialFollowingList => '팔로잉';

  @override
  String get socialNoFollowers => '아직 팔로워가 없습니다';

  @override
  String get socialNoFollowing => '아직 팔로우하는 사람이 없습니다';

  @override
  String get socialPublicRecipe => '공개 레시피';

  @override
  String get socialPublicRecipeDesc => '커뮤니티에 공개';

  @override
  String get socialCommunityRecipes => '커뮤니티 레시피';

  @override
  String get socialNoCommunityRecipes => '아직 커뮤니티 레시피가 없습니다';

  @override
  String get socialComingSoon => '커뮤니티 레시피 곧 출시';

  @override
  String get socialComingSoonDesc => 'Calora Ai 커뮤니티에서 레시피를 공유하고 발견하세요';

  @override
  String socialProfileFollowers(int count) {
    return '$count 팔로워';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count 팔로잉';
  }

  @override
  String get notifSettingsTitle => '알림 설정';

  @override
  String get notifMealReminders => '식사 알림';

  @override
  String get notifMealRemindersDesc => '식사 시간에 알림을 받으세요';

  @override
  String get notifWaterReminders => '물 알림';

  @override
  String get notifWaterRemindersDesc => '2시간마다 물 마시기 알림';

  @override
  String get notifDailySummary => '일일 요약';

  @override
  String get notifDailySummaryDesc => '오후 8시에 요약을 받으세요';

  @override
  String get notifBreakfastTime => '아침 시간';

  @override
  String get notifLunchTime => '점심 시간';

  @override
  String get notifDinnerTime => '저녁 시간';

  @override
  String get notifSnackTime => '간식 시간';

  @override
  String get notifMealReminderTitle => '식사할 시간이에요!';

  @override
  String get notifMealReminderBody => '식사를 기록하는 것을 잊지 마세요.';

  @override
  String get notifWaterReminderTitle => '물을 마시세요!';

  @override
  String get notifWaterReminderBody => '물 한 잔이 건강을 유지시켜 줍니다.';

  @override
  String get notifDailySummaryTitle => '오늘의 요약';

  @override
  String get notifDailySummaryBody => 'Calora Ai에서 오늘의 진행 상황을 확인하세요!';

  @override
  String get achievementUnlockedTitle => '업적 달성!';

  @override
  String get achievementFirstMeal => '첫 식사 기록';

  @override
  String get achievementStreak7 => '7일 연속';

  @override
  String get achievementStreak30 => '30일 연속';

  @override
  String get achievementMeals100 => '100끼 기록 달성';

  @override
  String get achievementFirstRecipe => '첫 레시피 작성';

  @override
  String get achievementFirstFollow => '첫 친구 팔로우';

  @override
  String get achievementWellnessComplete => '웰니스 완료';

  @override
  String get achievementWeightGoal => '체중 목표 달성';

  @override
  String get reportsTitle => '리포트';

  @override
  String get reportsWeekly => '주간';

  @override
  String get reportsMonthly => '월간';

  @override
  String get reportsAverageCalories => '평균 칼로리';

  @override
  String get reportsTotalMeals => '기록된 식사';

  @override
  String get reportsDaysLogged => '기록된 일수';

  @override
  String get reportsBestDay => '최고의 날';

  @override
  String get reportsCaloriesPerDay => '칼로리 / 일';

  @override
  String get reportsMacroBreakdown => '매크로 영양소';

  @override
  String get reportsVsPreviousWeek => '전주 대비';

  @override
  String get reportsVsPreviousMonth => '전월 대비';

  @override
  String get reportsNoData => '데이터가 충분하지 않습니다';

  @override
  String get reportsViewReports => '리포트 보기';

  @override
  String get reportsInsights => '인사이트';

  @override
  String get insightWeekendMore => '주말에 더 많이 먹는 경향이 있습니다';

  @override
  String get insightProteinLow => '단백질 섭취가 목표 이하입니다';

  @override
  String get insightGreatConsistency => '훌륭한 꾸준함!';

  @override
  String get insightCaloriesOnTarget => '칼로리가 목표에 맞습니다 -- 계속하세요!';

  @override
  String get insightCaloriesOver => '일일 칼로리 목표를 약간 초과';

  @override
  String get insightFatHigh => '지방 섭취가 목표를 초과합니다';

  @override
  String get insightImprovingTrend => '이전 기간 대비 개선 추세';

  @override
  String get insightLowLogging => '식사를 더 꾸준히 기록해 보세요';

  @override
  String get wellnessStreakExplanation => '연속으로 식사를 기록한 일수';

  @override
  String get wellnessStreakTip => '매일 식사를 기록하여 연속 기록을 쌓으세요';

  @override
  String get wellnessExerciseExplanation => '오늘 완료한 웰니스 운동';

  @override
  String get wellnessExerciseTip => '모든 일일 운동을 완료하여 최대 포인트 획득';

  @override
  String get wellnessNutritionExplanation => '칼로리 목표에 얼마나 가까운지';

  @override
  String get wellnessNutritionTip => '일일 목표의 90-110%를 유지하세요';

  @override
  String get wellnessConsistencyExplanation => '장기적인 추적 일관성';

  @override
  String get wellnessConsistencyTip => '연속 기록이 길수록 점수가 높아집니다';

  @override
  String get wellnessWhatIsLongevity => '장수 점수란?';

  @override
  String get wellnessTapToLearnMore => '더 알아보려면 탭하세요';

  @override
  String get wellnessInfoWellnessTitle => '웰니스 실천';

  @override
  String get wellnessInfoWellnessDesc =>
      '장수 점수는 식사 기록, 운동 완료, 영양 목표 달성의 일관성을 반영합니다. 매일의 웰니스 평가입니다.';

  @override
  String get wellnessInfoBioAgeTitle => '생물학적 나이';

  @override
  String get wellnessInfoBioAgeDesc =>
      '점수를 기반으로 실제 나이보다 젊은 생물학적 나이를 추정합니다. 높은 점수 = 더 많은 차감 연수.';

  @override
  String get wellnessInfoBreakdownTitle => '카테고리 분석';

  @override
  String get wellnessInfoBreakdownDesc =>
      '영양(25점) + 수분(15점) + 운동(25점) + 회복(15점) + 일관성(20점) = 100점 만점. 7일 이동 평균.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years세';
  }

  @override
  String get wellnessScoreHydration => '수분 섭취';

  @override
  String get wellnessScoreMovement => '운동';

  @override
  String get wellnessScoreRecovery => '회복';

  @override
  String get wellnessHydrationExplanation => '일일 수분 섭취량 대 목표';

  @override
  String get wellnessHydrationTip => '하루에 최소 8잔의 물을 마시세요';

  @override
  String get wellnessMovementExplanation => 'Apple Health 걸음수 + 완료된 운동';

  @override
  String get wellnessMovementExplanationNoHK => '오늘 완료한 운동';

  @override
  String get wellnessMovementTip => '8,000보를 목표로 하고 모든 운동을 완료하세요';

  @override
  String get wellnessRecoveryExplanation => 'Apple Watch의 안정시 심박수 + HRV';

  @override
  String get wellnessRecoveryTip => '좋은 수면과 스트레스 관리가 회복을 개선합니다';

  @override
  String get wellnessConnectAppleHealth => 'Apple Health 연결';

  @override
  String get wellnessConnectAppleHealthDesc =>
      '걸음수, 심박수, HRV를 가져와 더 정확한 점수를 받으세요';

  @override
  String get wellnessBuildingScore => '점수 구축 중';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '7일 중 $days일 기록됨. 계속 기록하여 점수를 잠금 해제하세요!';
  }

  @override
  String get dayMon => '월';

  @override
  String get dayTue => '화';

  @override
  String get dayWed => '수';

  @override
  String get dayThu => '목';

  @override
  String get dayFri => '금';

  @override
  String get daySat => '토';

  @override
  String get daySun => '일';

  @override
  String get proverbEdimusUtVivamus => '살기 위해 먹지, 먹기 위해 살지 않는다';

  @override
  String get proverbValetudobonum => '건강이 가장 큰 재산이다';

  @override
  String get proverbNaturaNonFacit => '자연은 도약하지 않는다, 발전은 점진적이다';

  @override
  String get proverbViresAcquirit => '나아갈수록 힘을 얻는다';

  @override
  String get proverbAnimaSana => '건강한 몸에 건강한 영혼';

  @override
  String get proverbQuiBeneBibit => '잘 마시는 자가 잘 잔다';

  @override
  String get proverbMediceCura => '의사여, 스스로를 치유하라';

  @override
  String get proverbNonEstVivere => '사는 것이 삶이 아니라, 건강한 것이 삶이다';

  @override
  String get proverbSanusPerAquam => '물을 통한 건강';

  @override
  String get proverbSimiliaSimilibus => '비슷한 것이 비슷한 것을 치유한다';

  @override
  String get proverbVitaBrevis => '인생은 짧고, 기술은 길다';

  @override
  String get proverbMensAgitat => '정신이 물질을 움직인다';

  @override
  String get proverbLaborOmniaVincit => '노력은 모든 것을 이긴다';

  @override
  String get proverbCitiusAltiusFortius => '더 빠르게, 더 높이, 더 강하게';

  @override
  String get proverbCibusEstMedicina => '음식이 약이 되게 하라';

  @override
  String get proverbVincitQuiPatitur => '견디는 자가 이긴다';

  @override
  String get proverbTempusFugit => '시간은 날아간다, 오늘 움직여라';

  @override
  String get proverbCarpeDiem => '오늘을 잡아라';

  @override
  String get profileChangeName => '이름 변경';

  @override
  String get profileYourName => '당신의 이름';

  @override
  String get profileGoalLabel => '목표';

  @override
  String get profileGoalQuestion => '당신의 목표는?';

  @override
  String get profilePlanRecalculate => '플랜이 자동으로 재계산됩니다';

  @override
  String get profileAlreadyThere => '이미 달성했습니다!';

  @override
  String get profileEstimateMonth => '약 1개월';

  @override
  String profileEstimateMonths(int count) {
    return '약 $count개월';
  }

  @override
  String profileCurrentWeight(String weight) {
    return '현재 체중: $weight kg';
  }

  @override
  String get profileTargetWeight => '목표 체중 (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return '예상: $estimate';
  }

  @override
  String get profileNewPlan => '새로운 플랜';

  @override
  String get profileKcalPerDay => 'kcal / 일';

  @override
  String get profileTips => '팁';

  @override
  String get profileConfirmGoal => '목표 확인';

  @override
  String get goalDescSlabesc => '~500 kcal/일 칼로리 적자. 근육량 보존을 위해 고단백질에 집중.';

  @override
  String get goalDescMentin => 'TDEE 수준의 칼로리. 안정을 위한 균형 잡힌 매크로.';

  @override
  String get goalDescMasa => '~300 kcal/일 칼로리 잉여. 고단백질 + 근력 운동.';

  @override
  String get goalDescRemodelare => '고단백질로 TDEE 수준의 칼로리. 지방을 근육으로 대체.';

  @override
  String get goalDescLongevitate => '약간의 칼로리 적자 (~200 kcal). 항염증, 영양이 풍부한 식단.';

  @override
  String get goalDescPerformanta => '~400 kcal/일 칼로리 잉여. 에너지와 회복을 위한 고탄수화물.';

  @override
  String get goalTipSlabesc1 => '소량의 잦은 식사';

  @override
  String get goalTipSlabesc2 => '매 식사마다 단백질';

  @override
  String get goalTipSlabesc3 => '하루 2-3L 수분 보충';

  @override
  String get goalTipMentin1 => '매일의 일관성';

  @override
  String get goalTipMentin2 => '식단의 다양성';

  @override
  String get goalTipMentin3 => '적당한 운동';

  @override
  String get goalTipMasa1 => '운동 후: 단백질 + 탄수화물';

  @override
  String get goalTipMasa2 => '회복을 위한 7-8시간 수면';

  @override
  String get goalTipMasa3 => '점진적 트레이닝';

  @override
  String get goalTipRemodelare1 => '주 4회 근력 운동';

  @override
  String get goalTipRemodelare2 => '체중 kg당 2g 단백질';

  @override
  String get goalTipRemodelare3 => '인내 — 3-6개월 소요';

  @override
  String get goalTipLongevitate1 => '매일 다채로운 채소';

  @override
  String get goalTipLongevitate2 => '주 2회 지방이 많은 생선';

  @override
  String get goalTipLongevitate3 => '하루 30분 걷기';

  @override
  String get goalTipPerformanta1 => '운동 전 탄수화물';

  @override
  String get goalTipPerformanta2 => '능동적 회복';

  @override
  String get goalTipPerformanta3 => '영양 주기화';

  @override
  String get authPasswordNeedsUppercase => '비밀번호에 대문자를 1개 이상 포함해야 합니다';

  @override
  String get authPasswordNeedsNumber => '비밀번호에 숫자를 1개 이상 포함해야 합니다';

  @override
  String get authPasswordNeedsSpecial => '비밀번호에 특수문자를 1개 이상 포함해야 합니다';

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
  String get wellnessScoreSleep => '수면';

  @override
  String get wellnessSleepExplanation => '지난밤 수면 시간과 질';

  @override
  String get wellnessSleepTip => '최적의 회복을 위해 7-9시간 수면을 목표로 하세요';

  @override
  String get sleepTrackingTitle => '수면';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => '아직 수면 데이터가 없습니다';

  @override
  String get sleepLogManually => '수면 기록';

  @override
  String get sleepFromAppleWatch => 'Apple Watch에서';

  @override
  String get sleepDebtTitle => '수면 부채';

  @override
  String sleepDebtHours(String hours) {
    return '$hours시간 부족';
  }

  @override
  String get sleepNoDebt => '축하합니다! 수면 부채 없음';

  @override
  String sleepRecoveryEstimate(int nights) {
    return '약 $nights일 밤에 회복';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7일 평균: $hours시간';
  }

  @override
  String get sleepOptimalRange => '최적 범위: 7-9시간';

  @override
  String get sleepDialogTitle => '어젯밤 몇 시간 주무셨나요?';

  @override
  String get sleepDialogSubtitle => '걱정 마세요, 개선을 향한 한 걸음입니다!';

  @override
  String get sleepDialogSave => '저장';

  @override
  String get sleepDialogCancel => '취소';

  @override
  String sleepDialogHours(String hours) {
    return '$hours시간';
  }

  @override
  String get sleepQualityGreat => '훌륭한 수면!';

  @override
  String get sleepQualityGood => '잘 주무셨네요!';

  @override
  String get sleepQualityFair => '더 잘 할 수 있어요';

  @override
  String get sleepQualityPoor => '더 많은 수면이 필요합니다';

  @override
  String get sleepTipBedtime => '매일 같은 시간에 잠자리에 드세요';

  @override
  String get sleepTipNoPhone => '취침 30분 전 스마트폰 금지';

  @override
  String get sleepTipTemperature => '실내 온도: 18-20°C';

  @override
  String get sleepSaved => '수면이 성공적으로 기록되었습니다!';

  @override
  String get privacySleepData =>
      'Apple Health에 연결하면 회복 점수와 수면 부채를 계산하기 위해 수면 데이터도 읽습니다.';

  @override
  String get paywallTitle => '잠재력을 최대한 발휘하세요';

  @override
  String get paywallSubtitle => '모든 프리미엄 기능 이용';

  @override
  String get levelBeginner => '초보자';

  @override
  String get levelWarrior => '전사';

  @override
  String get levelChampion => '챔피언';

  @override
  String get levelLegend => '전설';

  @override
  String levelUp(String level) {
    return '레벨 $level에 도달했습니다!';
  }

  @override
  String get dailyMissions => '일일 미션';

  @override
  String missionScanMeals(int count) {
    return '$count끼 스캔하기';
  }

  @override
  String missionDrinkWater(int count) {
    return '물 $count잔 마시기';
  }

  @override
  String get missionStayUnder => '칼로리 한도 내로 유지';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => '체중을 줄이고 싶어요';

  @override
  String get onboardingGoalMuscle => '근육을 키우고 싶어요';

  @override
  String get onboardingGoalMaintain => '체중을 유지하고 싶어요';

  @override
  String get onboardingAboutTitle => '당신에 대해 알려주세요';

  @override
  String get onboardingPlanReady => '플랜이 준비되었습니다!';

  @override
  String get onboardingStartNow => '지금 시작';

  @override
  String get scanLimitReached => '무료 스캔 한도에 도달했습니다';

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
    return '스캔 $count회 남음';
  }

  @override
  String get scansUnlimited => '무제한 스캔';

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
  String get gymWorkouts => '운동';

  @override
  String get gymNewWorkout => '새 운동';

  @override
  String get gymFromTemplate => '템플릿에서';

  @override
  String get gymDiscoverPrograms => '프로그램 탐색';

  @override
  String get gymWorkoutHistory => '운동 기록';

  @override
  String gymWorkoutCount(Object count) {
    return '$count회 운동';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days일 연속';
  }

  @override
  String get gymFinish => '완료';

  @override
  String get gymDiscard => '삭제';

  @override
  String get gymDiscardTitle => '운동을 삭제할까요?';

  @override
  String get gymDiscardMessage => '이 운동의 모든 진행 상황이 사라집니다.';

  @override
  String get gymContinue => '계속하기';

  @override
  String get gymWorkoutSummary => '운동 요약';

  @override
  String get gymDuration => '시간';

  @override
  String get gymTotalVolume => '총 볼륨';

  @override
  String get gymCompletedSets => '완료한 세트';

  @override
  String get gymRecords => '기록';

  @override
  String get gymSave => '저장';

  @override
  String get gymContinueWorkout => '운동 계속하기';

  @override
  String get gymAddExercise => '운동 추가';

  @override
  String get gymAddExercises => '운동을 추가하여 시작하세요';

  @override
  String get gymAddSet => '세트 추가';

  @override
  String get gymAddNote => '메모 추가';

  @override
  String get gymDeleteExercise => '운동 삭제';

  @override
  String get gymTapToComplete => '탭하여 완료';

  @override
  String gymPrevious(Object reps, Object weight) {
    return '이전: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => '세트 완료';

  @override
  String get gymWeight => '무게 (KG)';

  @override
  String get gymReps => '횟수';

  @override
  String get gymSets => '세트';

  @override
  String get gymWorkoutName => '운동 이름';

  @override
  String gymPersonalRecords(Object count) {
    return '개인 기록 $count개 달성!';
  }

  @override
  String get gymRestTimer => '휴식';

  @override
  String get gymSkip => '건너뛰기';

  @override
  String get gymSet => '세트';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => '회';

  @override
  String get pickerTitle => '운동 선택';

  @override
  String get pickerReset => '초기화';

  @override
  String get pickerSearch => '운동 검색...';

  @override
  String get pickerAdd => '추가';

  @override
  String pickerSelected(Object count) {
    return '$count개 운동 선택됨';
  }

  @override
  String get pickerAll => '전체';

  @override
  String get pickerChest => '가슴';

  @override
  String get pickerBack => '등';

  @override
  String get pickerShoulders => '어깨';

  @override
  String get pickerBiceps => '이두근';

  @override
  String get pickerTriceps => '삼두근';

  @override
  String get pickerLegs => '하체';

  @override
  String get pickerCore => '코어';

  @override
  String get pickerCardio => '유산소';

  @override
  String get pickerFullBody => '전신';

  @override
  String get pickerNoResults => '운동을 찾을 수 없습니다';

  @override
  String get pickerTryAnother => '다른 검색어를 시도하거나 새로 만들어 보세요';

  @override
  String get pickerCreateExercise => '운동 만들기';

  @override
  String get pickerExerciseName => '운동 이름';

  @override
  String get pickerMuscleGroup => '근육 그룹';

  @override
  String get pickerEquipment => '장비';

  @override
  String get pickerCreate => '만들기';

  @override
  String get pickerBarbell => '바벨';

  @override
  String get pickerDumbbell => '덤벨';

  @override
  String get pickerMachine => '머신';

  @override
  String get pickerCable => '케이블';

  @override
  String get pickerBodyweight => '맨몸';

  @override
  String get pickerKettlebell => '케틀벨';

  @override
  String get pickerBand => '밴드';

  @override
  String get leaderboardTitle => '리더보드';

  @override
  String get leaderboardLongevity => '장수';

  @override
  String get leaderboardStreak => '연속';

  @override
  String get leaderboardExercises => '운동';

  @override
  String get leaderboardFriends => '친구';

  @override
  String get leaderboardGlobal => '글로벌';

  @override
  String get leaderboardGroups => '그룹';

  @override
  String get leaderboardPts => '점';

  @override
  String get leaderboardDays => '일';

  @override
  String get leaderboardMin => '분';

  @override
  String get leaderboardEmpty => '친구를 초대하여 경쟁하세요!';

  @override
  String get leaderboardEmptySubtitle =>
      '친구들에게 초대장과 챌린지를 보내서\n리더보드에서 순위를 올려보세요.';

  @override
  String get leaderboardInviteFriends => '친구 초대';

  @override
  String get leaderboardError => '리더보드 로딩 오류';

  @override
  String get groupsTitle => '그룹';

  @override
  String get groupsCode => '코드';

  @override
  String get groupsCreateTitle => '새 그룹 만들기';

  @override
  String get groupsCreateSubtitle => '친구를 초대하고 함께 경쟁하세요.';

  @override
  String get groupsName => '그룹 이름';

  @override
  String get groupsNameHint => '예: 피트니스 팀';

  @override
  String get groupsDescription => '설명 (선택)';

  @override
  String get groupsDescriptionHint => '예: 주간 챌린지';

  @override
  String get groupsCreate => '만들기';

  @override
  String get groupsJoinTitle => '그룹 참가';

  @override
  String get groupsJoinSubtitle => '친구의 초대 코드를 입력하세요.';

  @override
  String get groupsInviteCode => '초대 코드';

  @override
  String get groupsInviteCodeHint => '예: ABC12345';

  @override
  String get groupsJoin => '참가';

  @override
  String get groupsError => '그룹 로딩 오류';

  @override
  String groupsMembers(Object count) {
    return '$count명의 멤버';
  }

  @override
  String get groupsLeaveTitle => '그룹 나가기';

  @override
  String groupsLeaveMessage(Object name) {
    return '정말 \"$name\"을(를) 나가시겠습니까?\n초대 코드로 언제든 다시 참가할 수 있습니다.';
  }

  @override
  String get groupsCancel => '취소';

  @override
  String get groupsLeave => '나가기';

  @override
  String get groupsDetails => '그룹 상세';

  @override
  String get groupsCopied => '코드가 복사되었습니다!';

  @override
  String get groupsNoMembers => '멤버가 없습니다';

  @override
  String get groupsInviteMembers => '초대 코드로 친구를 초대하세요.';

  @override
  String get groupsNoResults => '아직 결과가 없습니다';

  @override
  String get groupsLeaderboardWillAppear => '그룹 리더보드가 여기에 표시됩니다.';

  @override
  String get groupsCreator => '생성자';

  @override
  String get groupsAdmin => '관리자';

  @override
  String get challengeTitle => '챌린지';

  @override
  String get challengeSteps => '걸음수';

  @override
  String get challengeCalories => '칼로리';

  @override
  String get challengeExercises => '운동';

  @override
  String get challengeWater => '수분';

  @override
  String get challengeLeaderboard => '챌린지 리더보드';

  @override
  String challengeParticipants(Object count) {
    return '참가자 $count명';
  }

  @override
  String get challengeError => '로딩 오류';

  @override
  String get challengeNotFound => '챌린지를 찾을 수 없습니다';

  @override
  String get challengeNoParticipants => '아직 참가자가 없습니다';

  @override
  String get challengeCompleted => '완료됨';

  @override
  String get challengeLastDay => '마지막 날';

  @override
  String get challengeOneDay => '1일 남음';

  @override
  String challengeDaysLeft(Object days) {
    return '$days일 남음';
  }

  @override
  String get challengeNewChallenge => '새 챌린지';

  @override
  String get challengeNoActive => '진행 중인 챌린지가 없습니다';

  @override
  String get challengeCreateMotivation => '팀에 동기를 부여할 챌린지를 만들어 보세요.';

  @override
  String get challengeYourProgress => '나의 진행 상황';

  @override
  String get calorieRemaining => '남음';

  @override
  String calorieOf(Object target) {
    return '$target kcal 중';
  }

  @override
  String get paywallTerms => '이용약관';

  @override
  String get paywallPrivacy => '개인정보 처리방침';

  @override
  String get exerciseCompleted => '운동 완료!';

  @override
  String get homeLeaderboardTitle => '리더보드 & 챌린지';

  @override
  String get homeLeaderboardSubtitle => '친구들과 경쟁하세요';

  @override
  String get challengeDefault => '챌린지';

  @override
  String get challengeFinished => '완료';

  @override
  String get challengeLoadError => '챌린지 로딩 오류';

  @override
  String get challengeParticipantsError => '참가자 로딩 오류';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% 완료';
  }

  @override
  String get challengeStreak => '연속 기록';

  @override
  String get challengeWorkouts => '운동';

  @override
  String get groupDetailAdmin => '관리자';

  @override
  String get groupDetailCancel => '취소';

  @override
  String get groupDetailChallenges => '챌린지';

  @override
  String get groupDetailChallengesError => '챌린지 로딩 오류';

  @override
  String get groupDetailCodeCopied => '코드가 복사되었습니다!';

  @override
  String get groupDetailCompleted => '완료';

  @override
  String get groupDetailCreateChallengeHint => '팀에 동기를 부여할 챌린지를 만드세요.';

  @override
  String get groupDetailCreator => '생성자';

  @override
  String get groupDetailInvite => '초대';

  @override
  String get groupDetailInviteHint => '초대 코드로 친구를 초대하세요.';

  @override
  String groupDetailJoinedDate(Object date) {
    return '$date부터';
  }

  @override
  String get groupDetailLeaderboard => '리더보드';

  @override
  String get groupDetailLeaderboardEmpty => '그룹 리더보드가 여기에 표시됩니다.';

  @override
  String get groupDetailLeave => '나가기';

  @override
  String groupDetailLeaveMessage(Object name) {
    return '정말 \"$name\"을(를) 나가시겠습니까?\n초대 코드로 언제든 다시 참여할 수 있습니다.';
  }

  @override
  String get groupDetailLeaveTitle => '그룹 나가기';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count명의 멤버';
  }

  @override
  String get groupDetailMembers => '멤버';

  @override
  String get groupDetailMembersError => '멤버 로딩 오류';

  @override
  String get groupDetailNewChallenge => '새 챌린지';

  @override
  String get groupDetailNoChallenges => '활성 챌린지 없음';

  @override
  String get groupDetailNoMembers => '멤버 없음';

  @override
  String get groupDetailNoResults => '아직 결과 없음';

  @override
  String get groupDetailTitle => '그룹 상세';

  @override
  String get groupsCodeHint => '예: ABC12345';

  @override
  String get groupsCodeLabel => '초대 코드';

  @override
  String get groupsCreateGroup => '만들기';

  @override
  String get groupsCreateNew => '새 그룹';

  @override
  String get groupsDescriptionLabel => '설명 (선택사항)';

  @override
  String get groupsEmptySubtitle => '그룹을 만들거나 코드로 참여하세요.';

  @override
  String get groupsEmptyTitle => '아직 그룹이 없습니다';

  @override
  String get groupsHaveCode => '코드가 있나요?';

  @override
  String groupsMemberCount(Object count) {
    return '$count명의 멤버';
  }

  @override
  String get groupsNameLabel => '그룹 이름';

  @override
  String get groupsNewGroup => '새 그룹';

  @override
  String get gymActiveProgram => '활성 프로그램';

  @override
  String get gymActiveWorkout => '활성 운동';

  @override
  String get gymChooseTemplate => '템플릿 선택';

  @override
  String gymDaysAgo(Object days) {
    return '$days일 전';
  }

  @override
  String get gymEmptySubtitle => '첫 운동을 시작해서 진행 상황을 추적하세요.';

  @override
  String get gymEmptyTitle => '아직 운동 기록이 없습니다';

  @override
  String get gymMyTemplates => '내 템플릿';

  @override
  String get gymNameWorkout => '운동 이름 입력';

  @override
  String get gymNoTemplates => '저장된 템플릿 없음';

  @override
  String get gymStartNow => '지금 시작';

  @override
  String get gymStartWorkout => '운동 시작';

  @override
  String get gymToday => '오늘';

  @override
  String gymWeeksAgo(Object weeks) {
    return '$weeks주 전';
  }

  @override
  String get gymYesterday => '어제';

  @override
  String get leaderboardInviteSubtitle => '친구에게 초대와 챌린지를 보내\n리더보드 순위를 올리세요.';

  @override
  String get leaderboardInviteTitle => '친구를 초대해서 경쟁하세요!';

  @override
  String get paywallAppStoreRating => 'App Store 4.8점';

  @override
  String get quoteText_mens_sana => '건강한 신체에 건강한 정신';

  @override
  String get quoteSub_mens_sana => '좋은 삶의 기초';

  @override
  String get quoteText_carpe_diem => '오늘을 잡아라, 내일을 믿지 마라';

  @override
  String get quoteSub_carpe_diem => '오늘을 최대한 활용하라';

  @override
  String get quoteText_per_aspera => '고난을 통해 별에 이르다';

  @override
  String get quoteSub_per_aspera => '도전이 당신을 강하게 만든다';

  @override
  String get quoteText_veni_vidi_vici => '왔노라, 보았노라, 이겼노라';

  @override
  String get quoteSub_veni_vidi_vici => '승리는 결단력 있는 자의 것';

  @override
  String get quoteText_cibus_est_medicina => '음식이 곧 약이 되게 하라';

  @override
  String get quoteSub_cibus_est_medicina => '그러면 약이 필요 없을 것이다';

  @override
  String get quoteText_obstacles => '길 위의 장애물이 곧 길이 된다';

  @override
  String get quoteSub_obstacles => '행동의 방해물이 행동을 전진시킨다';

  @override
  String get quoteText_suffer_discipline => '고통을 선택하라: 규율이냐 후회냐';

  @override
  String get quoteSub_suffer_discipline => '규율의 무게는 그램, 후회의 무게는 톤';

  @override
  String get quoteText_socrates_shame => '늙는 것은 부끄러운 일이다';

  @override
  String get quoteSub_socrates_shame => '자신의 몸이 무엇이 될 수 있는지 보지 못한 채';

  @override
  String get quoteText_seneca_body => '우리에게 시간이 짧은 것이 아니라';

  @override
  String get quoteSub_seneca_body => '많은 시간을 낭비하는 것이다';

  @override
  String get quoteText_aristotle_habit => '우리는 반복적으로 하는 행동의 결과물이다';

  @override
  String get quoteSub_aristotle_habit => '탁월함은 행위가 아니라 습관이다';

  @override
  String get quoteText_ali_impossible => '불가능은 단지 의견일 뿐이다';

  @override
  String get quoteSub_ali_impossible => '그것은 당신을 성장시키는 도전이다';

  @override
  String get quoteText_schwarzenegger => '마지막 반복에서 성장이 일어난다';

  @override
  String get quoteSub_schwarzenegger => '가장 힘든 반복이 중요한 것이다';

  @override
  String get quoteText_jordan_fail => '나는 경력에서 9,000번 이상 실패했다';

  @override
  String get quoteSub_jordan_fail => '그래서 성공한 것이다';

  @override
  String get quoteText_nike => '당신의 몸은 거의 무엇이든 할 수 있다';

  @override
  String get quoteSub_nike => '설득해야 할 것은 당신의 마음이다';

  @override
  String get quoteText_bruce_lee => '만 가지 발차기를 연습한 사람은 두렵지 않다';

  @override
  String get quoteSub_bruce_lee => '한 가지 발차기를 만 번 연습한 사람이 두렵다';

  @override
  String get quoteText_gutta_cavat => '낙수물이 바위를 뚫는다';

  @override
  String get quoteSub_gutta_cavat => '힘이 아니라 꾸준함으로';

  @override
  String get quoteText_labor_omnia_vincit => '근면은 모든 것을 이긴다';

  @override
  String get quoteSub_labor_omnia_vincit => '꾸준한 노력은 모든 장애물을 극복한다';

  @override
  String get quoteText_consistency => '얼마나 느리게 가든 상관없다';

  @override
  String get quoteSub_consistency => '멈추지만 않는다면';

  @override
  String get quoteText_mandela => '해내기 전까지는 항상 불가능해 보인다';

  @override
  String get quoteSub_mandela => '해낼 때까지는';

  @override
  String get quoteText_churchill => '성공은 최종적이지 않고, 실패는 치명적이지 않다';

  @override
  String get quoteSub_churchill => '중요한 것은 계속하는 용기다';

  @override
  String get quoteText_da_vinci => '단순함은 궁극의 정교함이다';

  @override
  String get quoteSub_da_vinci => '간단히 먹고, 잘 살아라';

  @override
  String get quoteText_gandhi_health => '건강이 진정한 부이다';

  @override
  String get quoteSub_gandhi_health => '금과 은 조각이 아니라';

  @override
  String get quoteText_water_life => '물은 모든 자연의 원동력이다';

  @override
  String get quoteSub_water_life => '한 잔 한 잔이 균형에 가까워지게 한다';

  @override
  String get quoteText_sleep_power => '잠이 최고의 약이다';

  @override
  String get quoteSub_sleep_power => '쉰 몸은 강한 몸이다';

  @override
  String get quoteText_beginning => '시작이 반이다';

  @override
  String get quoteSub_beginning => '가장 어려운 걸음은 첫 걸음 — 이미 내디뎠다';

  @override
  String get workoutTitle => '운동하기';

  @override
  String get workoutSelectProgram => '프로그램 선택';

  @override
  String get workoutContinueWhereLeft => '이전에 멈춘 곳에서 계속';

  @override
  String get workoutExercisesIncluded => '포함된 운동';

  @override
  String get workoutStartWorkout => '운동 시작';

  @override
  String get workoutCustomize => '맞춤 설정';

  @override
  String workoutEstimatedMin(int min) {
    return '약 $min분 예상';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count개 운동';
  }

  @override
  String get workoutPause => '휴식';

  @override
  String get workoutSkipRest => '휴식 건너뛰기';

  @override
  String get workoutFinishBtn => '완료';

  @override
  String get workoutCompleteTitle => '운동 완료!';

  @override
  String get workoutExercises => '운동';

  @override
  String get workoutSets => '세트';

  @override
  String get workoutVolume => '볼륨';

  @override
  String get workoutCalories => '칼로리';

  @override
  String get workoutSave => '운동 저장';

  @override
  String get workoutReview => '검토';

  @override
  String get workoutAddSet => '세트 추가';

  @override
  String get workoutSetLabel => '세트';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => '회';

  @override
  String get workoutDurationLabel => '시간';

  @override
  String get workoutMinLabel => '분';

  @override
  String get workoutUnfinishedTitle => '미완료 세트';

  @override
  String workoutUnfinishedMessage(int count) {
    return '$count세트가 남아있습니다. 그래도 종료할까요?';
  }

  @override
  String get workoutCancel => '취소';

  @override
  String get workoutDiscardTitle => '운동을 삭제할까요?';

  @override
  String get workoutDiscardMessage => '모든 진행 상황이 사라집니다.';

  @override
  String get workoutContinue => '계속';

  @override
  String get workoutDiscard => '삭제';

  @override
  String get workoutChooseFirst => '첫 운동을 선택하세요';

  @override
  String workoutMinutes(int min) {
    return '$min분';
  }

  @override
  String get workoutChest => '가슴';

  @override
  String get workoutBack => '등';

  @override
  String get workoutLegs => '다리';

  @override
  String get workoutShoulders => '어깨';

  @override
  String get workoutArms => '팔';

  @override
  String get workoutFullBody => '전신';

  @override
  String get workoutCardio => '유산소';

  @override
  String get workoutCustom => '커스텀';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => '나만의 운동 만들기';

  @override
  String workoutWorkoutName(String name) {
    return '$name 운동';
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
  String get sourcesTitle => '과학적 출처';

  @override
  String get sourcesCategoryCalories => '칼로리 및 대사';

  @override
  String get sourcesCategoryMacros => '다량 영양소';

  @override
  String get sourcesCategoryBmi => '체질량지수(BMI)';

  @override
  String get sourcesCategoryLongevity => '장수 점수';

  @override
  String get sourcesCaloriesDesc =>
      '기초 대사율(BMR)을 계산하는 표준 방정식으로, Calora Ai가 일일 칼로리 필요량을 추정하는 데 사용합니다.';

  @override
  String get sourcesMacrosDesc =>
      'Institute of Medicine이 설정한 AMDR 범위를 사용하여 단백질, 탄수화물, 지방 목표치를 산출합니다.';

  @override
  String get sourcesBmiDesc => 'WHO가 저체중, 정상, 과체중, 비만 범주에 사용하는 BMI 분류 기준입니다.';

  @override
  String get sourcesLongevityTitle => '면책 조항 — 추정 지표';

  @override
  String get sourcesLongevityDesc =>
      'Calora Ai에 표시되는 장수 점수는 BMI, 신체 활동 및 영양 목표를 기반으로 한 추정 지표입니다. 의학적 진단을 의미하지 않으며 의사 상담을 대체하지 않습니다.';

  @override
  String get planCitationsHeading => '과학적 근거';

  @override
  String get planCitationCalories =>
      '• 칼로리: Mifflin-St Jeor 방정식 (PMID 2305711)';

  @override
  String get planCitationMacros => '• 다량 영양소: AMDR 범위 (NIH)';

  @override
  String get planCitationBmi => '• BMI: WHO 분류';

  @override
  String get planCitationLongevityDisclaimer =>
      '장수 점수는 추정 지표이며 의학적 진단이 아닙니다. 개인별 맞춤 조언은 의사와 상담하세요.';

  @override
  String get planCitationViewAll => '모든 출처 보기 →';

  @override
  String get restorePurchasesTitle => '구매 복원';

  @override
  String get restoreSuccess => '구매가 성공적으로 복원되었습니다!';

  @override
  String get restoreNoneFound => '이전 구매 내역을 찾을 수 없습니다.';
}
