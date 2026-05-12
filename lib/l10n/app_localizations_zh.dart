// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTagline => '吃得好，活得久。';

  @override
  String get navHome => '首页';

  @override
  String get navRecipes => '食谱';

  @override
  String get navWellness => '健康';

  @override
  String get navProfile => '个人';

  @override
  String get authTagline => '吃得好，活得久。';

  @override
  String get authEmailHint => '输入您的邮箱地址';

  @override
  String get authEmailInvalid => '邮箱地址无效';

  @override
  String get authPasswordHint => '输入您的密码';

  @override
  String get authPasswordMinLength => '密码至少需要6个字符';

  @override
  String get authSignIn => '登录';

  @override
  String get authSignUp => '创建账户';

  @override
  String get authNoAccount => '没有账户？立即创建';

  @override
  String get authHasAccount => '已有账户？立即登录';

  @override
  String get onboardingWelcomeTitle => '吃得好，活得久。';

  @override
  String get onboardingStartJourney => '开始旅程';

  @override
  String get onboardingTellUsAboutYou => '介绍一下您自己';

  @override
  String get onboardingPersonalizeDesc => '我们需要一些信息来为您定制计划。';

  @override
  String get onboardingFirstName => '名字';

  @override
  String get onboardingFirstNameHint => '您叫什么名字？';

  @override
  String get onboardingSex => '性别';

  @override
  String get onboardingSexMale => '男';

  @override
  String get onboardingSexFemale => '女';

  @override
  String get onboardingAge => '年龄';

  @override
  String get onboardingWeightKg => '体重（公斤）';

  @override
  String get onboardingHeightCm => '身高（厘米）';

  @override
  String get onboardingContinue => '继续';

  @override
  String get onboardingGoalTitle => '您的目标是什么？';

  @override
  String get onboardingActivityTitle => '您的运动量如何？';

  @override
  String get onboardingDailyPlan => '您的每日计划';

  @override
  String get onboardingKcalPerDay => '千卡 / 天';

  @override
  String get onboardingProtein => '蛋白质';

  @override
  String get onboardingCarbs => '碳水化合物';

  @override
  String get onboardingFat => '脂肪';

  @override
  String get onboardingLetsStart => '开始吧！';

  @override
  String get goalLoseWeight => '减重';

  @override
  String get goalMaintain => '保持体重';

  @override
  String get goalMuscle => '增肌';

  @override
  String get goalRemodel => '身体重塑';

  @override
  String get goalLongevity => '长寿';

  @override
  String get goalPerformance => '运动表现';

  @override
  String get activitySedentary => '久坐不动';

  @override
  String get activitySedentaryDesc => '办公室、开车、沙发。我承认。';

  @override
  String get activityLightlyActive => '轻度活动';

  @override
  String get activityLightlyActiveDesc => '短距离步行，日常轻度活动。';

  @override
  String get activityModeratelyActive => '中度活动';

  @override
  String get activityModeratelyActiveDesc => '每周锻炼3-5次。';

  @override
  String get activityVeryActive => '高度活动';

  @override
  String get activityVeryActiveDesc => '几乎每天高强度锻炼。';

  @override
  String get activityAthlete => '运动员';

  @override
  String get activityAthleteDesc => '每日专业训练。';

  @override
  String get greetingMorning => '早上好';

  @override
  String get greetingAfternoon => '下午好';

  @override
  String get greetingEvening => '晚上好';

  @override
  String get mealTypeBreakfast => '早餐';

  @override
  String get mealTypeLunch => '午餐';

  @override
  String get mealTypeDinner => '晚餐';

  @override
  String get mealTypeSnack => '零食';

  @override
  String get homeCaloriesConsumed => '已摄入千卡';

  @override
  String homeRemainingCalories(int count) {
    return '剩余 $count';
  }

  @override
  String get homeTodaysMeals => '今日餐食';

  @override
  String get homeAdd => '添加';

  @override
  String get homePhotographFirstMeal => '拍摄您的第一餐';

  @override
  String get homeScanFood => '扫描您的食物';

  @override
  String get homeDeleteMealTitle => '删除餐食？';

  @override
  String get homeDeleteMealConfirm => '此操作无法撤销。';

  @override
  String get homeLoadingMealsError => '加载餐食时出错。';

  @override
  String get waterTitle => '饮水';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target 杯';
  }

  @override
  String get macroProtein => '蛋白质';

  @override
  String get macroCarbs => '碳水化合物';

  @override
  String get macroFat => '脂肪';

  @override
  String get cameraAddMeal => '添加餐食';

  @override
  String get cameraPhotoOrGallery => '拍照或从相册选择食物图片';

  @override
  String get cameraPhotograph => '拍照';

  @override
  String get cameraOpenCamera => '打开相机';

  @override
  String get cameraChooseGallery => '从相册选择';

  @override
  String get cameraSelectExisting => '选择已有照片';

  @override
  String get cameraAnalyzing => 'Calora Ai 正在分析...';

  @override
  String get cameraIdentifying => '正在识别食物...';

  @override
  String get cameraCalculating => '正在计算营养成分...';

  @override
  String get cameraAnalysisError => '分析出错：';

  @override
  String get analysisKilocalories => '千卡';

  @override
  String get analysisProtein => '蛋白质';

  @override
  String get analysisCarbs => '碳水化合物';

  @override
  String get analysisFat => '脂肪';

  @override
  String get analysisTipTitle => 'Calora Ai 小贴士';

  @override
  String get analysisMealType => '餐食类型';

  @override
  String get analysisAddToJournal => '添加到日记';

  @override
  String get analysisMealAdded => '餐食添加成功！';

  @override
  String get analysisModify => '修改';

  @override
  String get analysisRetakePhoto => '重新拍照';

  @override
  String get analysisUserNotAuth => '用户未认证';

  @override
  String get recipesTitle => '食谱';

  @override
  String get recipesSearchPlaceholder => '搜索食谱...';

  @override
  String get recipesCategoryAll => '全部';

  @override
  String get recipesCategoryBreakfast => '早餐';

  @override
  String get recipesCategoryLunch => '午餐';

  @override
  String get recipesCategoryDinner => '晚餐';

  @override
  String get recipesCategorySnack => '零食';

  @override
  String get recipesCategoryQuick => '快手菜';

  @override
  String get recipesCategoryVegetarian => '素食';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => '未找到食谱';

  @override
  String get recipeNutritionPerServing => '每份营养信息';

  @override
  String get recipeIngredients => '食材';

  @override
  String get recipePreparationSteps => '制作步骤';

  @override
  String get recipeServing => '份';

  @override
  String get recipeServings => '份';

  @override
  String get recipeAddToJournalToday => '添加到今日日记';

  @override
  String get recipeAddedToJournal => '已添加到今日日记！';

  @override
  String get recipeMustBeAuth => '您必须先登录';

  @override
  String get recipeAddedFromCollection => '已从 Calora Ai 合集添加食谱。';

  @override
  String get addRecipeTitle => '添加食谱';

  @override
  String get addRecipeQuote => '我们不是只为自己而生';

  @override
  String get addRecipeRecipeName => '标题';

  @override
  String get addRecipeRecipeNameHint => '食谱名称';

  @override
  String get addRecipePhoto => '照片';

  @override
  String get addRecipeChoosePhoto => '选择照片';

  @override
  String get addRecipeChangePhoto => '更换照片';

  @override
  String get addRecipeIngredients => '食材';

  @override
  String get addRecipeIngredient => '食材';

  @override
  String get addRecipeQuantity => '用量';

  @override
  String get addRecipeAddIngredient => '添加食材';

  @override
  String get addRecipeSteps => '制作步骤';

  @override
  String get addRecipeDescribeStep => '描述步骤...';

  @override
  String get addRecipeAddStep => '添加步骤';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => '准备时间（分钟）';

  @override
  String get addRecipeServingsCount => '份数';

  @override
  String get addRecipeCaloriesPerServing => '每份热量';

  @override
  String get addRecipeMacrosPerServing => '每份宏量营养素';

  @override
  String get addRecipeProteinG => '蛋白质（克）';

  @override
  String get addRecipeCarbsG => '碳水化合物（克）';

  @override
  String get addRecipeFatG => '脂肪（克）';

  @override
  String get addRecipeCategory => '分类';

  @override
  String get addRecipeSave => '保存食谱';

  @override
  String get addRecipeSuccess => '食谱添加成功！';

  @override
  String get addRecipeError => '保存失败，请重试。';

  @override
  String get addRecipeAtLeastOneIngredient => '请至少添加一种食材。';

  @override
  String get addRecipeAtLeastOneStep => '请至少添加一个制作步骤。';

  @override
  String get addRecipeEnterTitle => '请输入标题';

  @override
  String get addRecipeRequired => '必填';

  @override
  String get wellnessExercisesForYou => '为您推荐的运动';

  @override
  String get wellnessLongevityTips => '长寿秘诀';

  @override
  String get wellnessLongevityScore => '您的长寿评分';

  @override
  String get wellnessLongevityScoreDesc => '根据连续天数、热量达标情况和运动量计算';

  @override
  String wellnessConsecutiveDays(int count) {
    return '连续 $count 天';
  }

  @override
  String get wellnessBodyRemodeling => '身体重塑';

  @override
  String get wellnessRecommendedExercises => '推荐运动';

  @override
  String get wellnessRomeNotBuilt => '罗马不是一天建成的';

  @override
  String get exerciseStretchingName => '晨间拉伸';

  @override
  String get exerciseStretchingDesc => '10分钟拉伸，提升柔韧性和活力。';

  @override
  String get exerciseSquatsName => '深蹲';

  @override
  String get exerciseSquatsDesc => '3组 × 15次。强健体魄的基础。';

  @override
  String get exerciseGluteBridgeName => '臀桥';

  @override
  String get exerciseGluteBridgeDesc => '3组 × 20次。身体重塑的绝佳动作。';

  @override
  String get exercisePlankName => '平板支撑';

  @override
  String get exercisePlankDesc => '3 × 45秒。核心强 = 体态优雅。';

  @override
  String get exercisePostMealWalkName => '餐后散步';

  @override
  String get exercisePostMealWalkDesc => '15分钟轻松步行。可降低30%的血糖。';

  @override
  String get exerciseBreathingName => '4-7-8 呼吸法';

  @override
  String get exerciseBreathingDesc => '吸气4秒，屏息7秒，呼气8秒。缓解压力。';

  @override
  String get tipHydrationTitle => '晨间补水';

  @override
  String get tipHydrationDesc => '早晨一杯水，激活新陈代谢。';

  @override
  String get tipHarvardPlateTitle => '哈佛健康餐盘';

  @override
  String get tipHarvardPlateDesc => '½ 蔬菜、¼ 蛋白质、¼ 全谷物。';

  @override
  String get tipPostMealWalkTitle => '餐后散步';

  @override
  String get tipPostMealWalkDesc => '步行15分钟可降低30%的血糖。';

  @override
  String get tipSleepTitle => '睡眠7-8小时';

  @override
  String get tipSleepDesc => '优质睡眠是健康的基石。';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => '每周吃2-3次富含脂肪的鱼类。';

  @override
  String get tipStressTitle => '压力与皮质醇';

  @override
  String get tipStressDesc => '冥想可降低皮质醇和炎症水平。';

  @override
  String get tipEatRainbowTitle => '吃出彩虹';

  @override
  String get tipEatRainbowDesc => '餐盘越多彩，饮食越健康。';

  @override
  String get tipMuscleTitle => '肌肉 = 长寿';

  @override
  String get tipMuscleDesc => '肌肉量是预测寿命的最佳指标。';

  @override
  String get tipSocialTitle => '社交关系';

  @override
  String get tipSocialDesc => '健康的社交关系有助于延长寿命。';

  @override
  String get tipHydrationStudy =>
      '充足的水分摄入对新陈代谢、体温调节和器官功能至关重要。即使轻度脱水也会损害认知和身体表现。';

  @override
  String get tipHarvardPlateStudy => '富含蔬菜（半盘）、全谷物和瘦肉蛋白的饮食可将慢性病风险降低25%。';

  @override
  String get tipPostMealWalkStudy => '饭后仅2-5分钟的轻度步行就能显著降低血糖峰值。';

  @override
  String get tipSleepStudy => '对130万参与者的荟萃分析：每晚7-8小时睡眠与最低死亡风险相关。';

  @override
  String get tipOmega3Study => '定期从鱼类摄入omega-3脂肪酸可将心血管死亡率降低8%。';

  @override
  String get tipStressStudy => '系统性综述表明正念冥想可显著降低皮质醇水平。';

  @override
  String get tipEatRainbowStudy => '每天食用5份多样化的水果和蔬菜与全因死亡率降低13%相关。';

  @override
  String get tipMuscleStudy => '握力是比收缩压更强的死亡率预测因子。';

  @override
  String get tipSocialStudy => '对308,849人的荟萃分析：强大的社会关系将生存几率提高50%。';

  @override
  String get wellnessTapToReadStudy => '点击阅读研究';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return '研究者：$authors，$journal（$year）';
  }

  @override
  String get wellnessReadFullStudy => '阅读完整研究';

  @override
  String get profileActiveDays => '活跃天数';

  @override
  String get profileMealsLogged => '已记录餐食';

  @override
  String get profileAverageCalories => '平均热量';

  @override
  String get profileAchievements => '成就';

  @override
  String get profileBadgeFirstStep => '第一步';

  @override
  String get profileBadge7Days => '连续7天';

  @override
  String get profileBadge30Days => '30天';

  @override
  String get profileBadge50Meals => '记录50餐';

  @override
  String get profileBadgeFirstRecipe => '第一个食谱';

  @override
  String get profileBadge100Days => '100天';

  @override
  String get profileYourWeight => '您的体重';

  @override
  String get profileNoRecordYet => '暂无记录';

  @override
  String get profileAddWeight => '添加体重';

  @override
  String get profileWeightKgPlaceholder => '公斤';

  @override
  String get profileSave => '保存';

  @override
  String get profileWeeklyCalories => '每周热量';

  @override
  String get profileSettings => '设置';

  @override
  String get profileDarkMode => '深色模式';

  @override
  String get profileDarkModeAutomatic => '跟随系统自动切换';

  @override
  String get profileNotifications => '通知';

  @override
  String get profileUnits => '单位';

  @override
  String get profileMetric => '公制';

  @override
  String get profileSignOut => '退出登录';

  @override
  String get profileLanguage => '语言';

  @override
  String get commonCancel => '取消';

  @override
  String get commonDelete => '删除';

  @override
  String get commonError => '错误';

  @override
  String get commonSave => '保存';

  @override
  String get commonMeal => '餐食';

  @override
  String get commonExcellentChoice => '很棒的选择！';

  @override
  String get proverbMensSana => '健康的身体孕育健康的心灵';

  @override
  String get proverbNullaDies => '日行一步，不负光阴';

  @override
  String get proverbGuttaCavat => '水滴石穿，贵在坚持';

  @override
  String get proverbFestinaLente => '欲速则不达，循序渐进出成果';

  @override
  String get proverbFaberEst => '每个人都是自己命运的建筑师';

  @override
  String get proverbPerAspera => '艰难困苦，玉汝于成';

  @override
  String get proverbInMedio => '中庸之道，平衡为美';

  @override
  String get proverbOmulSfinteste => '习惯成就人生';

  @override
  String get proverbGrijaDeAzi => '今日之勤，免明日之忧';

  @override
  String get proverbCineSeScola => '早起的鸟儿有虫吃';

  @override
  String get proverbPicaturaMica => '滴水穿石，持之以恒';

  @override
  String get cameraAddFood => '添加食物';

  @override
  String get cameraAddFoodDesc => '选择添加方式';

  @override
  String get cameraScanFood => '扫描食物';

  @override
  String get cameraScanFoodDesc => '拍照或从相册选择';

  @override
  String get cameraScanBarcode => '条形码';

  @override
  String get cameraScanBarcodeDesc => '扫描产品条形码';

  @override
  String get cameraScanLabel => '营养标签';

  @override
  String get cameraScanLabelDesc => '拍摄营养标签';

  @override
  String get cameraManualEntry => '手动输入';

  @override
  String get cameraManualEntryDesc => '输入营养成分';

  @override
  String get cameraScanFridge => '扫描冰箱';

  @override
  String get cameraScanFridgeDesc => '根据食材发现食谱';

  @override
  String get manualEntryTitle => '手动添加';

  @override
  String get manualEntryFoodName => '食物名称';

  @override
  String get manualEntryFoodNameHint => '例如 鸡胸肉';

  @override
  String get manualEntryEstimate => 'AI 估算';

  @override
  String get manualEntryEstimating => '正在估算数值...';

  @override
  String get manualEntryEstimated => '数值由 AI 估算';

  @override
  String get manualEntryOrManual => '或手动填写';

  @override
  String get manualEntryCalories => '热量（千卡）';

  @override
  String get manualEntryProtein => '蛋白质（克）';

  @override
  String get manualEntryCarbs => '碳水化合物（克）';

  @override
  String get manualEntryFat => '脂肪（克）';

  @override
  String get manualEntryQuantity => '数量';

  @override
  String get manualEntryQuantityHint => '例如 200克、1份';

  @override
  String get manualEntryAdd => '添加到日记';

  @override
  String get manualEntrySuccess => '食物添加成功！';

  @override
  String get manualEntryRequiredField => '必填项';

  @override
  String get manualEntryInvalidNumber => '请输入有效数字';

  @override
  String get manualEntryNegativeError => '不能为负数';

  @override
  String get manualEntryHighCalorieWarning => '单餐超过2000千卡';

  @override
  String get wellnessScoreStreak => '连续天数';

  @override
  String get wellnessScoreExercises => '运动';

  @override
  String get wellnessScoreNutrition => '营养';

  @override
  String get wellnessScoreConsistency => '坚持度';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points 分';
  }

  @override
  String get wellnessProfileError => '加载个人资料时出错。';

  @override
  String get barcodeTitle => '扫描条形码';

  @override
  String get barcodePointCamera => '将相机对准条形码';

  @override
  String get barcodeProductNotFound => '未找到产品';

  @override
  String get barcodeProductNotFoundDesc => '该产品不在数据库中';

  @override
  String get barcodeTryAgain => '重试';

  @override
  String get barcodeAddToJournal => '添加到日记';

  @override
  String get barcodeNutritionPer100g => '每100克营养成分';

  @override
  String get barcodeServingSize => '每份用量';

  @override
  String get barcodeNoNutrition => '营养信息不可用';

  @override
  String get barcodeProductAdded => '产品添加成功！';

  @override
  String get barcodeServings => '份量';

  @override
  String get labelScanTitle => '扫描标签';

  @override
  String get labelScanDesc => '拍摄营养标签';

  @override
  String get labelAnalyzing => '正在读取营养标签...';

  @override
  String get fridgeScanTitle => '扫描冰箱';

  @override
  String get fridgeScanDesc => '拍摄冰箱内的食材';

  @override
  String get fridgeAnalyzing => '正在分析冰箱内容...';

  @override
  String get fridgeIdentifying => '正在识别食材...';

  @override
  String get fridgeFindingRecipes => '正在匹配食谱...';

  @override
  String get fridgeIngredientsFound => '已识别的食材';

  @override
  String get fridgeSuggestedRecipes => '推荐食谱';

  @override
  String get fridgeNoRecipesFound => '未找到匹配的食谱';

  @override
  String get fridgeCookThis => '开始烹饪';

  @override
  String fridgeServings(int count) {
    return '$count 份';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String get languageSelectionTitle => '选择语言';

  @override
  String get languageSelectionContinue => '继续';

  @override
  String get recipeCatBreakfast => '早餐';

  @override
  String get recipeCatLunch => '午餐';

  @override
  String get recipeCatDinner => '晚餐';

  @override
  String get recipeCatSnack => '零食';

  @override
  String get recipeByAuthor => '作者';

  @override
  String get recipeDetailError => '错误';

  @override
  String get recipeTitle_local_1 => '蔬菜煎蛋卷';

  @override
  String get recipeCat_local_1 => '早餐';

  @override
  String get recipeIng_local_1_0 => '鸡蛋';

  @override
  String get recipeIngQty_local_1_0 => '3个';

  @override
  String get recipeIng_local_1_1 => '红甜椒';

  @override
  String get recipeIngQty_local_1_1 => '½个';

  @override
  String get recipeIng_local_1_2 => '樱桃番茄';

  @override
  String get recipeIngQty_local_1_2 => '5个';

  @override
  String get recipeIng_local_1_3 => '葱';

  @override
  String get recipeIngQty_local_1_3 => '2根';

  @override
  String get recipeIng_local_1_4 => '菲达奶酪';

  @override
  String get recipeIngQty_local_1_4 => '30克';

  @override
  String get recipeIng_local_1_5 => '橄榄油';

  @override
  String get recipeIngQty_local_1_5 => '1汤匙';

  @override
  String get recipeIng_local_1_6 => '盐和胡椒';

  @override
  String get recipeIngQty_local_1_6 => '适量';

  @override
  String get recipeStep_local_1_0 => '将鸡蛋打入碗中，加入少许盐和胡椒搅拌均匀。';

  @override
  String get recipeStep_local_1_1 => '将甜椒和樱桃番茄切成小丁，葱切成细圈。';

  @override
  String get recipeStep_local_1_2 => '在不粘锅中用中火加热橄榄油。';

  @override
  String get recipeStep_local_1_3 => '倒入蛋液，让其凝固1-2分钟。';

  @override
  String get recipeStep_local_1_4 => '加入蔬菜和碎菲达奶酪，将煎蛋卷对折，再煎2分钟。';

  @override
  String get recipeTitle_local_2 => '香煎鸡胸肉';

  @override
  String get recipeCat_local_2 => '午餐';

  @override
  String get recipeIng_local_2_0 => '鸡胸肉';

  @override
  String get recipeIngQty_local_2_0 => '200克';

  @override
  String get recipeIng_local_2_1 => '橄榄油';

  @override
  String get recipeIngQty_local_2_1 => '1汤匙';

  @override
  String get recipeIng_local_2_2 => '大蒜';

  @override
  String get recipeIngQty_local_2_2 => '2瓣';

  @override
  String get recipeIng_local_2_3 => '柠檬';

  @override
  String get recipeIngQty_local_2_3 => '½个';

  @override
  String get recipeIng_local_2_4 => '干牛至';

  @override
  String get recipeIngQty_local_2_4 => '1茶匙';

  @override
  String get recipeIng_local_2_5 => '盐和胡椒';

  @override
  String get recipeIngQty_local_2_5 => '适量';

  @override
  String get recipeIng_local_2_6 => '混合生菜';

  @override
  String get recipeIngQty_local_2_6 => '搭配食用';

  @override
  String get recipeStep_local_2_0 => '将鸡胸肉用橄榄油、蒜泥、柠檬汁、牛至、盐和胡椒腌制10分钟。';

  @override
  String get recipeStep_local_2_1 => '将烤架或煎锅预热至大火。';

  @override
  String get recipeStep_local_2_2 => '每面煎5-6分钟，直到出现金色烤痕。';

  @override
  String get recipeStep_local_2_3 => '切片前让肉静置3分钟。';

  @override
  String get recipeStep_local_2_4 => '搭配混合生菜和柠檬角上桌。';

  @override
  String get recipeTitle_local_3 => '隔夜燕麦';

  @override
  String get recipeCat_local_3 => '早餐';

  @override
  String get recipeIng_local_3_0 => '燕麦片';

  @override
  String get recipeIngQty_local_3_0 => '60克';

  @override
  String get recipeIng_local_3_1 => '杏仁奶';

  @override
  String get recipeIngQty_local_3_1 => '150毫升';

  @override
  String get recipeIng_local_3_2 => '希腊酸奶';

  @override
  String get recipeIngQty_local_3_2 => '50克';

  @override
  String get recipeIng_local_3_3 => '奇亚籽';

  @override
  String get recipeIngQty_local_3_3 => '1汤匙';

  @override
  String get recipeIng_local_3_4 => '蜂蜜';

  @override
  String get recipeIngQty_local_3_4 => '1茶匙';

  @override
  String get recipeIng_local_3_5 => '混合莓果';

  @override
  String get recipeIngQty_local_3_5 => '50克';

  @override
  String get recipeIng_local_3_6 => '香蕉';

  @override
  String get recipeIngQty_local_3_6 => '½根';

  @override
  String get recipeStep_local_3_0 => '将燕麦片、杏仁奶、酸奶和奇亚籽混合在罐子中。';

  @override
  String get recipeStep_local_3_1 => '加入蜂蜜搅拌均匀。';

  @override
  String get recipeStep_local_3_2 => '盖好放入冰箱过夜（至少6小时）。';

  @override
  String get recipeStep_local_3_3 => '早上加上香蕉片和混合莓果。';

  @override
  String get recipeTitle_local_4 => '思慕雪碗';

  @override
  String get recipeCat_local_4 => '早餐';

  @override
  String get recipeIng_local_4_0 => '冷冻香蕉';

  @override
  String get recipeIngQty_local_4_0 => '1根';

  @override
  String get recipeIng_local_4_1 => '冷冻混合莓果';

  @override
  String get recipeIngQty_local_4_1 => '100克';

  @override
  String get recipeIng_local_4_2 => '椰奶';

  @override
  String get recipeIngQty_local_4_2 => '80毫升';

  @override
  String get recipeIng_local_4_3 => '格兰诺拉麦片';

  @override
  String get recipeIngQty_local_4_3 => '30克';

  @override
  String get recipeIng_local_4_4 => '亚麻籽';

  @override
  String get recipeIngQty_local_4_4 => '1茶匙';

  @override
  String get recipeIng_local_4_5 => '猕猴桃';

  @override
  String get recipeIngQty_local_4_5 => '½个';

  @override
  String get recipeStep_local_4_0 => '将冷冻香蕉、莓果和椰奶搅拌至浓稠顺滑。';

  @override
  String get recipeStep_local_4_1 => '倒入碗中。';

  @override
  String get recipeStep_local_4_2 => '用格兰诺拉麦片、猕猴桃片和亚麻籽装饰。';

  @override
  String get recipeTitle_local_5 => '牛油果吐司';

  @override
  String get recipeCat_local_5 => '早餐';

  @override
  String get recipeIng_local_5_0 => '全麦面包';

  @override
  String get recipeIngQty_local_5_0 => '2片';

  @override
  String get recipeIng_local_5_1 => '成熟牛油果';

  @override
  String get recipeIngQty_local_5_1 => '1个';

  @override
  String get recipeIng_local_5_2 => '柠檬';

  @override
  String get recipeIngQty_local_5_2 => '几滴';

  @override
  String get recipeIng_local_5_3 => '樱桃番茄';

  @override
  String get recipeIngQty_local_5_3 => '4个';

  @override
  String get recipeIng_local_5_4 => '辣椒片';

  @override
  String get recipeIngQty_local_5_4 => '可选';

  @override
  String get recipeIng_local_5_5 => '海盐';

  @override
  String get recipeIngQty_local_5_5 => '少许';

  @override
  String get recipeStep_local_5_0 => '将全麦面包片烤至酥脆。';

  @override
  String get recipeStep_local_5_1 => '将牛油果去皮用叉子捣碎，加入柠檬汁和盐。';

  @override
  String get recipeStep_local_5_2 => '将牛油果泥涂在烤面包上。';

  @override
  String get recipeStep_local_5_3 => '用对半切的樱桃番茄和辣椒片装饰。';

  @override
  String get recipeTitle_local_6 => '希腊沙拉';

  @override
  String get recipeCat_local_6 => '午餐';

  @override
  String get recipeIng_local_6_0 => '黄瓜';

  @override
  String get recipeIngQty_local_6_0 => '1根';

  @override
  String get recipeIng_local_6_1 => '番茄';

  @override
  String get recipeIngQty_local_6_1 => '2个';

  @override
  String get recipeIng_local_6_2 => '青椒';

  @override
  String get recipeIngQty_local_6_2 => '1个';

  @override
  String get recipeIng_local_6_3 => '红洋葱';

  @override
  String get recipeIngQty_local_6_3 => '½个';

  @override
  String get recipeIng_local_6_4 => '卡拉马塔橄榄';

  @override
  String get recipeIngQty_local_6_4 => '50克';

  @override
  String get recipeIng_local_6_5 => '菲达奶酪';

  @override
  String get recipeIngQty_local_6_5 => '80克';

  @override
  String get recipeIng_local_6_6 => '特级初榨橄榄油';

  @override
  String get recipeIngQty_local_6_6 => '2汤匙';

  @override
  String get recipeIng_local_6_7 => '干牛至';

  @override
  String get recipeIngQty_local_6_7 => '½茶匙';

  @override
  String get recipeStep_local_6_0 => '将黄瓜、番茄和青椒切成大块。';

  @override
  String get recipeStep_local_6_1 => '将红洋葱切成薄半月形。';

  @override
  String get recipeStep_local_6_2 => '在大碗中混合蔬菜，加入橄榄。';

  @override
  String get recipeStep_local_6_3 => '将菲达奶酪放在上面（整块或碎的）。';

  @override
  String get recipeStep_local_6_4 => '淋上橄榄油，撒上牛至。';

  @override
  String get recipeTitle_local_7 => '金枪鱼意面';

  @override
  String get recipeCat_local_7 => '晚餐';

  @override
  String get recipeIng_local_7_0 => '全麦笔管面';

  @override
  String get recipeIngQty_local_7_0 => '100克';

  @override
  String get recipeIng_local_7_1 => '水浸金枪鱼罐头';

  @override
  String get recipeIngQty_local_7_1 => '1罐';

  @override
  String get recipeIng_local_7_2 => '樱桃番茄';

  @override
  String get recipeIngQty_local_7_2 => '8个';

  @override
  String get recipeIng_local_7_3 => '大蒜';

  @override
  String get recipeIngQty_local_7_3 => '2瓣';

  @override
  String get recipeIng_local_7_4 => '橄榄油';

  @override
  String get recipeIngQty_local_7_4 => '1汤匙';

  @override
  String get recipeIng_local_7_5 => '新鲜罗勒';

  @override
  String get recipeIngQty_local_7_5 => '几片';

  @override
  String get recipeIng_local_7_6 => '帕玛森奶酪';

  @override
  String get recipeIngQty_local_7_6 => '15克';

  @override
  String get recipeStep_local_7_0 => '按包装说明煮意面。沥干水分，保留50毫升煮面水。';

  @override
  String get recipeStep_local_7_1 => '在大锅中用橄榄油炒大蒜30秒。';

  @override
  String get recipeStep_local_7_2 => '加入对半切的樱桃番茄煮3-4分钟。';

  @override
  String get recipeStep_local_7_3 => '加入沥干的金枪鱼和煮好的意面，加少许煮面水。';

  @override
  String get recipeStep_local_7_4 => '撒上帕玛森奶酪碎和新鲜罗勒上桌。';

  @override
  String get recipeTitle_local_8 => '奶油番茄汤';

  @override
  String get recipeCat_local_8 => '午餐';

  @override
  String get recipeIng_local_8_0 => '烤番茄罐头';

  @override
  String get recipeIngQty_local_8_0 => '400克';

  @override
  String get recipeIng_local_8_1 => '洋葱';

  @override
  String get recipeIngQty_local_8_1 => '1个';

  @override
  String get recipeIng_local_8_2 => '大蒜';

  @override
  String get recipeIngQty_local_8_2 => '3瓣';

  @override
  String get recipeIng_local_8_3 => '蔬菜高汤';

  @override
  String get recipeIngQty_local_8_3 => '200毫升';

  @override
  String get recipeIng_local_8_4 => '烹饪奶油';

  @override
  String get recipeIngQty_local_8_4 => '50毫升';

  @override
  String get recipeIng_local_8_5 => '橄榄油';

  @override
  String get recipeIngQty_local_8_5 => '1汤匙';

  @override
  String get recipeIng_local_8_6 => '干罗勒';

  @override
  String get recipeIngQty_local_8_6 => '1茶匙';

  @override
  String get recipeIng_local_8_7 => '盐和胡椒';

  @override
  String get recipeIngQty_local_8_7 => '适量';

  @override
  String get recipeStep_local_8_0 => '用橄榄油炒洋葱丁和大蒜3-4分钟。';

  @override
  String get recipeStep_local_8_1 => '加入罐装番茄、高汤和罗勒。';

  @override
  String get recipeStep_local_8_2 => '小火煮15分钟。';

  @override
  String get recipeStep_local_8_3 => '用手持搅拌器打至顺滑。';

  @override
  String get recipeStep_local_8_4 => '加入奶油搅拌，用盐和胡椒调味。';

  @override
  String get recipeTitle_local_9 => '烤三文鱼';

  @override
  String get recipeCat_local_9 => '晚餐';

  @override
  String get recipeIng_local_9_0 => '三文鱼排';

  @override
  String get recipeIngQty_local_9_0 => '180克';

  @override
  String get recipeIng_local_9_1 => '橄榄油';

  @override
  String get recipeIngQty_local_9_1 => '1汤匙';

  @override
  String get recipeIng_local_9_2 => '柠檬';

  @override
  String get recipeIngQty_local_9_2 => '1个';

  @override
  String get recipeIng_local_9_3 => '新鲜莳萝';

  @override
  String get recipeIngQty_local_9_3 => '2汤匙';

  @override
  String get recipeIng_local_9_4 => '芦笋';

  @override
  String get recipeIngQty_local_9_4 => '100克';

  @override
  String get recipeIng_local_9_5 => '盐和胡椒';

  @override
  String get recipeIngQty_local_9_5 => '适量';

  @override
  String get recipeStep_local_9_0 => '用盐、胡椒和柠檬汁给三文鱼调味。';

  @override
  String get recipeStep_local_9_1 => '将烤架预热至大火。';

  @override
  String get recipeStep_local_9_2 => '用橄榄油刷三文鱼。';

  @override
  String get recipeStep_local_9_3 => '将三文鱼皮朝下烤4分钟，翻面再烤3分钟。';

  @override
  String get recipeStep_local_9_4 => '同时将刷了油的芦笋烤3-4分钟。';

  @override
  String get recipeTitle_local_10 => '凯撒沙拉';

  @override
  String get recipeCat_local_10 => '午餐';

  @override
  String get recipeIng_local_10_0 => '罗马生菜';

  @override
  String get recipeIngQty_local_10_0 => '1大棵';

  @override
  String get recipeIng_local_10_1 => '烤鸡胸肉';

  @override
  String get recipeIngQty_local_10_1 => '120克';

  @override
  String get recipeIng_local_10_2 => '帕玛森奶酪';

  @override
  String get recipeIngQty_local_10_2 => '30克';

  @override
  String get recipeIng_local_10_3 => '面包丁';

  @override
  String get recipeIngQty_local_10_3 => '30克';

  @override
  String get recipeIng_local_10_4 => '凯撒酱';

  @override
  String get recipeIngQty_local_10_4 => '2汤匙';

  @override
  String get recipeIng_local_10_5 => '柠檬';

  @override
  String get recipeIngQty_local_10_5 => '几滴';

  @override
  String get recipeStep_local_10_0 => '将罗马生菜洗净撕成大片。';

  @override
  String get recipeStep_local_10_1 => '将熟鸡胸肉切成薄条。';

  @override
  String get recipeStep_local_10_2 => '将生菜和凯撒酱拌匀。';

  @override
  String get recipeStep_local_10_3 => '上面放上鸡肉、面包丁和帕玛森奶酪碎。';

  @override
  String get recipeStep_local_10_4 => '滴几滴柠檬汁，立即上桌。';

  @override
  String get recipeTitle_local_11 => '奶酪玉米糊';

  @override
  String get recipeCat_local_11 => '晚餐';

  @override
  String get recipeIng_local_11_0 => '玉米粉';

  @override
  String get recipeIngQty_local_11_0 => '100克';

  @override
  String get recipeIng_local_11_1 => '水';

  @override
  String get recipeIngQty_local_11_1 => '400毫升';

  @override
  String get recipeIng_local_11_2 => '泰勒米奶酪';

  @override
  String get recipeIngQty_local_11_2 => '80克';

  @override
  String get recipeIng_local_11_3 => '酸奶油';

  @override
  String get recipeIngQty_local_11_3 => '50克';

  @override
  String get recipeIng_local_11_4 => '黄油';

  @override
  String get recipeIngQty_local_11_4 => '15克';

  @override
  String get recipeIng_local_11_5 => '盐';

  @override
  String get recipeIngQty_local_11_5 => '½茶匙';

  @override
  String get recipeStep_local_11_0 => '在锅中将加盐的水煮沸。';

  @override
  String get recipeStep_local_11_1 => '沸腾后慢慢加入玉米粉，同时不断搅拌。';

  @override
  String get recipeStep_local_11_2 => '小火煮20分钟，偶尔搅拌。';

  @override
  String get recipeStep_local_11_3 => '趁热搭配碎泰勒米奶酪、酸奶油和一小块黄油上桌。';

  @override
  String get recipeTitle_local_12 => '佛陀碗';

  @override
  String get recipeCat_local_12 => '午餐';

  @override
  String get recipeIng_local_12_0 => '糙米';

  @override
  String get recipeIngQty_local_12_0 => '80克（干）';

  @override
  String get recipeIng_local_12_1 => '鹰嘴豆罐头';

  @override
  String get recipeIngQty_local_12_1 => '100克';

  @override
  String get recipeIng_local_12_2 => '牛油果';

  @override
  String get recipeIngQty_local_12_2 => '½个';

  @override
  String get recipeIng_local_12_3 => '毛豆';

  @override
  String get recipeIngQty_local_12_3 => '50克';

  @override
  String get recipeIng_local_12_4 => '胡萝卜';

  @override
  String get recipeIngQty_local_12_4 => '1根';

  @override
  String get recipeIng_local_12_5 => '紫甘蓝';

  @override
  String get recipeIngQty_local_12_5 => '50克';

  @override
  String get recipeIng_local_12_6 => '芝麻酱';

  @override
  String get recipeIngQty_local_12_6 => '2汤匙';

  @override
  String get recipeIng_local_12_7 => '芝麻';

  @override
  String get recipeIngQty_local_12_7 => '1茶匙';

  @override
  String get recipeStep_local_12_0 => '按包装说明煮糙米。';

  @override
  String get recipeStep_local_12_1 => '将胡萝卜擦丝，紫甘蓝切丝。';

  @override
  String get recipeStep_local_12_2 => '将牛油果切片。';

  @override
  String get recipeStep_local_12_3 => '在锅中加少许辣椒粉和盐加热鹰嘴豆3分钟。';

  @override
  String get recipeStep_local_12_4 => '在碗中摆放：糙米、鹰嘴豆、牛油果、毛豆、胡萝卜、紫甘蓝。';

  @override
  String get recipeTitle_local_13 => '蛋白质松饼';

  @override
  String get recipeCat_local_13 => '早餐';

  @override
  String get recipeIng_local_13_0 => '熟香蕉';

  @override
  String get recipeIngQty_local_13_0 => '1根';

  @override
  String get recipeIng_local_13_1 => '鸡蛋';

  @override
  String get recipeIngQty_local_13_1 => '2个';

  @override
  String get recipeIng_local_13_2 => '香草乳清蛋白粉';

  @override
  String get recipeIngQty_local_13_2 => '30克';

  @override
  String get recipeIng_local_13_3 => '燕麦片';

  @override
  String get recipeIngQty_local_13_3 => '30克';

  @override
  String get recipeIng_local_13_4 => '小苏打';

  @override
  String get recipeIngQty_local_13_4 => '少许';

  @override
  String get recipeIng_local_13_5 => '混合莓果';

  @override
  String get recipeIngQty_local_13_5 => '装饰用';

  @override
  String get recipeIng_local_13_6 => '枫糖浆';

  @override
  String get recipeIngQty_local_13_6 => '1茶匙';

  @override
  String get recipeStep_local_13_0 => '将香蕉、鸡蛋、蛋白粉、燕麦片和小苏打搅拌至面糊顺滑。';

  @override
  String get recipeStep_local_13_1 => '用中小火加热不粘锅。';

  @override
  String get recipeStep_local_13_2 => '每个松饼倒入约2汤匙面糊。';

  @override
  String get recipeStep_local_13_3 => '一面煎2分钟（直到出现气泡），翻面煎1分钟。';

  @override
  String get recipeStep_local_13_4 => '叠放上桌，搭配混合莓果和少许枫糖浆。';

  @override
  String get recipeTitle_local_14 => '鸡肉卷';

  @override
  String get recipeCat_local_14 => '午餐';

  @override
  String get recipeIng_local_14_0 => '全麦饼皮';

  @override
  String get recipeIngQty_local_14_0 => '1张大的';

  @override
  String get recipeIng_local_14_1 => '熟鸡胸肉';

  @override
  String get recipeIngQty_local_14_1 => '120克';

  @override
  String get recipeIng_local_14_2 => '卷心生菜';

  @override
  String get recipeIngQty_local_14_2 => '2片';

  @override
  String get recipeIng_local_14_3 => '番茄';

  @override
  String get recipeIngQty_local_14_3 => '½个';

  @override
  String get recipeIng_local_14_4 => '希腊酸奶';

  @override
  String get recipeIngQty_local_14_4 => '2汤匙';

  @override
  String get recipeIng_local_14_5 => '第戎芥末';

  @override
  String get recipeIngQty_local_14_5 => '1茶匙';

  @override
  String get recipeIng_local_14_6 => '甜玉米粒';

  @override
  String get recipeIngQty_local_14_6 => '30克';

  @override
  String get recipeStep_local_14_0 => '将酸奶和芥末混合做酱汁。';

  @override
  String get recipeStep_local_14_1 => '将酱汁涂在饼皮上。';

  @override
  String get recipeStep_local_14_2 => '加入撕碎的生菜、切片鸡肉、番茄片和玉米。';

  @override
  String get recipeStep_local_14_3 => '紧紧卷起饼皮，先折叠两端。';

  @override
  String get recipeStep_local_14_4 => '斜切成两半上桌。';

  @override
  String get recipeTitle_local_15 => '藜麦碗';

  @override
  String get recipeCat_local_15 => '晚餐';

  @override
  String get recipeIng_local_15_0 => '藜麦';

  @override
  String get recipeIngQty_local_15_0 => '80克（干）';

  @override
  String get recipeIng_local_15_1 => '红薯';

  @override
  String get recipeIngQty_local_15_1 => '1个中等';

  @override
  String get recipeIng_local_15_2 => '新鲜菠菜';

  @override
  String get recipeIngQty_local_15_2 => '50克';

  @override
  String get recipeIng_local_15_3 => '鹰嘴豆罐头';

  @override
  String get recipeIngQty_local_15_3 => '80克';

  @override
  String get recipeIng_local_15_4 => '风干番茄';

  @override
  String get recipeIngQty_local_15_4 => '30克';

  @override
  String get recipeIng_local_15_5 => '橄榄油';

  @override
  String get recipeIngQty_local_15_5 => '1汤匙';

  @override
  String get recipeIng_local_15_6 => '柠檬';

  @override
  String get recipeIngQty_local_15_6 => '½个';

  @override
  String get recipeIng_local_15_7 => '南瓜籽';

  @override
  String get recipeIngQty_local_15_7 => '1汤匙';

  @override
  String get recipeStep_local_15_0 => '按说明煮藜麦（通常双倍水煮15分钟）。';

  @override
  String get recipeStep_local_15_1 => '将红薯切丁，加少许油在200°C烤15分钟。';

  @override
  String get recipeStep_local_15_2 => '在锅中加少许辣椒粉加热鹰嘴豆。';

  @override
  String get recipeStep_local_15_3 => '在碗中摆放：藜麦、红薯、菠菜、鹰嘴豆、风干番茄。';

  @override
  String get recipeStep_local_15_4 => '淋上橄榄油和柠檬汁，撒上南瓜籽。';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => '身体质量指数';

  @override
  String get profileBmiUnderweight => '偏瘦';

  @override
  String get profileBmiNormal => '正常';

  @override
  String get profileBmiOverweight => '超重';

  @override
  String get profileBmiObese => '肥胖';

  @override
  String get homeLongevityScore => '长寿评分';

  @override
  String homeBiologicalAge(int age) {
    return '你的身体年龄是 $age 岁';
  }

  @override
  String get homeLongevityMotivationHigh => '太棒了！继续保持！';

  @override
  String get homeLongevityMotivationMedium => '进展不错，继续加油！';

  @override
  String get homeLongevityMotivationLow => '每一步都很重要！';

  @override
  String homeLongevityYearsAdded(int years) {
    return '你正在为生命增加 $years 年';
  }

  @override
  String homeStreakDays(int count) {
    return '$count 天';
  }

  @override
  String get profileBadge200Meals => '记录200餐';

  @override
  String get profileBadge365Days => '365天';

  @override
  String get profileBadgeHealthyBmi => '健康BMI';

  @override
  String get wellnessAiGuidance => '个性化指导';

  @override
  String get aiGuidanceLowCalories => '今天吃得不够。别忘了给身体补充能量！';

  @override
  String get aiGuidanceHighCalories => '稍微超标了一点。明天又是新的一天！';

  @override
  String get aiGuidanceGoodCalories => '太棒了！今天的热量摄入很达标。';

  @override
  String aiGuidanceStreak(int count) {
    return '连续 $count 天！你的好习惯正在延长寿命。';
  }

  @override
  String get aiGuidanceExerciseDone => '所有运动已完成！你的长寿评分正在上升。';

  @override
  String get aiGuidanceExerciseReminder => '今天还有运动没做完。每一个动作都很重要！';

  @override
  String get aiGuidanceHydration => '别忘了喝水！补水是保持活力的关键。';

  @override
  String get aiGuidanceWalk => '饭后步行15分钟可降低30%的血糖。';

  @override
  String get authEmailLabel => '邮箱';

  @override
  String get authPasswordLabel => '密码';

  @override
  String get languageSelectionSubtitle => '您可以稍后在设置中更改';

  @override
  String get offlineBanner => '无网络连接';

  @override
  String get onboardingDietaryTitle => '饮食偏好？';

  @override
  String get onboardingDietarySubtitle => '我们会为您定制食谱和建议';

  @override
  String get onboardingDietaryNone => '无限制';

  @override
  String get onboardingDietaryVegetarian => '素食';

  @override
  String get onboardingDietaryVegan => '纯素食';

  @override
  String get onboardingDietaryPescatarian => '鱼素';

  @override
  String get onboardingDietaryKeto => '生酮';

  @override
  String get onboardingDietaryPaleo => '古食';

  @override
  String get onboardingWaterTitle => '每日饮水目标';

  @override
  String get onboardingWaterSubtitle => '每天喝几杯水？';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count 杯';
  }

  @override
  String get onboardingMealsTitle => '每日餐数';

  @override
  String get onboardingMealsSubtitle => '您通常吃几顿饭？';

  @override
  String onboardingMealsCount(int count) {
    return '$count 餐';
  }

  @override
  String get onboardingNotifTitle => '保持进度';

  @override
  String get onboardingNotifSubtitle => '获取关于饮食、饮水和运动的温馨提醒';

  @override
  String get onboardingNotifEnable => '开启通知';

  @override
  String get onboardingNotifSkip => '以后再说';

  @override
  String get recipeTitle_local_16 => '萨尔马莱（酸菜肉卷）';

  @override
  String get recipeCat_local_16 => '晚餐';

  @override
  String get recipeIng_local_16_0 => '酸白菜叶';

  @override
  String get recipeIngQty_local_16_0 => '8片';

  @override
  String get recipeIng_local_16_1 => '混合肉馅';

  @override
  String get recipeIngQty_local_16_1 => '400克';

  @override
  String get recipeIng_local_16_2 => '大米';

  @override
  String get recipeIngQty_local_16_2 => '80克';

  @override
  String get recipeIng_local_16_3 => '洋葱';

  @override
  String get recipeIngQty_local_16_3 => '1个';

  @override
  String get recipeIng_local_16_4 => '番茄酱';

  @override
  String get recipeIngQty_local_16_4 => '2汤匙';

  @override
  String get recipeIng_local_16_5 => '酸奶油';

  @override
  String get recipeIngQty_local_16_5 => '100克';

  @override
  String get recipeIng_local_16_6 => '盐和胡椒';

  @override
  String get recipeIngQty_local_16_6 => '适量';

  @override
  String get recipeStep_local_16_0 => '将肉馅与煮熟的大米、切碎的洋葱、盐和胡椒混合做馅料。';

  @override
  String get recipeStep_local_16_1 => '在每片菜叶上放一勺馅料，将两端折入后紧紧卷好。';

  @override
  String get recipeStep_local_16_2 => '将卷好的菜卷层层码入厚底锅中，每层之间加入用水稀释的番茄酱。';

  @override
  String get recipeStep_local_16_3 => '盖上盖子，小火炖煮2小时，定期检查汤汁。';

  @override
  String get recipeStep_local_16_4 => '趁热搭配酸奶油上桌。';

  @override
  String get recipeTitle_local_17 => '罗马尼亚牛肚汤';

  @override
  String get recipeCat_local_17 => '午餐';

  @override
  String get recipeIng_local_17_0 => '牛肚';

  @override
  String get recipeIngQty_local_17_0 => '500克';

  @override
  String get recipeIng_local_17_1 => '洋葱';

  @override
  String get recipeIngQty_local_17_1 => '1个';

  @override
  String get recipeIng_local_17_2 => '胡萝卜';

  @override
  String get recipeIngQty_local_17_2 => '1根';

  @override
  String get recipeIng_local_17_3 => '大蒜';

  @override
  String get recipeIngQty_local_17_3 => '4瓣';

  @override
  String get recipeIng_local_17_4 => '酸奶油';

  @override
  String get recipeIngQty_local_17_4 => '200克';

  @override
  String get recipeIng_local_17_5 => '蛋黄';

  @override
  String get recipeIngQty_local_17_5 => '2个';

  @override
  String get recipeIng_local_17_6 => '醋';

  @override
  String get recipeIngQty_local_17_6 => '2汤匙';

  @override
  String get recipeIng_local_17_7 => '辣椒';

  @override
  String get recipeIngQty_local_17_7 => '适量';

  @override
  String get recipeStep_local_17_0 => '将处理干净的牛肚放入盐水中煮2-3小时至软烂。';

  @override
  String get recipeStep_local_17_1 => '将煮好的牛肚切成细条。';

  @override
  String get recipeStep_local_17_2 => '将洋葱丁和胡萝卜丝炒软，加入牛肚汤中。';

  @override
  String get recipeStep_local_17_3 => '煮15分钟后加入牛肚丝。';

  @override
  String get recipeStep_local_17_4 => '将蛋黄、酸奶油和醋混合，用热汤调温后倒入汤中搅匀。';

  @override
  String get recipeStep_local_17_5 => '趁热上桌，搭配辣椒和额外的醋。';

  @override
  String get recipeTitle_local_18 => '酿彩椒';

  @override
  String get recipeCat_local_18 => '晚餐';

  @override
  String get recipeIng_local_18_0 => '彩椒';

  @override
  String get recipeIngQty_local_18_0 => '4个';

  @override
  String get recipeIng_local_18_1 => '猪牛混合肉馅';

  @override
  String get recipeIngQty_local_18_1 => '300克';

  @override
  String get recipeIng_local_18_2 => '大米';

  @override
  String get recipeIngQty_local_18_2 => '60克';

  @override
  String get recipeIng_local_18_3 => '洋葱';

  @override
  String get recipeIngQty_local_18_3 => '1个';

  @override
  String get recipeIng_local_18_4 => '番茄罐头';

  @override
  String get recipeIngQty_local_18_4 => '400克';

  @override
  String get recipeIng_local_18_5 => '酸奶油';

  @override
  String get recipeIngQty_local_18_5 => '100克';

  @override
  String get recipeIng_local_18_6 => '新鲜欧芹';

  @override
  String get recipeIngQty_local_18_6 => '一把';

  @override
  String get recipeStep_local_18_0 => '将彩椒掏空，去除籽和内膜。';

  @override
  String get recipeStep_local_18_1 => '将肉馅与煮熟的大米、洋葱丁、欧芹碎、盐和胡椒混合。';

  @override
  String get recipeStep_local_18_2 => '将馅料填入每个彩椒中，竖立放入锅中。';

  @override
  String get recipeStep_local_18_3 => '将番茄罐头倒在彩椒上，加水至一半高度，炖煮45分钟。';

  @override
  String get recipeStep_local_18_4 => '搭配酸奶油上桌。';

  @override
  String get recipeTitle_local_19 => '能量球';

  @override
  String get recipeCat_local_19 => '零食';

  @override
  String get recipeIng_local_19_0 => '燕麦片';

  @override
  String get recipeIngQty_local_19_0 => '100克';

  @override
  String get recipeIng_local_19_1 => '花生酱';

  @override
  String get recipeIngQty_local_19_1 => '60克';

  @override
  String get recipeIng_local_19_2 => '蜂蜜';

  @override
  String get recipeIngQty_local_19_2 => '30克';

  @override
  String get recipeIng_local_19_3 => '黑巧克力碎';

  @override
  String get recipeIngQty_local_19_3 => '30克';

  @override
  String get recipeIng_local_19_4 => '奇亚籽';

  @override
  String get recipeIngQty_local_19_4 => '1汤匙';

  @override
  String get recipeIng_local_19_5 => '椰丝';

  @override
  String get recipeIngQty_local_19_5 => '滚裹用';

  @override
  String get recipeStep_local_19_0 => '将燕麦片、花生酱、蜂蜜、巧克力碎和奇亚籽混合在碗中。';

  @override
  String get recipeStep_local_19_1 => '冷藏15分钟使其变硬。';

  @override
  String get recipeStep_local_19_2 => '用湿手搓成一口大小的球。';

  @override
  String get recipeStep_local_19_3 => '将每个球滚上椰丝，冷藏至少30分钟。';

  @override
  String get recipeTitle_local_20 => '照烧三文鱼碗';

  @override
  String get recipeCat_local_20 => '晚餐';

  @override
  String get recipeIng_local_20_0 => '三文鱼排';

  @override
  String get recipeIngQty_local_20_0 => '200克';

  @override
  String get recipeIng_local_20_1 => '酱油';

  @override
  String get recipeIngQty_local_20_1 => '2汤匙';

  @override
  String get recipeIng_local_20_2 => '蜂蜜';

  @override
  String get recipeIngQty_local_20_2 => '1汤匙';

  @override
  String get recipeIng_local_20_3 => '芝麻油';

  @override
  String get recipeIngQty_local_20_3 => '1茶匙';

  @override
  String get recipeIng_local_20_4 => '蒸西兰花';

  @override
  String get recipeIngQty_local_20_4 => '100克';

  @override
  String get recipeIng_local_20_5 => '茉莉香米';

  @override
  String get recipeIngQty_local_20_5 => '100克（干）';

  @override
  String get recipeIng_local_20_6 => '芝麻';

  @override
  String get recipeIngQty_local_20_6 => '1茶匙';

  @override
  String get recipeStep_local_20_0 => '将酱油、蜂蜜和芝麻油混合做照烧酱。';

  @override
  String get recipeStep_local_20_1 => '将三文鱼在一半的酱汁中腌制10分钟。';

  @override
  String get recipeStep_local_20_2 => '按包装说明煮米饭，蒸西兰花。';

  @override
  String get recipeStep_local_20_3 => '将三文鱼每面煎3-4分钟，刷上剩余酱汁。';

  @override
  String get recipeStep_local_20_4 => '将米饭和西兰花盛入碗中，放上三文鱼，撒上芝麻。';

  @override
  String get recipeTitle_local_21 => '西班牙冷汤';

  @override
  String get recipeCat_local_21 => '午餐';

  @override
  String get recipeIng_local_21_0 => '成熟番茄';

  @override
  String get recipeIngQty_local_21_0 => '500克';

  @override
  String get recipeIng_local_21_1 => '黄瓜';

  @override
  String get recipeIngQty_local_21_1 => '1根';

  @override
  String get recipeIng_local_21_2 => '红甜椒';

  @override
  String get recipeIngQty_local_21_2 => '1个';

  @override
  String get recipeIng_local_21_3 => '大蒜';

  @override
  String get recipeIngQty_local_21_3 => '1瓣';

  @override
  String get recipeIng_local_21_4 => '橄榄油';

  @override
  String get recipeIngQty_local_21_4 => '2汤匙';

  @override
  String get recipeIng_local_21_5 => '雪莉醋';

  @override
  String get recipeIngQty_local_21_5 => '1汤匙';

  @override
  String get recipeStep_local_21_0 => '将番茄、黄瓜和甜椒粗略切块。';

  @override
  String get recipeStep_local_21_1 => '将所有蔬菜与大蒜、橄榄油和醋一起搅打至顺滑。';

  @override
  String get recipeStep_local_21_2 => '用盐和胡椒调味，冷藏至少1小时。';

  @override
  String get recipeStep_local_21_3 => '冷食上桌，淋橄榄油并撒上黄瓜丁。';

  @override
  String get recipeTitle_local_22 => '火鸡肉炒菜';

  @override
  String get recipeCat_local_22 => '晚餐';

  @override
  String get recipeIng_local_22_0 => '火鸡胸肉';

  @override
  String get recipeIngQty_local_22_0 => '250克';

  @override
  String get recipeIng_local_22_1 => '混合彩椒';

  @override
  String get recipeIngQty_local_22_1 => '200克';

  @override
  String get recipeIng_local_22_2 => '西兰花小朵';

  @override
  String get recipeIngQty_local_22_2 => '100克';

  @override
  String get recipeIng_local_22_3 => '酱油';

  @override
  String get recipeIngQty_local_22_3 => '2汤匙';

  @override
  String get recipeIng_local_22_4 => '生姜';

  @override
  String get recipeIngQty_local_22_4 => '磨碎1茶匙';

  @override
  String get recipeIng_local_22_5 => '大蒜';

  @override
  String get recipeIngQty_local_22_5 => '2瓣';

  @override
  String get recipeIng_local_22_6 => '糙米';

  @override
  String get recipeIngQty_local_22_6 => '100克（干）';

  @override
  String get recipeStep_local_22_0 => '按包装说明煮糙米。';

  @override
  String get recipeStep_local_22_1 => '将火鸡肉切成条状，在热锅中翻炒3-4分钟。';

  @override
  String get recipeStep_local_22_2 => '加入切片彩椒、西兰花、蒜末和姜末，翻炒4分钟。';

  @override
  String get recipeStep_local_22_3 => '倒入酱油翻炒均匀。';

  @override
  String get recipeStep_local_22_4 => '将炒菜盛在糙米上上桌。';

  @override
  String get recipeTitle_local_23 => '蛋白煎蛋卷';

  @override
  String get recipeCat_local_23 => '早餐';

  @override
  String get recipeIng_local_23_0 => '蛋白';

  @override
  String get recipeIngQty_local_23_0 => '5个';

  @override
  String get recipeIng_local_23_1 => '新鲜菠菜';

  @override
  String get recipeIngQty_local_23_1 => '30克';

  @override
  String get recipeIng_local_23_2 => '蘑菇';

  @override
  String get recipeIngQty_local_23_2 => '50克';

  @override
  String get recipeIng_local_23_3 => '低脂奶酪';

  @override
  String get recipeIngQty_local_23_3 => '20克';

  @override
  String get recipeIng_local_23_4 => '樱桃番茄';

  @override
  String get recipeIngQty_local_23_4 => '4个';

  @override
  String get recipeIng_local_23_5 => '盐和胡椒';

  @override
  String get recipeIngQty_local_23_5 => '适量';

  @override
  String get recipeStep_local_23_0 => '将蛋白加盐和胡椒打至微微起泡。';

  @override
  String get recipeStep_local_23_1 => '在不粘锅中翻炒蘑菇片和菠菜2分钟。';

  @override
  String get recipeStep_local_23_2 => '倒入蛋白，用中小火煎至几乎凝固。';

  @override
  String get recipeStep_local_23_3 => '放上对半切的番茄和奶酪，对折后立即上桌。';

  @override
  String get recipeTitle_local_24 => '香草烤羊排';

  @override
  String get recipeCat_local_24 => '晚餐';

  @override
  String get recipeIng_local_24_0 => '羊排';

  @override
  String get recipeIngQty_local_24_0 => '4块';

  @override
  String get recipeIng_local_24_1 => '新鲜迷迭香';

  @override
  String get recipeIngQty_local_24_1 => '2枝';

  @override
  String get recipeIng_local_24_2 => '新鲜百里香';

  @override
  String get recipeIngQty_local_24_2 => '2枝';

  @override
  String get recipeIng_local_24_3 => '大蒜';

  @override
  String get recipeIngQty_local_24_3 => '3瓣';

  @override
  String get recipeIng_local_24_4 => '橄榄油';

  @override
  String get recipeIngQty_local_24_4 => '2汤匙';

  @override
  String get recipeIng_local_24_5 => '柠檬';

  @override
  String get recipeIngQty_local_24_5 => '1个';

  @override
  String get recipeIng_local_24_6 => '红薯';

  @override
  String get recipeIngQty_local_24_6 => '1个中等';

  @override
  String get recipeIng_local_24_7 => '盐和胡椒';

  @override
  String get recipeIngQty_local_24_7 => '适量';

  @override
  String get recipeStep_local_24_0 => '将橄榄油、蒜末、切碎的迷迭香和百里香、盐和胡椒涂抹在羊排上。';

  @override
  String get recipeStep_local_24_1 => '室温腌制20分钟。';

  @override
  String get recipeStep_local_24_2 => '同时将红薯切丁，在200°C下烤20分钟。';

  @override
  String get recipeStep_local_24_3 => '将铸铁锅烧至大火，每面煎羊排3分钟至三分熟。';

  @override
  String get recipeStep_local_24_4 => '上桌前让肉静置5分钟。';

  @override
  String get recipeStep_local_24_5 => '搭配烤红薯和柠檬汁装盘。';

  @override
  String get recipeTitle_local_25 => '香蕉燕麦奶昔';

  @override
  String get recipeCat_local_25 => '早餐';

  @override
  String get recipeIng_local_25_0 => '熟香蕉';

  @override
  String get recipeIngQty_local_25_0 => '1根';

  @override
  String get recipeIng_local_25_1 => '燕麦片';

  @override
  String get recipeIngQty_local_25_1 => '30克';

  @override
  String get recipeIng_local_25_2 => '牛奶';

  @override
  String get recipeIngQty_local_25_2 => '200毫升';

  @override
  String get recipeIng_local_25_3 => '肉桂粉';

  @override
  String get recipeIngQty_local_25_3 => '1/2茶匙';

  @override
  String get recipeIng_local_25_4 => '蜂蜜';

  @override
  String get recipeIngQty_local_25_4 => '1茶匙';

  @override
  String get recipeIng_local_25_5 => '冰块';

  @override
  String get recipeIngQty_local_25_5 => '4块';

  @override
  String get recipeStep_local_25_0 => '将香蕉、燕麦片、牛奶、肉桂粉和蜂蜜放入搅拌机。';

  @override
  String get recipeStep_local_25_1 => '加入冰块，高速搅拌45秒至顺滑。';

  @override
  String get recipeStep_local_25_2 => '倒入高杯中。';

  @override
  String get recipeStep_local_25_3 => '撒上少许肉桂粉，立即饮用。';

  @override
  String get recipeTitle_local_26 => '罗马尼亚土豆肉末烤盘';

  @override
  String get recipeCat_local_26 => '晚餐';

  @override
  String get recipeIng_local_26_0 => '土豆';

  @override
  String get recipeIngQty_local_26_0 => '500克';

  @override
  String get recipeIng_local_26_1 => '牛肉馅';

  @override
  String get recipeIngQty_local_26_1 => '300克';

  @override
  String get recipeIng_local_26_2 => '洋葱';

  @override
  String get recipeIngQty_local_26_2 => '1个';

  @override
  String get recipeIng_local_26_3 => '鸡蛋';

  @override
  String get recipeIngQty_local_26_3 => '3个';

  @override
  String get recipeIng_local_26_4 => '酸奶油';

  @override
  String get recipeIngQty_local_26_4 => '200克';

  @override
  String get recipeIng_local_26_5 => '番茄罐头';

  @override
  String get recipeIngQty_local_26_5 => '200克';

  @override
  String get recipeIng_local_26_6 => '黄油';

  @override
  String get recipeIngQty_local_26_6 => '20克';

  @override
  String get recipeIng_local_26_7 => '新鲜莳萝';

  @override
  String get recipeIngQty_local_26_7 => '一把';

  @override
  String get recipeStep_local_26_0 => '土豆去皮切薄片，焯水5分钟。';

  @override
  String get recipeStep_local_26_1 => '将牛肉馅和洋葱丁炒熟，加入番茄罐头调味，炖10分钟。';

  @override
  String get recipeStep_local_26_2 => '烤盘抹黄油，交替铺上土豆片和肉酱。';

  @override
  String get recipeStep_local_26_3 => '将鸡蛋和酸奶油打散，倒在最上层。';

  @override
  String get recipeStep_local_26_4 => '在180°C下烤35-40分钟至表面金黄。';

  @override
  String get recipeStep_local_26_5 => '静置5分钟，撒上新鲜莳萝上桌。';

  @override
  String get recipeTitle_local_27 => '希腊酸奶碗';

  @override
  String get recipeCat_local_27 => '早餐';

  @override
  String get recipeIng_local_27_0 => '希腊酸奶';

  @override
  String get recipeIngQty_local_27_0 => '200克';

  @override
  String get recipeIng_local_27_1 => '蜂蜜';

  @override
  String get recipeIngQty_local_27_1 => '1汤匙';

  @override
  String get recipeIng_local_27_2 => '核桃';

  @override
  String get recipeIngQty_local_27_2 => '20克';

  @override
  String get recipeIng_local_27_3 => '新鲜莓果';

  @override
  String get recipeIngQty_local_27_3 => '50克';

  @override
  String get recipeIng_local_27_4 => '格兰诺拉麦片';

  @override
  String get recipeIngQty_local_27_4 => '20克';

  @override
  String get recipeStep_local_27_0 => '将酸奶盛入碗中。';

  @override
  String get recipeStep_local_27_1 => '放上格兰诺拉麦片、核桃和新鲜莓果。';

  @override
  String get recipeStep_local_27_2 => '淋上蜂蜜，立即食用。';

  @override
  String get recipeTitle_local_28 => '印式烤鸡碗';

  @override
  String get recipeCat_local_28 => '午餐';

  @override
  String get recipeIng_local_28_0 => '鸡腿肉';

  @override
  String get recipeIngQty_local_28_0 => '200克';

  @override
  String get recipeIng_local_28_1 => '希腊酸奶腌料';

  @override
  String get recipeIngQty_local_28_1 => '50克';

  @override
  String get recipeIng_local_28_2 => '提卡香料';

  @override
  String get recipeIngQty_local_28_2 => '1汤匙';

  @override
  String get recipeIng_local_28_3 => '巴斯马蒂米';

  @override
  String get recipeIngQty_local_28_3 => '100克（干）';

  @override
  String get recipeIng_local_28_4 => '黄瓜';

  @override
  String get recipeIngQty_local_28_4 => '1/2根';

  @override
  String get recipeIng_local_28_5 => '红洋葱';

  @override
  String get recipeIngQty_local_28_5 => '1/4个';

  @override
  String get recipeIng_local_28_6 => '新鲜香菜';

  @override
  String get recipeIngQty_local_28_6 => '一把';

  @override
  String get recipeStep_local_28_0 => '将鸡肉丁用酸奶和提卡香料腌制至少30分钟。';

  @override
  String get recipeStep_local_28_1 => '按包装说明煮巴斯马蒂米。';

  @override
  String get recipeStep_local_28_2 => '将腌好的鸡肉烤或煎6-8分钟至微焦。';

  @override
  String get recipeStep_local_28_3 => '将黄瓜和红洋葱切丁做简单沙拉。';

  @override
  String get recipeStep_local_28_4 => '在碗中摆放米饭、鸡肉、沙拉和新鲜香菜。';

  @override
  String get recipeTitle_local_29 => '卡普雷塞吐司';

  @override
  String get recipeCat_local_29 => '早餐';

  @override
  String get recipeIng_local_29_0 => '酸面包';

  @override
  String get recipeIngQty_local_29_0 => '2片';

  @override
  String get recipeIng_local_29_1 => '新鲜马苏里拉';

  @override
  String get recipeIngQty_local_29_1 => '100克';

  @override
  String get recipeIng_local_29_2 => '成熟番茄';

  @override
  String get recipeIngQty_local_29_2 => '1个大的';

  @override
  String get recipeIng_local_29_3 => '新鲜罗勒';

  @override
  String get recipeIngQty_local_29_3 => '4片';

  @override
  String get recipeIng_local_29_4 => '意大利黑醋酱';

  @override
  String get recipeIngQty_local_29_4 => '1汤匙';

  @override
  String get recipeIng_local_29_5 => '橄榄油';

  @override
  String get recipeIngQty_local_29_5 => '1茶匙';

  @override
  String get recipeStep_local_29_0 => '将酸面包烤至金黄酥脆。';

  @override
  String get recipeStep_local_29_1 => '将马苏里拉和番茄切成均匀的圆片。';

  @override
  String get recipeStep_local_29_2 => '在吐司上交替摆放番茄和马苏里拉，加上罗勒叶。';

  @override
  String get recipeStep_local_29_3 => '淋上意大利黑醋酱和橄榄油，撒上盐。';

  @override
  String get recipeTitle_local_30 => '罗马尼亚猪肉炖菜';

  @override
  String get recipeCat_local_30 => '晚餐';

  @override
  String get recipeIng_local_30_0 => '猪肩肉';

  @override
  String get recipeIngQty_local_30_0 => '400克';

  @override
  String get recipeIng_local_30_1 => '烟熏香肠';

  @override
  String get recipeIngQty_local_30_1 => '100克';

  @override
  String get recipeIng_local_30_2 => '番茄酱';

  @override
  String get recipeIngQty_local_30_2 => '200克';

  @override
  String get recipeIng_local_30_3 => '红甜椒';

  @override
  String get recipeIngQty_local_30_3 => '1个';

  @override
  String get recipeIng_local_30_4 => '大蒜';

  @override
  String get recipeIngQty_local_30_4 => '4瓣';

  @override
  String get recipeIng_local_30_5 => '辣椒粉';

  @override
  String get recipeIngQty_local_30_5 => '1汤匙';

  @override
  String get recipeIng_local_30_6 => '鸡蛋';

  @override
  String get recipeIngQty_local_30_6 => '2个';

  @override
  String get recipeIng_local_30_7 => '玉米糊';

  @override
  String get recipeIngQty_local_30_7 => '搭配食用';

  @override
  String get recipeStep_local_30_0 => '将猪肉切块，在厚底锅中大火煎至表面焦黄。';

  @override
  String get recipeStep_local_30_1 => '加入切片香肠、甜椒丁和蒜末，翻炒5分钟。';

  @override
  String get recipeStep_local_30_2 => '加入番茄酱和辣椒粉，加水没过食材，炖煮30分钟。';

  @override
  String get recipeStep_local_30_3 => '最后5分钟在另一个锅中煎太阳蛋。';

  @override
  String get recipeStep_local_30_4 => '将炖菜盛在玉米糊上，放上煎蛋上桌。';

  @override
  String get recipeTitle_local_31 => '浆果思慕雪碗';

  @override
  String get recipeCat_local_31 => '早餐';

  @override
  String get recipeIng_local_31_0 => '冷冻混合浆果';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => '冷冻香蕉';

  @override
  String get recipeIngQty_local_31_1 => '1个';

  @override
  String get recipeIng_local_31_2 => '杏仁奶';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => '格兰诺拉';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => '奇亚籽';

  @override
  String get recipeIngQty_local_31_4 => '1小勺';

  @override
  String get recipeIng_local_31_5 => '蜂蜜';

  @override
  String get recipeIngQty_local_31_5 => '1小勺';

  @override
  String get recipeStep_local_31_0 => '将冷冻浆果、香蕉和杏仁奶搅拌成浓稠奶昔。';

  @override
  String get recipeStep_local_31_1 => '倒入宽碗中。';

  @override
  String get recipeStep_local_31_2 => '用格兰诺拉、奇亚籽和蜂蜜装饰。';

  @override
  String get recipeStep_local_31_3 => '立即享用。';

  @override
  String get recipeTitle_local_32 => '南瓜浓汤';

  @override
  String get recipeCat_local_32 => '午餐';

  @override
  String get recipeIng_local_32_0 => '南瓜';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => '洋葱';

  @override
  String get recipeIngQty_local_32_1 => '1个';

  @override
  String get recipeIng_local_32_2 => '大蒜';

  @override
  String get recipeIngQty_local_32_2 => '2瓣';

  @override
  String get recipeIng_local_32_3 => '蔬菜高汤';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => '淡奶油';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => '橄榄油';

  @override
  String get recipeIngQty_local_32_5 => '1大勺';

  @override
  String get recipeIng_local_32_6 => '盐和胡椒';

  @override
  String get recipeIngQty_local_32_6 => '适量';

  @override
  String get recipeStep_local_32_0 => '南瓜去皮切块。洋葱和大蒜切碎。';

  @override
  String get recipeStep_local_32_1 => '橄榄油炒洋葱和大蒜3分钟。';

  @override
  String get recipeStep_local_32_2 => '加入南瓜和高汤，煮20分钟。';

  @override
  String get recipeStep_local_32_3 => '搅拌成泥，加入淡奶油和调味料。';

  @override
  String get recipeStep_local_32_4 => '配烤南瓜籽热食。';

  @override
  String get recipeTitle_local_33 => '藜麦牛油果碗';

  @override
  String get recipeCat_local_33 => '午餐';

  @override
  String get recipeIng_local_33_0 => '藜麦';

  @override
  String get recipeIngQty_local_33_0 => '80 g (干)';

  @override
  String get recipeIng_local_33_1 => '牛油果';

  @override
  String get recipeIngQty_local_33_1 => '1个';

  @override
  String get recipeIng_local_33_2 => '小番茄';

  @override
  String get recipeIngQty_local_33_2 => '8个';

  @override
  String get recipeIng_local_33_3 => '罐装玉米';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => '罐装黑豆';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => '青柠';

  @override
  String get recipeIngQty_local_33_5 => '½个';

  @override
  String get recipeIng_local_33_6 => '橄榄油';

  @override
  String get recipeIngQty_local_33_6 => '1大勺';

  @override
  String get recipeStep_local_33_0 => '按说明煮好藜麦并放凉。';

  @override
  String get recipeStep_local_33_1 => '切牛油果片，小番茄对半切。';

  @override
  String get recipeStep_local_33_2 => '碗中摆放：藜麦、牛油果、番茄、玉米和黑豆。';

  @override
  String get recipeStep_local_33_3 => '淋上青柠汁和橄榄油调味。';

  @override
  String get recipeTitle_local_34 => '香蕉蛋白煎饼';

  @override
  String get recipeCat_local_34 => '早餐';

  @override
  String get recipeIng_local_34_0 => '熟香蕉';

  @override
  String get recipeIngQty_local_34_0 => '1大';

  @override
  String get recipeIng_local_34_1 => '鸡蛋';

  @override
  String get recipeIngQty_local_34_1 => '2个';

  @override
  String get recipeIng_local_34_2 => '燕麦片';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => '乳清蛋白粉';

  @override
  String get recipeIngQty_local_34_3 => '1勺 (30 g)';

  @override
  String get recipeIng_local_34_4 => '肉桂';

  @override
  String get recipeIngQty_local_34_4 => '½小勺';

  @override
  String get recipeIng_local_34_5 => '椰子油';

  @override
  String get recipeIngQty_local_34_5 => '煎用';

  @override
  String get recipeStep_local_34_0 => '捣碎香蕉，与鸡蛋、燕麦、蛋白粉和肉桂混合。';

  @override
  String get recipeStep_local_34_1 => '椰子油加热平底锅至中火。';

  @override
  String get recipeStep_local_34_2 => '每次倒2-3勺面糊，每面煎2分钟。';

  @override
  String get recipeStep_local_34_3 => '配新鲜水果和蜂蜜享用。';

  @override
  String get recipeTitle_local_35 => '鹰嘴豆泥蔬菜卷';

  @override
  String get recipeCat_local_35 => '午餐';

  @override
  String get recipeIng_local_35_0 => '全麦饼皮';

  @override
  String get recipeIngQty_local_35_0 => '1大';

  @override
  String get recipeIng_local_35_1 => '鹰嘴豆泥';

  @override
  String get recipeIngQty_local_35_1 => '3大勺';

  @override
  String get recipeIng_local_35_2 => '黄瓜';

  @override
  String get recipeIngQty_local_35_2 => '½个';

  @override
  String get recipeIng_local_35_3 => '胡萝卜';

  @override
  String get recipeIngQty_local_35_3 => '1个';

  @override
  String get recipeIng_local_35_4 => '生菜';

  @override
  String get recipeIngQty_local_35_4 => '几片';

  @override
  String get recipeIng_local_35_5 => '风干番茄';

  @override
  String get recipeIngQty_local_35_5 => '3个';

  @override
  String get recipeStep_local_35_0 => '将鹰嘴豆泥抹在饼皮上。';

  @override
  String get recipeStep_local_35_1 => '胡萝卜擦丝，黄瓜切条。';

  @override
  String get recipeStep_local_35_2 => '在饼皮上铺上蔬菜和生菜。';

  @override
  String get recipeStep_local_35_3 => '紧紧卷起，斜切后享用。';

  @override
  String get recipeTitle_local_36 => '鸡肉凯撒沙拉';

  @override
  String get recipeCat_local_36 => '午餐';

  @override
  String get recipeIng_local_36_0 => '鸡胸肉';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => '罗马生菜';

  @override
  String get recipeIngQty_local_36_1 => '1颗';

  @override
  String get recipeIng_local_36_2 => '帕尔马干酪';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => '全麦面包丁';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => '希腊酸奶';

  @override
  String get recipeIngQty_local_36_4 => '2大勺';

  @override
  String get recipeIng_local_36_5 => '柠檬';

  @override
  String get recipeIngQty_local_36_5 => '½个';

  @override
  String get recipeIng_local_36_6 => '大蒜';

  @override
  String get recipeIngQty_local_36_6 => '1瓣';

  @override
  String get recipeStep_local_36_0 => '调味鸡胸肉每面烤5分钟。';

  @override
  String get recipeStep_local_36_1 => '酱汁：酸奶、柠檬汁、大蒜和干酪混合。';

  @override
  String get recipeStep_local_36_2 => '撕碎生菜放入碗中。';

  @override
  String get recipeStep_local_36_3 => '鸡肉切条，与面包丁一起放入。';

  @override
  String get recipeStep_local_36_4 => '淋上酱汁即刻享用。';

  @override
  String get recipeTitle_local_37 => '牛油果鸡蛋吐司';

  @override
  String get recipeCat_local_37 => '早餐';

  @override
  String get recipeIng_local_37_0 => '杂粮面包';

  @override
  String get recipeIngQty_local_37_0 => '2片';

  @override
  String get recipeIng_local_37_1 => '熟牛油果';

  @override
  String get recipeIngQty_local_37_1 => '1个';

  @override
  String get recipeIng_local_37_2 => '鸡蛋';

  @override
  String get recipeIngQty_local_37_2 => '2个';

  @override
  String get recipeIng_local_37_3 => '辣椒碎';

  @override
  String get recipeIngQty_local_37_3 => '少许';

  @override
  String get recipeIng_local_37_4 => '盐和胡椒';

  @override
  String get recipeIngQty_local_37_4 => '适量';

  @override
  String get recipeStep_local_37_0 => '烤面包，准备荷包蛋或煎蛋。';

  @override
  String get recipeStep_local_37_1 => '牛油果捣碎抹在吐司上，调味。';

  @override
  String get recipeStep_local_37_2 => '放上鸡蛋，撒辣椒碎。';

  @override
  String get recipeTitle_local_38 => '红扁豆咖喱';

  @override
  String get recipeCat_local_38 => '晚餐';

  @override
  String get recipeIng_local_38_0 => '红扁豆';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => '椰浆';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => '洋葱';

  @override
  String get recipeIngQty_local_38_2 => '1个';

  @override
  String get recipeIng_local_38_3 => '大蒜';

  @override
  String get recipeIngQty_local_38_3 => '3瓣';

  @override
  String get recipeIng_local_38_4 => '咖喱酱';

  @override
  String get recipeIngQty_local_38_4 => '2大勺';

  @override
  String get recipeIng_local_38_5 => '新鲜菠菜';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => '巴斯马蒂米饭';

  @override
  String get recipeIngQty_local_38_6 => '搭配';

  @override
  String get recipeStep_local_38_0 => '洋葱和大蒜炒3分钟。';

  @override
  String get recipeStep_local_38_1 => '加咖喱酱炒1分钟。';

  @override
  String get recipeStep_local_38_2 => '加入扁豆、椰浆和200ml水，煮20分钟。';

  @override
  String get recipeStep_local_38_3 => '加入菠菜，调味。';

  @override
  String get recipeStep_local_38_4 => '配巴斯马蒂米饭和青柠享用。';

  @override
  String get recipeTitle_local_39 => '三文鱼波奇碗';

  @override
  String get recipeCat_local_39 => '晚餐';

  @override
  String get recipeIng_local_39_0 => '新鲜三文鱼（刺身级）';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => '寿司米';

  @override
  String get recipeIngQty_local_39_1 => '100 g (干)';

  @override
  String get recipeIng_local_39_2 => '牛油果';

  @override
  String get recipeIngQty_local_39_2 => '½个';

  @override
  String get recipeIng_local_39_3 => '毛豆';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => '黄瓜';

  @override
  String get recipeIngQty_local_39_4 => '½个';

  @override
  String get recipeIng_local_39_5 => '酱油';

  @override
  String get recipeIngQty_local_39_5 => '2大勺';

  @override
  String get recipeIng_local_39_6 => '芝麻';

  @override
  String get recipeIngQty_local_39_6 => '1小勺';

  @override
  String get recipeStep_local_39_0 => '煮寿司米并放凉，加醋调味。';

  @override
  String get recipeStep_local_39_1 => '三文鱼切2厘米方块，酱油腌5分钟。';

  @override
  String get recipeStep_local_39_2 => '牛油果和黄瓜切薄片。';

  @override
  String get recipeStep_local_39_3 => '碗中摆放：米饭、三文鱼、牛油果、黄瓜、毛豆。';

  @override
  String get recipeStep_local_39_4 => '撒芝麻，淋酱油。';

  @override
  String get recipeTitle_local_40 => '奇亚籽芒果布丁';

  @override
  String get recipeCat_local_40 => '零食';

  @override
  String get recipeIng_local_40_0 => '奇亚籽';

  @override
  String get recipeIngQty_local_40_0 => '3大勺';

  @override
  String get recipeIng_local_40_1 => '椰浆';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => '熟芒果';

  @override
  String get recipeIngQty_local_40_2 => '½个';

  @override
  String get recipeIng_local_40_3 => '蜂蜜';

  @override
  String get recipeIngQty_local_40_3 => '1小勺';

  @override
  String get recipeIng_local_40_4 => '香草';

  @override
  String get recipeIngQty_local_40_4 => '½小勺 精华';

  @override
  String get recipeStep_local_40_0 => '奇亚籽与椰浆、蜂蜜、香草混合。';

  @override
  String get recipeStep_local_40_1 => '盖上冷藏至少4小时。';

  @override
  String get recipeStep_local_40_2 => '芒果切丁装饰后享用。';

  @override
  String get recipeTitle_local_41 => '全麦意面罗勒酱';

  @override
  String get recipeCat_local_41 => '晚餐';

  @override
  String get recipeIng_local_41_0 => '全麦意面';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => '新鲜罗勒';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => '帕尔马干酪';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => '松子';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => '特级初榨橄榄油';

  @override
  String get recipeIngQty_local_41_4 => '3大勺';

  @override
  String get recipeIng_local_41_5 => '大蒜';

  @override
  String get recipeIngQty_local_41_5 => '1瓣';

  @override
  String get recipeStep_local_41_0 => '意面煮至弹牙。';

  @override
  String get recipeStep_local_41_1 => '做酱：搅拌罗勒、松子、干酪、大蒜和橄榄油。';

  @override
  String get recipeStep_local_41_2 => '沥干意面，留2-3勺煮面水。';

  @override
  String get recipeStep_local_41_3 => '意面拌入酱汁和煮面水使其顺滑。';

  @override
  String get recipeTitle_local_42 => '番茄罗勒烤面包片';

  @override
  String get recipeCat_local_42 => '零食';

  @override
  String get recipeIng_local_42_0 => '法棍面包';

  @override
  String get recipeIngQty_local_42_0 => '½个';

  @override
  String get recipeIng_local_42_1 => '熟番茄';

  @override
  String get recipeIngQty_local_42_1 => '3大';

  @override
  String get recipeIng_local_42_2 => '新鲜罗勒';

  @override
  String get recipeIngQty_local_42_2 => '几片';

  @override
  String get recipeIng_local_42_3 => '大蒜';

  @override
  String get recipeIngQty_local_42_3 => '1瓣';

  @override
  String get recipeIng_local_42_4 => '特级初榨橄榄油';

  @override
  String get recipeIngQty_local_42_4 => '2大勺';

  @override
  String get recipeIng_local_42_5 => '海盐';

  @override
  String get recipeIngQty_local_42_5 => '少许';

  @override
  String get recipeStep_local_42_0 => '法棍切2厘米片烤至金黄。';

  @override
  String get recipeStep_local_42_1 => '番茄切丁，与罗勒、橄榄油和盐拌匀。';

  @override
  String get recipeStep_local_42_2 => '每片面包用大蒜擦拭。';

  @override
  String get recipeStep_local_42_3 => '放上番茄混合物立即享用。';

  @override
  String get recipeTitle_local_43 => '健康辣椒炖肉';

  @override
  String get recipeCat_local_43 => '晚餐';

  @override
  String get recipeIng_local_43_0 => '瘦牛肉馅';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => '罐装红腰豆';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => '番茄酱';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => '洋葱';

  @override
  String get recipeIngQty_local_43_3 => '1个';

  @override
  String get recipeIng_local_43_4 => '红甜椒';

  @override
  String get recipeIngQty_local_43_4 => '1个';

  @override
  String get recipeIng_local_43_5 => '大蒜';

  @override
  String get recipeIngQty_local_43_5 => '3瓣';

  @override
  String get recipeIng_local_43_6 => '孜然';

  @override
  String get recipeIngQty_local_43_6 => '1小勺';

  @override
  String get recipeIng_local_43_7 => '烟熏辣椒粉';

  @override
  String get recipeIngQty_local_43_7 => '1小勺';

  @override
  String get recipeStep_local_43_0 => '大火炒碎牛肉，沥去多余油脂。';

  @override
  String get recipeStep_local_43_1 => '炒洋葱、甜椒和大蒜3-4分钟。';

  @override
  String get recipeStep_local_43_2 => '放回肉，加番茄、孜然和辣椒粉。';

  @override
  String get recipeStep_local_43_3 => '加豆和100ml水，小火炖25分钟。';

  @override
  String get recipeStep_local_43_4 => '配酸奶或牛油果享用。';

  @override
  String get recipeTitle_local_44 => '苹果肉桂隔夜燕麦';

  @override
  String get recipeCat_local_44 => '早餐';

  @override
  String get recipeIng_local_44_0 => '燕麦片';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => '杏仁奶';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => '苹果';

  @override
  String get recipeIngQty_local_44_2 => '1个';

  @override
  String get recipeIng_local_44_3 => '希腊酸奶';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => '肉桂';

  @override
  String get recipeIngQty_local_44_4 => '½小勺';

  @override
  String get recipeIng_local_44_5 => '蜂蜜';

  @override
  String get recipeIngQty_local_44_5 => '1小勺';

  @override
  String get recipeStep_local_44_0 => '燕麦、杏仁奶、酸奶、肉桂和蜂蜜混合在罐中。';

  @override
  String get recipeStep_local_44_1 => '盖上冷藏过夜（至少6小时）。';

  @override
  String get recipeStep_local_44_2 => '早上擦入苹果丝，撒肉桂。';

  @override
  String get recipeTitle_local_45 => '烤鸡胸配蔬菜';

  @override
  String get recipeCat_local_45 => '晚餐';

  @override
  String get recipeIng_local_45_0 => '鸡胸肉';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => '西葫芦';

  @override
  String get recipeIngQty_local_45_1 => '1个';

  @override
  String get recipeIng_local_45_2 => '甜椒';

  @override
  String get recipeIngQty_local_45_2 => '1个';

  @override
  String get recipeIng_local_45_3 => '蘑菇';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => '橄榄油';

  @override
  String get recipeIngQty_local_45_4 => '2大勺';

  @override
  String get recipeIng_local_45_5 => '新鲜迷迭香';

  @override
  String get recipeIngQty_local_45_5 => '1枝';

  @override
  String get recipeIng_local_45_6 => '盐和胡椒';

  @override
  String get recipeIngQty_local_45_6 => '适量';

  @override
  String get recipeStep_local_45_0 => '鸡肉用油、迷迭香、盐和胡椒腌10分钟。';

  @override
  String get recipeStep_local_45_1 => '蔬菜切成烤制大小。';

  @override
  String get recipeStep_local_45_2 => '鸡肉每面烤6分钟。';

  @override
  String get recipeStep_local_45_3 => '蔬菜刷油烤4-5分钟。';

  @override
  String get recipeStep_local_45_4 => '切片鸡肉配烤蔬菜享用。';

  @override
  String get recipeTitle_local_46 => '健康墨西哥早餐';

  @override
  String get recipeCat_local_46 => '早餐';

  @override
  String get recipeIng_local_46_0 => '鸡蛋';

  @override
  String get recipeIngQty_local_46_0 => '3个';

  @override
  String get recipeIng_local_46_1 => '玉米饼';

  @override
  String get recipeIngQty_local_46_1 => '2个';

  @override
  String get recipeIng_local_46_2 => '番茄酱';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => '罐装黑豆';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => '牛油果';

  @override
  String get recipeIngQty_local_46_4 => '½个';

  @override
  String get recipeIng_local_46_5 => '新鲜香菜';

  @override
  String get recipeIngQty_local_46_5 => '几片';

  @override
  String get recipeIng_local_46_6 => '孜然';

  @override
  String get recipeIngQty_local_46_6 => '½小勺';

  @override
  String get recipeStep_local_46_0 => '番茄酱加孜然和豆子加热。';

  @override
  String get recipeStep_local_46_1 => '挖3个凹槽，各打入一个鸡蛋。';

  @override
  String get recipeStep_local_46_2 => '盖上煮5-7分钟。';

  @override
  String get recipeStep_local_46_3 => '加热玉米饼。';

  @override
  String get recipeStep_local_46_4 => '将蛋和酱汁放在饼上，配牛油果和香菜。';

  @override
  String get recipeTitle_local_47 => '金枪鱼豆沙拉';

  @override
  String get recipeCat_local_47 => '午餐';

  @override
  String get recipeIng_local_47_0 => '水浸金枪鱼罐头';

  @override
  String get recipeIngQty_local_47_0 => '1罐 (160 g)';

  @override
  String get recipeIng_local_47_1 => '罐装白豆';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => '紫洋葱';

  @override
  String get recipeIngQty_local_47_2 => '½个';

  @override
  String get recipeIng_local_47_3 => '番茄';

  @override
  String get recipeIngQty_local_47_3 => '2个';

  @override
  String get recipeIng_local_47_4 => '新鲜欧芹';

  @override
  String get recipeIngQty_local_47_4 => '2大勺 切碎';

  @override
  String get recipeIng_local_47_5 => '橄榄油和柠檬';

  @override
  String get recipeIngQty_local_47_5 => '1大勺 各';

  @override
  String get recipeStep_local_47_0 => '金枪鱼和豆子沥干。';

  @override
  String get recipeStep_local_47_1 => '洋葱切薄片，番茄切丁。';

  @override
  String get recipeStep_local_47_2 => '全部混合，加入欧芹、油和柠檬汁。';

  @override
  String get recipeStep_local_47_3 => '轻轻拌匀，调味后享用。';

  @override
  String get recipeTitle_local_48 => '烤箱法拉费配芝麻酱';

  @override
  String get recipeCat_local_48 => '晚餐';

  @override
  String get recipeIng_local_48_0 => '罐装鹰嘴豆';

  @override
  String get recipeIngQty_local_48_0 => '400 g (沥干)';

  @override
  String get recipeIng_local_48_1 => '洋葱';

  @override
  String get recipeIngQty_local_48_1 => '½个';

  @override
  String get recipeIng_local_48_2 => '大蒜';

  @override
  String get recipeIngQty_local_48_2 => '2瓣';

  @override
  String get recipeIng_local_48_3 => '新鲜欧芹';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => '孜然';

  @override
  String get recipeIngQty_local_48_4 => '1小勺';

  @override
  String get recipeIng_local_48_5 => '鹰嘴豆粉';

  @override
  String get recipeIngQty_local_48_5 => '2大勺';

  @override
  String get recipeIng_local_48_6 => '芝麻酱';

  @override
  String get recipeIngQty_local_48_6 => '2大勺';

  @override
  String get recipeStep_local_48_0 => '烤箱预热至200°C。鹰嘴豆、洋葱、大蒜、欧芹和孜然放入搅拌机。';

  @override
  String get recipeStep_local_48_1 => '搅成粗糙糊状，加入鹰嘴豆粉。';

  @override
  String get recipeStep_local_48_2 => '搓成核桃大小的球放在烤盘上。';

  @override
  String get recipeStep_local_48_3 => '烤25分钟，中途翻面。';

  @override
  String get recipeStep_local_48_4 => '芝麻酱加水和柠檬调匀，配法拉费享用。';

  @override
  String get recipeTitle_local_49 => '自制格兰诺拉';

  @override
  String get recipeCat_local_49 => '零食';

  @override
  String get recipeIng_local_49_0 => '燕麦片';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => '蜂蜜';

  @override
  String get recipeIngQty_local_49_1 => '3大勺';

  @override
  String get recipeIng_local_49_2 => '椰子油';

  @override
  String get recipeIngQty_local_49_2 => '2大勺';

  @override
  String get recipeIng_local_49_3 => '杏仁';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => '葵花籽';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => '葡萄干';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 => '烤箱预热至160°C。燕麦与杏仁和籽混合。';

  @override
  String get recipeStep_local_49_1 => '蜂蜜和椰子油加热后倒入混合物。';

  @override
  String get recipeStep_local_49_2 => '铺在烤盘上烤20分钟，中途搅拌。';

  @override
  String get recipeStep_local_49_3 => '冷却后加入葡萄干，密封保存。';

  @override
  String get recipeTitle_local_50 => '蘑菇烩饭';

  @override
  String get recipeCat_local_50 => '晚餐';

  @override
  String get recipeIng_local_50_0 => '意大利烩饭米';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => '蘑菇';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => '洋葱';

  @override
  String get recipeIngQty_local_50_2 => '1个';

  @override
  String get recipeIng_local_50_3 => '干白葡萄酒';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => '蔬菜高汤';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (温热)';

  @override
  String get recipeIng_local_50_5 => '帕尔马干酪';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => '黄油';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 => '洋葱在黄油中炒3分钟。加入蘑菇炒5分钟。';

  @override
  String get recipeStep_local_50_1 => '加入米炒2分钟。';

  @override
  String get recipeStep_local_50_2 => '倒入白葡萄酒搅拌至吸收。';

  @override
  String get recipeStep_local_50_3 => '温热高汤一勺一勺加入，搅拌18-20分钟。';

  @override
  String get recipeStep_local_50_4 => '离火加入干酪搅匀，立即享用。';

  @override
  String get socialFollowers => '粉丝';

  @override
  String get socialFollowing => '关注';

  @override
  String get socialStreak => '连续天数';

  @override
  String get socialFollow => '关注';

  @override
  String get socialUnfollow => '取消关注';

  @override
  String get socialUserRecipes => '用户的食谱';

  @override
  String get socialCommunity => '社区';

  @override
  String get socialMyRecipes => '我的食谱';

  @override
  String get socialSearchUsers => '查找用户';

  @override
  String get socialSearchHint => '按名称搜索...';

  @override
  String get socialNoUsers => '未找到用户';

  @override
  String get socialFollowersList => '粉丝';

  @override
  String get socialFollowingList => '关注';

  @override
  String get socialNoFollowers => '暂无粉丝';

  @override
  String get socialNoFollowing => '暂未关注任何人';

  @override
  String get socialPublicRecipe => '公开食谱';

  @override
  String get socialPublicRecipeDesc => '对社区可见';

  @override
  String get socialCommunityRecipes => '社区食谱';

  @override
  String get socialNoCommunityRecipes => '暂无社区食谱';

  @override
  String get socialComingSoon => '社区食谱即将推出';

  @override
  String get socialComingSoonDesc => '分享和发现来自Calora Ai社区的食谱';

  @override
  String socialProfileFollowers(int count) {
    return '$count 位粉丝';
  }

  @override
  String socialProfileFollowing(int count) {
    return '关注 $count 人';
  }

  @override
  String get notifSettingsTitle => '通知设置';

  @override
  String get notifMealReminders => '用餐提醒';

  @override
  String get notifMealRemindersDesc => '在用餐时间收到提醒';

  @override
  String get notifWaterReminders => '饮水提醒';

  @override
  String get notifWaterRemindersDesc => '每2小时提醒您喝水';

  @override
  String get notifDailySummary => '每日总结';

  @override
  String get notifDailySummaryDesc => '在晚上8:00收到总结';

  @override
  String get notifBreakfastTime => '早餐时间';

  @override
  String get notifLunchTime => '午餐时间';

  @override
  String get notifDinnerTime => '晚餐时间';

  @override
  String get notifSnackTime => '零食时间';

  @override
  String get notifMealReminderTitle => '该吃饭了！';

  @override
  String get notifMealReminderBody => '别忘了记录您的用餐。';

  @override
  String get notifWaterReminderTitle => '喝水！';

  @override
  String get notifWaterReminderBody => '一杯水让您保持好状态。';

  @override
  String get notifDailySummaryTitle => '您的每日总结';

  @override
  String get notifDailySummaryBody => '在 Calora Ai 中查看您今天的进度！';

  @override
  String get achievementUnlockedTitle => '成就解锁！';

  @override
  String get achievementFirstMeal => '记录第一餐';

  @override
  String get achievementStreak7 => '连续7天';

  @override
  String get achievementStreak30 => '连续30天';

  @override
  String get achievementMeals100 => '记录100餐';

  @override
  String get achievementFirstRecipe => '创建第一个食谱';

  @override
  String get achievementFirstFollow => '关注第一位好友';

  @override
  String get achievementWellnessComplete => '健康目标完成';

  @override
  String get achievementWeightGoal => '达到体重目标';

  @override
  String get reportsTitle => '报告';

  @override
  String get reportsWeekly => '周报';

  @override
  String get reportsMonthly => '月报';

  @override
  String get reportsAverageCalories => '平均热量';

  @override
  String get reportsTotalMeals => '已记录餐食';

  @override
  String get reportsDaysLogged => '已记录天数';

  @override
  String get reportsBestDay => '最佳日';

  @override
  String get reportsCaloriesPerDay => '热量 / 天';

  @override
  String get reportsMacroBreakdown => '宏量营养素';

  @override
  String get reportsVsPreviousWeek => '与上周相比';

  @override
  String get reportsVsPreviousMonth => '与上月相比';

  @override
  String get reportsNoData => '数据不足';

  @override
  String get reportsViewReports => '查看报告';

  @override
  String get reportsInsights => '分析洞察';

  @override
  String get insightWeekendMore => '您在周末吃得更多';

  @override
  String get insightProteinLow => '蛋白质摄入低于目标';

  @override
  String get insightGreatConsistency => '坚持得很好！';

  @override
  String get insightCaloriesOnTarget => '热量达标 -- 继续保持！';

  @override
  String get insightCaloriesOver => '略微超出每日热量目标';

  @override
  String get insightFatHigh => '脂肪摄入高于目标';

  @override
  String get insightImprovingTrend => '与上一周期相比有改善趋势';

  @override
  String get insightLowLogging => '尝试更规律地记录餐食';

  @override
  String get wellnessStreakExplanation => '连续记录饮食的天数';

  @override
  String get wellnessStreakTip => '每天记录饮食以延续连续记录';

  @override
  String get wellnessExerciseExplanation => '今天完成的健康练习';

  @override
  String get wellnessExerciseTip => '完成所有每日练习以获得最高分';

  @override
  String get wellnessNutritionExplanation => '距离卡路里目标有多近';

  @override
  String get wellnessNutritionTip => '保持在每日目标的90-110%之间';

  @override
  String get wellnessConsistencyExplanation => '长期追踪的一致性';

  @override
  String get wellnessConsistencyTip => '连续记录越长，分数越高';

  @override
  String get wellnessWhatIsLongevity => '什么是长寿指数？';

  @override
  String get wellnessTapToLearnMore => '点击了解更多';

  @override
  String get wellnessInfoWellnessTitle => '健康承诺';

  @override
  String get wellnessInfoWellnessDesc =>
      '您的长寿指数反映了您跟踪饮食、完成锻炼和达到营养目标的一致性。这是您的每日健康评分。';

  @override
  String get wellnessInfoBioAgeTitle => '生理年龄';

  @override
  String get wellnessInfoBioAgeDesc =>
      '根据您的分数，我们估算出比实际年龄更年轻的生理年龄。分数越高 = 减去的年数越多。';

  @override
  String get wellnessInfoBreakdownTitle => '类别分析';

  @override
  String get wellnessInfoBreakdownDesc =>
      '营养（25分）+ 水分（15分）+ 运动（25分）+ 恢复（15分）+ 一致性（20分）= 100分满分。7天滚动平均。';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years岁';
  }

  @override
  String get wellnessScoreHydration => '水分摄入';

  @override
  String get wellnessScoreMovement => '运动';

  @override
  String get wellnessScoreRecovery => '恢复';

  @override
  String get wellnessHydrationExplanation => '每日饮水量与目标的对比';

  @override
  String get wellnessHydrationTip => '每天至少喝8杯水';

  @override
  String get wellnessMovementExplanation => 'Apple Health步数 + 完成的锻炼';

  @override
  String get wellnessMovementExplanationNoHK => '今天完成的锻炼';

  @override
  String get wellnessMovementTip => '目标8,000步并完成所有锻炼';

  @override
  String get wellnessRecoveryExplanation => 'Apple Watch的静息心率 + HRV';

  @override
  String get wellnessRecoveryTip => '良好的睡眠和压力管理可改善恢复';

  @override
  String get wellnessConnectAppleHealth => '连接 Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc => '获取步数、心率和HRV以获得更准确的评分';

  @override
  String get wellnessBuildingScore => '正在构建您的评分';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '已记录7天中的$days天。继续记录以解锁您的长寿评分！';
  }

  @override
  String get dayMon => '一';

  @override
  String get dayTue => '二';

  @override
  String get dayWed => '三';

  @override
  String get dayThu => '四';

  @override
  String get dayFri => '五';

  @override
  String get daySat => '六';

  @override
  String get daySun => '日';

  @override
  String get proverbEdimusUtVivamus => '为了生活而吃，而非为了吃而生活';

  @override
  String get proverbValetudobonum => '健康是最大的财富';

  @override
  String get proverbNaturaNonFacit => '自然不会跳跃，进步是渐进的';

  @override
  String get proverbViresAcquirit => '前进中积蓄力量';

  @override
  String get proverbAnimaSana => '健康的身体里有健康的灵魂';

  @override
  String get proverbQuiBeneBibit => '喝得好的人睡得好';

  @override
  String get proverbMediceCura => '医生，先治愈你自己';

  @override
  String get proverbNonEstVivere => '活着不是生活，健康才是';

  @override
  String get proverbSanusPerAquam => '水中健康';

  @override
  String get proverbSimiliaSimilibus => '以相似治相似';

  @override
  String get proverbVitaBrevis => '人生苦短，艺术长存';

  @override
  String get proverbMensAgitat => '心灵驱动物质';

  @override
  String get proverbLaborOmniaVincit => '劳动战胜一切';

  @override
  String get proverbCitiusAltiusFortius => '更快、更高、更强';

  @override
  String get proverbCibusEstMedicina => '让食物成为你的药物';

  @override
  String get proverbVincitQuiPatitur => '坚持者胜';

  @override
  String get proverbTempusFugit => '时光飞逝，今天就行动';

  @override
  String get proverbCarpeDiem => '把握今天';

  @override
  String get profileChangeName => '更改姓名';

  @override
  String get profileYourName => '你的名字';

  @override
  String get profileGoalLabel => '目标';

  @override
  String get profileGoalQuestion => '你的目标是什么？';

  @override
  String get profilePlanRecalculate => '你的计划将自动重新计算';

  @override
  String get profileAlreadyThere => '你已经达到了！';

  @override
  String get profileEstimateMonth => '约1个月';

  @override
  String profileEstimateMonths(int count) {
    return '约$count个月';
  }

  @override
  String profileCurrentWeight(String weight) {
    return '你的当前体重：$weight kg';
  }

  @override
  String get profileTargetWeight => '目标体重 (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return '预估：$estimate';
  }

  @override
  String get profileNewPlan => '你的新计划';

  @override
  String get profileKcalPerDay => '千卡 / 天';

  @override
  String get profileTips => '建议';

  @override
  String get profileConfirmGoal => '确认目标';

  @override
  String get goalDescSlabesc => '每天约500千卡的热量缺口。专注于高蛋白以保持肌肉量。';

  @override
  String get goalDescMentin => 'TDEE水平的热量。平衡的宏量营养素保持稳定。';

  @override
  String get goalDescMasa => '每天约300千卡的热量盈余。高蛋白 + 力量训练。';

  @override
  String get goalDescRemodelare => '高蛋白TDEE水平热量。用肌肉替代脂肪。';

  @override
  String get goalDescLongevitate => '轻微热量缺口（约200千卡）。抗炎、营养丰富的饮食。';

  @override
  String get goalDescPerformanta => '每天约400千卡的热量盈余。高碳水化合物提供能量和恢复。';

  @override
  String get goalTipSlabesc1 => '少量多餐';

  @override
  String get goalTipSlabesc2 => '每餐摄入蛋白质';

  @override
  String get goalTipSlabesc3 => '每天补水2-3升';

  @override
  String get goalTipMentin1 => '每日坚持';

  @override
  String get goalTipMentin2 => '饮食多样化';

  @override
  String get goalTipMentin3 => '适度运动';

  @override
  String get goalTipMasa1 => '训练后：蛋白质 + 碳水化合物';

  @override
  String get goalTipMasa2 => '睡眠7-8小时助恢复';

  @override
  String get goalTipMasa3 => '渐进式训练';

  @override
  String get goalTipRemodelare1 => '每周4次力量训练';

  @override
  String get goalTipRemodelare2 => '每公斤体重2克蛋白质';

  @override
  String get goalTipRemodelare3 => '耐心——需要3-6个月';

  @override
  String get goalTipLongevitate1 => '每天多彩蔬菜';

  @override
  String get goalTipLongevitate2 => '每周2次富脂鱼';

  @override
  String get goalTipLongevitate3 => '每天步行30分钟';

  @override
  String get goalTipPerformanta1 => '训练前摄入碳水化合物';

  @override
  String get goalTipPerformanta2 => '主动恢复';

  @override
  String get goalTipPerformanta3 => '营养周期化';

  @override
  String get authPasswordNeedsUppercase => '密码必须包含至少一个大写字母';

  @override
  String get authPasswordNeedsNumber => '密码必须包含至少一个数字';

  @override
  String get authPasswordNeedsSpecial => '密码必须包含至少一个特殊字符';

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
  String get wellnessScoreSleep => '睡眠';

  @override
  String get wellnessSleepExplanation => '昨晚的睡眠时长和质量';

  @override
  String get wellnessSleepTip => '为了最佳恢复，请保持7-9小时睡眠';

  @override
  String get sleepTrackingTitle => '睡眠';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => '暂无睡眠数据';

  @override
  String get sleepLogManually => '记录睡眠';

  @override
  String get sleepFromAppleWatch => '来自Apple Watch';

  @override
  String get sleepDebtTitle => '睡眠欠债';

  @override
  String sleepDebtHours(String hours) {
    return '$hours小时待补';
  }

  @override
  String get sleepNoDebt => '恭喜！没有睡眠欠债';

  @override
  String sleepRecoveryEstimate(int nights) {
    return '约$nights晚可恢复';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7天平均：$hours小时';
  }

  @override
  String get sleepOptimalRange => '最佳范围：7-9小时';

  @override
  String get sleepDialogTitle => '昨晚睡了几个小时？';

  @override
  String get sleepDialogSubtitle => '别担心，这是改善的一步！';

  @override
  String get sleepDialogSave => '保存';

  @override
  String get sleepDialogCancel => '取消';

  @override
  String sleepDialogHours(String hours) {
    return '$hours小时';
  }

  @override
  String get sleepQualityGreat => '睡眠极佳！';

  @override
  String get sleepQualityGood => '睡得不错！';

  @override
  String get sleepQualityFair => '还可以更好';

  @override
  String get sleepQualityPoor => '需要更多睡眠';

  @override
  String get sleepTipBedtime => '每天同一时间入睡';

  @override
  String get sleepTipNoPhone => '睡前30分钟不看手机';

  @override
  String get sleepTipTemperature => '室温：18-20°C';

  @override
  String get sleepSaved => '睡眠记录成功！';

  @override
  String get privacySleepData => '连接Apple Health后，我们还会读取睡眠数据来计算恢复评分和睡眠欠债。';

  @override
  String get paywallTitle => '解锁你的全部潜力';

  @override
  String get paywallSubtitle => '获取所有高级功能';

  @override
  String get levelBeginner => '新手';

  @override
  String get levelWarrior => '战士';

  @override
  String get levelChampion => '冠军';

  @override
  String get levelLegend => '传奇';

  @override
  String levelUp(String level) {
    return '你已达到$level级！';
  }

  @override
  String get dailyMissions => '每日任务';

  @override
  String missionScanMeals(int count) {
    return '扫描$count餐';
  }

  @override
  String missionDrinkWater(int count) {
    return '喝$count杯水';
  }

  @override
  String get missionStayUnder => '保持在卡路里限额内';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => '我想减肥';

  @override
  String get onboardingGoalMuscle => '我想增肌';

  @override
  String get onboardingGoalMaintain => '我想保持体重';

  @override
  String get onboardingAboutTitle => '关于你的一些信息';

  @override
  String get onboardingPlanReady => '你的计划已就绪！';

  @override
  String get onboardingStartNow => '立即开始';

  @override
  String get scanLimitReached => '已达到免费扫描上限';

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
    return '剩余$count次扫描';
  }

  @override
  String get scansUnlimited => '无限扫描';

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
  String get gymWorkouts => '训练';

  @override
  String get gymNewWorkout => '新训练';

  @override
  String get gymFromTemplate => '从模板创建';

  @override
  String get gymDiscoverPrograms => '发现计划';

  @override
  String get gymWorkoutHistory => '训练历史';

  @override
  String gymWorkoutCount(Object count) {
    return '$count次训练';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume 公斤';
  }

  @override
  String gymStreakDays(Object days) {
    return '连续$days天';
  }

  @override
  String get gymFinish => '完成';

  @override
  String get gymDiscard => '放弃';

  @override
  String get gymDiscardTitle => '放弃训练？';

  @override
  String get gymDiscardMessage => '本次训练的所有进度将丢失。';

  @override
  String get gymContinue => '继续';

  @override
  String get gymWorkoutSummary => '训练总结';

  @override
  String get gymDuration => '时长';

  @override
  String get gymTotalVolume => '总容量';

  @override
  String get gymCompletedSets => '已完成组数';

  @override
  String get gymRecords => '记录';

  @override
  String get gymSave => '保存';

  @override
  String get gymContinueWorkout => '继续训练';

  @override
  String get gymAddExercise => '添加动作';

  @override
  String get gymAddExercises => '添加动作以开始';

  @override
  String get gymAddSet => '添加一组';

  @override
  String get gymAddNote => '添加备注';

  @override
  String get gymDeleteExercise => '删除动作';

  @override
  String get gymTapToComplete => '点击完成';

  @override
  String gymPrevious(Object reps, Object weight) {
    return '上次: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => '完成该组';

  @override
  String get gymWeight => '重量 (KG)';

  @override
  String get gymReps => '次数';

  @override
  String get gymSets => '组数';

  @override
  String get gymWorkoutName => '训练名称';

  @override
  String gymPersonalRecords(Object count) {
    return '打破$count项个人记录！';
  }

  @override
  String get gymRestTimer => '休息';

  @override
  String get gymSkip => '跳过';

  @override
  String get gymSet => '组';

  @override
  String get gymKg => '公斤';

  @override
  String get gymRep => '次';

  @override
  String get pickerTitle => '选择动作';

  @override
  String get pickerReset => '重置';

  @override
  String get pickerSearch => '搜索动作...';

  @override
  String get pickerAdd => '添加';

  @override
  String pickerSelected(Object count) {
    return '已选$count个动作';
  }

  @override
  String get pickerAll => '全部';

  @override
  String get pickerChest => '胸部';

  @override
  String get pickerBack => '背部';

  @override
  String get pickerShoulders => '肩部';

  @override
  String get pickerBiceps => '肱二头肌';

  @override
  String get pickerTriceps => '肱三头肌';

  @override
  String get pickerLegs => '腿部';

  @override
  String get pickerCore => '核心';

  @override
  String get pickerCardio => '有氧';

  @override
  String get pickerFullBody => '全身';

  @override
  String get pickerNoResults => '未找到动作';

  @override
  String get pickerTryAnother => '请尝试其他搜索词或创建新动作';

  @override
  String get pickerCreateExercise => '创建动作';

  @override
  String get pickerExerciseName => '动作名称';

  @override
  String get pickerMuscleGroup => '肌肉群';

  @override
  String get pickerEquipment => '器械';

  @override
  String get pickerCreate => '创建';

  @override
  String get pickerBarbell => '杠铃';

  @override
  String get pickerDumbbell => '哑铃';

  @override
  String get pickerMachine => '固定器械';

  @override
  String get pickerCable => '绳索';

  @override
  String get pickerBodyweight => '自重';

  @override
  String get pickerKettlebell => '壶铃';

  @override
  String get pickerBand => '弹力带';

  @override
  String get leaderboardTitle => '排行榜';

  @override
  String get leaderboardLongevity => '长寿';

  @override
  String get leaderboardStreak => '连续';

  @override
  String get leaderboardExercises => '运动';

  @override
  String get leaderboardFriends => '好友';

  @override
  String get leaderboardGlobal => '全球';

  @override
  String get leaderboardGroups => '群组';

  @override
  String get leaderboardPts => '分';

  @override
  String get leaderboardDays => '天';

  @override
  String get leaderboardMin => '分钟';

  @override
  String get leaderboardEmpty => '邀请好友来竞争吧！';

  @override
  String get leaderboardEmptySubtitle => '向好友发送邀请和挑战，\n在排行榜上不断攀升。';

  @override
  String get leaderboardInviteFriends => '邀请好友';

  @override
  String get leaderboardError => '排行榜加载出错';

  @override
  String get groupsTitle => '群组';

  @override
  String get groupsCode => '代码';

  @override
  String get groupsCreateTitle => '创建新群组';

  @override
  String get groupsCreateSubtitle => '邀请好友一起竞争。';

  @override
  String get groupsName => '群组名称';

  @override
  String get groupsNameHint => '例如：健身小队';

  @override
  String get groupsDescription => '描述（选填）';

  @override
  String get groupsDescriptionHint => '例如：每周挑战';

  @override
  String get groupsCreate => '创建';

  @override
  String get groupsJoinTitle => '加入群组';

  @override
  String get groupsJoinSubtitle => '输入好友的邀请码。';

  @override
  String get groupsInviteCode => '邀请码';

  @override
  String get groupsInviteCodeHint => '例如：ABC12345';

  @override
  String get groupsJoin => '加入';

  @override
  String get groupsError => '群组加载出错';

  @override
  String groupsMembers(Object count) {
    return '$count位成员';
  }

  @override
  String get groupsLeaveTitle => '退出群组';

  @override
  String groupsLeaveMessage(Object name) {
    return '确定要退出「$name」吗？\n你可以随时使用邀请码重新加入。';
  }

  @override
  String get groupsCancel => '取消';

  @override
  String get groupsLeave => '退出';

  @override
  String get groupsDetails => '群组详情';

  @override
  String get groupsCopied => '代码已复制！';

  @override
  String get groupsNoMembers => '暂无成员';

  @override
  String get groupsInviteMembers => '用邀请码邀请好友。';

  @override
  String get groupsNoResults => '暂无结果';

  @override
  String get groupsLeaderboardWillAppear => '群组排行榜将显示在此。';

  @override
  String get groupsCreator => '创建者';

  @override
  String get groupsAdmin => '管理员';

  @override
  String get challengeTitle => '挑战';

  @override
  String get challengeSteps => '步数';

  @override
  String get challengeCalories => '卡路里';

  @override
  String get challengeExercises => '运动';

  @override
  String get challengeWater => '饮水';

  @override
  String get challengeLeaderboard => '挑战排行榜';

  @override
  String challengeParticipants(Object count) {
    return '$count位参与者';
  }

  @override
  String get challengeError => '加载出错';

  @override
  String get challengeNotFound => '未找到挑战';

  @override
  String get challengeNoParticipants => '暂无参与者';

  @override
  String get challengeCompleted => '已完成';

  @override
  String get challengeLastDay => '最后一天';

  @override
  String get challengeOneDay => '还剩1天';

  @override
  String challengeDaysLeft(Object days) {
    return '还剩$days天';
  }

  @override
  String get challengeNewChallenge => '新挑战';

  @override
  String get challengeNoActive => '没有进行中的挑战';

  @override
  String get challengeCreateMotivation => '创建一个挑战来激励团队。';

  @override
  String get challengeYourProgress => '你的进度';

  @override
  String get calorieRemaining => '剩余';

  @override
  String calorieOf(Object target) {
    return '共$target千卡';
  }

  @override
  String get paywallTerms => '条款';

  @override
  String get paywallPrivacy => '隐私';

  @override
  String get exerciseCompleted => '动作完成！';

  @override
  String get homeLeaderboardTitle => '排行榜与挑战';

  @override
  String get homeLeaderboardSubtitle => '与好友一决高下';

  @override
  String get challengeDefault => '挑战';

  @override
  String get challengeFinished => '已完成';

  @override
  String get challengeLoadError => '加载挑战时出错';

  @override
  String get challengeParticipantsError => '加载参与者时出错';

  @override
  String challengePercentComplete(Object percent) {
    return '已完成$percent%';
  }

  @override
  String get challengeStreak => '连续记录';

  @override
  String get challengeWorkouts => '训练';

  @override
  String get groupDetailAdmin => '管理员';

  @override
  String get groupDetailCancel => '取消';

  @override
  String get groupDetailChallenges => '挑战';

  @override
  String get groupDetailChallengesError => '加载挑战时出错';

  @override
  String get groupDetailCodeCopied => '已复制邀请码！';

  @override
  String get groupDetailCompleted => '已完成';

  @override
  String get groupDetailCreateChallengeHint => '创建挑战来激励团队。';

  @override
  String get groupDetailCreator => '创建者';

  @override
  String get groupDetailInvite => '邀请';

  @override
  String get groupDetailInviteHint => '通过邀请码邀请好友。';

  @override
  String groupDetailJoinedDate(Object date) {
    return '加入于 $date';
  }

  @override
  String get groupDetailLeaderboard => '排行榜';

  @override
  String get groupDetailLeaderboardEmpty => '小组排行榜将在此显示。';

  @override
  String get groupDetailLeave => '退出';

  @override
  String groupDetailLeaveMessage(Object name) {
    return '确定要退出「$name」吗？\n你可以随时通过邀请码重新加入。';
  }

  @override
  String get groupDetailLeaveTitle => '退出小组';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count 位成员';
  }

  @override
  String get groupDetailMembers => '成员';

  @override
  String get groupDetailMembersError => '加载成员时出错';

  @override
  String get groupDetailNewChallenge => '新挑战';

  @override
  String get groupDetailNoChallenges => '暂无活跃挑战';

  @override
  String get groupDetailNoMembers => '暂无成员';

  @override
  String get groupDetailNoResults => '暂无结果';

  @override
  String get groupDetailTitle => '小组详情';

  @override
  String get groupsCodeHint => '如 ABC12345';

  @override
  String get groupsCodeLabel => '邀请码';

  @override
  String get groupsCreateGroup => '创建';

  @override
  String get groupsCreateNew => '新建小组';

  @override
  String get groupsDescriptionLabel => '描述（可选）';

  @override
  String get groupsEmptySubtitle => '创建小组或通过邀请码加入。';

  @override
  String get groupsEmptyTitle => '暂无小组';

  @override
  String get groupsHaveCode => '有邀请码？';

  @override
  String groupsMemberCount(Object count) {
    return '$count 位成员';
  }

  @override
  String get groupsNameLabel => '小组名称';

  @override
  String get groupsNewGroup => '新建小组';

  @override
  String get gymActiveProgram => '进行中的计划';

  @override
  String get gymActiveWorkout => '进行中的训练';

  @override
  String get gymChooseTemplate => '选择模板';

  @override
  String gymDaysAgo(Object days) {
    return '$days天前';
  }

  @override
  String get gymEmptySubtitle => '开始第一次训练来记录进度。';

  @override
  String get gymEmptyTitle => '暂无训练记录';

  @override
  String get gymMyTemplates => '我的模板';

  @override
  String get gymNameWorkout => '为训练命名';

  @override
  String get gymNoTemplates => '没有已保存的模板';

  @override
  String get gymStartNow => '立即开始';

  @override
  String get gymStartWorkout => '开始训练';

  @override
  String get gymToday => '今天';

  @override
  String gymWeeksAgo(Object weeks) {
    return '$weeks周前';
  }

  @override
  String get gymYesterday => '昨天';

  @override
  String get leaderboardInviteSubtitle => '向好友发送邀请和挑战，\n在排行榜上不断攀升。';

  @override
  String get leaderboardInviteTitle => '邀请好友一起竞赛！';

  @override
  String get paywallAppStoreRating => 'App Store 4.8分';

  @override
  String get quoteText_mens_sana => '健全的精神寓于健全的身体';

  @override
  String get quoteSub_mens_sana => '美好生活的基础';

  @override
  String get quoteText_carpe_diem => '把握今天，莫信明日';

  @override
  String get quoteSub_carpe_diem => '珍惜每一刻';

  @override
  String get quoteText_per_aspera => '历经艰难，直达星辰';

  @override
  String get quoteSub_per_aspera => '挑战使你更强大';

  @override
  String get quoteText_veni_vidi_vici => '我来，我见，我征服';

  @override
  String get quoteSub_veni_vidi_vici => '胜利属于有决心的人';

  @override
  String get quoteText_cibus_est_medicina => '让食物成为你的药';

  @override
  String get quoteSub_cibus_est_medicina => '你就不需要药物了';

  @override
  String get quoteText_obstacles => '路上的障碍就是路本身';

  @override
  String get quoteSub_obstacles => '阻碍行动的反而推动行动';

  @override
  String get quoteText_suffer_discipline => '选择你的痛苦：自律还是后悔';

  @override
  String get quoteSub_suffer_discipline => '自律重若克，后悔重如吨';

  @override
  String get quoteText_socrates_shame => '老去是多么可惜';

  @override
  String get quoteSub_socrates_shame => '却不曾见到身体的全部潜能';

  @override
  String get quoteText_seneca_body => '不是我们拥有的时间太短';

  @override
  String get quoteSub_seneca_body => '而是我们浪费了太多';

  @override
  String get quoteText_aristotle_habit => '重复的行为造就了我们';

  @override
  String get quoteSub_aristotle_habit => '卓越不是一次行为，而是一种习惯';

  @override
  String get quoteText_ali_impossible => '不可能只是一种观点';

  @override
  String get quoteSub_ali_impossible => '它是让你成长的挑战';

  @override
  String get quoteText_schwarzenegger => '最后一次才是成长发生的地方';

  @override
  String get quoteSub_schwarzenegger => '最艰难的那几次才是最重要的';

  @override
  String get quoteText_jordan_fail => '我职业生涯中失败了超过九千次';

  @override
  String get quoteSub_jordan_fail => '所以我成功了';

  @override
  String get quoteText_nike => '你的身体几乎无所不能';

  @override
  String get quoteSub_nike => '你需要说服的是你的心';

  @override
  String get quoteText_bruce_lee => '我不怕练过一万种踢法的人';

  @override
  String get quoteSub_bruce_lee => '我怕的是把一种踢法练了一万次的人';

  @override
  String get quoteText_gutta_cavat => '滴水穿石';

  @override
  String get quoteSub_gutta_cavat => '非以力，乃以恒';

  @override
  String get quoteText_labor_omnia_vincit => '勤劳征服一切';

  @override
  String get quoteSub_labor_omnia_vincit => '持之以恒的努力可以克服任何障碍';

  @override
  String get quoteText_consistency => '不在乎走得多慢';

  @override
  String get quoteSub_consistency => '只要不停下脚步';

  @override
  String get quoteText_mandela => '在做到之前，一切看起来都不可能';

  @override
  String get quoteSub_mandela => '直到完成那一刻';

  @override
  String get quoteText_churchill => '成功不是终点，失败也不是末日';

  @override
  String get quoteSub_churchill => '重要的是继续前行的勇气';

  @override
  String get quoteText_da_vinci => '至简即至精';

  @override
  String get quoteSub_da_vinci => '吃得简单，活得健康';

  @override
  String get quoteText_gandhi_health => '健康才是真正的财富';

  @override
  String get quoteSub_gandhi_health => '而不是金银珠宝';

  @override
  String get quoteText_water_life => '水是一切自然的驱动力';

  @override
  String get quoteSub_water_life => '每一杯水都让你更接近平衡';

  @override
  String get quoteText_sleep_power => '睡眠是最好的良药';

  @override
  String get quoteSub_sleep_power => '休息好的身体是强壮的身体';

  @override
  String get quoteText_beginning => '好的开始是成功的一半';

  @override
  String get quoteSub_beginning => '最难的一步是第一步——你已经迈出了';

  @override
  String get workoutTitle => '开始训练';

  @override
  String get workoutSelectProgram => '选择计划';

  @override
  String get workoutContinueWhereLeft => '从上次离开的地方继续';

  @override
  String get workoutExercisesIncluded => '包含的动作';

  @override
  String get workoutStartWorkout => '开始训练';

  @override
  String get workoutCustomize => '自定义';

  @override
  String workoutEstimatedMin(int min) {
    return '约$min分钟';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count个动作';
  }

  @override
  String get workoutPause => '休息';

  @override
  String get workoutSkipRest => '跳过休息';

  @override
  String get workoutFinishBtn => '完成';

  @override
  String get workoutCompleteTitle => '训练完成！';

  @override
  String get workoutExercises => '动作';

  @override
  String get workoutSets => '组数';

  @override
  String get workoutVolume => '训练量';

  @override
  String get workoutCalories => '卡路里';

  @override
  String get workoutSave => '保存训练';

  @override
  String get workoutReview => '查看';

  @override
  String get workoutAddSet => '添加组';

  @override
  String get workoutSetLabel => '组';

  @override
  String get workoutKgLabel => '公斤';

  @override
  String get workoutRepLabel => '次';

  @override
  String get workoutDurationLabel => '时长';

  @override
  String get workoutMinLabel => '分';

  @override
  String get workoutUnfinishedTitle => '未完成的组';

  @override
  String workoutUnfinishedMessage(int count) {
    return '还有$count组未完成。确定结束吗？';
  }

  @override
  String get workoutCancel => '取消';

  @override
  String get workoutDiscardTitle => '放弃训练？';

  @override
  String get workoutDiscardMessage => '所有进度将会丢失。';

  @override
  String get workoutContinue => '继续';

  @override
  String get workoutDiscard => '放弃';

  @override
  String get workoutChooseFirst => '选择你的第一个训练';

  @override
  String workoutMinutes(int min) {
    return '$min分钟';
  }

  @override
  String get workoutChest => '胸部';

  @override
  String get workoutBack => '背部';

  @override
  String get workoutLegs => '腿部';

  @override
  String get workoutShoulders => '肩部';

  @override
  String get workoutArms => '手臂';

  @override
  String get workoutFullBody => '全身';

  @override
  String get workoutCardio => '有氧';

  @override
  String get workoutCustom => '自定义';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => '创建你的';

  @override
  String workoutWorkoutName(String name) {
    return '$name训练';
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
  String get sourcesTitle => '科学来源';

  @override
  String get sourcesCategoryCalories => '卡路里与代谢';

  @override
  String get sourcesCategoryMacros => '宏量营养素';

  @override
  String get sourcesCategoryBmi => '体质指数（BMI）';

  @override
  String get sourcesCategoryLongevity => '长寿评分';

  @override
  String get sourcesCaloriesDesc =>
      '计算基础代谢率（BMR）的标准方程，Calora Ai 使用此方程估算每日卡路里需求。';

  @override
  String get sourcesMacrosDesc => '由医学研究所制定的 AMDR 范围，用于计算蛋白质、碳水化合物和脂肪的目标摄入量。';

  @override
  String get sourcesBmiDesc => '世卫组织用于低体重、正常体重、超重和肥胖分类的 BMI 标准。';

  @override
  String get sourcesLongevityTitle => '免责声明 — 估算指标';

  @override
  String get sourcesLongevityDesc =>
      'Calora Ai 中显示的长寿评分是基于 BMI、体力活动和营养目标的估算指标，不代表医学诊断，也不能替代医生的专业建议。';

  @override
  String get planCitationsHeading => '科学依据';

  @override
  String get planCitationCalories => '• 卡路里：Mifflin-St Jeor 方程（PMID 2305711）';

  @override
  String get planCitationMacros => '• 宏量营养素：AMDR 范围（NIH）';

  @override
  String get planCitationBmi => '• BMI：世卫组织分类标准';

  @override
  String get planCitationLongevityDisclaimer =>
      '长寿评分为估算指标，并非医学诊断。如需个性化建议，请咨询医生。';

  @override
  String get planCitationViewAll => '查看所有来源 →';

  @override
  String get restorePurchasesTitle => '恢复购买';

  @override
  String get restoreSuccess => '购买已成功恢复！';

  @override
  String get restoreNoneFound => '未找到之前的购买记录。';
}
