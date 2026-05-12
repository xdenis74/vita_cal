// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTagline => 'よく食べて、長く生きる。';

  @override
  String get navHome => 'ホーム';

  @override
  String get navRecipes => 'レシピ';

  @override
  String get navWellness => 'ウェルネス';

  @override
  String get navProfile => 'プロフィール';

  @override
  String get authTagline => 'よく食べて、長く生きる。';

  @override
  String get authEmailHint => 'メールアドレスを入力';

  @override
  String get authEmailInvalid => '無効なメールアドレスです';

  @override
  String get authPasswordHint => 'パスワードを入力';

  @override
  String get authPasswordMinLength => 'パスワードは6文字以上必要です';

  @override
  String get authSignIn => 'ログイン';

  @override
  String get authSignUp => 'アカウント作成';

  @override
  String get authNoAccount => 'アカウントをお持ちでない方はこちら';

  @override
  String get authHasAccount => 'すでにアカウントをお持ちの方はこちら';

  @override
  String get onboardingWelcomeTitle => 'よく食べて、長く生きる。';

  @override
  String get onboardingStartJourney => '旅を始める';

  @override
  String get onboardingTellUsAboutYou => 'あなたについて教えてください';

  @override
  String get onboardingPersonalizeDesc => 'プランをカスタマイズするために、いくつかの情報が必要です。';

  @override
  String get onboardingFirstName => '名前';

  @override
  String get onboardingFirstNameHint => 'お名前は？';

  @override
  String get onboardingSex => '性別';

  @override
  String get onboardingSexMale => '男性';

  @override
  String get onboardingSexFemale => '女性';

  @override
  String get onboardingAge => '年齢';

  @override
  String get onboardingWeightKg => '体重（kg）';

  @override
  String get onboardingHeightCm => '身長（cm）';

  @override
  String get onboardingContinue => '続ける';

  @override
  String get onboardingGoalTitle => 'あなたの目標は？';

  @override
  String get onboardingActivityTitle => 'どのくらい活動的ですか？';

  @override
  String get onboardingDailyPlan => 'あなたの1日のプラン';

  @override
  String get onboardingKcalPerDay => 'kcal / 日';

  @override
  String get onboardingProtein => 'タンパク質';

  @override
  String get onboardingCarbs => '炭水化物';

  @override
  String get onboardingFat => '脂質';

  @override
  String get onboardingLetsStart => '始めましょう！';

  @override
  String get goalLoseWeight => '減量';

  @override
  String get goalMaintain => '維持';

  @override
  String get goalMuscle => '筋肉をつける';

  @override
  String get goalRemodel => 'ボディリコンポジション';

  @override
  String get goalLongevity => '長寿';

  @override
  String get goalPerformance => 'パフォーマンス';

  @override
  String get activitySedentary => '座りがち';

  @override
  String get activitySedentaryDesc => 'デスクワーク、車移動、ソファ。認めます。';

  @override
  String get activityLightlyActive => '軽い活動';

  @override
  String get activityLightlyActiveDesc => '短い散歩、軽い日常の動き。';

  @override
  String get activityModeratelyActive => '適度な活動';

  @override
  String get activityModeratelyActiveDesc => '週3〜5回の運動。';

  @override
  String get activityVeryActive => '活発';

  @override
  String get activityVeryActiveDesc => 'ほぼ毎日ハードなトレーニング。';

  @override
  String get activityAthlete => 'アスリート';

  @override
  String get activityAthleteDesc => '毎日のパフォーマンストレーニング。';

  @override
  String get greetingMorning => 'おはようございます';

  @override
  String get greetingAfternoon => 'こんにちは';

  @override
  String get greetingEvening => 'こんばんは';

  @override
  String get mealTypeBreakfast => '朝食';

  @override
  String get mealTypeLunch => '昼食';

  @override
  String get mealTypeDinner => '夕食';

  @override
  String get mealTypeSnack => '間食';

  @override
  String get homeCaloriesConsumed => 'kcal 摂取済み';

  @override
  String homeRemainingCalories(int count) {
    return '残り $count';
  }

  @override
  String get homeTodaysMeals => '今日の食事';

  @override
  String get homeAdd => '追加';

  @override
  String get homePhotographFirstMeal => '最初の食事を撮影しましょう';

  @override
  String get homeScanFood => '食べ物をスキャン';

  @override
  String get homeDeleteMealTitle => '食事を削除しますか？';

  @override
  String get homeDeleteMealConfirm => 'この操作は取り消せません。';

  @override
  String get homeLoadingMealsError => '食事の読み込みエラー。';

  @override
  String get waterTitle => '水分';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target 杯';
  }

  @override
  String get macroProtein => 'タンパク質';

  @override
  String get macroCarbs => '炭水化物';

  @override
  String get macroFat => '脂質';

  @override
  String get cameraAddMeal => '食事を追加';

  @override
  String get cameraPhotoOrGallery => '食べ物の写真を撮るか、画像を選択してください';

  @override
  String get cameraPhotograph => '写真を撮る';

  @override
  String get cameraOpenCamera => 'カメラを開く';

  @override
  String get cameraChooseGallery => 'ギャラリーから選択';

  @override
  String get cameraSelectExisting => '既存の写真を選択';

  @override
  String get cameraAnalyzing => 'Calora Aiが分析中...';

  @override
  String get cameraIdentifying => '食品を識別中...';

  @override
  String get cameraCalculating => '栄養素を計算中...';

  @override
  String get cameraAnalysisError => '分析エラー：';

  @override
  String get analysisKilocalories => 'キロカロリー';

  @override
  String get analysisProtein => 'タンパク質';

  @override
  String get analysisCarbs => '炭水化物';

  @override
  String get analysisFat => '脂質';

  @override
  String get analysisTipTitle => 'Calora Ai のヒント';

  @override
  String get analysisMealType => '食事タイプ';

  @override
  String get analysisAddToJournal => '日記に追加';

  @override
  String get analysisMealAdded => '食事が正常に追加されました！';

  @override
  String get analysisModify => '修正';

  @override
  String get analysisRetakePhoto => '写真を撮り直す';

  @override
  String get analysisUserNotAuth => 'ユーザーが認証されていません';

  @override
  String get recipesTitle => 'レシピ';

  @override
  String get recipesSearchPlaceholder => 'レシピを検索...';

  @override
  String get recipesCategoryAll => 'すべて';

  @override
  String get recipesCategoryBreakfast => '朝食';

  @override
  String get recipesCategoryLunch => '昼食';

  @override
  String get recipesCategoryDinner => '夕食';

  @override
  String get recipesCategorySnack => '間食';

  @override
  String get recipesCategoryQuick => '時短';

  @override
  String get recipesCategoryVegetarian => 'ベジタリアン';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'レシピが見つかりません';

  @override
  String get recipeNutritionPerServing => '1食分の栄養情報';

  @override
  String get recipeIngredients => '材料';

  @override
  String get recipePreparationSteps => '調理手順';

  @override
  String get recipeServing => '人前';

  @override
  String get recipeServings => '人前';

  @override
  String get recipeAddToJournalToday => '今日の日記に追加';

  @override
  String get recipeAddedToJournal => '今日の日記に追加しました！';

  @override
  String get recipeMustBeAuth => 'ログインが必要です';

  @override
  String get recipeAddedFromCollection => 'Calora Aiコレクションからレシピが追加されました。';

  @override
  String get addRecipeTitle => 'レシピを追加';

  @override
  String get addRecipeQuote => '私たちは自分のためだけに生まれたのではない';

  @override
  String get addRecipeRecipeName => 'タイトル';

  @override
  String get addRecipeRecipeNameHint => 'レシピ名';

  @override
  String get addRecipePhoto => '写真';

  @override
  String get addRecipeChoosePhoto => '写真を選択';

  @override
  String get addRecipeChangePhoto => '写真を変更';

  @override
  String get addRecipeIngredients => '材料';

  @override
  String get addRecipeIngredient => '材料';

  @override
  String get addRecipeQuantity => '分量';

  @override
  String get addRecipeAddIngredient => '材料を追加';

  @override
  String get addRecipeSteps => '調理手順';

  @override
  String get addRecipeDescribeStep => '手順を説明...';

  @override
  String get addRecipeAddStep => '手順を追加';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => '調理時間（分）';

  @override
  String get addRecipeServingsCount => '人前';

  @override
  String get addRecipeCaloriesPerServing => '1食分のカロリー';

  @override
  String get addRecipeMacrosPerServing => '1食分のマクロ栄養素';

  @override
  String get addRecipeProteinG => 'タンパク質（g）';

  @override
  String get addRecipeCarbsG => '炭水化物（g）';

  @override
  String get addRecipeFatG => '脂質（g）';

  @override
  String get addRecipeCategory => 'カテゴリ';

  @override
  String get addRecipeSave => 'レシピを保存';

  @override
  String get addRecipeSuccess => 'レシピが正常に追加されました！';

  @override
  String get addRecipeError => '保存エラー。もう一度お試しください。';

  @override
  String get addRecipeAtLeastOneIngredient => '材料を1つ以上追加してください。';

  @override
  String get addRecipeAtLeastOneStep => '調理手順を1つ以上追加してください。';

  @override
  String get addRecipeEnterTitle => 'タイトルを入力してください';

  @override
  String get addRecipeRequired => '必須';

  @override
  String get wellnessExercisesForYou => 'あなたへのエクササイズ';

  @override
  String get wellnessLongevityTips => '長寿のヒント';

  @override
  String get wellnessLongevityScore => 'あなたの長寿スコア';

  @override
  String get wellnessLongevityScoreDesc => '継続日数、カロリー遵守率、運動から算出';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count 日連続';
  }

  @override
  String get wellnessBodyRemodeling => 'ボディリコンポジション';

  @override
  String get wellnessRecommendedExercises => 'おすすめのエクササイズ';

  @override
  String get wellnessRomeNotBuilt => 'ローマは一日にして成らず';

  @override
  String get exerciseStretchingName => '朝のストレッチ';

  @override
  String get exerciseStretchingDesc => '柔軟性とエネルギーのための10分間のストレッチ。';

  @override
  String get exerciseSquatsName => 'スクワット';

  @override
  String get exerciseSquatsDesc => '3セット × 15回。強い体の土台。';

  @override
  String get exerciseGluteBridgeName => 'グルートブリッジ';

  @override
  String get exerciseGluteBridgeDesc => '3セット × 20回。ボディリコンポジションに最適。';

  @override
  String get exercisePlankName => 'プランク';

  @override
  String get exercisePlankDesc => '3 × 45秒。強い体幹 = 美しい姿勢。';

  @override
  String get exercisePostMealWalkName => '食後の散歩';

  @override
  String get exercisePostMealWalkDesc => '15分の軽いウォーキング。血糖値を30%低下させます。';

  @override
  String get exerciseBreathingName => '4-7-8 呼吸法';

  @override
  String get exerciseBreathingDesc => '4秒吸って、7秒止めて、8秒吐く。ストレスを軽減します。';

  @override
  String get tipHydrationTitle => '朝の水分補給';

  @override
  String get tipHydrationDesc => '朝のコップ1杯の水が代謝を活性化します。';

  @override
  String get tipHarvardPlateTitle => 'ハーバードプレート';

  @override
  String get tipHarvardPlateDesc => '½ 野菜、¼ タンパク質、¼ 全粒穀物。';

  @override
  String get tipPostMealWalkTitle => '食後の散歩';

  @override
  String get tipPostMealWalkDesc => '15分の散歩で血糖値が30%低下します。';

  @override
  String get tipSleepTitle => '7〜8時間の睡眠';

  @override
  String get tipSleepDesc => '質の良い睡眠は健康の基本です。';

  @override
  String get tipOmega3Title => 'オメガ3';

  @override
  String get tipOmega3Desc => '脂の多い魚を週2〜3回。';

  @override
  String get tipStressTitle => 'ストレスとコルチゾール';

  @override
  String get tipStressDesc => '瞑想はコルチゾールと炎症を減らします。';

  @override
  String get tipEatRainbowTitle => '虹を食べよう';

  @override
  String get tipEatRainbowDesc => '食事がカラフルなほど、より健康的です。';

  @override
  String get tipMuscleTitle => '筋肉 = 長寿';

  @override
  String get tipMuscleDesc => '筋肉量は長寿の最良の予測因子です。';

  @override
  String get tipSocialTitle => '社会的つながり';

  @override
  String get tipSocialDesc => '健全な人間関係は寿命を延ばします。';

  @override
  String get tipHydrationStudy =>
      '適切な水分補給は代謝、体温調節、臓器機能に不可欠です。軽度の脱水でも認知能力と身体能力を低下させる可能性があります。';

  @override
  String get tipHarvardPlateStudy =>
      '野菜（皿の半分）、全粒穀物、赤身のタンパク質が豊富な食事は、慢性疾患のリスクを最大25%削減します。';

  @override
  String get tipPostMealWalkStudy => '食後わずか2-5分の軽い散歩で血糖値の急上昇が大幅に抑えられます。';

  @override
  String get tipSleepStudy => '130万人のメタ分析：7-8時間の睡眠が最も低い死亡リスクと関連しています。';

  @override
  String get tipOmega3Study => '魚からのオメガ3脂肪酸の定期的な摂取は心血管死亡率を8%低下させます。';

  @override
  String get tipStressStudy => 'マインドフルネス瞑想がコルチゾールレベルを有意に低下させることを示す系統的レビュー。';

  @override
  String get tipEatRainbowStudy => '毎日5種類の多様な果物と野菜を食べることは全死亡率の13%低下と関連していました。';

  @override
  String get tipMuscleStudy => '握力は収縮期血圧よりも死亡率の強力な予測因子です。';

  @override
  String get tipSocialStudy => '308,849人のメタ分析：強い社会的つながりは生存率を50%高めます。';

  @override
  String get wellnessTapToReadStudy => 'タップして研究を読む';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return '$authorsによる研究、$journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => '研究全文を読む';

  @override
  String get profileActiveDays => '活動日数';

  @override
  String get profileMealsLogged => '記録した食事';

  @override
  String get profileAverageCalories => '平均カロリー';

  @override
  String get profileAchievements => '実績';

  @override
  String get profileBadgeFirstStep => '最初の一歩';

  @override
  String get profileBadge7Days => '7日連続';

  @override
  String get profileBadge30Days => '30日達成';

  @override
  String get profileBadge50Meals => '50食記録';

  @override
  String get profileBadgeFirstRecipe => '初めてのレシピ';

  @override
  String get profileBadge100Days => '100日達成';

  @override
  String get profileYourWeight => 'あなたの体重';

  @override
  String get profileNoRecordYet => 'まだ記録がありません';

  @override
  String get profileAddWeight => '体重を追加';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => '保存';

  @override
  String get profileWeeklyCalories => '週間カロリー';

  @override
  String get profileSettings => '設定';

  @override
  String get profileDarkMode => 'ダークモード';

  @override
  String get profileDarkModeAutomatic => 'システムに合わせて自動的に変更';

  @override
  String get profileNotifications => '通知';

  @override
  String get profileUnits => '単位';

  @override
  String get profileMetric => 'メートル法';

  @override
  String get profileSignOut => 'ログアウト';

  @override
  String get profileLanguage => '言語';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonDelete => '削除';

  @override
  String get commonError => 'エラー';

  @override
  String get commonSave => '保存';

  @override
  String get commonMeal => '食事';

  @override
  String get commonExcellentChoice => '素晴らしい選択です！';

  @override
  String get proverbMensSana => '健全な精神は健全な肉体に宿る';

  @override
  String get proverbNullaDies => '進歩のない日はない';

  @override
  String get proverbGuttaCavat => '雨垂れ石を穿つ、継続は力に勝る';

  @override
  String get proverbFestinaLente => '急がば回れ、結果は徐々に現れる';

  @override
  String get proverbFaberEst => '人は自らの運命の設計者である';

  @override
  String get proverbPerAspera => '困難を越えて星へ';

  @override
  String get proverbInMedio => '美徳はバランスの中にある';

  @override
  String get proverbOmulSfinteste => '習慣に価値を与えるのはあなた自身';

  @override
  String get proverbGrijaDeAzi => '今日の注意が明日の損害を防ぐ';

  @override
  String get proverbCineSeScola => '早起きは三文の徳';

  @override
  String get proverbPicaturaMica => '小さな雫が大きな石を穿つ';

  @override
  String get cameraAddFood => '食品を追加';

  @override
  String get cameraAddFoodDesc => '追加方法を選択';

  @override
  String get cameraScanFood => '食品をスキャン';

  @override
  String get cameraScanFoodDesc => '写真を撮るかギャラリーから選択';

  @override
  String get cameraScanBarcode => 'バーコード';

  @override
  String get cameraScanBarcodeDesc => '商品のバーコードをスキャン';

  @override
  String get cameraScanLabel => '栄養成分表示';

  @override
  String get cameraScanLabelDesc => 'ラベルの写真を撮影';

  @override
  String get cameraManualEntry => '手動入力';

  @override
  String get cameraManualEntryDesc => '栄養価を入力';

  @override
  String get cameraScanFridge => '冷蔵庫をスキャン';

  @override
  String get cameraScanFridgeDesc => '食材からレシピを発見';

  @override
  String get manualEntryTitle => '手動で追加';

  @override
  String get manualEntryFoodName => '食品名';

  @override
  String get manualEntryFoodNameHint => '例：鶏むね肉';

  @override
  String get manualEntryEstimate => 'AIで推定';

  @override
  String get manualEntryEstimating => '推定中...';

  @override
  String get manualEntryEstimated => 'AIによる推定値';

  @override
  String get manualEntryOrManual => 'または手動で入力';

  @override
  String get manualEntryCalories => 'カロリー（kcal）';

  @override
  String get manualEntryProtein => 'タンパク質（g）';

  @override
  String get manualEntryCarbs => '炭水化物（g）';

  @override
  String get manualEntryFat => '脂質（g）';

  @override
  String get manualEntryQuantity => '分量';

  @override
  String get manualEntryQuantityHint => '例：200g、1個';

  @override
  String get manualEntryAdd => '日記に追加';

  @override
  String get manualEntrySuccess => '食品が正常に追加されました！';

  @override
  String get manualEntryRequiredField => '必須項目';

  @override
  String get manualEntryInvalidNumber => '有効な数字を入力してください';

  @override
  String get manualEntryNegativeError => '負の値は入力できません';

  @override
  String get manualEntryHighCalorieWarning => '1食あたり2000 kcal以上';

  @override
  String get wellnessScoreStreak => '連続日数';

  @override
  String get wellnessScoreExercises => 'エクササイズ';

  @override
  String get wellnessScoreNutrition => '栄養';

  @override
  String get wellnessScoreConsistency => '継続性';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points ポイント';
  }

  @override
  String get wellnessProfileError => 'プロフィールの読み込みエラー。';

  @override
  String get barcodeTitle => 'バーコードをスキャン';

  @override
  String get barcodePointCamera => 'バーコードにカメラを向けてください';

  @override
  String get barcodeProductNotFound => '商品が見つかりません';

  @override
  String get barcodeProductNotFoundDesc => 'この商品はデータベースに登録されていません';

  @override
  String get barcodeTryAgain => 'もう一度試す';

  @override
  String get barcodeAddToJournal => '日記に追加';

  @override
  String get barcodeNutritionPer100g => '100gあたりの栄養成分';

  @override
  String get barcodeServingSize => '1食分の量';

  @override
  String get barcodeNoNutrition => '栄養情報がありません';

  @override
  String get barcodeProductAdded => '商品が正常に追加されました！';

  @override
  String get barcodeServings => '人前';

  @override
  String get labelScanTitle => 'ラベルをスキャン';

  @override
  String get labelScanDesc => '栄養成分表示の写真を撮影してください';

  @override
  String get labelAnalyzing => '栄養成分表示を読み取り中...';

  @override
  String get fridgeScanTitle => '冷蔵庫をスキャン';

  @override
  String get fridgeScanDesc => '冷蔵庫の中身を撮影してください';

  @override
  String get fridgeAnalyzing => '冷蔵庫の中身を分析中...';

  @override
  String get fridgeIdentifying => '食材を識別中...';

  @override
  String get fridgeFindingRecipes => 'レシピを検索中...';

  @override
  String get fridgeIngredientsFound => '見つかった食材';

  @override
  String get fridgeSuggestedRecipes => 'おすすめレシピ';

  @override
  String get fridgeNoRecipesFound => '該当するレシピが見つかりません';

  @override
  String get fridgeCookThis => 'これを作る';

  @override
  String fridgeServings(int count) {
    return '$count人前';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count分';
  }

  @override
  String get languageSelectionTitle => '言語を選択';

  @override
  String get languageSelectionContinue => '続ける';

  @override
  String get recipeCatBreakfast => '朝食';

  @override
  String get recipeCatLunch => '昼食';

  @override
  String get recipeCatDinner => '夕食';

  @override
  String get recipeCatSnack => 'おやつ';

  @override
  String get recipeByAuthor => '著者';

  @override
  String get recipeDetailError => 'エラー';

  @override
  String get recipeTitle_local_1 => '野菜オムレツ';

  @override
  String get recipeCat_local_1 => '朝食';

  @override
  String get recipeIng_local_1_0 => '卵';

  @override
  String get recipeIngQty_local_1_0 => '3個';

  @override
  String get recipeIng_local_1_1 => '赤パプリカ';

  @override
  String get recipeIngQty_local_1_1 => '½個';

  @override
  String get recipeIng_local_1_2 => 'ミニトマト';

  @override
  String get recipeIngQty_local_1_2 => '5個';

  @override
  String get recipeIng_local_1_3 => '青ねぎ';

  @override
  String get recipeIngQty_local_1_3 => '2本';

  @override
  String get recipeIng_local_1_4 => 'フェタチーズ';

  @override
  String get recipeIngQty_local_1_4 => '30g';

  @override
  String get recipeIng_local_1_5 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_1_5 => '大さじ1';

  @override
  String get recipeIng_local_1_6 => '塩こしょう';

  @override
  String get recipeIngQty_local_1_6 => 'お好みで';

  @override
  String get recipeStep_local_1_0 => 'ボウルに卵を割り入れ、塩こしょうを加えて溶きほぐす。';

  @override
  String get recipeStep_local_1_1 => 'パプリカとミニトマトを小さな角切りに、青ねぎを薄い小口切りにする。';

  @override
  String get recipeStep_local_1_2 => 'フッ素加工のフライパンにオリーブオイルを中火で熱する。';

  @override
  String get recipeStep_local_1_3 => '溶き卵を流し入れ、1-2分固まるまで待つ。';

  @override
  String get recipeStep_local_1_4 => '野菜と砕いたフェタチーズを加え、オムレツを折りたたみ、さらに2分焼く。';

  @override
  String get recipeTitle_local_2 => 'グリルチキン';

  @override
  String get recipeCat_local_2 => '昼食';

  @override
  String get recipeIng_local_2_0 => '鶏むね肉';

  @override
  String get recipeIngQty_local_2_0 => '200g';

  @override
  String get recipeIng_local_2_1 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_2_1 => '大さじ1';

  @override
  String get recipeIng_local_2_2 => 'にんにく';

  @override
  String get recipeIngQty_local_2_2 => '2片';

  @override
  String get recipeIng_local_2_3 => 'レモン';

  @override
  String get recipeIngQty_local_2_3 => '½個';

  @override
  String get recipeIng_local_2_4 => '乾燥オレガノ';

  @override
  String get recipeIngQty_local_2_4 => '小さじ1';

  @override
  String get recipeIng_local_2_5 => '塩こしょう';

  @override
  String get recipeIngQty_local_2_5 => 'お好みで';

  @override
  String get recipeIng_local_2_6 => 'ミックスサラダ';

  @override
  String get recipeIngQty_local_2_6 => '添え用';

  @override
  String get recipeStep_local_2_0 =>
      '鶏むね肉をオリーブオイル、すりおろしにんにく、レモン汁、オレガノ、塩こしょうで10分マリネする。';

  @override
  String get recipeStep_local_2_1 => 'グリルまたはグリルパンを強火で予熱する。';

  @override
  String get recipeStep_local_2_2 => '片面5-6分ずつ、きれいな焼き目がつくまで焼く。';

  @override
  String get recipeStep_local_2_3 => '切る前に3分休ませる。';

  @override
  String get recipeStep_local_2_4 => 'ミックスサラダの上にスライスして盛り付け、レモンを添える。';

  @override
  String get recipeTitle_local_3 => 'オーバーナイトオーツ';

  @override
  String get recipeCat_local_3 => '朝食';

  @override
  String get recipeIng_local_3_0 => 'オートミール';

  @override
  String get recipeIngQty_local_3_0 => '60g';

  @override
  String get recipeIng_local_3_1 => 'アーモンドミルク';

  @override
  String get recipeIngQty_local_3_1 => '150ml';

  @override
  String get recipeIng_local_3_2 => 'ギリシャヨーグルト';

  @override
  String get recipeIngQty_local_3_2 => '50g';

  @override
  String get recipeIng_local_3_3 => 'チアシード';

  @override
  String get recipeIngQty_local_3_3 => '大さじ1';

  @override
  String get recipeIng_local_3_4 => 'はちみつ';

  @override
  String get recipeIngQty_local_3_4 => '小さじ1';

  @override
  String get recipeIng_local_3_5 => 'ミックスベリー';

  @override
  String get recipeIngQty_local_3_5 => '50g';

  @override
  String get recipeIng_local_3_6 => 'バナナ';

  @override
  String get recipeIngQty_local_3_6 => '½本';

  @override
  String get recipeStep_local_3_0 => '瓶にオートミール、アーモンドミルク、ヨーグルト、チアシードを入れて混ぜる。';

  @override
  String get recipeStep_local_3_1 => 'はちみつを加えてよく混ぜる。';

  @override
  String get recipeStep_local_3_2 => '蓋をして冷蔵庫で一晩（最低6時間）冷やす。';

  @override
  String get recipeStep_local_3_3 => '朝、バナナのスライスとミックスベリーをのせる。';

  @override
  String get recipeTitle_local_4 => 'スムージーボウル';

  @override
  String get recipeCat_local_4 => '朝食';

  @override
  String get recipeIng_local_4_0 => '冷凍バナナ';

  @override
  String get recipeIngQty_local_4_0 => '1本';

  @override
  String get recipeIng_local_4_1 => '冷凍ミックスベリー';

  @override
  String get recipeIngQty_local_4_1 => '100g';

  @override
  String get recipeIng_local_4_2 => 'ココナッツミルク';

  @override
  String get recipeIngQty_local_4_2 => '80ml';

  @override
  String get recipeIng_local_4_3 => 'グラノーラ';

  @override
  String get recipeIngQty_local_4_3 => '30g';

  @override
  String get recipeIng_local_4_4 => '亜麻仁';

  @override
  String get recipeIngQty_local_4_4 => '小さじ1';

  @override
  String get recipeIng_local_4_5 => 'キウイ';

  @override
  String get recipeIngQty_local_4_5 => '½個';

  @override
  String get recipeStep_local_4_0 => '冷凍バナナ、ベリー、ココナッツミルクを濃厚でクリーミーになるまでブレンドする。';

  @override
  String get recipeStep_local_4_1 => 'ボウルに注ぐ。';

  @override
  String get recipeStep_local_4_2 => 'グラノーラ、キウイのスライス、亜麻仁をトッピングする。';

  @override
  String get recipeTitle_local_5 => 'アボカドトースト';

  @override
  String get recipeCat_local_5 => '朝食';

  @override
  String get recipeIng_local_5_0 => '全粒粉パン';

  @override
  String get recipeIngQty_local_5_0 => '2枚';

  @override
  String get recipeIng_local_5_1 => '熟したアボカド';

  @override
  String get recipeIngQty_local_5_1 => '1個';

  @override
  String get recipeIng_local_5_2 => 'レモン';

  @override
  String get recipeIngQty_local_5_2 => '数滴';

  @override
  String get recipeIng_local_5_3 => 'ミニトマト';

  @override
  String get recipeIngQty_local_5_3 => '4個';

  @override
  String get recipeIng_local_5_4 => 'チリフレーク';

  @override
  String get recipeIngQty_local_5_4 => 'お好みで';

  @override
  String get recipeIng_local_5_5 => '海塩';

  @override
  String get recipeIngQty_local_5_5 => 'ひとつまみ';

  @override
  String get recipeStep_local_5_0 => '全粒粉パンをカリッとするまでトーストする。';

  @override
  String get recipeStep_local_5_1 => 'アボカドの皮をむいてフォークで潰し、レモン汁と塩を加える。';

  @override
  String get recipeStep_local_5_2 => 'トーストにアボカドペーストを塗る。';

  @override
  String get recipeStep_local_5_3 => '半分に切ったミニトマトとチリフレークをのせる。';

  @override
  String get recipeTitle_local_6 => 'ギリシャサラダ';

  @override
  String get recipeCat_local_6 => '昼食';

  @override
  String get recipeIng_local_6_0 => 'きゅうり';

  @override
  String get recipeIngQty_local_6_0 => '1本';

  @override
  String get recipeIng_local_6_1 => 'トマト';

  @override
  String get recipeIngQty_local_6_1 => '2個';

  @override
  String get recipeIng_local_6_2 => '緑ピーマン';

  @override
  String get recipeIngQty_local_6_2 => '1個';

  @override
  String get recipeIng_local_6_3 => '赤玉ねぎ';

  @override
  String get recipeIngQty_local_6_3 => '½個';

  @override
  String get recipeIng_local_6_4 => 'カラマタオリーブ';

  @override
  String get recipeIngQty_local_6_4 => '50g';

  @override
  String get recipeIng_local_6_5 => 'フェタチーズ';

  @override
  String get recipeIngQty_local_6_5 => '80g';

  @override
  String get recipeIng_local_6_6 => 'エクストラバージンオリーブオイル';

  @override
  String get recipeIngQty_local_6_6 => '大さじ2';

  @override
  String get recipeIng_local_6_7 => '乾燥オレガノ';

  @override
  String get recipeIngQty_local_6_7 => '小さじ½';

  @override
  String get recipeStep_local_6_0 => 'きゅうり、トマト、ピーマンを大きめに切る。';

  @override
  String get recipeStep_local_6_1 => '赤玉ねぎを薄い半月切りにする。';

  @override
  String get recipeStep_local_6_2 => '大きなボウルで野菜を合わせ、オリーブを加える。';

  @override
  String get recipeStep_local_6_3 => 'フェタチーズをのせる（丸ごとまたは砕いて）。';

  @override
  String get recipeStep_local_6_4 => 'オリーブオイルをかけ、オレガノをふりかける。';

  @override
  String get recipeTitle_local_7 => 'ツナパスタ';

  @override
  String get recipeCat_local_7 => '夕食';

  @override
  String get recipeIng_local_7_0 => '全粒粉ペンネ';

  @override
  String get recipeIngQty_local_7_0 => '100g';

  @override
  String get recipeIng_local_7_1 => 'ツナ水煮缶';

  @override
  String get recipeIngQty_local_7_1 => '1缶';

  @override
  String get recipeIng_local_7_2 => 'ミニトマト';

  @override
  String get recipeIngQty_local_7_2 => '8個';

  @override
  String get recipeIng_local_7_3 => 'にんにく';

  @override
  String get recipeIngQty_local_7_3 => '2片';

  @override
  String get recipeIng_local_7_4 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_7_4 => '大さじ1';

  @override
  String get recipeIng_local_7_5 => 'フレッシュバジル';

  @override
  String get recipeIngQty_local_7_5 => '数枚';

  @override
  String get recipeIng_local_7_6 => 'パルメザンチーズ';

  @override
  String get recipeIngQty_local_7_6 => '15g';

  @override
  String get recipeStep_local_7_0 => 'パッケージの指示に従ってパスタを茹でる。';

  @override
  String get recipeStep_local_7_1 => '湯切りし、茹で汁50mlを取っておく。';

  @override
  String get recipeStep_local_7_2 => '大きなフライパンでにんにくをオリーブオイルで30秒炒める。';

  @override
  String get recipeStep_local_7_3 => '半分に切ったミニトマトを加え3-4分炒める。';

  @override
  String get recipeStep_local_7_4 => '水気を切ったツナと茹でたパスタ、少量の茹で汁を加える。';

  @override
  String get recipeTitle_local_8 => 'クリーミートマトスープ';

  @override
  String get recipeCat_local_8 => '昼食';

  @override
  String get recipeIng_local_8_0 => 'ローストトマト缶';

  @override
  String get recipeIngQty_local_8_0 => '400g';

  @override
  String get recipeIng_local_8_1 => '玉ねぎ';

  @override
  String get recipeIngQty_local_8_1 => '1個';

  @override
  String get recipeIng_local_8_2 => 'にんにく';

  @override
  String get recipeIngQty_local_8_2 => '3片';

  @override
  String get recipeIng_local_8_3 => '野菜ブイヨン';

  @override
  String get recipeIngQty_local_8_3 => '200ml';

  @override
  String get recipeIng_local_8_4 => '生クリーム';

  @override
  String get recipeIngQty_local_8_4 => '50ml';

  @override
  String get recipeIng_local_8_5 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_8_5 => '大さじ1';

  @override
  String get recipeIng_local_8_6 => '乾燥バジル';

  @override
  String get recipeIngQty_local_8_6 => '小さじ1';

  @override
  String get recipeIng_local_8_7 => '塩こしょう';

  @override
  String get recipeIngQty_local_8_7 => 'お好みで';

  @override
  String get recipeStep_local_8_0 => 'みじん切りにした玉ねぎとにんにくをオリーブオイルで3-4分炒める。';

  @override
  String get recipeStep_local_8_1 => 'トマト缶、ブイヨン、バジルを加え、15分煮込む。';

  @override
  String get recipeStep_local_8_2 => 'ハンドブレンダーでなめらかになるまで攪拌する。';

  @override
  String get recipeStep_local_8_3 => '生クリームを加えて混ぜ、塩こしょうで味を調える。';

  @override
  String get recipeStep_local_8_4 => 'クリームをかけ、クルトンを添えて温かいうちに盛り付ける。';

  @override
  String get recipeTitle_local_9 => 'グリルサーモン';

  @override
  String get recipeCat_local_9 => '夕食';

  @override
  String get recipeIng_local_9_0 => 'サーモンフィレ';

  @override
  String get recipeIngQty_local_9_0 => '180g';

  @override
  String get recipeIng_local_9_1 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_9_1 => '大さじ1';

  @override
  String get recipeIng_local_9_2 => 'レモン';

  @override
  String get recipeIngQty_local_9_2 => '1個';

  @override
  String get recipeIng_local_9_3 => 'フレッシュディル';

  @override
  String get recipeIngQty_local_9_3 => '大さじ2';

  @override
  String get recipeIng_local_9_4 => 'アスパラガス';

  @override
  String get recipeIngQty_local_9_4 => '100g';

  @override
  String get recipeIng_local_9_5 => '塩こしょう';

  @override
  String get recipeIngQty_local_9_5 => 'お好みで';

  @override
  String get recipeStep_local_9_0 => 'サーモンフィレに塩、こしょう、レモン汁で下味をつける。';

  @override
  String get recipeStep_local_9_1 => 'グリルを強火で予熱する。';

  @override
  String get recipeStep_local_9_2 => 'サーモンにオリーブオイルを塗る。';

  @override
  String get recipeStep_local_9_3 => '皮目を下にして4分グリルし、裏返してさらに3分焼く。';

  @override
  String get recipeStep_local_9_4 => '同時にオイルを塗ったアスパラガスを3-4分グリルする。';

  @override
  String get recipeTitle_local_10 => 'シーザーサラダ';

  @override
  String get recipeCat_local_10 => '昼食';

  @override
  String get recipeIng_local_10_0 => 'ロメインレタス';

  @override
  String get recipeIngQty_local_10_0 => '1株（大）';

  @override
  String get recipeIng_local_10_1 => 'グリルチキン';

  @override
  String get recipeIngQty_local_10_1 => '120g';

  @override
  String get recipeIng_local_10_2 => 'パルメザンチーズ';

  @override
  String get recipeIngQty_local_10_2 => '30g';

  @override
  String get recipeIng_local_10_3 => 'クルトン';

  @override
  String get recipeIngQty_local_10_3 => '30g';

  @override
  String get recipeIng_local_10_4 => 'シーザードレッシング';

  @override
  String get recipeIngQty_local_10_4 => '大さじ2';

  @override
  String get recipeIng_local_10_5 => 'レモン';

  @override
  String get recipeIngQty_local_10_5 => '数滴';

  @override
  String get recipeStep_local_10_0 => 'ロメインレタスを洗って大きくちぎる。';

  @override
  String get recipeStep_local_10_1 => '調理済みの鶏むね肉を薄切りにする。';

  @override
  String get recipeStep_local_10_2 => 'レタスにシーザードレッシングをかけて和える。';

  @override
  String get recipeStep_local_10_3 => 'チキン、クルトン、すりおろしたパルメザンをのせる。';

  @override
  String get recipeStep_local_10_4 => 'レモンを数滴かけてすぐに盛り付ける。';

  @override
  String get recipeTitle_local_11 => 'チーズポレンタ';

  @override
  String get recipeCat_local_11 => '夕食';

  @override
  String get recipeIng_local_11_0 => 'コーンミール';

  @override
  String get recipeIngQty_local_11_0 => '100g';

  @override
  String get recipeIng_local_11_1 => '水';

  @override
  String get recipeIngQty_local_11_1 => '400ml';

  @override
  String get recipeIng_local_11_2 => 'テレメアチーズ';

  @override
  String get recipeIngQty_local_11_2 => '80g';

  @override
  String get recipeIng_local_11_3 => 'サワークリーム';

  @override
  String get recipeIngQty_local_11_3 => '50g';

  @override
  String get recipeIng_local_11_4 => 'バター';

  @override
  String get recipeIngQty_local_11_4 => '15g';

  @override
  String get recipeIng_local_11_5 => '塩';

  @override
  String get recipeIngQty_local_11_5 => '小さじ½';

  @override
  String get recipeStep_local_11_0 => '鍋に塩を加えた水を沸騰させる。';

  @override
  String get recipeStep_local_11_1 => '沸いたらコーンミールを少しずつ加え、絶えず混ぜる。';

  @override
  String get recipeStep_local_11_2 => '弱火で20分、時々混ぜながら煮る。';

  @override
  String get recipeStep_local_11_3 => '熱いうちに砕いたテレメアチーズ、サワークリーム、バターをのせて盛り付ける。';

  @override
  String get recipeTitle_local_12 => 'ブッダボウル';

  @override
  String get recipeCat_local_12 => '昼食';

  @override
  String get recipeIng_local_12_0 => '玄米';

  @override
  String get recipeIngQty_local_12_0 => '80g（乾燥）';

  @override
  String get recipeIng_local_12_1 => 'ひよこ豆缶';

  @override
  String get recipeIngQty_local_12_1 => '100g';

  @override
  String get recipeIng_local_12_2 => 'アボカド';

  @override
  String get recipeIngQty_local_12_2 => '½個';

  @override
  String get recipeIng_local_12_3 => '枝豆';

  @override
  String get recipeIngQty_local_12_3 => '50g';

  @override
  String get recipeIng_local_12_4 => 'にんじん';

  @override
  String get recipeIngQty_local_12_4 => '1本';

  @override
  String get recipeIng_local_12_5 => '紫キャベツ';

  @override
  String get recipeIngQty_local_12_5 => '50g';

  @override
  String get recipeIng_local_12_6 => 'タヒニソース';

  @override
  String get recipeIngQty_local_12_6 => '大さじ2';

  @override
  String get recipeIng_local_12_7 => 'ごま';

  @override
  String get recipeIngQty_local_12_7 => '小さじ1';

  @override
  String get recipeStep_local_12_0 => 'パッケージの指示に従って玄米を炊く。';

  @override
  String get recipeStep_local_12_1 => 'にんじんをすりおろし、紫キャベツを千切りにする。';

  @override
  String get recipeStep_local_12_2 => 'アボカドをスライスする。';

  @override
  String get recipeStep_local_12_3 => 'ひよこ豆をパプリカパウダーと塩少々で3分加熱する。';

  @override
  String get recipeStep_local_12_4 => 'ボウルに盛り付ける：玄米、ひよこ豆、アボカド、枝豆、にんじん、紫キャベツ。';

  @override
  String get recipeTitle_local_13 => 'プロテインパンケーキ';

  @override
  String get recipeCat_local_13 => '朝食';

  @override
  String get recipeIng_local_13_0 => '熟したバナナ';

  @override
  String get recipeIngQty_local_13_0 => '1本';

  @override
  String get recipeIng_local_13_1 => '卵';

  @override
  String get recipeIngQty_local_13_1 => '2個';

  @override
  String get recipeIng_local_13_2 => 'バニラホエイプロテイン';

  @override
  String get recipeIngQty_local_13_2 => '30g';

  @override
  String get recipeIng_local_13_3 => 'オートミール';

  @override
  String get recipeIngQty_local_13_3 => '30g';

  @override
  String get recipeIng_local_13_4 => '重曹';

  @override
  String get recipeIngQty_local_13_4 => 'ひとつまみ';

  @override
  String get recipeIng_local_13_5 => 'ミックスベリー';

  @override
  String get recipeIngQty_local_13_5 => 'トッピング用';

  @override
  String get recipeIng_local_13_6 => 'メープルシロップ';

  @override
  String get recipeIngQty_local_13_6 => '小さじ1';

  @override
  String get recipeStep_local_13_0 =>
      'バナナ、卵、プロテイン、オートミール、重曹をなめらかな生地になるまでブレンドする。';

  @override
  String get recipeStep_local_13_1 => 'フッ素加工のフライパンを中弱火で熱する。';

  @override
  String get recipeStep_local_13_2 => 'パンケーキ1枚につき大さじ2の生地を流し入れる。';

  @override
  String get recipeStep_local_13_3 => '片面2分（泡が出てくるまで）焼き、裏返して1分焼く。';

  @override
  String get recipeStep_local_13_4 => '重ねて盛り付け、ミックスベリーとメープルシロップを添える。';

  @override
  String get recipeTitle_local_14 => 'チキンラップ';

  @override
  String get recipeCat_local_14 => '昼食';

  @override
  String get recipeIng_local_14_0 => '全粒粉トルティーヤ';

  @override
  String get recipeIngQty_local_14_0 => '1枚（大）';

  @override
  String get recipeIng_local_14_1 => '調理済み鶏むね肉';

  @override
  String get recipeIngQty_local_14_1 => '120g';

  @override
  String get recipeIng_local_14_2 => 'アイスバーグレタス';

  @override
  String get recipeIngQty_local_14_2 => '2枚';

  @override
  String get recipeIng_local_14_3 => 'トマト';

  @override
  String get recipeIngQty_local_14_3 => '½個';

  @override
  String get recipeIng_local_14_4 => 'ギリシャヨーグルト';

  @override
  String get recipeIngQty_local_14_4 => '大さじ2';

  @override
  String get recipeIng_local_14_5 => 'ディジョンマスタード';

  @override
  String get recipeIngQty_local_14_5 => '小さじ1';

  @override
  String get recipeIng_local_14_6 => 'スイートコーン';

  @override
  String get recipeIngQty_local_14_6 => '30g';

  @override
  String get recipeStep_local_14_0 => 'ヨーグルトとマスタードを混ぜてドレッシングを作る。';

  @override
  String get recipeStep_local_14_1 => 'トルティーヤにドレッシングを塗る。';

  @override
  String get recipeStep_local_14_2 => 'ちぎったレタス、スライスしたチキン、トマト、コーンを加える。';

  @override
  String get recipeStep_local_14_3 => '端を折り込みながらトルティーヤをきつく巻く。';

  @override
  String get recipeStep_local_14_4 => '斜めに半分に切って盛り付ける。';

  @override
  String get recipeTitle_local_15 => 'キヌアボウル';

  @override
  String get recipeCat_local_15 => '夕食';

  @override
  String get recipeIng_local_15_0 => 'キヌア';

  @override
  String get recipeIngQty_local_15_0 => '80g（乾燥）';

  @override
  String get recipeIng_local_15_1 => 'さつまいも';

  @override
  String get recipeIngQty_local_15_1 => '1個（中）';

  @override
  String get recipeIng_local_15_2 => 'フレッシュほうれん草';

  @override
  String get recipeIngQty_local_15_2 => '50g';

  @override
  String get recipeIng_local_15_3 => 'ひよこ豆缶';

  @override
  String get recipeIngQty_local_15_3 => '80g';

  @override
  String get recipeIng_local_15_4 => 'ドライトマト';

  @override
  String get recipeIngQty_local_15_4 => '30g';

  @override
  String get recipeIng_local_15_5 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_15_5 => '大さじ1';

  @override
  String get recipeIng_local_15_6 => 'レモン';

  @override
  String get recipeIngQty_local_15_6 => '½個';

  @override
  String get recipeIng_local_15_7 => 'かぼちゃの種';

  @override
  String get recipeIngQty_local_15_7 => '大さじ1';

  @override
  String get recipeStep_local_15_0 => 'パッケージの指示に従ってキヌアを茹でる（通常、倍量の水で15分）。';

  @override
  String get recipeStep_local_15_1 => 'さつまいもを角切りにし、少量のオイルで200°Cで15分ローストする。';

  @override
  String get recipeStep_local_15_2 => 'ひよこ豆をパプリカパウダー少々で温める。';

  @override
  String get recipeStep_local_15_3 => 'ボウルに盛り付ける：キヌア、さつまいも、ほうれん草、ひよこ豆、ドライトマト。';

  @override
  String get recipeStep_local_15_4 => 'オリーブオイルとレモン汁をかけ、かぼちゃの種をふりかける。';

  @override
  String get profileBmi => 'BMI';

  @override
  String get profileBmiSubtitle => 'ボディマス指数';

  @override
  String get profileBmiUnderweight => '低体重';

  @override
  String get profileBmiNormal => '標準';

  @override
  String get profileBmiOverweight => '過体重';

  @override
  String get profileBmiObese => '肥満';

  @override
  String get homeLongevityScore => '長寿スコア';

  @override
  String homeBiologicalAge(int age) {
    return 'あなたの体は$age歳です';
  }

  @override
  String get homeLongevityMotivationHigh => '素晴らしい！この調子で！';

  @override
  String get homeLongevityMotivationMedium => '良い進歩です、続けましょう！';

  @override
  String get homeLongevityMotivationLow => '一歩一歩が大切です！';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'あなたは人生に$years年を加えています';
  }

  @override
  String homeStreakDays(int count) {
    return '$count日';
  }

  @override
  String get profileBadge200Meals => '200食達成';

  @override
  String get profileBadge365Days => '365日達成';

  @override
  String get profileBadgeHealthyBmi => '健康的なBMI';

  @override
  String get wellnessAiGuidance => 'パーソナルガイダンス';

  @override
  String get aiGuidanceLowCalories => '今日は十分に食べていません。体にエネルギーを与えることを忘れずに！';

  @override
  String get aiGuidanceHighCalories => '少し目標を超えました。明日はまた新しい日です！';

  @override
  String get aiGuidanceGoodCalories => '素晴らしい！今日のカロリーは順調です。';

  @override
  String aiGuidanceStreak(int count) {
    return '$count日連続！あなたの習慣が長寿を築いています。';
  }

  @override
  String get aiGuidanceExerciseDone => 'すべてのエクササイズ完了！長寿スコアが上昇中です。';

  @override
  String get aiGuidanceExerciseReminder => '今日まだやるべきエクササイズがあります。一つ一つの動きが大切です！';

  @override
  String get aiGuidanceHydration => '水分を忘れずに！水分補給はエネルギーの鍵です。';

  @override
  String get aiGuidanceWalk => '食後15分の散歩で血糖値が30%下がります。';

  @override
  String get authEmailLabel => 'メール';

  @override
  String get authPasswordLabel => 'パスワード';

  @override
  String get languageSelectionSubtitle => '後で設定から変更できます';

  @override
  String get offlineBanner => 'インターネット接続なし';

  @override
  String get onboardingDietaryTitle => '食事の好みは？';

  @override
  String get onboardingDietarySubtitle => 'レシピとアドバイスをカスタマイズします';

  @override
  String get onboardingDietaryNone => '制限なし';

  @override
  String get onboardingDietaryVegetarian => 'ベジタリアン';

  @override
  String get onboardingDietaryVegan => 'ヴィーガン';

  @override
  String get onboardingDietaryPescatarian => 'ペスカタリアン';

  @override
  String get onboardingDietaryKeto => 'ケト';

  @override
  String get onboardingDietaryPaleo => 'パレオ';

  @override
  String get onboardingWaterTitle => '1日の水分目標';

  @override
  String get onboardingWaterSubtitle => '1日何杯の水を飲みますか？';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count 杯';
  }

  @override
  String get onboardingMealsTitle => '1日の食事回数';

  @override
  String get onboardingMealsSubtitle => '普段何回食事をしますか？';

  @override
  String onboardingMealsCount(int count) {
    return '$count 食';
  }

  @override
  String get onboardingNotifTitle => '続けましょう';

  @override
  String get onboardingNotifSubtitle => '食事、水分、運動の優しいリマインダーを受け取る';

  @override
  String get onboardingNotifEnable => '通知を有効にする';

  @override
  String get onboardingNotifSkip => '後で';

  @override
  String get recipeTitle_local_16 => 'サルマーレ（ロールキャベツ）';

  @override
  String get recipeCat_local_16 => '夕食';

  @override
  String get recipeIng_local_16_0 => '酸っぱいキャベツの葉';

  @override
  String get recipeIngQty_local_16_0 => '8枚';

  @override
  String get recipeIng_local_16_1 => '合い挽き肉';

  @override
  String get recipeIngQty_local_16_1 => '400g';

  @override
  String get recipeIng_local_16_2 => '米';

  @override
  String get recipeIngQty_local_16_2 => '80g';

  @override
  String get recipeIng_local_16_3 => '玉ねぎ';

  @override
  String get recipeIngQty_local_16_3 => '1個';

  @override
  String get recipeIng_local_16_4 => 'トマトペースト';

  @override
  String get recipeIngQty_local_16_4 => '大さじ2';

  @override
  String get recipeIng_local_16_5 => 'サワークリーム';

  @override
  String get recipeIngQty_local_16_5 => '100g';

  @override
  String get recipeIng_local_16_6 => '塩こしょう';

  @override
  String get recipeIngQty_local_16_6 => 'お好みで';

  @override
  String get recipeStep_local_16_0 => '挽き肉に炊いた米、みじん切りの玉ねぎ、塩こしょうを混ぜて中身を作る。';

  @override
  String get recipeStep_local_16_1 => 'キャベツの葉1枚にスプーン1杯の中身をのせ、端を折り込みながらきつく巻く。';

  @override
  String get recipeStep_local_16_2 => '厚手の鍋にロールを重ねて並べ、層の間に水で溶いたトマトペーストを加える。';

  @override
  String get recipeStep_local_16_3 => '蓋をして弱火で2時間煮込み、途中で水分量を確認する。';

  @override
  String get recipeStep_local_16_4 => 'サワークリームをのせて熱いうちに盛り付ける。';

  @override
  String get recipeTitle_local_17 => 'チョルバ・デ・ブルタ（トライプスープ）';

  @override
  String get recipeCat_local_17 => '昼食';

  @override
  String get recipeIng_local_17_0 => '牛ハチノス';

  @override
  String get recipeIngQty_local_17_0 => '500g';

  @override
  String get recipeIng_local_17_1 => '玉ねぎ';

  @override
  String get recipeIngQty_local_17_1 => '1個';

  @override
  String get recipeIng_local_17_2 => 'にんじん';

  @override
  String get recipeIngQty_local_17_2 => '1本';

  @override
  String get recipeIng_local_17_3 => 'にんにく';

  @override
  String get recipeIngQty_local_17_3 => '4片';

  @override
  String get recipeIng_local_17_4 => 'サワークリーム';

  @override
  String get recipeIngQty_local_17_4 => '200g';

  @override
  String get recipeIng_local_17_5 => '卵黄';

  @override
  String get recipeIngQty_local_17_5 => '2個';

  @override
  String get recipeIng_local_17_6 => '酢';

  @override
  String get recipeIngQty_local_17_6 => '大さじ2';

  @override
  String get recipeIng_local_17_7 => '唐辛子';

  @override
  String get recipeIngQty_local_17_7 => 'お好みで';

  @override
  String get recipeStep_local_17_0 => '下処理したハチノスを塩水で2-3時間柔らかくなるまで茹でる。';

  @override
  String get recipeStep_local_17_1 => '茹でたハチノスを細切りにする。';

  @override
  String get recipeStep_local_17_2 => '角切りの玉ねぎとすりおろしたにんじんを炒め、ハチノスのスープに加える。';

  @override
  String get recipeStep_local_17_3 => '15分煮込み、ハチノスの細切りを加える。';

  @override
  String get recipeStep_local_17_4 =>
      '卵黄、サワークリーム、酢を混ぜ、熱いスープで少しずつ温度を合わせてからスープに加える。';

  @override
  String get recipeStep_local_17_5 => '熱いうちに盛り付け、唐辛子と追加の酢を添える。';

  @override
  String get recipeTitle_local_18 => 'アルデイ・ウンプルツィ（肉詰めパプリカ）';

  @override
  String get recipeCat_local_18 => '夕食';

  @override
  String get recipeIng_local_18_0 => 'パプリカ';

  @override
  String get recipeIngQty_local_18_0 => '4個';

  @override
  String get recipeIng_local_18_1 => '豚牛合い挽き肉';

  @override
  String get recipeIngQty_local_18_1 => '300g';

  @override
  String get recipeIng_local_18_2 => '米';

  @override
  String get recipeIngQty_local_18_2 => '60g';

  @override
  String get recipeIng_local_18_3 => '玉ねぎ';

  @override
  String get recipeIngQty_local_18_3 => '1個';

  @override
  String get recipeIng_local_18_4 => 'トマト缶';

  @override
  String get recipeIngQty_local_18_4 => '400g';

  @override
  String get recipeIng_local_18_5 => 'サワークリーム';

  @override
  String get recipeIngQty_local_18_5 => '100g';

  @override
  String get recipeIng_local_18_6 => 'フレッシュパセリ';

  @override
  String get recipeIngQty_local_18_6 => 'ひとつかみ';

  @override
  String get recipeStep_local_18_0 => 'パプリカの種とワタを取り除いてくり抜く。';

  @override
  String get recipeStep_local_18_1 => '挽き肉に炊いた米、みじん切りの玉ねぎ、刻んだパセリ、塩こしょうを混ぜる。';

  @override
  String get recipeStep_local_18_2 => '各パプリカに詰め物を詰め、鍋に立てて並べる。';

  @override
  String get recipeStep_local_18_3 => 'トマト缶をかけ、半分が浸かるまで水を加え、45分煮込む。';

  @override
  String get recipeStep_local_18_4 => 'サワークリームをのせて盛り付ける。';

  @override
  String get recipeTitle_local_19 => 'エナジーボール';

  @override
  String get recipeCat_local_19 => 'おやつ';

  @override
  String get recipeIng_local_19_0 => 'オートミール';

  @override
  String get recipeIngQty_local_19_0 => '100g';

  @override
  String get recipeIng_local_19_1 => 'ピーナッツバター';

  @override
  String get recipeIngQty_local_19_1 => '60g';

  @override
  String get recipeIng_local_19_2 => 'はちみつ';

  @override
  String get recipeIngQty_local_19_2 => '30g';

  @override
  String get recipeIng_local_19_3 => 'ダークチョコチップ';

  @override
  String get recipeIngQty_local_19_3 => '30g';

  @override
  String get recipeIng_local_19_4 => 'チアシード';

  @override
  String get recipeIngQty_local_19_4 => '大さじ1';

  @override
  String get recipeIng_local_19_5 => 'ココナッツフレーク';

  @override
  String get recipeIngQty_local_19_5 => 'まぶし用';

  @override
  String get recipeStep_local_19_0 =>
      'ボウルにオートミール、ピーナッツバター、はちみつ、チョコチップ、チアシードを混ぜる。';

  @override
  String get recipeStep_local_19_1 => '固まるまで15分冷蔵庫で冷やす。';

  @override
  String get recipeStep_local_19_2 => '濡れた手で一口サイズに丸める。';

  @override
  String get recipeStep_local_19_3 => 'ココナッツフレークをまぶし、30分以上冷蔵庫で冷やす。';

  @override
  String get recipeTitle_local_20 => '照り焼きサーモンボウル';

  @override
  String get recipeCat_local_20 => '夕食';

  @override
  String get recipeIng_local_20_0 => 'サーモンフィレ';

  @override
  String get recipeIngQty_local_20_0 => '200g';

  @override
  String get recipeIng_local_20_1 => '醤油';

  @override
  String get recipeIngQty_local_20_1 => '大さじ2';

  @override
  String get recipeIng_local_20_2 => 'はちみつ';

  @override
  String get recipeIngQty_local_20_2 => '大さじ1';

  @override
  String get recipeIng_local_20_3 => 'ごま油';

  @override
  String get recipeIngQty_local_20_3 => '小さじ1';

  @override
  String get recipeIng_local_20_4 => '蒸しブロッコリー';

  @override
  String get recipeIngQty_local_20_4 => '100g';

  @override
  String get recipeIng_local_20_5 => 'ジャスミンライス';

  @override
  String get recipeIngQty_local_20_5 => '100g（乾燥）';

  @override
  String get recipeIng_local_20_6 => 'ごま';

  @override
  String get recipeIngQty_local_20_6 => '小さじ1';

  @override
  String get recipeStep_local_20_0 => '醤油、はちみつ、ごま油を混ぜて照り焼きのたれを作る。';

  @override
  String get recipeStep_local_20_1 => 'サーモンをたれの半量で10分漬ける。';

  @override
  String get recipeStep_local_20_2 => 'パッケージの指示に従ってご飯を炊き、ブロッコリーを蒸す。';

  @override
  String get recipeStep_local_20_3 => 'サーモンをフライパンで片面3-4分ずつ焼き、残りのたれを塗る。';

  @override
  String get recipeStep_local_20_4 => 'ボウルにご飯とブロッコリーを盛り、ごまをふりかけて盛り付ける。';

  @override
  String get recipeTitle_local_21 => 'ガスパチョ';

  @override
  String get recipeCat_local_21 => '昼食';

  @override
  String get recipeIng_local_21_0 => '完熟トマト';

  @override
  String get recipeIngQty_local_21_0 => '500g';

  @override
  String get recipeIng_local_21_1 => 'きゅうり';

  @override
  String get recipeIngQty_local_21_1 => '1本';

  @override
  String get recipeIng_local_21_2 => '赤パプリカ';

  @override
  String get recipeIngQty_local_21_2 => '1個';

  @override
  String get recipeIng_local_21_3 => 'にんにく';

  @override
  String get recipeIngQty_local_21_3 => '1片';

  @override
  String get recipeIng_local_21_4 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_21_4 => '大さじ2';

  @override
  String get recipeIng_local_21_5 => 'シェリービネガー';

  @override
  String get recipeIngQty_local_21_5 => '大さじ1';

  @override
  String get recipeStep_local_21_0 => 'トマト、きゅうり、パプリカを大まかに切る。';

  @override
  String get recipeStep_local_21_1 =>
      'すべての野菜をにんにく、オリーブオイル、ビネガーと一緒になめらかになるまでブレンドする。';

  @override
  String get recipeStep_local_21_2 => '塩こしょうで味を調え、1時間以上冷蔵庫で冷やす。';

  @override
  String get recipeStep_local_21_3 => '冷たいまま盛り付け、オリーブオイルと角切りきゅうりをのせる。';

  @override
  String get recipeTitle_local_22 => 'ターキーの炒め物';

  @override
  String get recipeCat_local_22 => '夕食';

  @override
  String get recipeIng_local_22_0 => '七面鳥むね肉';

  @override
  String get recipeIngQty_local_22_0 => '250g';

  @override
  String get recipeIng_local_22_1 => 'ミックスパプリカ';

  @override
  String get recipeIngQty_local_22_1 => '200g';

  @override
  String get recipeIng_local_22_2 => 'ブロッコリー小房';

  @override
  String get recipeIngQty_local_22_2 => '100g';

  @override
  String get recipeIng_local_22_3 => '醤油';

  @override
  String get recipeIngQty_local_22_3 => '大さじ2';

  @override
  String get recipeIng_local_22_4 => 'しょうが';

  @override
  String get recipeIngQty_local_22_4 => '小さじ1すりおろし';

  @override
  String get recipeIng_local_22_5 => 'にんにく';

  @override
  String get recipeIngQty_local_22_5 => '2片';

  @override
  String get recipeIng_local_22_6 => '玄米';

  @override
  String get recipeIngQty_local_22_6 => '100g（乾燥）';

  @override
  String get recipeStep_local_22_0 => 'パッケージの指示に従って玄米を炊く。';

  @override
  String get recipeStep_local_22_1 => '七面鳥を細切りにし、熱した中華鍋で3-4分炒める。';

  @override
  String get recipeStep_local_22_2 =>
      'スライスしたパプリカ、ブロッコリー、みじん切りのにんにく、すりおろしたしょうがを加え4分炒める。';

  @override
  String get recipeStep_local_22_3 => '醤油を回しかけ、全体に均一にからめる。';

  @override
  String get recipeStep_local_22_4 => '玄米の上に炒め物を盛り付ける。';

  @override
  String get recipeTitle_local_23 => '卵白オムレツ';

  @override
  String get recipeCat_local_23 => '朝食';

  @override
  String get recipeIng_local_23_0 => '卵白';

  @override
  String get recipeIngQty_local_23_0 => '5個分';

  @override
  String get recipeIng_local_23_1 => 'フレッシュほうれん草';

  @override
  String get recipeIngQty_local_23_1 => '30g';

  @override
  String get recipeIng_local_23_2 => 'きのこ';

  @override
  String get recipeIngQty_local_23_2 => '50g';

  @override
  String get recipeIng_local_23_3 => '低脂肪チーズ';

  @override
  String get recipeIngQty_local_23_3 => '20g';

  @override
  String get recipeIng_local_23_4 => 'ミニトマト';

  @override
  String get recipeIngQty_local_23_4 => '4個';

  @override
  String get recipeIng_local_23_5 => '塩こしょう';

  @override
  String get recipeIngQty_local_23_5 => 'お好みで';

  @override
  String get recipeStep_local_23_0 => '卵白に塩こしょうを加え、軽く泡立つまで混ぜる。';

  @override
  String get recipeStep_local_23_1 => 'フッ素加工のフライパンでスライスしたきのことほうれん草を2分炒める。';

  @override
  String get recipeStep_local_23_2 => '卵白を流し入れ、中弱火でほぼ固まるまで焼く。';

  @override
  String get recipeStep_local_23_3 => '半分に切ったミニトマトとチーズを加え、折りたたんですぐに盛り付ける。';

  @override
  String get recipeTitle_local_24 => 'ハーブラムチョップ';

  @override
  String get recipeCat_local_24 => '夕食';

  @override
  String get recipeIng_local_24_0 => 'ラムチョップ';

  @override
  String get recipeIngQty_local_24_0 => '4本';

  @override
  String get recipeIng_local_24_1 => 'フレッシュローズマリー';

  @override
  String get recipeIngQty_local_24_1 => '2枝';

  @override
  String get recipeIng_local_24_2 => 'フレッシュタイム';

  @override
  String get recipeIngQty_local_24_2 => '2枝';

  @override
  String get recipeIng_local_24_3 => 'にんにく';

  @override
  String get recipeIngQty_local_24_3 => '3片';

  @override
  String get recipeIng_local_24_4 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_24_4 => '大さじ2';

  @override
  String get recipeIng_local_24_5 => 'レモン';

  @override
  String get recipeIngQty_local_24_5 => '1個';

  @override
  String get recipeIng_local_24_6 => 'さつまいも';

  @override
  String get recipeIngQty_local_24_6 => '1個（中）';

  @override
  String get recipeIng_local_24_7 => '塩こしょう';

  @override
  String get recipeIngQty_local_24_7 => 'お好みで';

  @override
  String get recipeStep_local_24_0 =>
      'ラムチョップにオリーブオイル、みじん切りのにんにく、刻んだローズマリーとタイム、塩こしょうをすり込む。';

  @override
  String get recipeStep_local_24_1 => '室温で20分マリネする。';

  @override
  String get recipeStep_local_24_2 => 'その間にさつまいもを角切りにし、200°Cで20分ローストする。';

  @override
  String get recipeStep_local_24_3 => '鉄のスキレットを強火で熱し、ラムチョップを片面3分ずつ焼く（ミディアムレア）。';

  @override
  String get recipeStep_local_24_4 => '盛り付ける前に5分休ませる。';

  @override
  String get recipeStep_local_24_5 => 'ローストしたさつまいもを添え、レモンを搾って盛り付ける。';

  @override
  String get recipeTitle_local_25 => 'バナナオーツスムージー';

  @override
  String get recipeCat_local_25 => '朝食';

  @override
  String get recipeIng_local_25_0 => '熟したバナナ';

  @override
  String get recipeIngQty_local_25_0 => '1本';

  @override
  String get recipeIng_local_25_1 => 'オートミール';

  @override
  String get recipeIngQty_local_25_1 => '30g';

  @override
  String get recipeIng_local_25_2 => '牛乳';

  @override
  String get recipeIngQty_local_25_2 => '200ml';

  @override
  String get recipeIng_local_25_3 => 'シナモン';

  @override
  String get recipeIngQty_local_25_3 => '小さじ½';

  @override
  String get recipeIng_local_25_4 => 'はちみつ';

  @override
  String get recipeIngQty_local_25_4 => '小さじ1';

  @override
  String get recipeIng_local_25_5 => '氷';

  @override
  String get recipeIngQty_local_25_5 => '4個';

  @override
  String get recipeStep_local_25_0 => 'バナナ、オートミール、牛乳、シナモン、はちみつをブレンダーに入れる。';

  @override
  String get recipeStep_local_25_1 => '氷を加え、なめらかになるまで45秒間高速でブレンドする。';

  @override
  String get recipeStep_local_25_2 => '背の高いグラスに注ぐ。';

  @override
  String get recipeStep_local_25_3 => 'シナモンをふりかけ、すぐに出す。';

  @override
  String get recipeTitle_local_26 => 'ムサカ（ルーマニア風ムサカ）';

  @override
  String get recipeCat_local_26 => '夕食';

  @override
  String get recipeIng_local_26_0 => 'じゃがいも';

  @override
  String get recipeIngQty_local_26_0 => '500g';

  @override
  String get recipeIng_local_26_1 => '牛ひき肉';

  @override
  String get recipeIngQty_local_26_1 => '300g';

  @override
  String get recipeIng_local_26_2 => '玉ねぎ';

  @override
  String get recipeIngQty_local_26_2 => '1個';

  @override
  String get recipeIng_local_26_3 => '卵';

  @override
  String get recipeIngQty_local_26_3 => '3個';

  @override
  String get recipeIng_local_26_4 => 'サワークリーム';

  @override
  String get recipeIngQty_local_26_4 => '200g';

  @override
  String get recipeIng_local_26_5 => 'トマト缶';

  @override
  String get recipeIngQty_local_26_5 => '200g';

  @override
  String get recipeIng_local_26_6 => 'バター';

  @override
  String get recipeIngQty_local_26_6 => '20g';

  @override
  String get recipeIng_local_26_7 => 'フレッシュディル';

  @override
  String get recipeIngQty_local_26_7 => 'ひとつかみ';

  @override
  String get recipeStep_local_26_0 => 'じゃがいもの皮をむいて薄切りにし、5分下茹でする。';

  @override
  String get recipeStep_local_26_1 => '牛ひき肉を角切りの玉ねぎと炒め、トマト缶を加え、味付けして10分煮込む。';

  @override
  String get recipeStep_local_26_2 => 'バターを塗った耐熱皿に、じゃがいもとミートソースを交互に重ねる。';

  @override
  String get recipeStep_local_26_3 => '卵とサワークリームを混ぜ、一番上の層にかける。';

  @override
  String get recipeStep_local_26_4 => '180°Cで35-40分、表面がきつね色になるまで焼く。';

  @override
  String get recipeStep_local_26_5 => '5分休ませてからフレッシュディルを飾って盛り付ける。';

  @override
  String get recipeTitle_local_27 => 'ギリシャヨーグルトボウル';

  @override
  String get recipeCat_local_27 => '朝食';

  @override
  String get recipeIng_local_27_0 => 'ギリシャヨーグルト';

  @override
  String get recipeIngQty_local_27_0 => '200g';

  @override
  String get recipeIng_local_27_1 => 'はちみつ';

  @override
  String get recipeIngQty_local_27_1 => '大さじ1';

  @override
  String get recipeIng_local_27_2 => 'くるみ';

  @override
  String get recipeIngQty_local_27_2 => '20g';

  @override
  String get recipeIng_local_27_3 => 'フレッシュベリー';

  @override
  String get recipeIngQty_local_27_3 => '50g';

  @override
  String get recipeIng_local_27_4 => 'グラノーラ';

  @override
  String get recipeIngQty_local_27_4 => '20g';

  @override
  String get recipeStep_local_27_0 => 'ボウルにヨーグルトを盛る。';

  @override
  String get recipeStep_local_27_1 => 'グラノーラ、くるみ、フレッシュベリーをのせる。';

  @override
  String get recipeStep_local_27_2 => 'はちみつをかけてすぐに出す。';

  @override
  String get recipeTitle_local_28 => 'チキンティッカボウル';

  @override
  String get recipeCat_local_28 => '昼食';

  @override
  String get recipeIng_local_28_0 => '鶏もも肉';

  @override
  String get recipeIngQty_local_28_0 => '200g';

  @override
  String get recipeIng_local_28_1 => 'ギリシャヨーグルトマリネ';

  @override
  String get recipeIngQty_local_28_1 => '50g';

  @override
  String get recipeIng_local_28_2 => 'ティッカスパイスミックス';

  @override
  String get recipeIngQty_local_28_2 => '大さじ1';

  @override
  String get recipeIng_local_28_3 => 'バスマティライス';

  @override
  String get recipeIngQty_local_28_3 => '100g（乾燥）';

  @override
  String get recipeIng_local_28_4 => 'きゅうり';

  @override
  String get recipeIngQty_local_28_4 => '½本';

  @override
  String get recipeIng_local_28_5 => '赤玉ねぎ';

  @override
  String get recipeIngQty_local_28_5 => '¼個';

  @override
  String get recipeIng_local_28_6 => 'フレッシュパクチー';

  @override
  String get recipeIngQty_local_28_6 => 'ひとつかみ';

  @override
  String get recipeStep_local_28_0 => '角切りの鶏肉をヨーグルトとティッカスパイスで30分以上漬ける。';

  @override
  String get recipeStep_local_28_1 => 'パッケージの指示に従ってバスマティライスを炊く。';

  @override
  String get recipeStep_local_28_2 => '漬けた鶏肉をグリルまたはフライパンで6-8分、焦げ目がつくまで焼く。';

  @override
  String get recipeStep_local_28_3 => 'きゅうりと赤玉ねぎを角切りにして簡単なサラダを作る。';

  @override
  String get recipeStep_local_28_4 => 'ボウルにご飯、チキン、サラダ、フレッシュパクチーを盛り付ける。';

  @override
  String get recipeTitle_local_29 => 'カプレーゼトースト';

  @override
  String get recipeCat_local_29 => '朝食';

  @override
  String get recipeIng_local_29_0 => 'サワードウブレッド';

  @override
  String get recipeIngQty_local_29_0 => '2枚';

  @override
  String get recipeIng_local_29_1 => 'フレッシュモッツァレラ';

  @override
  String get recipeIngQty_local_29_1 => '100g';

  @override
  String get recipeIng_local_29_2 => '完熟トマト';

  @override
  String get recipeIngQty_local_29_2 => '1個（大）';

  @override
  String get recipeIng_local_29_3 => 'フレッシュバジル';

  @override
  String get recipeIngQty_local_29_3 => '4枚';

  @override
  String get recipeIng_local_29_4 => 'バルサミコグレーズ';

  @override
  String get recipeIngQty_local_29_4 => '大さじ1';

  @override
  String get recipeIng_local_29_5 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_29_5 => '小さじ1';

  @override
  String get recipeStep_local_29_0 => 'サワードウブレッドをきつね色にカリッとトーストする。';

  @override
  String get recipeStep_local_29_1 => 'モッツァレラとトマトを均一な厚さの輪切りにする。';

  @override
  String get recipeStep_local_29_2 => 'トーストにトマトとモッツァレラを重ねてのせ、バジルの葉を添える。';

  @override
  String get recipeStep_local_29_3 => 'バルサミコグレーズとオリーブオイルをかけ、塩をふる。';

  @override
  String get recipeTitle_local_30 => 'トキトゥーラ（ルーマニア風ポークシチュー）';

  @override
  String get recipeCat_local_30 => '夕食';

  @override
  String get recipeIng_local_30_0 => '豚肩肉';

  @override
  String get recipeIngQty_local_30_0 => '400g';

  @override
  String get recipeIng_local_30_1 => '燻製ソーセージ';

  @override
  String get recipeIngQty_local_30_1 => '100g';

  @override
  String get recipeIng_local_30_2 => 'トマトソース';

  @override
  String get recipeIngQty_local_30_2 => '200g';

  @override
  String get recipeIng_local_30_3 => '赤パプリカ';

  @override
  String get recipeIngQty_local_30_3 => '1個';

  @override
  String get recipeIng_local_30_4 => 'にんにく';

  @override
  String get recipeIngQty_local_30_4 => '4片';

  @override
  String get recipeIng_local_30_5 => 'パプリカパウダー';

  @override
  String get recipeIngQty_local_30_5 => '大さじ1';

  @override
  String get recipeIng_local_30_6 => '卵';

  @override
  String get recipeIngQty_local_30_6 => '2個';

  @override
  String get recipeIng_local_30_7 => 'ポレンタ';

  @override
  String get recipeIngQty_local_30_7 => '添え用';

  @override
  String get recipeStep_local_30_0 => '豚肉を角切りにし、厚手の鍋で強火で焼き色をつける。';

  @override
  String get recipeStep_local_30_1 =>
      'スライスしたソーセージ、角切りのパプリカ、みじん切りのにんにくを加え5分炒める。';

  @override
  String get recipeStep_local_30_2 => 'トマトソースとパプリカパウダーを加え、ひたひたの水を足して30分煮込む。';

  @override
  String get recipeStep_local_30_3 => '最後の5分で別のフライパンで目玉焼きを作る。';

  @override
  String get recipeStep_local_30_4 => 'ポレンタの上にシチューを盛り、目玉焼きをのせて盛り付ける。';

  @override
  String get recipeTitle_local_31 => 'ベリースムージーボウル';

  @override
  String get recipeCat_local_31 => '朝食';

  @override
  String get recipeIng_local_31_0 => '冷凍ミックスベリー';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => '冷凍バナナ';

  @override
  String get recipeIngQty_local_31_1 => '1個';

  @override
  String get recipeIng_local_31_2 => 'アーモンドミルク';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'グラノーラ';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'チアシード';

  @override
  String get recipeIngQty_local_31_4 => '1小さじ';

  @override
  String get recipeIng_local_31_5 => 'はちみつ';

  @override
  String get recipeIngQty_local_31_5 => '1小さじ';

  @override
  String get recipeStep_local_31_0 => '冷凍ベリー、バナナ、アーモンドミルクを濃厚なクリーム状にブレンド。';

  @override
  String get recipeStep_local_31_1 => '広いボウルに注ぐ。';

  @override
  String get recipeStep_local_31_2 => 'グラノーラ、チアシード、はちみつで飾る。';

  @override
  String get recipeStep_local_31_3 => 'すぐにお召し上がりください。';

  @override
  String get recipeTitle_local_32 => 'かぼちゃのポタージュ';

  @override
  String get recipeCat_local_32 => '昼食';

  @override
  String get recipeIng_local_32_0 => 'かぼちゃ';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => '玉ねぎ';

  @override
  String get recipeIngQty_local_32_1 => '1個';

  @override
  String get recipeIng_local_32_2 => 'にんにく';

  @override
  String get recipeIngQty_local_32_2 => '2片';

  @override
  String get recipeIng_local_32_3 => '野菜ブイヨン';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => '生クリーム';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_32_5 => '1大さじ';

  @override
  String get recipeIng_local_32_6 => '塩こしょう';

  @override
  String get recipeIngQty_local_32_6 => '適量';

  @override
  String get recipeStep_local_32_0 => 'かぼちゃの皮をむき角切りに。玉ねぎとにんにくをみじん切り。';

  @override
  String get recipeStep_local_32_1 => 'オリーブオイルで玉ねぎとにんにくを3分炒める。';

  @override
  String get recipeStep_local_32_2 => 'かぼちゃとブイヨンを加え20分煮る。';

  @override
  String get recipeStep_local_32_3 => 'ブレンダーで滑らかにし、クリームと調味料を加える。';

  @override
  String get recipeStep_local_32_4 => 'ローストかぼちゃの種を添えて熱々で。';

  @override
  String get recipeTitle_local_33 => 'キヌアアボカドボウル';

  @override
  String get recipeCat_local_33 => '昼食';

  @override
  String get recipeIng_local_33_0 => 'キヌア';

  @override
  String get recipeIngQty_local_33_0 => '80 g (乾燥)';

  @override
  String get recipeIng_local_33_1 => 'アボカド';

  @override
  String get recipeIngQty_local_33_1 => '1個';

  @override
  String get recipeIng_local_33_2 => 'ミニトマト';

  @override
  String get recipeIngQty_local_33_2 => '8個';

  @override
  String get recipeIng_local_33_3 => 'コーン缶';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => '黒豆缶';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'ライム';

  @override
  String get recipeIngQty_local_33_5 => '½個';

  @override
  String get recipeIng_local_33_6 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_33_6 => '1大さじ';

  @override
  String get recipeStep_local_33_0 => 'キヌアを茹でて冷ます。';

  @override
  String get recipeStep_local_33_1 => 'アボカドをスライスし、トマトを半分に。';

  @override
  String get recipeStep_local_33_2 => 'ボウルに盛り付け：キヌア、アボカド、トマト、コーン、豆。';

  @override
  String get recipeStep_local_33_3 => 'ライムとオリーブオイルで味付け。';

  @override
  String get recipeTitle_local_34 => 'バナナプロテインパンケーキ';

  @override
  String get recipeCat_local_34 => '朝食';

  @override
  String get recipeIng_local_34_0 => '完熟バナナ';

  @override
  String get recipeIngQty_local_34_0 => '1大';

  @override
  String get recipeIng_local_34_1 => '卵';

  @override
  String get recipeIngQty_local_34_1 => '2個';

  @override
  String get recipeIng_local_34_2 => 'オートミール';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'ホエイプロテイン';

  @override
  String get recipeIngQty_local_34_3 => '1スクープ (30 g)';

  @override
  String get recipeIng_local_34_4 => 'シナモン';

  @override
  String get recipeIngQty_local_34_4 => '½小さじ';

  @override
  String get recipeIng_local_34_5 => 'ココナッツオイル';

  @override
  String get recipeIngQty_local_34_5 => '焼き用';

  @override
  String get recipeStep_local_34_0 => 'バナナを潰し、卵、オートミール、プロテイン、シナモンと混ぜる。';

  @override
  String get recipeStep_local_34_1 => 'ココナッツオイルでフライパンを中火で温める。';

  @override
  String get recipeStep_local_34_2 => '大さじ2-3の生地を流し、片面2分ずつ焼く。';

  @override
  String get recipeStep_local_34_3 => 'フレッシュフルーツとはちみつを添えて。';

  @override
  String get recipeTitle_local_35 => 'フムスと野菜のラップ';

  @override
  String get recipeCat_local_35 => '昼食';

  @override
  String get recipeIng_local_35_0 => '全粒粉トルティーヤ';

  @override
  String get recipeIngQty_local_35_0 => '1大';

  @override
  String get recipeIng_local_35_1 => 'フムス';

  @override
  String get recipeIngQty_local_35_1 => '3大さじ';

  @override
  String get recipeIng_local_35_2 => 'きゅうり';

  @override
  String get recipeIngQty_local_35_2 => '½個';

  @override
  String get recipeIng_local_35_3 => 'にんじん';

  @override
  String get recipeIngQty_local_35_3 => '1個';

  @override
  String get recipeIng_local_35_4 => 'レタス';

  @override
  String get recipeIngQty_local_35_4 => '数枚';

  @override
  String get recipeIng_local_35_5 => 'ドライトマト';

  @override
  String get recipeIngQty_local_35_5 => '3個';

  @override
  String get recipeStep_local_35_0 => 'フムスをトルティーヤに塗る。';

  @override
  String get recipeStep_local_35_1 => 'にんじんをすりおろし、きゅうりを細切りに。';

  @override
  String get recipeStep_local_35_2 => '野菜とレタスをトルティーヤに乗せる。';

  @override
  String get recipeStep_local_35_3 => 'しっかり巻いて斜めにカット。';

  @override
  String get recipeTitle_local_36 => 'チキンシーザーサラダ';

  @override
  String get recipeCat_local_36 => '昼食';

  @override
  String get recipeIng_local_36_0 => '鶏むね肉';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'ロメインレタス';

  @override
  String get recipeIngQty_local_36_1 => '1玉';

  @override
  String get recipeIng_local_36_2 => 'パルメザンチーズ';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => '全粒粉クルトン';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'ギリシャヨーグルト';

  @override
  String get recipeIngQty_local_36_4 => '2大さじ';

  @override
  String get recipeIng_local_36_5 => 'レモン';

  @override
  String get recipeIngQty_local_36_5 => '½個';

  @override
  String get recipeIng_local_36_6 => 'にんにく';

  @override
  String get recipeIngQty_local_36_6 => '1片';

  @override
  String get recipeStep_local_36_0 => '味付けした鶏肉を片面5分ずつグリル。';

  @override
  String get recipeStep_local_36_1 => 'ドレッシング：ヨーグルト、レモン、にんにく、パルメザンを混ぜる。';

  @override
  String get recipeStep_local_36_2 => 'レタスをちぎってボウルに。';

  @override
  String get recipeStep_local_36_3 => '鶏肉を細切りにしクルトンと共に。';

  @override
  String get recipeStep_local_36_4 => 'ドレッシングをかけてすぐにどうぞ。';

  @override
  String get recipeTitle_local_37 => 'アボカドエッグトースト';

  @override
  String get recipeCat_local_37 => '朝食';

  @override
  String get recipeIng_local_37_0 => 'シードパン';

  @override
  String get recipeIngQty_local_37_0 => '2枚';

  @override
  String get recipeIng_local_37_1 => '完熟アボカド';

  @override
  String get recipeIngQty_local_37_1 => '1個';

  @override
  String get recipeIng_local_37_2 => '卵';

  @override
  String get recipeIngQty_local_37_2 => '2個';

  @override
  String get recipeIng_local_37_3 => 'チリフレーク';

  @override
  String get recipeIngQty_local_37_3 => '少々';

  @override
  String get recipeIng_local_37_4 => '塩こしょう';

  @override
  String get recipeIngQty_local_37_4 => '適量';

  @override
  String get recipeStep_local_37_0 => 'パンをトーストし、目玉焼きかポーチドエッグを作る。';

  @override
  String get recipeStep_local_37_1 => 'アボカドをトーストに塗って味付け。';

  @override
  String get recipeStep_local_37_2 => '卵を乗せてチリフレークをふる。';

  @override
  String get recipeTitle_local_38 => '赤レンズ豆カレー';

  @override
  String get recipeCat_local_38 => '夕食';

  @override
  String get recipeIng_local_38_0 => '赤レンズ豆';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'ココナッツミルク';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => '玉ねぎ';

  @override
  String get recipeIngQty_local_38_2 => '1個';

  @override
  String get recipeIng_local_38_3 => 'にんにく';

  @override
  String get recipeIngQty_local_38_3 => '3片';

  @override
  String get recipeIng_local_38_4 => 'カレーペースト';

  @override
  String get recipeIngQty_local_38_4 => '2大さじ';

  @override
  String get recipeIng_local_38_5 => '新鮮ほうれん草';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'バスマティライス';

  @override
  String get recipeIngQty_local_38_6 => '付け合わせ';

  @override
  String get recipeStep_local_38_0 => '玉ねぎとにんにくを3分炒める。';

  @override
  String get recipeStep_local_38_1 => 'カレーペーストを加え1分炒める。';

  @override
  String get recipeStep_local_38_2 => 'レンズ豆、ココナッツミルク、水200mlを加え20分煮る。';

  @override
  String get recipeStep_local_38_3 => 'ほうれん草を加え、塩で味を調える。';

  @override
  String get recipeStep_local_38_4 => 'バスマティライスにライムを添えて。';

  @override
  String get recipeTitle_local_39 => 'サーモンポケボウル';

  @override
  String get recipeCat_local_39 => '夕食';

  @override
  String get recipeIng_local_39_0 => '新鮮サーモン（刺身用）';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => '酢飯用ご飯';

  @override
  String get recipeIngQty_local_39_1 => '100 g (乾燥)';

  @override
  String get recipeIng_local_39_2 => 'アボカド';

  @override
  String get recipeIngQty_local_39_2 => '½個';

  @override
  String get recipeIng_local_39_3 => '枝豆';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'きゅうり';

  @override
  String get recipeIngQty_local_39_4 => '½個';

  @override
  String get recipeIng_local_39_5 => '醤油';

  @override
  String get recipeIngQty_local_39_5 => '2大さじ';

  @override
  String get recipeIng_local_39_6 => 'ごま';

  @override
  String get recipeIngQty_local_39_6 => '1小さじ';

  @override
  String get recipeStep_local_39_0 => '酢飯を炊いて冷ます。酢で味付け。';

  @override
  String get recipeStep_local_39_1 => 'サーモンを2cm角に切り、醤油で5分漬ける。';

  @override
  String get recipeStep_local_39_2 => 'アボカドときゅうりを薄切り。';

  @override
  String get recipeStep_local_39_3 => 'ボウルに盛り付け：ご飯、サーモン、アボカド、きゅうり、枝豆。';

  @override
  String get recipeStep_local_39_4 => 'ごまをふり醤油をかける。';

  @override
  String get recipeTitle_local_40 => 'チアプリンマンゴー添え';

  @override
  String get recipeCat_local_40 => 'スナック';

  @override
  String get recipeIng_local_40_0 => 'チアシード';

  @override
  String get recipeIngQty_local_40_0 => '3大さじ';

  @override
  String get recipeIng_local_40_1 => 'ココナッツミルク';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => '完熟マンゴー';

  @override
  String get recipeIngQty_local_40_2 => '½個';

  @override
  String get recipeIng_local_40_3 => 'はちみつ';

  @override
  String get recipeIngQty_local_40_3 => '1小さじ';

  @override
  String get recipeIng_local_40_4 => 'バニラ';

  @override
  String get recipeIngQty_local_40_4 => '½小さじ エキス';

  @override
  String get recipeStep_local_40_0 => 'チアシードをココナッツミルク、はちみつ、バニラと混ぜる。';

  @override
  String get recipeStep_local_40_1 => '蓋をして4時間以上冷蔵庫で冷やす。';

  @override
  String get recipeStep_local_40_2 => 'マンゴーを角切りにして飾る。';

  @override
  String get recipeTitle_local_41 => '全粒粉パスタバジルペスト';

  @override
  String get recipeCat_local_41 => '夕食';

  @override
  String get recipeIng_local_41_0 => '全粒粉パスタ';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'フレッシュバジル';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'パルメザンチーズ';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => '松の実';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'エクストラバージンオリーブオイル';

  @override
  String get recipeIngQty_local_41_4 => '3大さじ';

  @override
  String get recipeIng_local_41_5 => 'にんにく';

  @override
  String get recipeIngQty_local_41_5 => '1片';

  @override
  String get recipeStep_local_41_0 => 'パスタをアルデンテに茹でる。';

  @override
  String get recipeStep_local_41_1 => 'ペスト：バジル、松の実、パルメザン、にんにく、オイルをブレンド。';

  @override
  String get recipeStep_local_41_2 => 'パスタを湯切りし、茹で汁を大さじ2-3取っておく。';

  @override
  String get recipeStep_local_41_3 => 'パスタにペストと茹で汁を絡めてクリーミーに。';

  @override
  String get recipeTitle_local_42 => 'トマトバジルブルスケッタ';

  @override
  String get recipeCat_local_42 => 'スナック';

  @override
  String get recipeIng_local_42_0 => 'バゲット';

  @override
  String get recipeIngQty_local_42_0 => '½個';

  @override
  String get recipeIng_local_42_1 => '完熟トマト';

  @override
  String get recipeIngQty_local_42_1 => '3大';

  @override
  String get recipeIng_local_42_2 => 'フレッシュバジル';

  @override
  String get recipeIngQty_local_42_2 => '数枚';

  @override
  String get recipeIng_local_42_3 => 'にんにく';

  @override
  String get recipeIngQty_local_42_3 => '1片';

  @override
  String get recipeIng_local_42_4 => 'エクストラバージンオリーブオイル';

  @override
  String get recipeIngQty_local_42_4 => '2大さじ';

  @override
  String get recipeIng_local_42_5 => '海塩';

  @override
  String get recipeIngQty_local_42_5 => '少々';

  @override
  String get recipeStep_local_42_0 => 'バゲットを2cmにスライスしトースト。';

  @override
  String get recipeStep_local_42_1 => 'トマトを角切りにしバジル、オイル、塩と和える。';

  @override
  String get recipeStep_local_42_2 => '各スライスににんにくをこする。';

  @override
  String get recipeStep_local_42_3 => 'トマトを乗せてすぐに。';

  @override
  String get recipeTitle_local_43 => 'ヘルシーチリコンカン';

  @override
  String get recipeCat_local_43 => '夕食';

  @override
  String get recipeIng_local_43_0 => '赤身牛ひき肉';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'キドニービーンズ缶';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'トマト缶';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => '玉ねぎ';

  @override
  String get recipeIngQty_local_43_3 => '1個';

  @override
  String get recipeIng_local_43_4 => '赤パプリカ';

  @override
  String get recipeIngQty_local_43_4 => '1個';

  @override
  String get recipeIng_local_43_5 => 'にんにく';

  @override
  String get recipeIngQty_local_43_5 => '3片';

  @override
  String get recipeIng_local_43_6 => 'クミン';

  @override
  String get recipeIngQty_local_43_6 => '1小さじ';

  @override
  String get recipeIng_local_43_7 => 'スモークパプリカ';

  @override
  String get recipeIngQty_local_43_7 => '1小さじ';

  @override
  String get recipeStep_local_43_0 => 'ひき肉を強火で炒め、余分な脂を捨てる。';

  @override
  String get recipeStep_local_43_1 => '玉ねぎ、パプリカ、にんにくを3-4分炒める。';

  @override
  String get recipeStep_local_43_2 => '肉を戻しトマト、クミン、パプリカを加える。';

  @override
  String get recipeStep_local_43_3 => '豆と水100mlを加え25分煮込む。';

  @override
  String get recipeStep_local_43_4 => 'ヨーグルトかアボカドを添えて。';

  @override
  String get recipeTitle_local_44 => 'アップルシナモンオーバーナイトオーツ';

  @override
  String get recipeCat_local_44 => '朝食';

  @override
  String get recipeIng_local_44_0 => 'オートミール';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'アーモンドミルク';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'りんご';

  @override
  String get recipeIngQty_local_44_2 => '1個';

  @override
  String get recipeIng_local_44_3 => 'ギリシャヨーグルト';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'シナモン';

  @override
  String get recipeIngQty_local_44_4 => '½小さじ';

  @override
  String get recipeIng_local_44_5 => 'はちみつ';

  @override
  String get recipeIngQty_local_44_5 => '1小さじ';

  @override
  String get recipeStep_local_44_0 => 'オートミール、牛乳、ヨーグルト、シナモン、はちみつを瓶に混ぜる。';

  @override
  String get recipeStep_local_44_1 => '蓋をして一晩冷蔵庫へ（最低6時間）。';

  @override
  String get recipeStep_local_44_2 => '朝、りんごをすりおろしシナモンをふる。';

  @override
  String get recipeTitle_local_45 => 'グリルチキンと野菜';

  @override
  String get recipeCat_local_45 => '夕食';

  @override
  String get recipeIng_local_45_0 => '鶏むね肉';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'ズッキーニ';

  @override
  String get recipeIngQty_local_45_1 => '1個';

  @override
  String get recipeIng_local_45_2 => 'パプリカ';

  @override
  String get recipeIngQty_local_45_2 => '1個';

  @override
  String get recipeIng_local_45_3 => 'マッシュルーム';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'オリーブオイル';

  @override
  String get recipeIngQty_local_45_4 => '2大さじ';

  @override
  String get recipeIng_local_45_5 => 'フレッシュローズマリー';

  @override
  String get recipeIngQty_local_45_5 => '1枝';

  @override
  String get recipeIng_local_45_6 => '塩こしょう';

  @override
  String get recipeIngQty_local_45_6 => '適量';

  @override
  String get recipeStep_local_45_0 => '鶏肉をオイル、ローズマリー、塩こしょうで10分漬ける。';

  @override
  String get recipeStep_local_45_1 => '野菜をグリル用にカット。';

  @override
  String get recipeStep_local_45_2 => '鶏肉を片面6分ずつグリル。';

  @override
  String get recipeStep_local_45_3 => '野菜にオイルを塗り4-5分グリル。';

  @override
  String get recipeStep_local_45_4 => 'スライスした鶏肉とグリル野菜を盛り付け。';

  @override
  String get recipeTitle_local_46 => 'ヘルシーウエボスランチェロス';

  @override
  String get recipeCat_local_46 => '朝食';

  @override
  String get recipeIng_local_46_0 => '卵';

  @override
  String get recipeIngQty_local_46_0 => '3個';

  @override
  String get recipeIng_local_46_1 => 'コーントルティーヤ';

  @override
  String get recipeIngQty_local_46_1 => '2個';

  @override
  String get recipeIng_local_46_2 => 'トマトソース';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => '黒豆缶';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'アボカド';

  @override
  String get recipeIngQty_local_46_4 => '½個';

  @override
  String get recipeIng_local_46_5 => 'パクチー';

  @override
  String get recipeIngQty_local_46_5 => '数枚';

  @override
  String get recipeIng_local_46_6 => 'クミン';

  @override
  String get recipeIngQty_local_46_6 => '½小さじ';

  @override
  String get recipeStep_local_46_0 => 'トマトソースをクミンと豆で温める。';

  @override
  String get recipeStep_local_46_1 => '3つのくぼみを作り卵を割り入れる。';

  @override
  String get recipeStep_local_46_2 => '蓋をして5-7分加熱。';

  @override
  String get recipeStep_local_46_3 => 'トルティーヤを温める。';

  @override
  String get recipeStep_local_46_4 => 'トルティーヤにソースと卵を盛り、アボカドとパクチーを添えて。';

  @override
  String get recipeTitle_local_47 => 'ツナと豆のサラダ';

  @override
  String get recipeCat_local_47 => '昼食';

  @override
  String get recipeIng_local_47_0 => 'ツナ水煮缶';

  @override
  String get recipeIngQty_local_47_0 => '1缶 (160 g)';

  @override
  String get recipeIng_local_47_1 => '白いんげん豆缶';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => '紫玉ねぎ';

  @override
  String get recipeIngQty_local_47_2 => '½個';

  @override
  String get recipeIng_local_47_3 => 'トマト';

  @override
  String get recipeIngQty_local_47_3 => '2個';

  @override
  String get recipeIng_local_47_4 => 'パセリ';

  @override
  String get recipeIngQty_local_47_4 => '2大さじ 刻み';

  @override
  String get recipeIng_local_47_5 => 'オリーブオイルとレモン';

  @override
  String get recipeIngQty_local_47_5 => '1大さじ 各';

  @override
  String get recipeStep_local_47_0 => 'ツナと豆の水気を切る。';

  @override
  String get recipeStep_local_47_1 => '玉ねぎを薄切り、トマトを角切り。';

  @override
  String get recipeStep_local_47_2 => '全てを合わせ、パセリ、オイル、レモンを加える。';

  @override
  String get recipeStep_local_47_3 => '優しく混ぜて味付けし盛り付け。';

  @override
  String get recipeTitle_local_48 => 'オーブンファラフェルタヒニソース添え';

  @override
  String get recipeCat_local_48 => '夕食';

  @override
  String get recipeIng_local_48_0 => 'ひよこ豆缶';

  @override
  String get recipeIngQty_local_48_0 => '400 g (水切り)';

  @override
  String get recipeIng_local_48_1 => '玉ねぎ';

  @override
  String get recipeIngQty_local_48_1 => '½個';

  @override
  String get recipeIng_local_48_2 => 'にんにく';

  @override
  String get recipeIngQty_local_48_2 => '2片';

  @override
  String get recipeIng_local_48_3 => 'パセリ';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'クミン';

  @override
  String get recipeIngQty_local_48_4 => '1小さじ';

  @override
  String get recipeIng_local_48_5 => 'ひよこ豆粉';

  @override
  String get recipeIngQty_local_48_5 => '2大さじ';

  @override
  String get recipeIng_local_48_6 => 'タヒニ';

  @override
  String get recipeIngQty_local_48_6 => '2大さじ';

  @override
  String get recipeStep_local_48_0 =>
      'オーブンを200°Cに予熱。ひよこ豆、玉ねぎ、にんにく、パセリ、クミンをフードプロセッサーへ。';

  @override
  String get recipeStep_local_48_1 => '粗いペースト状にし、粉を加える。';

  @override
  String get recipeStep_local_48_2 => 'くるみ大の団子を作りオーブンシートに並べる。';

  @override
  String get recipeStep_local_48_3 => '25分焼き、途中で裏返す。';

  @override
  String get recipeStep_local_48_4 => 'タヒニソースを水とレモンで作り添える。';

  @override
  String get recipeTitle_local_49 => '自家製グラノーラ';

  @override
  String get recipeCat_local_49 => 'スナック';

  @override
  String get recipeIng_local_49_0 => 'オートミール';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'はちみつ';

  @override
  String get recipeIngQty_local_49_1 => '3大さじ';

  @override
  String get recipeIng_local_49_2 => 'ココナッツオイル';

  @override
  String get recipeIngQty_local_49_2 => '2大さじ';

  @override
  String get recipeIng_local_49_3 => 'アーモンド';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'ひまわりの種';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'レーズン';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 => 'オーブンを160°Cに予熱。オートミールにアーモンドと種を混ぜる。';

  @override
  String get recipeStep_local_49_1 => 'はちみつとココナッツオイルを温め混ぜる。';

  @override
  String get recipeStep_local_49_2 => '天板に広げ20分焼き、途中で混ぜる。';

  @override
  String get recipeStep_local_49_3 => '冷まし、レーズンを加え密閉容器で保存。';

  @override
  String get recipeTitle_local_50 => 'きのこリゾット';

  @override
  String get recipeCat_local_50 => '夕食';

  @override
  String get recipeIng_local_50_0 => 'アルボリオ米';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'マッシュルーム';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => '玉ねぎ';

  @override
  String get recipeIngQty_local_50_2 => '1個';

  @override
  String get recipeIng_local_50_3 => '辛口白ワイン';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => '野菜ブイヨン';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (温かい)';

  @override
  String get recipeIng_local_50_5 => 'パルメザンチーズ';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'バター';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 => '玉ねぎをバターで3分炒める。マッシュルームを加え5分。';

  @override
  String get recipeStep_local_50_1 => '米を加え2分炒める。';

  @override
  String get recipeStep_local_50_2 => '白ワインを注ぎ吸収するまで混ぜる。';

  @override
  String get recipeStep_local_50_3 => '温かいブイヨンをお玉で少しずつ加え18-20分混ぜ続ける。';

  @override
  String get recipeStep_local_50_4 => '火から下ろしパルメザンを混ぜてすぐに。';

  @override
  String get socialFollowers => 'フォロワー';

  @override
  String get socialFollowing => 'フォロー中';

  @override
  String get socialStreak => '連続記録';

  @override
  String get socialFollow => 'フォロー';

  @override
  String get socialUnfollow => 'フォロー解除';

  @override
  String get socialUserRecipes => 'ユーザーのレシピ';

  @override
  String get socialCommunity => 'コミュニティ';

  @override
  String get socialMyRecipes => 'マイレシピ';

  @override
  String get socialSearchUsers => 'ユーザーを探す';

  @override
  String get socialSearchHint => '名前で検索...';

  @override
  String get socialNoUsers => 'ユーザーが見つかりません';

  @override
  String get socialFollowersList => 'フォロワー';

  @override
  String get socialFollowingList => 'フォロー中';

  @override
  String get socialNoFollowers => 'まだフォロワーはいません';

  @override
  String get socialNoFollowing => '誰もフォローしていません';

  @override
  String get socialPublicRecipe => '公開レシピ';

  @override
  String get socialPublicRecipeDesc => 'コミュニティに公開';

  @override
  String get socialCommunityRecipes => 'コミュニティレシピ';

  @override
  String get socialNoCommunityRecipes => 'まだコミュニティレシピはありません';

  @override
  String get socialComingSoon => 'コミュニティレシピ近日公開';

  @override
  String get socialComingSoonDesc => 'Calora Aiコミュニティのレシピを共有・発見しよう';

  @override
  String socialProfileFollowers(int count) {
    return '$count フォロワー';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count フォロー中';
  }

  @override
  String get notifSettingsTitle => '通知設定';

  @override
  String get notifMealReminders => '食事リマインダー';

  @override
  String get notifMealRemindersDesc => '食事の時間に通知を受け取る';

  @override
  String get notifWaterReminders => '水分リマインダー';

  @override
  String get notifWaterRemindersDesc => '2時間ごとに水分補給のリマインダー';

  @override
  String get notifDailySummary => '1日のまとめ';

  @override
  String get notifDailySummaryDesc => '午後8時にまとめを受け取る';

  @override
  String get notifBreakfastTime => '朝食の時間';

  @override
  String get notifLunchTime => '昼食の時間';

  @override
  String get notifDinnerTime => '夕食の時間';

  @override
  String get notifSnackTime => '間食の時間';

  @override
  String get notifMealReminderTitle => '食事の時間です！';

  @override
  String get notifMealReminderBody => '食事の記録を忘れずに。';

  @override
  String get notifWaterReminderTitle => '水を飲みましょう！';

  @override
  String get notifWaterReminderBody => 'コップ1杯の水で健康を保ちましょう。';

  @override
  String get notifDailySummaryTitle => '今日のまとめ';

  @override
  String get notifDailySummaryBody => 'Calora Aiで今日の進捗をチェックしましょう！';

  @override
  String get achievementUnlockedTitle => '実績解除！';

  @override
  String get achievementFirstMeal => '初めての食事記録';

  @override
  String get achievementStreak7 => '7日連続';

  @override
  String get achievementStreak30 => '30日連続';

  @override
  String get achievementMeals100 => '100食記録達成';

  @override
  String get achievementFirstRecipe => '初めてのレシピ作成';

  @override
  String get achievementFirstFollow => '初めてのフォロー';

  @override
  String get achievementWellnessComplete => 'ウェルネス達成';

  @override
  String get achievementWeightGoal => '体重目標達成';

  @override
  String get reportsTitle => 'レポート';

  @override
  String get reportsWeekly => '週間';

  @override
  String get reportsMonthly => '月間';

  @override
  String get reportsAverageCalories => '平均カロリー';

  @override
  String get reportsTotalMeals => '記録した食事';

  @override
  String get reportsDaysLogged => '記録した日数';

  @override
  String get reportsBestDay => 'ベストの日';

  @override
  String get reportsCaloriesPerDay => 'カロリー / 日';

  @override
  String get reportsMacroBreakdown => 'マクロ栄養素';

  @override
  String get reportsVsPreviousWeek => '前週比';

  @override
  String get reportsVsPreviousMonth => '前月比';

  @override
  String get reportsNoData => 'データが不足しています';

  @override
  String get reportsViewReports => 'レポートを見る';

  @override
  String get reportsInsights => 'インサイト';

  @override
  String get insightWeekendMore => '週末に食べ過ぎる傾向があります';

  @override
  String get insightProteinLow => 'タンパク質の摂取量が目標を下回っています';

  @override
  String get insightGreatConsistency => '素晴らしい継続性！';

  @override
  String get insightCaloriesOnTarget => 'カロリーは目標通り -- この調子で！';

  @override
  String get insightCaloriesOver => '1日のカロリー目標をわずかに超過';

  @override
  String get insightFatHigh => '脂質の摂取量が目標を上回っています';

  @override
  String get insightImprovingTrend => '前の期間に比べて改善傾向';

  @override
  String get insightLowLogging => '食事をもっとこまめに記録しましょう';

  @override
  String get wellnessStreakExplanation => '連続で食事を記録した日数';

  @override
  String get wellnessStreakTip => '毎日食事を記録してストリークを伸ばそう';

  @override
  String get wellnessExerciseExplanation => '今日完了したウェルネスエクササイズ';

  @override
  String get wellnessExerciseTip => '全てのデイリーエクササイズを完了して最大ポイント獲得';

  @override
  String get wellnessNutritionExplanation => 'カロリー目標への近さ';

  @override
  String get wellnessNutritionTip => '1日の目標の90-110%を維持しよう';

  @override
  String get wellnessConsistencyExplanation => '長期的なトラッキングの一貫性';

  @override
  String get wellnessConsistencyTip => 'ストリークが長いほどスコアが上がる';

  @override
  String get wellnessWhatIsLongevity => '長寿スコアとは？';

  @override
  String get wellnessTapToLearnMore => 'タップして詳細を確認';

  @override
  String get wellnessInfoWellnessTitle => 'ウェルネスへの取り組み';

  @override
  String get wellnessInfoWellnessDesc =>
      '長寿スコアは、食事の記録、エクササイズの完了、栄養目標の達成をどれだけ一貫して行っているかを反映します。毎日のウェルネス評価です。';

  @override
  String get wellnessInfoBioAgeTitle => '生物学的年齢';

  @override
  String get wellnessInfoBioAgeDesc =>
      'スコアに基づいて、実年齢より若い生物学的年齢を推定します。スコアが高いほど、差し引かれる年数が多くなります。';

  @override
  String get wellnessInfoBreakdownTitle => 'カテゴリー内訳';

  @override
  String get wellnessInfoBreakdownDesc =>
      '栄養（25点）+ 水分（15点）+ 運動（25点）+ 回復（15点）+ 継続性（20点）= 合計100点。7日間の移動平均。';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years歳';
  }

  @override
  String get wellnessScoreHydration => '水分補給';

  @override
  String get wellnessScoreMovement => '運動';

  @override
  String get wellnessScoreRecovery => '回復';

  @override
  String get wellnessHydrationExplanation => '毎日の水分摂取量と目標の比較';

  @override
  String get wellnessHydrationTip => '1日最低8杯の水を飲みましょう';

  @override
  String get wellnessMovementExplanation => 'Apple Healthの歩数+完了したエクササイズ';

  @override
  String get wellnessMovementExplanationNoHK => '今日完了したエクササイズ';

  @override
  String get wellnessMovementTip => '8,000歩を目指し、すべてのエクササイズを完了しましょう';

  @override
  String get wellnessRecoveryExplanation => 'Apple Watchの安静時心拍数+HRV';

  @override
  String get wellnessRecoveryTip => '良質な睡眠とストレス管理が回復を向上させます';

  @override
  String get wellnessConnectAppleHealth => 'Apple Healthに接続';

  @override
  String get wellnessConnectAppleHealthDesc => '歩数、心拍数、HRVを取得してより正確なスコアを';

  @override
  String get wellnessBuildingScore => 'スコアを構築中';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '7日中$days日記録済み。ログを続けてスコアを解除しましょう！';
  }

  @override
  String get dayMon => '月';

  @override
  String get dayTue => '火';

  @override
  String get dayWed => '水';

  @override
  String get dayThu => '木';

  @override
  String get dayFri => '金';

  @override
  String get daySat => '土';

  @override
  String get daySun => '日';

  @override
  String get proverbEdimusUtVivamus => '生きるために食べる、食べるために生きるのではない';

  @override
  String get proverbValetudobonum => '健康は最大の財産';

  @override
  String get proverbNaturaNonFacit => '自然は飛躍しない、進歩は段階的';

  @override
  String get proverbViresAcquirit => '進むにつれて力を得る';

  @override
  String get proverbAnimaSana => '健全な体に健全な魂';

  @override
  String get proverbQuiBeneBibit => 'よく飲む者はよく眠る';

  @override
  String get proverbMediceCura => '医者よ、自らを癒せ';

  @override
  String get proverbNonEstVivere => '生きることは人生ではなく、健康であること';

  @override
  String get proverbSanusPerAquam => '水による健康';

  @override
  String get proverbSimiliaSimilibus => '似たものが似たものを治す';

  @override
  String get proverbVitaBrevis => '人生は短く、技術は長い';

  @override
  String get proverbMensAgitat => '精神が物質を動かす';

  @override
  String get proverbLaborOmniaVincit => '努力はすべてに勝つ';

  @override
  String get proverbCitiusAltiusFortius => 'より速く、より高く、より強く';

  @override
  String get proverbCibusEstMedicina => '食べ物を薬としよう';

  @override
  String get proverbVincitQuiPatitur => '耐える者が勝つ';

  @override
  String get proverbTempusFugit => '時は飛ぶ、今日動こう';

  @override
  String get proverbCarpeDiem => '今日を生きよう';

  @override
  String get profileChangeName => '名前を変更';

  @override
  String get profileYourName => 'あなたの名前';

  @override
  String get profileGoalLabel => '目標';

  @override
  String get profileGoalQuestion => 'あなたの目標は？';

  @override
  String get profilePlanRecalculate => 'プランは自動的に再計算されます';

  @override
  String get profileAlreadyThere => 'もう達成しています！';

  @override
  String get profileEstimateMonth => '約1ヶ月';

  @override
  String profileEstimateMonths(int count) {
    return '約$countヶ月';
  }

  @override
  String profileCurrentWeight(String weight) {
    return '現在の体重: $weight kg';
  }

  @override
  String get profileTargetWeight => '目標体重 (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return '見積もり: $estimate';
  }

  @override
  String get profileNewPlan => '新しいプラン';

  @override
  String get profileKcalPerDay => 'kcal / 日';

  @override
  String get profileTips => 'ヒント';

  @override
  String get profileConfirmGoal => '目標を確認';

  @override
  String get goalDescSlabesc => '約500 kcal/日のカロリー不足。筋肉量を維持するために高タンパク質に焦点。';

  @override
  String get goalDescMentin => 'TDEEレベルのカロリー。安定のためのバランスの取れたマクロ。';

  @override
  String get goalDescMasa => '約300 kcal/日のカロリー余剰。高タンパク質 + 筋力トレーニング。';

  @override
  String get goalDescRemodelare => '高タンパク質でTDEEレベルのカロリー。脂肪を筋肉に置き換え。';

  @override
  String get goalDescLongevitate => 'わずかなカロリー不足（約200 kcal）。抗炎症性、栄養豊富な食事。';

  @override
  String get goalDescPerformanta => '約400 kcal/日のカロリー余剰。エネルギーと回復のための高炭水化物。';

  @override
  String get goalTipSlabesc1 => '少量で頻繁な食事';

  @override
  String get goalTipSlabesc2 => '毎食タンパク質を';

  @override
  String get goalTipSlabesc3 => '1日2-3Lの水分補給';

  @override
  String get goalTipMentin1 => '毎日の一貫性';

  @override
  String get goalTipMentin2 => '食事の多様性';

  @override
  String get goalTipMentin3 => '適度な運動';

  @override
  String get goalTipMasa1 => 'トレーニング後: タンパク質 + 炭水化物';

  @override
  String get goalTipMasa2 => '回復のために7-8時間の睡眠';

  @override
  String get goalTipMasa3 => '段階的なトレーニング';

  @override
  String get goalTipRemodelare1 => '週4回の筋力トレーニング';

  @override
  String get goalTipRemodelare2 => '体重1kgあたり2gのタンパク質';

  @override
  String get goalTipRemodelare3 => '忍耐 — 3-6ヶ月かかります';

  @override
  String get goalTipLongevitate1 => '毎日カラフルな野菜';

  @override
  String get goalTipLongevitate2 => '週2回の脂肪の多い魚';

  @override
  String get goalTipLongevitate3 => '1日30分のウォーキング';

  @override
  String get goalTipPerformanta1 => 'トレーニング前に炭水化物';

  @override
  String get goalTipPerformanta2 => 'アクティブリカバリー';

  @override
  String get goalTipPerformanta3 => '栄養のピリオダイゼーション';

  @override
  String get authPasswordNeedsUppercase => 'パスワードには大文字を1つ以上含めてください';

  @override
  String get authPasswordNeedsNumber => 'パスワードには数字を1つ以上含めてください';

  @override
  String get authPasswordNeedsSpecial => 'パスワードには特殊文字を1つ以上含めてください';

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
  String get wellnessSleepExplanation => '昨夜の睡眠時間と質';

  @override
  String get wellnessSleepTip => '最適な回復のために7-9時間の睡眠を目指しましょう';

  @override
  String get sleepTrackingTitle => '睡眠';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => '睡眠データはまだありません';

  @override
  String get sleepLogManually => '睡眠を記録';

  @override
  String get sleepFromAppleWatch => 'Apple Watchから';

  @override
  String get sleepDebtTitle => '睡眠負債';

  @override
  String sleepDebtHours(String hours) {
    return '$hours時間不足';
  }

  @override
  String get sleepNoDebt => 'おめでとうございます！睡眠負債なし';

  @override
  String sleepRecoveryEstimate(int nights) {
    return '約$nights晩で回復';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7日間平均：$hours時間';
  }

  @override
  String get sleepOptimalRange => '最適範囲：7-9時間';

  @override
  String get sleepDialogTitle => '昨夜何時間眠りましたか？';

  @override
  String get sleepDialogSubtitle => '心配いりません、改善への一歩です！';

  @override
  String get sleepDialogSave => '保存';

  @override
  String get sleepDialogCancel => 'キャンセル';

  @override
  String sleepDialogHours(String hours) {
    return '$hours時間';
  }

  @override
  String get sleepQualityGreat => '素晴らしい睡眠！';

  @override
  String get sleepQualityGood => 'よく眠れました！';

  @override
  String get sleepQualityFair => 'もう少し頑張れます';

  @override
  String get sleepQualityPoor => 'もっと睡眠が必要です';

  @override
  String get sleepTipBedtime => '毎日同じ時間に就寝しましょう';

  @override
  String get sleepTipNoPhone => '就寝30分前はスマホを控えて';

  @override
  String get sleepTipTemperature => '室温：18-20°C';

  @override
  String get sleepSaved => '睡眠を記録しました！';

  @override
  String get privacySleepData =>
      'Apple Healthに接続すると、回復スコアと睡眠負債を計算するために睡眠データも読み取ります。';

  @override
  String get paywallTitle => 'あなたの可能性を解き放とう';

  @override
  String get paywallSubtitle => 'すべてのプレミアム機能にアクセス';

  @override
  String get levelBeginner => 'ビギナー';

  @override
  String get levelWarrior => 'ウォリアー';

  @override
  String get levelChampion => 'チャンピオン';

  @override
  String get levelLegend => 'レジェンド';

  @override
  String levelUp(String level) {
    return 'レベル$levelに到達しました！';
  }

  @override
  String get dailyMissions => 'デイリーミッション';

  @override
  String missionScanMeals(int count) {
    return '$count食をスキャン';
  }

  @override
  String missionDrinkWater(int count) {
    return '水を$count杯飲む';
  }

  @override
  String get missionStayUnder => 'カロリー制限内に収める';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => '体重を減らしたい';

  @override
  String get onboardingGoalMuscle => '筋肉をつけたい';

  @override
  String get onboardingGoalMaintain => '体重を維持したい';

  @override
  String get onboardingAboutTitle => 'あなたについて教えてください';

  @override
  String get onboardingPlanReady => 'プランの準備ができました！';

  @override
  String get onboardingStartNow => '今すぐ始める';

  @override
  String get scanLimitReached => '無料スキャンの上限に達しました';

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
    return '残り$count回スキャン可能';
  }

  @override
  String get scansUnlimited => 'スキャン無制限';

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
  String get gymWorkouts => 'ワークアウト';

  @override
  String get gymNewWorkout => '新しいワークアウト';

  @override
  String get gymFromTemplate => 'テンプレートから';

  @override
  String get gymDiscoverPrograms => 'プログラムを探す';

  @override
  String get gymWorkoutHistory => 'ワークアウト履歴';

  @override
  String gymWorkoutCount(Object count) {
    return '$count回のワークアウト';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days日連続';
  }

  @override
  String get gymFinish => '終了';

  @override
  String get gymDiscard => '破棄';

  @override
  String get gymDiscardTitle => 'ワークアウトを破棄しますか？';

  @override
  String get gymDiscardMessage => 'このワークアウトのすべての進捗が失われます。';

  @override
  String get gymContinue => '続ける';

  @override
  String get gymWorkoutSummary => 'ワークアウトまとめ';

  @override
  String get gymDuration => '時間';

  @override
  String get gymTotalVolume => '総ボリューム';

  @override
  String get gymCompletedSets => '完了したセット';

  @override
  String get gymRecords => '記録';

  @override
  String get gymSave => '保存';

  @override
  String get gymContinueWorkout => 'ワークアウトを続ける';

  @override
  String get gymAddExercise => '種目を追加';

  @override
  String get gymAddExercises => '種目を追加して始めましょう';

  @override
  String get gymAddSet => 'セットを追加';

  @override
  String get gymAddNote => 'メモを追加';

  @override
  String get gymDeleteExercise => '種目を削除';

  @override
  String get gymTapToComplete => 'タップして完了';

  @override
  String gymPrevious(Object reps, Object weight) {
    return '前回: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'セット完了';

  @override
  String get gymWeight => '重量 (KG)';

  @override
  String get gymReps => '回数';

  @override
  String get gymSets => 'セット';

  @override
  String get gymWorkoutName => 'ワークアウト名';

  @override
  String gymPersonalRecords(Object count) {
    return '$count件の自己ベスト更新！';
  }

  @override
  String get gymRestTimer => '休憩';

  @override
  String get gymSkip => 'スキップ';

  @override
  String get gymSet => 'セット';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => '回';

  @override
  String get pickerTitle => '種目を選ぶ';

  @override
  String get pickerReset => 'リセット';

  @override
  String get pickerSearch => '種目を検索...';

  @override
  String get pickerAdd => '追加';

  @override
  String pickerSelected(Object count) {
    return '$count種目を選択中';
  }

  @override
  String get pickerAll => 'すべて';

  @override
  String get pickerChest => '胸';

  @override
  String get pickerBack => '背中';

  @override
  String get pickerShoulders => '肩';

  @override
  String get pickerBiceps => '上腕二頭筋';

  @override
  String get pickerTriceps => '上腕三頭筋';

  @override
  String get pickerLegs => '脚';

  @override
  String get pickerCore => '体幹';

  @override
  String get pickerCardio => '有酸素';

  @override
  String get pickerFullBody => '全身';

  @override
  String get pickerNoResults => '種目が見つかりません';

  @override
  String get pickerTryAnother => '別の検索ワードを試すか、新しく作成してください';

  @override
  String get pickerCreateExercise => '種目を作成';

  @override
  String get pickerExerciseName => '種目名';

  @override
  String get pickerMuscleGroup => '筋肉グループ';

  @override
  String get pickerEquipment => '器具';

  @override
  String get pickerCreate => '作成';

  @override
  String get pickerBarbell => 'バーベル';

  @override
  String get pickerDumbbell => 'ダンベル';

  @override
  String get pickerMachine => 'マシン';

  @override
  String get pickerCable => 'ケーブル';

  @override
  String get pickerBodyweight => '自重';

  @override
  String get pickerKettlebell => 'ケトルベル';

  @override
  String get pickerBand => 'バンド';

  @override
  String get leaderboardTitle => 'リーダーボード';

  @override
  String get leaderboardLongevity => '長寿';

  @override
  String get leaderboardStreak => '連続日数';

  @override
  String get leaderboardExercises => 'エクササイズ';

  @override
  String get leaderboardFriends => '友達';

  @override
  String get leaderboardGlobal => 'グローバル';

  @override
  String get leaderboardGroups => 'グループ';

  @override
  String get leaderboardPts => 'ポイント';

  @override
  String get leaderboardDays => '日';

  @override
  String get leaderboardMin => '分';

  @override
  String get leaderboardEmpty => '友達を招待して競い合おう！';

  @override
  String get leaderboardEmptySubtitle => '友達に招待やチャレンジを送って\nリーダーボードを駆け上がろう。';

  @override
  String get leaderboardInviteFriends => '友達を招待';

  @override
  String get leaderboardError => 'リーダーボードの読み込みエラー';

  @override
  String get groupsTitle => 'グループ';

  @override
  String get groupsCode => 'コード';

  @override
  String get groupsCreateTitle => '新しいグループを作成';

  @override
  String get groupsCreateSubtitle => '友達を招待して一緒に競い合おう。';

  @override
  String get groupsName => 'グループ名';

  @override
  String get groupsNameHint => '例：フィットネスチーム';

  @override
  String get groupsDescription => '説明（任意）';

  @override
  String get groupsDescriptionHint => '例：週間チャレンジ';

  @override
  String get groupsCreate => '作成';

  @override
  String get groupsJoinTitle => 'グループに参加';

  @override
  String get groupsJoinSubtitle => '友達の招待コードを入力してください。';

  @override
  String get groupsInviteCode => '招待コード';

  @override
  String get groupsInviteCodeHint => '例：ABC12345';

  @override
  String get groupsJoin => '参加';

  @override
  String get groupsError => 'グループの読み込みエラー';

  @override
  String groupsMembers(Object count) {
    return '$count人のメンバー';
  }

  @override
  String get groupsLeaveTitle => 'グループを退出';

  @override
  String groupsLeaveMessage(Object name) {
    return '「$name」を本当に退出しますか？\n招待コードでいつでも再参加できます。';
  }

  @override
  String get groupsCancel => 'キャンセル';

  @override
  String get groupsLeave => '退出';

  @override
  String get groupsDetails => 'グループ詳細';

  @override
  String get groupsCopied => 'コードをコピーしました！';

  @override
  String get groupsNoMembers => 'メンバーがいません';

  @override
  String get groupsInviteMembers => '招待コードで友達を招待しましょう。';

  @override
  String get groupsNoResults => 'まだ結果がありません';

  @override
  String get groupsLeaderboardWillAppear => 'グループのリーダーボードがここに表示されます。';

  @override
  String get groupsCreator => '作成者';

  @override
  String get groupsAdmin => '管理者';

  @override
  String get challengeTitle => 'チャレンジ';

  @override
  String get challengeSteps => '歩数';

  @override
  String get challengeCalories => 'カロリー';

  @override
  String get challengeExercises => 'エクササイズ';

  @override
  String get challengeWater => '水分';

  @override
  String get challengeLeaderboard => 'チャレンジリーダーボード';

  @override
  String challengeParticipants(Object count) {
    return '$count人の参加者';
  }

  @override
  String get challengeError => '読み込みエラー';

  @override
  String get challengeNotFound => 'チャレンジが見つかりません';

  @override
  String get challengeNoParticipants => 'まだ参加者がいません';

  @override
  String get challengeCompleted => '完了';

  @override
  String get challengeLastDay => '最終日';

  @override
  String get challengeOneDay => '残り1日';

  @override
  String challengeDaysLeft(Object days) {
    return '残り$days日';
  }

  @override
  String get challengeNewChallenge => '新しいチャレンジ';

  @override
  String get challengeNoActive => 'アクティブなチャレンジはありません';

  @override
  String get challengeCreateMotivation => 'チームを奮い立たせるチャレンジを作ろう。';

  @override
  String get challengeYourProgress => 'あなたの進捗';

  @override
  String get calorieRemaining => '残り';

  @override
  String calorieOf(Object target) {
    return '$target kcalのうち';
  }

  @override
  String get paywallTerms => '利用規約';

  @override
  String get paywallPrivacy => 'プライバシー';

  @override
  String get exerciseCompleted => 'エクササイズ完了！';

  @override
  String get homeLeaderboardTitle => 'リーダーボード＆チャレンジ';

  @override
  String get homeLeaderboardSubtitle => '友達と競い合おう';

  @override
  String get challengeDefault => 'チャレンジ';

  @override
  String get challengeFinished => '完了';

  @override
  String get challengeLoadError => 'チャレンジの読み込みエラー';

  @override
  String get challengeParticipantsError => '参加者の読み込みエラー';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% 完了';
  }

  @override
  String get challengeStreak => '連続記録';

  @override
  String get challengeWorkouts => 'ワークアウト';

  @override
  String get groupDetailAdmin => '管理者';

  @override
  String get groupDetailCancel => 'キャンセル';

  @override
  String get groupDetailChallenges => 'チャレンジ';

  @override
  String get groupDetailChallengesError => 'チャレンジの読み込みエラー';

  @override
  String get groupDetailCodeCopied => 'コードをコピーしました！';

  @override
  String get groupDetailCompleted => '完了';

  @override
  String get groupDetailCreateChallengeHint => 'チームを盛り上げるチャレンジを作成しましょう。';

  @override
  String get groupDetailCreator => '作成者';

  @override
  String get groupDetailInvite => '招待';

  @override
  String get groupDetailInviteHint => '招待コードで友達を招待しましょう。';

  @override
  String groupDetailJoinedDate(Object date) {
    return '$dateから';
  }

  @override
  String get groupDetailLeaderboard => 'ランキング';

  @override
  String get groupDetailLeaderboardEmpty => 'グループのランキングがここに表示されます。';

  @override
  String get groupDetailLeave => '退出';

  @override
  String groupDetailLeaveMessage(Object name) {
    return '本当に「$name」を退出しますか？\n招待コードでいつでも再参加できます。';
  }

  @override
  String get groupDetailLeaveTitle => 'グループを退出';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count人のメンバー';
  }

  @override
  String get groupDetailMembers => 'メンバー';

  @override
  String get groupDetailMembersError => 'メンバーの読み込みエラー';

  @override
  String get groupDetailNewChallenge => '新しいチャレンジ';

  @override
  String get groupDetailNoChallenges => 'アクティブなチャレンジなし';

  @override
  String get groupDetailNoMembers => 'メンバーなし';

  @override
  String get groupDetailNoResults => 'まだ結果がありません';

  @override
  String get groupDetailTitle => 'グループ詳細';

  @override
  String get groupsCodeHint => '例: ABC12345';

  @override
  String get groupsCodeLabel => '招待コード';

  @override
  String get groupsCreateGroup => '作成';

  @override
  String get groupsCreateNew => '新しいグループ';

  @override
  String get groupsDescriptionLabel => '説明（任意）';

  @override
  String get groupsEmptySubtitle => 'グループを作成するか、コードで参加しましょう。';

  @override
  String get groupsEmptyTitle => 'まだグループがありません';

  @override
  String get groupsHaveCode => 'コードをお持ちですか？';

  @override
  String groupsMemberCount(Object count) {
    return '$count人のメンバー';
  }

  @override
  String get groupsNameLabel => 'グループ名';

  @override
  String get groupsNewGroup => '新しいグループ';

  @override
  String get gymActiveProgram => '実行中のプログラム';

  @override
  String get gymActiveWorkout => '実行中のワークアウト';

  @override
  String get gymChooseTemplate => 'テンプレートを選択';

  @override
  String gymDaysAgo(Object days) {
    return '$days日前';
  }

  @override
  String get gymEmptySubtitle => '最初のワークアウトを始めて進捗を記録しましょう。';

  @override
  String get gymEmptyTitle => 'まだワークアウトがありません';

  @override
  String get gymMyTemplates => 'マイテンプレート';

  @override
  String get gymNameWorkout => 'ワークアウト名を入力';

  @override
  String get gymNoTemplates => '保存済みのテンプレートなし';

  @override
  String get gymStartNow => '今すぐ開始';

  @override
  String get gymStartWorkout => 'ワークアウトを開始';

  @override
  String get gymToday => '今日';

  @override
  String gymWeeksAgo(Object weeks) {
    return '$weeks週間前';
  }

  @override
  String get gymYesterday => '昨日';

  @override
  String get leaderboardInviteSubtitle => '友達に招待やチャレンジを送って\nランキングを上げましょう。';

  @override
  String get leaderboardInviteTitle => '友達を招待して競い合おう！';

  @override
  String get paywallAppStoreRating => 'App Storeで4.8';

  @override
  String get quoteText_mens_sana => '健全なる精神は健全なる身体に宿る';

  @override
  String get quoteSub_mens_sana => '良い人生の土台';

  @override
  String get quoteText_carpe_diem => '今日を掴め、明日を当てにするな';

  @override
  String get quoteSub_carpe_diem => '今日を最大限に生きよう';

  @override
  String get quoteText_per_aspera => '困難を越えて星々へ';

  @override
  String get quoteSub_per_aspera => '困難があなたを強くする';

  @override
  String get quoteText_veni_vidi_vici => '来た、見た、勝った';

  @override
  String get quoteSub_veni_vidi_vici => '勝利は決意ある者のもの';

  @override
  String get quoteText_cibus_est_medicina => '食べ物をあなたの薬にしなさい';

  @override
  String get quoteSub_cibus_est_medicina => 'そうすれば薬はいらない';

  @override
  String get quoteText_obstacles => '道の障害物が道そのものになる';

  @override
  String get quoteSub_obstacles => '行動の妨げが行動を前進させる';

  @override
  String get quoteText_suffer_discipline => '苦しみを選べ：規律か後悔か';

  @override
  String get quoteSub_suffer_discipline => '規律の重さはグラム、後悔の重さはトン';

  @override
  String get quoteText_socrates_shame => '老いることは恥ずかしいことだ';

  @override
  String get quoteSub_socrates_shame => '自分の身体がどうなれるか見ずに';

  @override
  String get quoteText_seneca_body => '人生が短いのではない';

  @override
  String get quoteSub_seneca_body => '多くを浪費しているのだ';

  @override
  String get quoteText_aristotle_habit => '人は繰り返し行うことの集大成である';

  @override
  String get quoteSub_aristotle_habit => '卓越は行為ではなく習慣である';

  @override
  String get quoteText_ali_impossible => '不可能とはただの意見だ';

  @override
  String get quoteSub_ali_impossible => '成長させてくれる挑戦だ';

  @override
  String get quoteText_schwarzenegger => '最後の一回が成長をもたらす';

  @override
  String get quoteSub_schwarzenegger => '最もつらい反復こそが重要だ';

  @override
  String get quoteText_jordan_fail => 'キャリアで9,000回以上失敗した';

  @override
  String get quoteSub_jordan_fail => 'だからこそ成功した';

  @override
  String get quoteText_nike => 'あなたの身体はほぼ何でもできる';

  @override
  String get quoteSub_nike => '説得すべきは心だ';

  @override
  String get quoteText_bruce_lee => '一万種の蹴りを練習した者は恐れない';

  @override
  String get quoteSub_bruce_lee => '一つの蹴りを一万回練習した者を恐れる';

  @override
  String get quoteText_gutta_cavat => '雨垂れ石を穿つ';

  @override
  String get quoteSub_gutta_cavat => '力ではなく、根気によって';

  @override
  String get quoteText_labor_omnia_vincit => '努力はすべてに打ち勝つ';

  @override
  String get quoteSub_labor_omnia_vincit => '継続的な努力はあらゆる障害を克服する';

  @override
  String get quoteText_consistency => 'どんなにゆっくりでも構わない';

  @override
  String get quoteSub_consistency => '立ち止まりさえしなければ';

  @override
  String get quoteText_mandela => '何事も成し遂げるまでは不可能に見える';

  @override
  String get quoteSub_mandela => '成し遂げるまでは';

  @override
  String get quoteText_churchill => '成功は最終的なものではなく、失敗は致命的なものではない';

  @override
  String get quoteSub_churchill => '大切なのは続ける勇気だ';

  @override
  String get quoteText_da_vinci => 'シンプルさは究極の洗練である';

  @override
  String get quoteSub_da_vinci => 'シンプルに食べ、よく生きよ';

  @override
  String get quoteText_gandhi_health => '健康こそ本当の富である';

  @override
  String get quoteSub_gandhi_health => '金銀の欠片ではない';

  @override
  String get quoteText_water_life => '水はすべての自然の原動力である';

  @override
  String get quoteSub_water_life => '一杯ごとにバランスに近づく';

  @override
  String get quoteText_sleep_power => '睡眠は最良の薬である';

  @override
  String get quoteSub_sleep_power => '休んだ身体は強い身体';

  @override
  String get quoteText_beginning => '始まりはすべての半分';

  @override
  String get quoteSub_beginning => '最も難しい一歩は最初の一歩 — もう踏み出した';

  @override
  String get workoutTitle => 'トレーニング';

  @override
  String get workoutSelectProgram => 'プログラムを選択';

  @override
  String get workoutContinueWhereLeft => '前回の続きから';

  @override
  String get workoutExercisesIncluded => '含まれるエクササイズ';

  @override
  String get workoutStartWorkout => 'トレーニング開始';

  @override
  String get workoutCustomize => 'カスタマイズ';

  @override
  String workoutEstimatedMin(int min) {
    return '約$min分';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count種目';
  }

  @override
  String get workoutPause => '休憩';

  @override
  String get workoutSkipRest => '休憩をスキップ';

  @override
  String get workoutFinishBtn => '終了';

  @override
  String get workoutCompleteTitle => 'トレーニング完了！';

  @override
  String get workoutExercises => 'エクササイズ';

  @override
  String get workoutSets => 'セット';

  @override
  String get workoutVolume => 'ボリューム';

  @override
  String get workoutCalories => 'カロリー';

  @override
  String get workoutSave => 'トレーニングを保存';

  @override
  String get workoutReview => '確認';

  @override
  String get workoutAddSet => 'セット追加';

  @override
  String get workoutSetLabel => 'セット';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => '回';

  @override
  String get workoutDurationLabel => '時間';

  @override
  String get workoutMinLabel => '分';

  @override
  String get workoutUnfinishedTitle => '未完了のセット';

  @override
  String workoutUnfinishedMessage(int count) {
    return '残り$countセットあります。終了しますか？';
  }

  @override
  String get workoutCancel => 'キャンセル';

  @override
  String get workoutDiscardTitle => 'トレーニングを破棄しますか？';

  @override
  String get workoutDiscardMessage => 'すべての進捗が失われます。';

  @override
  String get workoutContinue => '続ける';

  @override
  String get workoutDiscard => '破棄';

  @override
  String get workoutChooseFirst => '最初のトレーニングを選ぼう';

  @override
  String workoutMinutes(int min) {
    return '$min分';
  }

  @override
  String get workoutChest => '胸';

  @override
  String get workoutBack => '背中';

  @override
  String get workoutLegs => '脚';

  @override
  String get workoutShoulders => '肩';

  @override
  String get workoutArms => '腕';

  @override
  String get workoutFullBody => '全身';

  @override
  String get workoutCardio => '有酸素';

  @override
  String get workoutCustom => 'カスタム';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => '自分で作成';

  @override
  String workoutWorkoutName(String name) {
    return '$nameトレーニング';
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
  String get sourcesTitle => '科学的根拠';

  @override
  String get sourcesCategoryCalories => 'カロリーと代謝';

  @override
  String get sourcesCategoryMacros => 'マクロ栄養素';

  @override
  String get sourcesCategoryBmi => '体格指数（BMI）';

  @override
  String get sourcesCategoryLongevity => '長寿スコア';

  @override
  String get sourcesCaloriesDesc =>
      '基礎代謝量（BMR）を算出するための標準式で、Calora Ai が1日のカロリー必要量を推定するために使用しています。';

  @override
  String get sourcesMacrosDesc =>
      'Institute of Medicine が定めたAMDR範囲を使用して、タンパク質・炭水化物・脂質の目標値を算出しています。';

  @override
  String get sourcesBmiDesc => 'WHOが採用するBMI分類で、低体重・普通体重・過体重・肥満のカテゴリを定義しています。';

  @override
  String get sourcesLongevityTitle => '免責事項 — 推定指標について';

  @override
  String get sourcesLongevityDesc =>
      'Calora Ai に表示される長寿スコアは、BMI・身体活動・栄養目標に基づく推定指標です。医学的診断を意味するものではなく、医師への相談に代わるものでもありません。';

  @override
  String get planCitationsHeading => '科学的根拠';

  @override
  String get planCitationCalories => '• カロリー：Mifflin-St Jeor 式（PMID 2305711）';

  @override
  String get planCitationMacros => '• マクロ栄養素：AMDR範囲（NIH）';

  @override
  String get planCitationBmi => '• BMI：WHO分類';

  @override
  String get planCitationLongevityDisclaimer =>
      '長寿スコアは推定指標であり、医学的診断ではありません。個別のアドバイスについては医師にご相談ください。';

  @override
  String get planCitationViewAll => 'すべての情報源を見る →';

  @override
  String get restorePurchasesTitle => '購入を復元';

  @override
  String get restoreSuccess => '購入が正常に復元されました！';

  @override
  String get restoreNoneFound => '以前の購入が見つかりませんでした。';
}
