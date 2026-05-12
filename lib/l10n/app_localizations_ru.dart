// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTagline => 'Ешь хорошо. Живи долго.';

  @override
  String get navHome => 'Главная';

  @override
  String get navRecipes => 'Рецепты';

  @override
  String get navWellness => 'Здоровье';

  @override
  String get navProfile => 'Профиль';

  @override
  String get authTagline => 'Ешь хорошо. Живи долго.';

  @override
  String get authEmailHint => 'Введите адрес электронной почты';

  @override
  String get authEmailInvalid => 'Неверный адрес электронной почты';

  @override
  String get authPasswordHint => 'Введите пароль';

  @override
  String get authPasswordMinLength =>
      'Пароль должен содержать не менее 6 символов';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authSignUp => 'Создать аккаунт';

  @override
  String get authNoAccount => 'Нет аккаунта? Создайте его';

  @override
  String get authHasAccount => 'Уже есть аккаунт? Войдите';

  @override
  String get onboardingWelcomeTitle => 'Ешь хорошо. Живи долго.';

  @override
  String get onboardingStartJourney => 'Начать путь';

  @override
  String get onboardingTellUsAboutYou => 'Расскажите о себе';

  @override
  String get onboardingPersonalizeDesc =>
      'Нам нужно немного информации, чтобы персонализировать ваш план.';

  @override
  String get onboardingFirstName => 'Имя';

  @override
  String get onboardingFirstNameHint => 'Как вас зовут?';

  @override
  String get onboardingSex => 'Пол';

  @override
  String get onboardingSexMale => 'Мужской';

  @override
  String get onboardingSexFemale => 'Женский';

  @override
  String get onboardingAge => 'Возраст';

  @override
  String get onboardingWeightKg => 'Вес (кг)';

  @override
  String get onboardingHeightCm => 'Рост (см)';

  @override
  String get onboardingContinue => 'Продолжить';

  @override
  String get onboardingGoalTitle => 'Какова ваша цель?';

  @override
  String get onboardingActivityTitle => 'Насколько вы активны?';

  @override
  String get onboardingDailyPlan => 'Ваш дневной план';

  @override
  String get onboardingKcalPerDay => 'ккал / день';

  @override
  String get onboardingProtein => 'Белки';

  @override
  String get onboardingCarbs => 'Углеводы';

  @override
  String get onboardingFat => 'Жиры';

  @override
  String get onboardingLetsStart => 'Начнём!';

  @override
  String get goalLoseWeight => 'Похудеть';

  @override
  String get goalMaintain => 'Поддержание веса';

  @override
  String get goalMuscle => 'Набрать мышцы';

  @override
  String get goalRemodel => 'Рекомпозиция тела';

  @override
  String get goalLongevity => 'Долголетие';

  @override
  String get goalPerformance => 'Производительность';

  @override
  String get activitySedentary => 'Малоподвижный';

  @override
  String get activitySedentaryDesc => 'Офис, машина, диван. Признаю.';

  @override
  String get activityLightlyActive => 'Слегка активный';

  @override
  String get activityLightlyActiveDesc =>
      'Короткие прогулки, лёгкая активность.';

  @override
  String get activityModeratelyActive => 'Умеренно активный';

  @override
  String get activityModeratelyActiveDesc => 'Тренировки 3–5 раз в неделю.';

  @override
  String get activityVeryActive => 'Очень активный';

  @override
  String get activityVeryActiveDesc =>
      'Интенсивные тренировки почти каждый день.';

  @override
  String get activityAthlete => 'Спортсмен';

  @override
  String get activityAthleteDesc => 'Ежедневные спортивные тренировки.';

  @override
  String get greetingMorning => 'Доброе утро';

  @override
  String get greetingAfternoon => 'Добрый день';

  @override
  String get greetingEvening => 'Добрый вечер';

  @override
  String get mealTypeBreakfast => 'Завтрак';

  @override
  String get mealTypeLunch => 'Обед';

  @override
  String get mealTypeDinner => 'Ужин';

  @override
  String get mealTypeSnack => 'Перекус';

  @override
  String get homeCaloriesConsumed => 'ккал потреблено';

  @override
  String homeRemainingCalories(int count) {
    return 'осталось $count';
  }

  @override
  String get homeTodaysMeals => 'Приёмы пищи за сегодня';

  @override
  String get homeAdd => 'Добавить';

  @override
  String get homePhotographFirstMeal => 'Сфотографируйте ваш первый приём пищи';

  @override
  String get homeScanFood => 'Сканировать еду';

  @override
  String get homeDeleteMealTitle => 'Удалить приём пищи?';

  @override
  String get homeDeleteMealConfirm => 'Это действие нельзя отменить.';

  @override
  String get homeLoadingMealsError => 'Ошибка загрузки приёмов пищи.';

  @override
  String get waterTitle => 'Вода';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target стаканов';
  }

  @override
  String get macroProtein => 'Белки';

  @override
  String get macroCarbs => 'Углеводы';

  @override
  String get macroFat => 'Жиры';

  @override
  String get cameraAddMeal => 'Добавить приём пищи';

  @override
  String get cameraPhotoOrGallery =>
      'Сфотографируйте или выберите изображение вашей еды';

  @override
  String get cameraPhotograph => 'Сделать фото';

  @override
  String get cameraOpenCamera => 'Открыть камеру';

  @override
  String get cameraChooseGallery => 'Выбрать из галереи';

  @override
  String get cameraSelectExisting => 'Выбрать существующее фото';

  @override
  String get cameraAnalyzing => 'Calora Ai анализирует...';

  @override
  String get cameraIdentifying => 'Определение продуктов...';

  @override
  String get cameraCalculating => 'Расчёт питательных веществ...';

  @override
  String get cameraAnalysisError => 'Ошибка анализа:';

  @override
  String get analysisKilocalories => 'килокалории';

  @override
  String get analysisProtein => 'Белки';

  @override
  String get analysisCarbs => 'Углеводы';

  @override
  String get analysisFat => 'Жиры';

  @override
  String get analysisTipTitle => 'Совет Calora Ai';

  @override
  String get analysisMealType => 'Тип приёма пищи';

  @override
  String get analysisAddToJournal => 'Добавить в дневник';

  @override
  String get analysisMealAdded => 'Приём пищи успешно добавлен!';

  @override
  String get analysisModify => 'Изменить';

  @override
  String get analysisRetakePhoto => 'Переснять фото';

  @override
  String get analysisUserNotAuth => 'Пользователь не авторизован';

  @override
  String get recipesTitle => 'Рецепты';

  @override
  String get recipesSearchPlaceholder => 'Поиск рецептов...';

  @override
  String get recipesCategoryAll => 'Все';

  @override
  String get recipesCategoryBreakfast => 'Завтрак';

  @override
  String get recipesCategoryLunch => 'Обед';

  @override
  String get recipesCategoryDinner => 'Ужин';

  @override
  String get recipesCategorySnack => 'Перекус';

  @override
  String get recipesCategoryQuick => 'Быстрые';

  @override
  String get recipesCategoryVegetarian => 'Вегетарианские';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Рецепты не найдены';

  @override
  String get recipeNutritionPerServing => 'Пищевая ценность на порцию';

  @override
  String get recipeIngredients => 'Ингредиенты';

  @override
  String get recipePreparationSteps => 'Шаги приготовления';

  @override
  String get recipeServing => 'порция';

  @override
  String get recipeServings => 'порций';

  @override
  String get recipeAddToJournalToday => 'Добавить в сегодняшний дневник';

  @override
  String get recipeAddedToJournal => 'Добавлено в сегодняшний дневник!';

  @override
  String get recipeMustBeAuth => 'Необходимо войти в аккаунт';

  @override
  String get recipeAddedFromCollection =>
      'Рецепт добавлен из коллекции Calora Ai.';

  @override
  String get addRecipeTitle => 'Добавить рецепт';

  @override
  String get addRecipeQuote => 'Мы рождены не только для себя';

  @override
  String get addRecipeRecipeName => 'Название';

  @override
  String get addRecipeRecipeNameHint => 'Название рецепта';

  @override
  String get addRecipePhoto => 'Фото';

  @override
  String get addRecipeChoosePhoto => 'Выбрать фото';

  @override
  String get addRecipeChangePhoto => 'Изменить фото';

  @override
  String get addRecipeIngredients => 'Ингредиенты';

  @override
  String get addRecipeIngredient => 'Ингредиент';

  @override
  String get addRecipeQuantity => 'Количество';

  @override
  String get addRecipeAddIngredient => 'Добавить ингредиент';

  @override
  String get addRecipeSteps => 'Шаги приготовления';

  @override
  String get addRecipeDescribeStep => 'Опишите шаг...';

  @override
  String get addRecipeAddStep => 'Добавить шаг';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Время подготовки (мин)';

  @override
  String get addRecipeServingsCount => 'Порции';

  @override
  String get addRecipeCaloriesPerServing => 'Калории на порцию';

  @override
  String get addRecipeMacrosPerServing => 'Макронутриенты на порцию';

  @override
  String get addRecipeProteinG => 'Белки (г)';

  @override
  String get addRecipeCarbsG => 'Углеводы (г)';

  @override
  String get addRecipeFatG => 'Жиры (г)';

  @override
  String get addRecipeCategory => 'Категория';

  @override
  String get addRecipeSave => 'Сохранить рецепт';

  @override
  String get addRecipeSuccess => 'Рецепт успешно добавлен!';

  @override
  String get addRecipeError => 'Ошибка сохранения. Попробуйте снова.';

  @override
  String get addRecipeAtLeastOneIngredient =>
      'Добавьте хотя бы один ингредиент.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Добавьте хотя бы один шаг приготовления.';

  @override
  String get addRecipeEnterTitle => 'Введите название';

  @override
  String get addRecipeRequired => 'Обязательное поле';

  @override
  String get wellnessExercisesForYou => 'Упражнения для вас';

  @override
  String get wellnessLongevityTips => 'Советы для долгой жизни';

  @override
  String get wellnessLongevityScore => 'Ваш показатель долголетия';

  @override
  String get wellnessLongevityScoreDesc =>
      'Рассчитано на основе серии дней, соблюдения калорий и упражнений';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count дней подряд';
  }

  @override
  String get wellnessBodyRemodeling => 'Рекомпозиция тела';

  @override
  String get wellnessRecommendedExercises => 'Рекомендуемые упражнения';

  @override
  String get wellnessRomeNotBuilt => 'Рим не за один день построили';

  @override
  String get exerciseStretchingName => 'Утренняя растяжка';

  @override
  String get exerciseStretchingDesc =>
      '10 минут растяжки для гибкости и энергии.';

  @override
  String get exerciseSquatsName => 'Приседания';

  @override
  String get exerciseSquatsDesc =>
      '3 подхода × 15 повторений. Основа сильного тела.';

  @override
  String get exerciseGluteBridgeName => 'Ягодичный мостик';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 подхода × 20 повторений. Отлично для рекомпозиции тела.';

  @override
  String get exercisePlankName => 'Планка';

  @override
  String get exercisePlankDesc =>
      '3 × 45 секунд. Сильный корпус = красивая осанка.';

  @override
  String get exercisePostMealWalkName => 'Прогулка после еды';

  @override
  String get exercisePostMealWalkDesc =>
      '15 минут лёгкой ходьбы. Снижает уровень сахара в крови на 30%.';

  @override
  String get exerciseBreathingName => 'Дыхание 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Вдох 4 с, задержка 7 с, выдох 8 с. Снижает стресс.';

  @override
  String get tipHydrationTitle => 'Утренняя гидратация';

  @override
  String get tipHydrationDesc => 'Стакан воды утром активирует метаболизм.';

  @override
  String get tipHarvardPlateTitle => 'Гарвардская тарелка';

  @override
  String get tipHarvardPlateDesc => '½ овощей, ¼ белка, ¼ цельнозерновых.';

  @override
  String get tipPostMealWalkTitle => 'Прогулка после еды';

  @override
  String get tipPostMealWalkDesc =>
      '15 минут ходьбы снижают уровень сахара в крови на 30%.';

  @override
  String get tipSleepTitle => 'Сон 7–8 часов';

  @override
  String get tipSleepDesc => 'Качественный сон — основа здоровья.';

  @override
  String get tipOmega3Title => 'Омега-3';

  @override
  String get tipOmega3Desc => 'Жирная рыба 2–3 раза в неделю.';

  @override
  String get tipStressTitle => 'Стресс и кортизол';

  @override
  String get tipStressDesc =>
      'Медитация снижает уровень кортизола и воспаления.';

  @override
  String get tipEatRainbowTitle => 'Ешьте радугу';

  @override
  String get tipEatRainbowDesc => 'Чем красочнее ваши тарелки, тем здоровее.';

  @override
  String get tipMuscleTitle => 'Мышцы = долголетие';

  @override
  String get tipMuscleDesc => 'Мышечная масса — лучший предиктор долголетия.';

  @override
  String get tipSocialTitle => 'Социальные связи';

  @override
  String get tipSocialDesc =>
      'Здоровые социальные отношения увеличивают продолжительность жизни.';

  @override
  String get tipHydrationStudy =>
      'Достаточная гидратация необходима для обмена веществ, регуляции температуры тела и функции органов. Даже лёгкое обезвоживание может ухудшить когнитивные и физические показатели.';

  @override
  String get tipHarvardPlateStudy =>
      'Диета, богатая овощами (половина тарелки), цельнозерновыми и нежирным белком, снижает риск хронических заболеваний до 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Всего 2-5 минут лёгкой ходьбы после еды значительно снижает скачки глюкозы в крови.';

  @override
  String get tipSleepStudy =>
      'Мета-анализ 1,3 миллиона участников: сон 7-8 часов связан с наименьшим риском смертности.';

  @override
  String get tipOmega3Study =>
      'Регулярное потребление омега-3 жирных кислот из рыбы снижает сердечно-сосудистую смертность на 8%.';

  @override
  String get tipStressStudy =>
      'Систематический обзор показывает, что медитация осознанности значительно снижает уровень кортизола.';

  @override
  String get tipEatRainbowStudy =>
      'Употребление 5 разнообразных порций фруктов и овощей в день связано с 13% снижением общей смертности.';

  @override
  String get tipMuscleStudy =>
      'Сила хвата — более сильный предиктор смертности, чем систолическое артериальное давление.';

  @override
  String get tipSocialStudy =>
      'Мета-анализ 308 849 участников: крепкие социальные связи повышают шансы на выживание на 50%.';

  @override
  String get wellnessTapToReadStudy => 'Нажмите, чтобы прочитать исследование';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Исследование: $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Читать полное исследование';

  @override
  String get profileActiveDays => 'Активных дней';

  @override
  String get profileMealsLogged => 'Приёмов пищи';

  @override
  String get profileAverageCalories => 'Ср. калории';

  @override
  String get profileAchievements => 'Достижения';

  @override
  String get profileBadgeFirstStep => 'Первый шаг';

  @override
  String get profileBadge7Days => '7 дней подряд';

  @override
  String get profileBadge30Days => '30 дней';

  @override
  String get profileBadge50Meals => '50 приёмов пищи';

  @override
  String get profileBadgeFirstRecipe => 'Первый рецепт';

  @override
  String get profileBadge100Days => '100 дней';

  @override
  String get profileYourWeight => 'Ваш вес';

  @override
  String get profileNoRecordYet => 'Записей пока нет';

  @override
  String get profileAddWeight => 'Добавить вес';

  @override
  String get profileWeightKgPlaceholder => 'кг';

  @override
  String get profileSave => 'Сохранить';

  @override
  String get profileWeeklyCalories => 'Калории за неделю';

  @override
  String get profileSettings => 'Настройки';

  @override
  String get profileDarkMode => 'Тёмная тема';

  @override
  String get profileDarkModeAutomatic => 'Меняется автоматически с системой';

  @override
  String get profileNotifications => 'Уведомления';

  @override
  String get profileUnits => 'Единицы измерения';

  @override
  String get profileMetric => 'Метрическая';

  @override
  String get profileSignOut => 'Выйти';

  @override
  String get profileLanguage => 'Язык';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonError => 'Ошибка';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonMeal => 'Приём пищи';

  @override
  String get commonExcellentChoice => 'Отличный выбор!';

  @override
  String get proverbMensSana => 'В здоровом теле — здоровый дух';

  @override
  String get proverbNullaDies => 'Ни дня без прогресса';

  @override
  String get proverbGuttaCavat =>
      'Капля камень точит, постоянство побеждает интенсивность';

  @override
  String get proverbFestinaLente =>
      'Поспешай медленно, результаты приходят постепенно';

  @override
  String get proverbFaberEst => 'Каждый — кузнец своего счастья';

  @override
  String get proverbPerAspera => 'Через тернии к звёздам';

  @override
  String get proverbInMedio => 'Добродетель — в равновесии';

  @override
  String get proverbOmulSfinteste => 'Вы придаёте ценность своим привычкам';

  @override
  String get proverbGrijaDeAzi =>
      'Сегодняшняя забота предотвращает завтрашний ущерб';

  @override
  String get proverbCineSeScola => 'Кто рано встаёт, тому бог подаёт';

  @override
  String get proverbPicaturaMica => 'Маленькая капля точит большой камень';

  @override
  String get cameraAddFood => 'Добавить еду';

  @override
  String get cameraAddFoodDesc => 'Выберите способ добавления';

  @override
  String get cameraScanFood => 'Сканировать еду';

  @override
  String get cameraScanFoodDesc => 'Сделайте фото или выберите из галереи';

  @override
  String get cameraScanBarcode => 'Штрихкод';

  @override
  String get cameraScanBarcodeDesc => 'Сканируйте штрихкод продукта';

  @override
  String get cameraScanLabel => 'Этикетка';

  @override
  String get cameraScanLabelDesc => 'Сфотографируйте этикетку';

  @override
  String get cameraManualEntry => 'Ввод вручную';

  @override
  String get cameraManualEntryDesc => 'Введите пищевую ценность';

  @override
  String get cameraScanFridge => 'Сканировать холодильник';

  @override
  String get cameraScanFridgeDesc => 'Откройте рецепты из ингредиентов';

  @override
  String get manualEntryTitle => 'Добавить вручную';

  @override
  String get manualEntryFoodName => 'Название продукта';

  @override
  String get manualEntryFoodNameHint => 'напр. Куриная грудка';

  @override
  String get manualEntryEstimate => 'Оценить с ИИ';

  @override
  String get manualEntryEstimating => 'Оценка значений...';

  @override
  String get manualEntryEstimated => 'Значения оценены ИИ';

  @override
  String get manualEntryOrManual => 'или заполните вручную';

  @override
  String get manualEntryCalories => 'Калории (ккал)';

  @override
  String get manualEntryProtein => 'Белки (г)';

  @override
  String get manualEntryCarbs => 'Углеводы (г)';

  @override
  String get manualEntryFat => 'Жиры (г)';

  @override
  String get manualEntryQuantity => 'Количество';

  @override
  String get manualEntryQuantityHint => 'напр. 200 г, 1 штука';

  @override
  String get manualEntryAdd => 'Добавить в дневник';

  @override
  String get manualEntrySuccess => 'Продукт успешно добавлен!';

  @override
  String get manualEntryRequiredField => 'Обязательное поле';

  @override
  String get manualEntryInvalidNumber => 'Введите корректное число';

  @override
  String get manualEntryNegativeError => 'Не может быть отрицательным';

  @override
  String get manualEntryHighCalorieWarning => 'Более 2000 ккал за приём пищи';

  @override
  String get wellnessScoreStreak => 'Серия';

  @override
  String get wellnessScoreExercises => 'Упражнения';

  @override
  String get wellnessScoreNutrition => 'Питание';

  @override
  String get wellnessScoreConsistency => 'Постоянство';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points очков';
  }

  @override
  String get wellnessProfileError => 'Ошибка загрузки профиля.';

  @override
  String get barcodeTitle => 'Сканировать штрихкод';

  @override
  String get barcodePointCamera => 'Наведите камеру на штрихкод';

  @override
  String get barcodeProductNotFound => 'Продукт не найден';

  @override
  String get barcodeProductNotFoundDesc => 'Этого продукта нет в базе данных';

  @override
  String get barcodeTryAgain => 'Попробовать снова';

  @override
  String get barcodeAddToJournal => 'Добавить в дневник';

  @override
  String get barcodeNutritionPer100g => 'Пищевая ценность на 100 г';

  @override
  String get barcodeServingSize => 'Размер порции';

  @override
  String get barcodeNoNutrition => 'Информация о пищевой ценности недоступна';

  @override
  String get barcodeProductAdded => 'Продукт успешно добавлен!';

  @override
  String get barcodeServings => 'Порции';

  @override
  String get labelScanTitle => 'Сканировать этикетку';

  @override
  String get labelScanDesc => 'Сфотографируйте этикетку с пищевой ценностью';

  @override
  String get labelAnalyzing => 'Чтение этикетки...';

  @override
  String get fridgeScanTitle => 'Сканировать холодильник';

  @override
  String get fridgeScanDesc => 'Сфотографируйте содержимое холодильника';

  @override
  String get fridgeAnalyzing => 'Анализ содержимого холодильника...';

  @override
  String get fridgeIdentifying => 'Определение ингредиентов...';

  @override
  String get fridgeFindingRecipes => 'Поиск подходящих рецептов...';

  @override
  String get fridgeIngredientsFound => 'Найденные ингредиенты';

  @override
  String get fridgeSuggestedRecipes => 'Предложенные рецепты';

  @override
  String get fridgeNoRecipesFound => 'Подходящих рецептов не найдено';

  @override
  String get fridgeCookThis => 'Приготовить';

  @override
  String fridgeServings(int count) {
    return '$count порций';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count мин';
  }

  @override
  String get languageSelectionTitle => 'Выберите язык';

  @override
  String get languageSelectionContinue => 'Продолжить';

  @override
  String get recipeCatBreakfast => 'Завтрак';

  @override
  String get recipeCatLunch => 'Обед';

  @override
  String get recipeCatDinner => 'Ужин';

  @override
  String get recipeCatSnack => 'Перекус';

  @override
  String get recipeByAuthor => 'от';

  @override
  String get recipeDetailError => 'Ошибка';

  @override
  String get recipeTitle_local_1 => 'Овощной Омлет';

  @override
  String get recipeCat_local_1 => 'Завтрак';

  @override
  String get recipeIng_local_1_0 => 'Яйца';

  @override
  String get recipeIngQty_local_1_0 => '3 шт';

  @override
  String get recipeIng_local_1_1 => 'Красный болгарский перец';

  @override
  String get recipeIngQty_local_1_1 => '½ шт';

  @override
  String get recipeIng_local_1_2 => 'Помидоры черри';

  @override
  String get recipeIngQty_local_1_2 => '5 шт';

  @override
  String get recipeIng_local_1_3 => 'Зелёный лук';

  @override
  String get recipeIngQty_local_1_3 => '2 стебля';

  @override
  String get recipeIng_local_1_4 => 'Сыр фета';

  @override
  String get recipeIngQty_local_1_4 => '30 г';

  @override
  String get recipeIng_local_1_5 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_1_5 => '1 ст. л.';

  @override
  String get recipeIng_local_1_6 => 'Соль и перец';

  @override
  String get recipeIngQty_local_1_6 => 'по вкусу';

  @override
  String get recipeStep_local_1_0 =>
      'Взбейте яйца в миске со щепоткой соли и перца.';

  @override
  String get recipeStep_local_1_1 =>
      'Нарежьте перец и помидоры черри мелкими кубиками, зелёный лук тонкими колечками.';

  @override
  String get recipeStep_local_1_2 =>
      'Разогрейте масло на антипригарной сковороде на среднем огне.';

  @override
  String get recipeStep_local_1_3 =>
      'Влейте взбитые яйца и дайте им схватиться 1-2 минуты.';

  @override
  String get recipeStep_local_1_4 =>
      'Добавьте овощи и раскрошенную фету, сложите омлет и готовьте ещё 2 минуты.';

  @override
  String get recipeTitle_local_2 => 'Куриная Грудка на Гриле';

  @override
  String get recipeCat_local_2 => 'Обед';

  @override
  String get recipeIng_local_2_0 => 'Куриная грудка';

  @override
  String get recipeIngQty_local_2_0 => '200 г';

  @override
  String get recipeIng_local_2_1 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_2_1 => '1 ст. л.';

  @override
  String get recipeIng_local_2_2 => 'Чеснок';

  @override
  String get recipeIngQty_local_2_2 => '2 зубчика';

  @override
  String get recipeIng_local_2_3 => 'Лимон';

  @override
  String get recipeIngQty_local_2_3 => '½ шт';

  @override
  String get recipeIng_local_2_4 => 'Сушёный орегано';

  @override
  String get recipeIngQty_local_2_4 => '1 ч. л.';

  @override
  String get recipeIng_local_2_5 => 'Соль и перец';

  @override
  String get recipeIngQty_local_2_5 => 'по вкусу';

  @override
  String get recipeIng_local_2_6 => 'Микс салатов';

  @override
  String get recipeIngQty_local_2_6 => 'для подачи';

  @override
  String get recipeStep_local_2_0 =>
      'Замаринуйте куриную грудку в масле, выдавленном чесноке, лимонном соке, орегано, соли и перце на 10 минут.';

  @override
  String get recipeStep_local_2_1 =>
      'Разогрейте гриль или сковороду-гриль на сильном огне.';

  @override
  String get recipeStep_local_2_2 =>
      'Готовьте курицу 5-6 минут с каждой стороны до появления золотистых полосок.';

  @override
  String get recipeStep_local_2_3 =>
      'Дайте мясу отдохнуть 3 минуты перед нарезкой.';

  @override
  String get recipeStep_local_2_4 =>
      'Подавайте нарезанным на подушке из салата с долькой лимона.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Завтрак';

  @override
  String get recipeIng_local_3_0 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_3_0 => '60 г';

  @override
  String get recipeIng_local_3_1 => 'Миндальное молоко';

  @override
  String get recipeIngQty_local_3_1 => '150 мл';

  @override
  String get recipeIng_local_3_2 => 'Греческий йогурт';

  @override
  String get recipeIngQty_local_3_2 => '50 г';

  @override
  String get recipeIng_local_3_3 => 'Семена чиа';

  @override
  String get recipeIngQty_local_3_3 => '1 ст. л.';

  @override
  String get recipeIng_local_3_4 => 'Мёд';

  @override
  String get recipeIngQty_local_3_4 => '1 ч. л.';

  @override
  String get recipeIng_local_3_5 => 'Ягоды';

  @override
  String get recipeIngQty_local_3_5 => '50 г';

  @override
  String get recipeIng_local_3_6 => 'Банан';

  @override
  String get recipeIngQty_local_3_6 => '½ шт';

  @override
  String get recipeStep_local_3_0 =>
      'Смешайте овсяные хлопья, миндальное молоко, йогурт и семена чиа в банке.';

  @override
  String get recipeStep_local_3_1 => 'Добавьте мёд и хорошо перемешайте.';

  @override
  String get recipeStep_local_3_2 =>
      'Накройте и поставьте в холодильник на ночь (минимум 6 часов).';

  @override
  String get recipeStep_local_3_3 => 'Утром добавьте ломтики банана и ягоды.';

  @override
  String get recipeTitle_local_4 => 'Смузи Боул';

  @override
  String get recipeCat_local_4 => 'Завтрак';

  @override
  String get recipeIng_local_4_0 => 'Замороженный банан';

  @override
  String get recipeIngQty_local_4_0 => '1 шт';

  @override
  String get recipeIng_local_4_1 => 'Замороженные ягоды';

  @override
  String get recipeIngQty_local_4_1 => '100 г';

  @override
  String get recipeIng_local_4_2 => 'Кокосовое молоко';

  @override
  String get recipeIngQty_local_4_2 => '80 мл';

  @override
  String get recipeIng_local_4_3 => 'Гранола';

  @override
  String get recipeIngQty_local_4_3 => '30 г';

  @override
  String get recipeIng_local_4_4 => 'Семена льна';

  @override
  String get recipeIngQty_local_4_4 => '1 ч. л.';

  @override
  String get recipeIng_local_4_5 => 'Киви';

  @override
  String get recipeIngQty_local_4_5 => '½ шт';

  @override
  String get recipeStep_local_4_0 =>
      'Взбейте замороженный банан, ягоды и кокосовое молоко до густой кремообразной массы.';

  @override
  String get recipeStep_local_4_1 => 'Перелейте в миску.';

  @override
  String get recipeStep_local_4_2 =>
      'Украсьте гранолой, ломтиками киви и семенами льна.';

  @override
  String get recipeTitle_local_5 => 'Тост с Авокадо';

  @override
  String get recipeCat_local_5 => 'Завтрак';

  @override
  String get recipeIng_local_5_0 => 'Цельнозерновой хлеб';

  @override
  String get recipeIngQty_local_5_0 => '2 ломтика';

  @override
  String get recipeIng_local_5_1 => 'Спелое авокадо';

  @override
  String get recipeIngQty_local_5_1 => '1 шт';

  @override
  String get recipeIng_local_5_2 => 'Лимон';

  @override
  String get recipeIngQty_local_5_2 => 'несколько капель';

  @override
  String get recipeIng_local_5_3 => 'Помидоры черри';

  @override
  String get recipeIngQty_local_5_3 => '4 шт';

  @override
  String get recipeIng_local_5_4 => 'Хлопья чили';

  @override
  String get recipeIngQty_local_5_4 => 'по желанию';

  @override
  String get recipeIng_local_5_5 => 'Морская соль';

  @override
  String get recipeIngQty_local_5_5 => 'щепотка';

  @override
  String get recipeStep_local_5_0 =>
      'Поджарьте ломтики цельнозернового хлеба до хрустящей корочки.';

  @override
  String get recipeStep_local_5_1 =>
      'Очистите авокадо и разомните вилкой, добавьте лимонный сок и соль.';

  @override
  String get recipeStep_local_5_2 =>
      'Намажьте пюре из авокадо на поджаренный хлеб.';

  @override
  String get recipeStep_local_5_3 =>
      'Украсьте половинками помидоров черри и хлопьями чили.';

  @override
  String get recipeTitle_local_6 => 'Греческий Салат';

  @override
  String get recipeCat_local_6 => 'Обед';

  @override
  String get recipeIng_local_6_0 => 'Огурец';

  @override
  String get recipeIngQty_local_6_0 => '1 шт';

  @override
  String get recipeIng_local_6_1 => 'Помидоры';

  @override
  String get recipeIngQty_local_6_1 => '2 шт';

  @override
  String get recipeIng_local_6_2 => 'Зелёный болгарский перец';

  @override
  String get recipeIngQty_local_6_2 => '1 шт';

  @override
  String get recipeIng_local_6_3 => 'Красный лук';

  @override
  String get recipeIngQty_local_6_3 => '½ шт';

  @override
  String get recipeIng_local_6_4 => 'Оливки Каламата';

  @override
  String get recipeIngQty_local_6_4 => '50 г';

  @override
  String get recipeIng_local_6_5 => 'Сыр фета';

  @override
  String get recipeIngQty_local_6_5 => '80 г';

  @override
  String get recipeIng_local_6_6 => 'Оливковое масло extra virgin';

  @override
  String get recipeIngQty_local_6_6 => '2 ст. л.';

  @override
  String get recipeIng_local_6_7 => 'Сушёный орегано';

  @override
  String get recipeIngQty_local_6_7 => '½ ч. л.';

  @override
  String get recipeStep_local_6_0 =>
      'Нарежьте огурец, помидоры и перец крупными кусками.';

  @override
  String get recipeStep_local_6_1 =>
      'Нарежьте красный лук тонкими полукольцами.';

  @override
  String get recipeStep_local_6_2 =>
      'Соедините овощи в большой миске, добавьте оливки.';

  @override
  String get recipeStep_local_6_3 =>
      'Положите фету сверху (целым куском или раскрошенную).';

  @override
  String get recipeStep_local_6_4 =>
      'Полейте оливковым маслом и посыпьте орегано.';

  @override
  String get recipeTitle_local_7 => 'Паста с Тунцом';

  @override
  String get recipeCat_local_7 => 'Ужин';

  @override
  String get recipeIng_local_7_0 => 'Цельнозерновые пенне';

  @override
  String get recipeIngQty_local_7_0 => '100 г';

  @override
  String get recipeIng_local_7_1 => 'Тунец в воде (консервы)';

  @override
  String get recipeIngQty_local_7_1 => '1 банка';

  @override
  String get recipeIng_local_7_2 => 'Помидоры черри';

  @override
  String get recipeIngQty_local_7_2 => '8 шт';

  @override
  String get recipeIng_local_7_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_7_3 => '2 зубчика';

  @override
  String get recipeIng_local_7_4 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_7_4 => '1 ст. л.';

  @override
  String get recipeIng_local_7_5 => 'Свежий базилик';

  @override
  String get recipeIngQty_local_7_5 => 'несколько листиков';

  @override
  String get recipeIng_local_7_6 => 'Пармезан';

  @override
  String get recipeIngQty_local_7_6 => '15 г';

  @override
  String get recipeStep_local_7_0 =>
      'Отварите пасту по инструкции на упаковке. Слейте воду и сохраните 50 мл отвара.';

  @override
  String get recipeStep_local_7_1 =>
      'На большой сковороде обжарьте чеснок в оливковом масле 30 секунд.';

  @override
  String get recipeStep_local_7_2 =>
      'Добавьте помидоры черри, разрезанные пополам, и готовьте 3-4 минуты.';

  @override
  String get recipeStep_local_7_3 =>
      'Добавьте слитый тунец и отваренную пасту плюс немного отвара.';

  @override
  String get recipeStep_local_7_4 =>
      'Подавайте с тёртым пармезаном и свежим базиликом.';

  @override
  String get recipeTitle_local_8 => 'Крем-суп из Помидоров';

  @override
  String get recipeCat_local_8 => 'Обед';

  @override
  String get recipeIng_local_8_0 => 'Консервированные томаты';

  @override
  String get recipeIngQty_local_8_0 => '400 г';

  @override
  String get recipeIng_local_8_1 => 'Лук';

  @override
  String get recipeIngQty_local_8_1 => '1 шт';

  @override
  String get recipeIng_local_8_2 => 'Чеснок';

  @override
  String get recipeIngQty_local_8_2 => '3 зубчика';

  @override
  String get recipeIng_local_8_3 => 'Овощной бульон';

  @override
  String get recipeIngQty_local_8_3 => '200 мл';

  @override
  String get recipeIng_local_8_4 => 'Сливки для готовки';

  @override
  String get recipeIngQty_local_8_4 => '50 мл';

  @override
  String get recipeIng_local_8_5 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_8_5 => '1 ст. л.';

  @override
  String get recipeIng_local_8_6 => 'Сушёный базилик';

  @override
  String get recipeIngQty_local_8_6 => '1 ч. л.';

  @override
  String get recipeIng_local_8_7 => 'Соль и перец';

  @override
  String get recipeIngQty_local_8_7 => 'по вкусу';

  @override
  String get recipeStep_local_8_0 =>
      'Обжарьте нарезанный лук и чеснок в оливковом масле 3-4 минуты.';

  @override
  String get recipeStep_local_8_1 =>
      'Добавьте консервированные томаты, бульон и базилик.';

  @override
  String get recipeStep_local_8_2 => 'Варите на слабом огне 15 минут.';

  @override
  String get recipeStep_local_8_3 =>
      'Измельчите всё погружным блендером до однородности.';

  @override
  String get recipeStep_local_8_4 =>
      'Добавьте сливки, перемешайте и приправьте солью и перцем.';

  @override
  String get recipeTitle_local_9 => 'Лосось на Гриле';

  @override
  String get recipeCat_local_9 => 'Ужин';

  @override
  String get recipeIng_local_9_0 => 'Филе лосося';

  @override
  String get recipeIngQty_local_9_0 => '180 г';

  @override
  String get recipeIng_local_9_1 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_9_1 => '1 ст. л.';

  @override
  String get recipeIng_local_9_2 => 'Лимон';

  @override
  String get recipeIngQty_local_9_2 => '1 шт';

  @override
  String get recipeIng_local_9_3 => 'Свежий укроп';

  @override
  String get recipeIngQty_local_9_3 => '2 ст. л.';

  @override
  String get recipeIng_local_9_4 => 'Спаржа';

  @override
  String get recipeIngQty_local_9_4 => '100 г';

  @override
  String get recipeIng_local_9_5 => 'Соль и перец';

  @override
  String get recipeIngQty_local_9_5 => 'по вкусу';

  @override
  String get recipeStep_local_9_0 =>
      'Приправьте филе лосося солью, перцем и лимонным соком.';

  @override
  String get recipeStep_local_9_1 => 'Разогрейте гриль на сильном огне.';

  @override
  String get recipeStep_local_9_2 => 'Смажьте лосося оливковым маслом.';

  @override
  String get recipeStep_local_9_3 =>
      'Готовьте лосося кожей вниз 4 минуты, переверните и готовьте ещё 3 минуты.';

  @override
  String get recipeStep_local_9_4 =>
      'Параллельно обжарьте спаржу, смазанную маслом, 3-4 минуты.';

  @override
  String get recipeTitle_local_10 => 'Салат Цезарь';

  @override
  String get recipeCat_local_10 => 'Обед';

  @override
  String get recipeIng_local_10_0 => 'Салат романо';

  @override
  String get recipeIngQty_local_10_0 => '1 большой';

  @override
  String get recipeIng_local_10_1 => 'Куриная грудка на гриле';

  @override
  String get recipeIngQty_local_10_1 => '120 г';

  @override
  String get recipeIng_local_10_2 => 'Пармезан';

  @override
  String get recipeIngQty_local_10_2 => '30 г';

  @override
  String get recipeIng_local_10_3 => 'Сухарики';

  @override
  String get recipeIngQty_local_10_3 => '30 г';

  @override
  String get recipeIng_local_10_4 => 'Соус Цезарь';

  @override
  String get recipeIngQty_local_10_4 => '2 ст. л.';

  @override
  String get recipeIng_local_10_5 => 'Лимон';

  @override
  String get recipeIngQty_local_10_5 => 'несколько капель';

  @override
  String get recipeStep_local_10_0 =>
      'Вымойте и порвите листья салата романо на крупные куски.';

  @override
  String get recipeStep_local_10_1 =>
      'Нарежьте отварную куриную грудку тонкими полосками.';

  @override
  String get recipeStep_local_10_2 => 'Перемешайте салат с соусом Цезарь.';

  @override
  String get recipeStep_local_10_3 =>
      'Сверху выложите курицу, сухарики и тёртый пармезан.';

  @override
  String get recipeStep_local_10_4 =>
      'Сбрызните несколькими каплями лимона и подавайте сразу.';

  @override
  String get recipeTitle_local_11 => 'Полента с Сыром';

  @override
  String get recipeCat_local_11 => 'Ужин';

  @override
  String get recipeIng_local_11_0 => 'Кукурузная крупа';

  @override
  String get recipeIngQty_local_11_0 => '100 г';

  @override
  String get recipeIng_local_11_1 => 'Вода';

  @override
  String get recipeIngQty_local_11_1 => '400 мл';

  @override
  String get recipeIng_local_11_2 => 'Сыр телемея';

  @override
  String get recipeIngQty_local_11_2 => '80 г';

  @override
  String get recipeIng_local_11_3 => 'Сметана';

  @override
  String get recipeIngQty_local_11_3 => '50 г';

  @override
  String get recipeIng_local_11_4 => 'Сливочное масло';

  @override
  String get recipeIngQty_local_11_4 => '15 г';

  @override
  String get recipeIng_local_11_5 => 'Соль';

  @override
  String get recipeIngQty_local_11_5 => '½ ч. л.';

  @override
  String get recipeStep_local_11_0 =>
      'Доведите подсолённую воду до кипения в кастрюле.';

  @override
  String get recipeStep_local_11_1 =>
      'Когда закипит, постепенно всыпьте кукурузную крупу, непрерывно помешивая.';

  @override
  String get recipeStep_local_11_2 =>
      'Варите на слабом огне 20 минут, периодически помешивая.';

  @override
  String get recipeStep_local_11_3 =>
      'Подавайте горячую поленту с раскрошенным сыром телемея, сметаной и кусочком масла сверху.';

  @override
  String get recipeTitle_local_12 => 'Будда Боул';

  @override
  String get recipeCat_local_12 => 'Обед';

  @override
  String get recipeIng_local_12_0 => 'Бурый рис';

  @override
  String get recipeIngQty_local_12_0 => '80 г (сухой)';

  @override
  String get recipeIng_local_12_1 => 'Нут консервированный';

  @override
  String get recipeIngQty_local_12_1 => '100 г';

  @override
  String get recipeIng_local_12_2 => 'Авокадо';

  @override
  String get recipeIngQty_local_12_2 => '½ шт';

  @override
  String get recipeIng_local_12_3 => 'Эдамаме';

  @override
  String get recipeIngQty_local_12_3 => '50 г';

  @override
  String get recipeIng_local_12_4 => 'Морковь';

  @override
  String get recipeIngQty_local_12_4 => '1 шт';

  @override
  String get recipeIng_local_12_5 => 'Красная капуста';

  @override
  String get recipeIngQty_local_12_5 => '50 г';

  @override
  String get recipeIng_local_12_6 => 'Соус тахини';

  @override
  String get recipeIngQty_local_12_6 => '2 ст. л.';

  @override
  String get recipeIng_local_12_7 => 'Семена кунжута';

  @override
  String get recipeIngQty_local_12_7 => '1 ч. л.';

  @override
  String get recipeStep_local_12_0 =>
      'Отварите бурый рис по инструкции на упаковке.';

  @override
  String get recipeStep_local_12_1 =>
      'Натрите морковь и нарежьте красную капусту соломкой.';

  @override
  String get recipeStep_local_12_2 => 'Нарежьте авокадо.';

  @override
  String get recipeStep_local_12_3 =>
      'Подогрейте нут на сковороде со щепоткой паприки и соли 3 минуты.';

  @override
  String get recipeStep_local_12_4 =>
      'Выложите всё в миску: рис, нут, авокадо, эдамаме, морковь, капуста.';

  @override
  String get recipeTitle_local_13 => 'Протеиновые Блинчики';

  @override
  String get recipeCat_local_13 => 'Завтрак';

  @override
  String get recipeIng_local_13_0 => 'Спелый банан';

  @override
  String get recipeIngQty_local_13_0 => '1 шт';

  @override
  String get recipeIng_local_13_1 => 'Яйца';

  @override
  String get recipeIngQty_local_13_1 => '2 шт';

  @override
  String get recipeIng_local_13_2 => 'Ванильный сывороточный протеин';

  @override
  String get recipeIngQty_local_13_2 => '30 г';

  @override
  String get recipeIng_local_13_3 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_13_3 => '30 г';

  @override
  String get recipeIng_local_13_4 => 'Сода пищевая';

  @override
  String get recipeIngQty_local_13_4 => 'щепотка';

  @override
  String get recipeIng_local_13_5 => 'Ягоды';

  @override
  String get recipeIngQty_local_13_5 => 'для украшения';

  @override
  String get recipeIng_local_13_6 => 'Кленовый сироп';

  @override
  String get recipeIngQty_local_13_6 => '1 ч. л.';

  @override
  String get recipeStep_local_13_0 =>
      'Взбейте банан, яйца, протеин, овсянку и соду до однородного теста.';

  @override
  String get recipeStep_local_13_1 =>
      'Разогрейте антипригарную сковороду на среднем-слабом огне.';

  @override
  String get recipeStep_local_13_2 =>
      'Наливайте по 2 столовые ложки теста на каждый блинчик.';

  @override
  String get recipeStep_local_13_3 =>
      'Жарьте 2 минуты с одной стороны (пока не появятся пузырьки), переверните на 1 минуту.';

  @override
  String get recipeStep_local_13_4 =>
      'Подавайте стопкой с ягодами и каплей кленового сиропа.';

  @override
  String get recipeTitle_local_14 => 'Ролл с Курицей';

  @override
  String get recipeCat_local_14 => 'Обед';

  @override
  String get recipeIng_local_14_0 => 'Цельнозерновая тортилья';

  @override
  String get recipeIngQty_local_14_0 => '1 большая';

  @override
  String get recipeIng_local_14_1 => 'Отварная куриная грудка';

  @override
  String get recipeIngQty_local_14_1 => '120 г';

  @override
  String get recipeIng_local_14_2 => 'Салат айсберг';

  @override
  String get recipeIngQty_local_14_2 => '2 листа';

  @override
  String get recipeIng_local_14_3 => 'Помидор';

  @override
  String get recipeIngQty_local_14_3 => '½ шт';

  @override
  String get recipeIng_local_14_4 => 'Греческий йогурт';

  @override
  String get recipeIngQty_local_14_4 => '2 ст. л.';

  @override
  String get recipeIng_local_14_5 => 'Дижонская горчица';

  @override
  String get recipeIngQty_local_14_5 => '1 ч. л.';

  @override
  String get recipeIng_local_14_6 => 'Кукуруза';

  @override
  String get recipeIngQty_local_14_6 => '30 г';

  @override
  String get recipeStep_local_14_0 =>
      'Смешайте йогурт с горчицей для заправки.';

  @override
  String get recipeStep_local_14_1 => 'Намажьте заправку на тортилью.';

  @override
  String get recipeStep_local_14_2 =>
      'Добавьте порванный салат, нарезанную курицу, помидоры и кукурузу.';

  @override
  String get recipeStep_local_14_3 =>
      'Плотно сверните тортилью, сначала загнув края.';

  @override
  String get recipeStep_local_14_4 =>
      'Разрежьте по диагонали пополам и подавайте.';

  @override
  String get recipeTitle_local_15 => 'Боул с Киноа';

  @override
  String get recipeCat_local_15 => 'Ужин';

  @override
  String get recipeIng_local_15_0 => 'Киноа';

  @override
  String get recipeIngQty_local_15_0 => '80 г (сухая)';

  @override
  String get recipeIng_local_15_1 => 'Батат';

  @override
  String get recipeIngQty_local_15_1 => '1 средний';

  @override
  String get recipeIng_local_15_2 => 'Свежий шпинат';

  @override
  String get recipeIngQty_local_15_2 => '50 г';

  @override
  String get recipeIng_local_15_3 => 'Нут консервированный';

  @override
  String get recipeIngQty_local_15_3 => '80 г';

  @override
  String get recipeIng_local_15_4 => 'Вяленые помидоры';

  @override
  String get recipeIngQty_local_15_4 => '30 г';

  @override
  String get recipeIng_local_15_5 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_15_5 => '1 ст. л.';

  @override
  String get recipeIng_local_15_6 => 'Лимон';

  @override
  String get recipeIngQty_local_15_6 => '½ шт';

  @override
  String get recipeIng_local_15_7 => 'Тыквенные семечки';

  @override
  String get recipeIngQty_local_15_7 => '1 ст. л.';

  @override
  String get recipeStep_local_15_0 =>
      'Отварите киноа по инструкции (обычно 15 минут в двойном объёме воды).';

  @override
  String get recipeStep_local_15_1 =>
      'Нарежьте батат кубиками и запекайте при 200°C 15 минут с небольшим количеством масла.';

  @override
  String get recipeStep_local_15_2 =>
      'Подогрейте нут на сковороде со щепоткой паприки.';

  @override
  String get recipeStep_local_15_3 =>
      'Выложите в миску: киноа, батат, шпинат, нут, вяленые помидоры.';

  @override
  String get recipeStep_local_15_4 =>
      'Полейте оливковым маслом и лимонным соком, посыпьте тыквенными семечками.';

  @override
  String get profileBmi => 'ИМТ';

  @override
  String get profileBmiSubtitle => 'Индекс массы тела';

  @override
  String get profileBmiUnderweight => 'Недостаточный вес';

  @override
  String get profileBmiNormal => 'Норма';

  @override
  String get profileBmiOverweight => 'Избыточный вес';

  @override
  String get profileBmiObese => 'Ожирение';

  @override
  String get homeLongevityScore => 'Показатель долголетия';

  @override
  String homeBiologicalAge(int age) {
    return 'Вашему телу $age лет';
  }

  @override
  String get homeLongevityMotivationHigh => 'Отлично! Так держать!';

  @override
  String get homeLongevityMotivationMedium => 'Хороший прогресс, продолжайте!';

  @override
  String get homeLongevityMotivationLow => 'Каждый шаг имеет значение!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Вы добавляете $years лет к своей жизни';
  }

  @override
  String homeStreakDays(int count) {
    return '$count дней';
  }

  @override
  String get profileBadge200Meals => '200 приёмов пищи';

  @override
  String get profileBadge365Days => '365 дней';

  @override
  String get profileBadgeHealthyBmi => 'Здоровый ИМТ';

  @override
  String get wellnessAiGuidance => 'Персональные рекомендации';

  @override
  String get aiGuidanceLowCalories =>
      'Сегодня вы съели недостаточно. Не забывайте подпитывать организм!';

  @override
  String get aiGuidanceHighCalories =>
      'Немного превысили норму. Завтра — новый день!';

  @override
  String get aiGuidanceGoodCalories =>
      'Отлично! Сегодня вы на верном пути по калориям.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count дней подряд! Ваши привычки строят долголетие.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Все упражнения выполнены! Ваш показатель долголетия растёт.';

  @override
  String get aiGuidanceExerciseReminder =>
      'У вас ещё остались упражнения на сегодня. Каждое движение имеет значение!';

  @override
  String get aiGuidanceHydration =>
      'Не забывайте о воде! Гидратация — ключ к энергии.';

  @override
  String get aiGuidanceWalk =>
      '15-минутная прогулка после еды снижает уровень сахара в крови на 30%.';

  @override
  String get authEmailLabel => 'Эл. почта';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get languageSelectionSubtitle =>
      'Вы можете изменить это позже в настройках';

  @override
  String get offlineBanner => 'Нет подключения к интернету';

  @override
  String get onboardingDietaryTitle => 'Диетические предпочтения?';

  @override
  String get onboardingDietarySubtitle =>
      'Мы подберём рецепты и советы для вас';

  @override
  String get onboardingDietaryNone => 'Без ограничений';

  @override
  String get onboardingDietaryVegetarian => 'Вегетарианец';

  @override
  String get onboardingDietaryVegan => 'Веган';

  @override
  String get onboardingDietaryPescatarian => 'Пескатарианец';

  @override
  String get onboardingDietaryKeto => 'Кето';

  @override
  String get onboardingDietaryPaleo => 'Палео';

  @override
  String get onboardingWaterTitle => 'Дневная цель по воде';

  @override
  String get onboardingWaterSubtitle => 'Сколько стаканов воды в день?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count стаканов';
  }

  @override
  String get onboardingMealsTitle => 'Приёмов пищи в день';

  @override
  String get onboardingMealsSubtitle => 'Сколько раз вы обычно едите?';

  @override
  String onboardingMealsCount(int count) {
    return '$count приёмов';
  }

  @override
  String get onboardingNotifTitle => 'Не сворачивайте';

  @override
  String get onboardingNotifSubtitle =>
      'Получайте мягкие напоминания о еде, воде и упражнениях';

  @override
  String get onboardingNotifEnable => 'Включить уведомления';

  @override
  String get onboardingNotifSkip => 'Может позже';

  @override
  String get recipeTitle_local_16 => 'Сармале (Голубцы в Кислой Капусте)';

  @override
  String get recipeCat_local_16 => 'Ужин';

  @override
  String get recipeIng_local_16_0 => 'Листья кислой капусты';

  @override
  String get recipeIngQty_local_16_0 => '8 шт';

  @override
  String get recipeIng_local_16_1 => 'Смешанный мясной фарш';

  @override
  String get recipeIngQty_local_16_1 => '400 г';

  @override
  String get recipeIng_local_16_2 => 'Рис';

  @override
  String get recipeIngQty_local_16_2 => '80 г';

  @override
  String get recipeIng_local_16_3 => 'Лук';

  @override
  String get recipeIngQty_local_16_3 => '1 шт';

  @override
  String get recipeIng_local_16_4 => 'Томатная паста';

  @override
  String get recipeIngQty_local_16_4 => '2 ст. л.';

  @override
  String get recipeIng_local_16_5 => 'Сметана';

  @override
  String get recipeIngQty_local_16_5 => '100 г';

  @override
  String get recipeIng_local_16_6 => 'Соль и перец';

  @override
  String get recipeIngQty_local_16_6 => 'по вкусу';

  @override
  String get recipeStep_local_16_0 =>
      'Приготовьте начинку, смешав фарш с отваренным рисом, мелко нарезанным луком, солью и перцем.';

  @override
  String get recipeStep_local_16_1 =>
      'Положите ложку начинки на каждый капустный лист и плотно сверните, подворачивая края.';

  @override
  String get recipeStep_local_16_2 =>
      'Уложите голубцы слоями в толстостенную кастрюлю, добавляя между слоями томатную пасту, разведённую водой.';

  @override
  String get recipeStep_local_16_3 =>
      'Накройте крышкой и тушите на слабом огне 2 часа, периодически проверяя уровень жидкости.';

  @override
  String get recipeStep_local_16_4 => 'Подавайте горячими со сметаной сверху.';

  @override
  String get recipeTitle_local_17 => 'Чорба де Буртэ (Суп из Рубца)';

  @override
  String get recipeCat_local_17 => 'Обед';

  @override
  String get recipeIng_local_17_0 => 'Говяжий рубец';

  @override
  String get recipeIngQty_local_17_0 => '500 г';

  @override
  String get recipeIng_local_17_1 => 'Лук';

  @override
  String get recipeIngQty_local_17_1 => '1 шт';

  @override
  String get recipeIng_local_17_2 => 'Морковь';

  @override
  String get recipeIngQty_local_17_2 => '1 шт';

  @override
  String get recipeIng_local_17_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_17_3 => '4 зубчика';

  @override
  String get recipeIng_local_17_4 => 'Сметана';

  @override
  String get recipeIngQty_local_17_4 => '200 г';

  @override
  String get recipeIng_local_17_5 => 'Яичные желтки';

  @override
  String get recipeIngQty_local_17_5 => '2 шт';

  @override
  String get recipeIng_local_17_6 => 'Уксус';

  @override
  String get recipeIngQty_local_17_6 => '2 ст. л.';

  @override
  String get recipeIng_local_17_7 => 'Острый перец';

  @override
  String get recipeIngQty_local_17_7 => 'по вкусу';

  @override
  String get recipeStep_local_17_0 =>
      'Отварите очищенный рубец в подсолённой воде 2-3 часа до мягкости.';

  @override
  String get recipeStep_local_17_1 =>
      'Нарежьте отваренный рубец тонкими полосками.';

  @override
  String get recipeStep_local_17_2 =>
      'Обжарьте нарезанный лук и тёртую морковь, добавьте в бульон от рубца.';

  @override
  String get recipeStep_local_17_3 =>
      'Варите 15 минут, затем добавьте полоски рубца.';

  @override
  String get recipeStep_local_17_4 =>
      'Смешайте желтки со сметаной и уксусом, разведите горячим бульоном, затем влейте в суп.';

  @override
  String get recipeStep_local_17_5 =>
      'Подавайте горячим с острым перцем и дополнительным уксусом.';

  @override
  String get recipeTitle_local_18 => 'Ардей Умплуць (Фаршированный Перец)';

  @override
  String get recipeCat_local_18 => 'Ужин';

  @override
  String get recipeIng_local_18_0 => 'Болгарский перец';

  @override
  String get recipeIngQty_local_18_0 => '4 шт';

  @override
  String get recipeIng_local_18_1 => 'Фарш свино-говяжий';

  @override
  String get recipeIngQty_local_18_1 => '300 г';

  @override
  String get recipeIng_local_18_2 => 'Рис';

  @override
  String get recipeIngQty_local_18_2 => '60 г';

  @override
  String get recipeIng_local_18_3 => 'Лук';

  @override
  String get recipeIngQty_local_18_3 => '1 шт';

  @override
  String get recipeIng_local_18_4 => 'Консервированные томаты';

  @override
  String get recipeIngQty_local_18_4 => '400 г';

  @override
  String get recipeIng_local_18_5 => 'Сметана';

  @override
  String get recipeIngQty_local_18_5 => '100 г';

  @override
  String get recipeIng_local_18_6 => 'Свежая петрушка';

  @override
  String get recipeIngQty_local_18_6 => 'пучок';

  @override
  String get recipeStep_local_18_0 =>
      'Вычистите перцы, удалив семена и перегородки.';

  @override
  String get recipeStep_local_18_1 =>
      'Смешайте фарш с отваренным рисом, нарезанным луком, рубленой петрушкой, солью и перцем.';

  @override
  String get recipeStep_local_18_2 =>
      'Начините каждый перец и установите вертикально в кастрюлю.';

  @override
  String get recipeStep_local_18_3 =>
      'Залейте перцы консервированными томатами, долейте воды до половины и тушите 45 минут.';

  @override
  String get recipeStep_local_18_4 => 'Подавайте со сметаной сверху.';

  @override
  String get recipeTitle_local_19 => 'Энергетические Шарики';

  @override
  String get recipeCat_local_19 => 'Перекус';

  @override
  String get recipeIng_local_19_0 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_19_0 => '100 г';

  @override
  String get recipeIng_local_19_1 => 'Арахисовая паста';

  @override
  String get recipeIngQty_local_19_1 => '60 г';

  @override
  String get recipeIng_local_19_2 => 'Мёд';

  @override
  String get recipeIngQty_local_19_2 => '30 г';

  @override
  String get recipeIng_local_19_3 => 'Капли тёмного шоколада';

  @override
  String get recipeIngQty_local_19_3 => '30 г';

  @override
  String get recipeIng_local_19_4 => 'Семена чиа';

  @override
  String get recipeIngQty_local_19_4 => '1 ст. л.';

  @override
  String get recipeIng_local_19_5 => 'Кокосовая стружка';

  @override
  String get recipeIngQty_local_19_5 => 'для обваливания';

  @override
  String get recipeStep_local_19_0 =>
      'Смешайте овсянку, арахисовую пасту, мёд, шоколадные капли и семена чиа в миске.';

  @override
  String get recipeStep_local_19_1 =>
      'Охладите смесь в холодильнике 15 минут до затвердения.';

  @override
  String get recipeStep_local_19_2 =>
      'Скатайте шарики размером с укус влажными руками.';

  @override
  String get recipeStep_local_19_3 =>
      'Обваляйте каждый шарик в кокосовой стружке и охладите в холодильнике минимум 30 минут.';

  @override
  String get recipeTitle_local_20 => 'Боул с Лососем Терияки';

  @override
  String get recipeCat_local_20 => 'Ужин';

  @override
  String get recipeIng_local_20_0 => 'Филе лосося';

  @override
  String get recipeIngQty_local_20_0 => '200 г';

  @override
  String get recipeIng_local_20_1 => 'Соевый соус';

  @override
  String get recipeIngQty_local_20_1 => '2 ст. л.';

  @override
  String get recipeIng_local_20_2 => 'Мёд';

  @override
  String get recipeIngQty_local_20_2 => '1 ст. л.';

  @override
  String get recipeIng_local_20_3 => 'Кунжутное масло';

  @override
  String get recipeIngQty_local_20_3 => '1 ч. л.';

  @override
  String get recipeIng_local_20_4 => 'Брокколи на пару';

  @override
  String get recipeIngQty_local_20_4 => '100 г';

  @override
  String get recipeIng_local_20_5 => 'Жасминовый рис';

  @override
  String get recipeIngQty_local_20_5 => '100 г сухой';

  @override
  String get recipeIng_local_20_6 => 'Семена кунжута';

  @override
  String get recipeIngQty_local_20_6 => '1 ч. л.';

  @override
  String get recipeStep_local_20_0 =>
      'Смешайте соевый соус, мёд и кунжутное масло для глазури терияки.';

  @override
  String get recipeStep_local_20_1 =>
      'Замаринуйте лосося в половине глазури на 10 минут.';

  @override
  String get recipeStep_local_20_2 =>
      'Отварите рис по инструкции на упаковке, приготовьте брокколи на пару.';

  @override
  String get recipeStep_local_20_3 =>
      'Обжарьте лосося на сковороде 3-4 минуты с каждой стороны, смазывая оставшейся глазурью.';

  @override
  String get recipeStep_local_20_4 =>
      'Подавайте в миске с рисом и брокколи, посыпав кунжутом.';

  @override
  String get recipeTitle_local_21 => 'Гаспачо';

  @override
  String get recipeCat_local_21 => 'Обед';

  @override
  String get recipeIng_local_21_0 => 'Спелые помидоры';

  @override
  String get recipeIngQty_local_21_0 => '500 г';

  @override
  String get recipeIng_local_21_1 => 'Огурец';

  @override
  String get recipeIngQty_local_21_1 => '1 шт';

  @override
  String get recipeIng_local_21_2 => 'Красный болгарский перец';

  @override
  String get recipeIngQty_local_21_2 => '1 шт';

  @override
  String get recipeIng_local_21_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_21_3 => '1 зубчик';

  @override
  String get recipeIng_local_21_4 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_21_4 => '2 ст. л.';

  @override
  String get recipeIng_local_21_5 => 'Хересный уксус';

  @override
  String get recipeIngQty_local_21_5 => '1 ст. л.';

  @override
  String get recipeStep_local_21_0 =>
      'Крупно нарежьте помидоры, огурец и перец.';

  @override
  String get recipeStep_local_21_1 =>
      'Взбейте все овощи с чесноком, оливковым маслом и уксусом до однородности.';

  @override
  String get recipeStep_local_21_2 =>
      'Приправьте солью и перцем, охладите в холодильнике минимум 1 час.';

  @override
  String get recipeStep_local_21_3 =>
      'Подавайте холодным с каплей оливкового масла и нарезанным огурцом сверху.';

  @override
  String get recipeTitle_local_22 => 'Жареная Индейка с Овощами';

  @override
  String get recipeCat_local_22 => 'Ужин';

  @override
  String get recipeIng_local_22_0 => 'Грудка индейки';

  @override
  String get recipeIngQty_local_22_0 => '250 г';

  @override
  String get recipeIng_local_22_1 => 'Микс болгарского перца';

  @override
  String get recipeIngQty_local_22_1 => '200 г';

  @override
  String get recipeIng_local_22_2 => 'Соцветия брокколи';

  @override
  String get recipeIngQty_local_22_2 => '100 г';

  @override
  String get recipeIng_local_22_3 => 'Соевый соус';

  @override
  String get recipeIngQty_local_22_3 => '2 ст. л.';

  @override
  String get recipeIng_local_22_4 => 'Имбирь';

  @override
  String get recipeIngQty_local_22_4 => '1 ч. л. тёртого';

  @override
  String get recipeIng_local_22_5 => 'Чеснок';

  @override
  String get recipeIngQty_local_22_5 => '2 зубчика';

  @override
  String get recipeIng_local_22_6 => 'Бурый рис';

  @override
  String get recipeIngQty_local_22_6 => '100 г сухой';

  @override
  String get recipeStep_local_22_0 =>
      'Отварите бурый рис по инструкции на упаковке.';

  @override
  String get recipeStep_local_22_1 =>
      'Нарежьте индейку полосками, обжарьте в горячем воке 3-4 минуты.';

  @override
  String get recipeStep_local_22_2 =>
      'Добавьте нарезанный перец, брокколи, измельчённый чеснок и тёртый имбирь, готовьте 4 минуты.';

  @override
  String get recipeStep_local_22_3 =>
      'Полейте соевым соусом и перемешайте для равномерного покрытия.';

  @override
  String get recipeStep_local_22_4 => 'Подавайте на бурому рисе.';

  @override
  String get recipeTitle_local_23 => 'Омлет из Белков';

  @override
  String get recipeCat_local_23 => 'Завтрак';

  @override
  String get recipeIng_local_23_0 => 'Яичные белки';

  @override
  String get recipeIngQty_local_23_0 => '5 шт';

  @override
  String get recipeIng_local_23_1 => 'Свежий шпинат';

  @override
  String get recipeIngQty_local_23_1 => '30 г';

  @override
  String get recipeIng_local_23_2 => 'Шампиньоны';

  @override
  String get recipeIngQty_local_23_2 => '50 г';

  @override
  String get recipeIng_local_23_3 => 'Нежирный сыр';

  @override
  String get recipeIngQty_local_23_3 => '20 г';

  @override
  String get recipeIng_local_23_4 => 'Помидоры черри';

  @override
  String get recipeIngQty_local_23_4 => '4 шт';

  @override
  String get recipeIng_local_23_5 => 'Соль и перец';

  @override
  String get recipeIngQty_local_23_5 => 'по вкусу';

  @override
  String get recipeStep_local_23_0 =>
      'Взбейте белки с солью и перцем до лёгкой пены.';

  @override
  String get recipeStep_local_23_1 =>
      'Обжарьте нарезанные шампиньоны и шпинат на антипригарной сковороде 2 минуты.';

  @override
  String get recipeStep_local_23_2 =>
      'Влейте белки и готовьте на средне-слабом огне, пока почти не схватятся.';

  @override
  String get recipeStep_local_23_3 =>
      'Добавьте разрезанные помидоры и сыр, сложите и подавайте сразу.';

  @override
  String get recipeTitle_local_24 => 'Бараньи Котлетки с Травами';

  @override
  String get recipeCat_local_24 => 'Ужин';

  @override
  String get recipeIng_local_24_0 => 'Бараньи котлетки';

  @override
  String get recipeIngQty_local_24_0 => '4 шт';

  @override
  String get recipeIng_local_24_1 => 'Свежий розмарин';

  @override
  String get recipeIngQty_local_24_1 => '2 веточки';

  @override
  String get recipeIng_local_24_2 => 'Свежий тимьян';

  @override
  String get recipeIngQty_local_24_2 => '2 веточки';

  @override
  String get recipeIng_local_24_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_24_3 => '3 зубчика';

  @override
  String get recipeIng_local_24_4 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_24_4 => '2 ст. л.';

  @override
  String get recipeIng_local_24_5 => 'Лимон';

  @override
  String get recipeIngQty_local_24_5 => '1 шт';

  @override
  String get recipeIng_local_24_6 => 'Батат';

  @override
  String get recipeIngQty_local_24_6 => '1 средний';

  @override
  String get recipeIng_local_24_7 => 'Соль и перец';

  @override
  String get recipeIngQty_local_24_7 => 'по вкусу';

  @override
  String get recipeStep_local_24_0 =>
      'Натрите бараньи котлетки оливковым маслом, измельчённым чесноком, рубленым розмарином и тимьяном, солью и перцем.';

  @override
  String get recipeStep_local_24_1 =>
      'Оставьте мариноваться при комнатной температуре на 20 минут.';

  @override
  String get recipeStep_local_24_2 =>
      'Тем временем нарежьте батат кубиками и запекайте при 200°C 20 минут.';

  @override
  String get recipeStep_local_24_3 =>
      'Разогрейте чугунную сковороду на сильном огне. Обжарьте котлетки по 3 минуты с каждой стороны для средней прожарки.';

  @override
  String get recipeStep_local_24_4 =>
      'Дайте мясу отдохнуть 5 минут перед подачей.';

  @override
  String get recipeStep_local_24_5 =>
      'Подавайте с запечённым бататом и соком лимона.';

  @override
  String get recipeTitle_local_25 => 'Банановый Овсяный Смузи';

  @override
  String get recipeCat_local_25 => 'Завтрак';

  @override
  String get recipeIng_local_25_0 => 'Спелый банан';

  @override
  String get recipeIngQty_local_25_0 => '1 шт';

  @override
  String get recipeIng_local_25_1 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_25_1 => '30 г';

  @override
  String get recipeIng_local_25_2 => 'Молоко';

  @override
  String get recipeIngQty_local_25_2 => '200 мл';

  @override
  String get recipeIng_local_25_3 => 'Корица';

  @override
  String get recipeIngQty_local_25_3 => '½ ч. л.';

  @override
  String get recipeIng_local_25_4 => 'Мёд';

  @override
  String get recipeIngQty_local_25_4 => '1 ч. л.';

  @override
  String get recipeIng_local_25_5 => 'Кубики льда';

  @override
  String get recipeIngQty_local_25_5 => '4 шт';

  @override
  String get recipeStep_local_25_0 =>
      'Положите банан, овсянку, молоко, корицу и мёд в блендер.';

  @override
  String get recipeStep_local_25_1 =>
      'Добавьте кубики льда и взбивайте на максимальной скорости 45 секунд до однородности.';

  @override
  String get recipeStep_local_25_2 => 'Перелейте в высокий стакан.';

  @override
  String get recipeStep_local_25_3 => 'Посыпьте корицей и подавайте сразу.';

  @override
  String get recipeTitle_local_26 => 'Мусака (Румынская Мусака)';

  @override
  String get recipeCat_local_26 => 'Ужин';

  @override
  String get recipeIng_local_26_0 => 'Картофель';

  @override
  String get recipeIngQty_local_26_0 => '500 г';

  @override
  String get recipeIng_local_26_1 => 'Говяжий фарш';

  @override
  String get recipeIngQty_local_26_1 => '300 г';

  @override
  String get recipeIng_local_26_2 => 'Лук';

  @override
  String get recipeIngQty_local_26_2 => '1 шт';

  @override
  String get recipeIng_local_26_3 => 'Яйца';

  @override
  String get recipeIngQty_local_26_3 => '3 шт';

  @override
  String get recipeIng_local_26_4 => 'Сметана';

  @override
  String get recipeIngQty_local_26_4 => '200 г';

  @override
  String get recipeIng_local_26_5 => 'Консервированные томаты';

  @override
  String get recipeIngQty_local_26_5 => '200 г';

  @override
  String get recipeIng_local_26_6 => 'Сливочное масло';

  @override
  String get recipeIngQty_local_26_6 => '20 г';

  @override
  String get recipeIng_local_26_7 => 'Свежий укроп';

  @override
  String get recipeIngQty_local_26_7 => 'пучок';

  @override
  String get recipeStep_local_26_0 =>
      'Очистите и тонко нарежьте картофель, бланшируйте 5 минут.';

  @override
  String get recipeStep_local_26_1 =>
      'Обжарьте говяжий фарш с нарезанным луком, добавьте консервированные томаты, приправьте и тушите 10 минут.';

  @override
  String get recipeStep_local_26_2 =>
      'Смажьте форму для запекания маслом, выложите слоями картофель и мясной соус.';

  @override
  String get recipeStep_local_26_3 =>
      'Взбейте яйца со сметаной и залейте верхний слой.';

  @override
  String get recipeStep_local_26_4 =>
      'Запекайте при 180°C 35-40 минут до золотистой корочки.';

  @override
  String get recipeStep_local_26_5 =>
      'Дайте постоять 5 минут, украсьте свежим укропом и подавайте.';

  @override
  String get recipeTitle_local_27 => 'Боул с Греческим Йогуртом';

  @override
  String get recipeCat_local_27 => 'Завтрак';

  @override
  String get recipeIng_local_27_0 => 'Греческий йогурт';

  @override
  String get recipeIngQty_local_27_0 => '200 г';

  @override
  String get recipeIng_local_27_1 => 'Мёд';

  @override
  String get recipeIngQty_local_27_1 => '1 ст. л.';

  @override
  String get recipeIng_local_27_2 => 'Грецкие орехи';

  @override
  String get recipeIngQty_local_27_2 => '20 г';

  @override
  String get recipeIng_local_27_3 => 'Свежие ягоды';

  @override
  String get recipeIngQty_local_27_3 => '50 г';

  @override
  String get recipeIng_local_27_4 => 'Гранола';

  @override
  String get recipeIngQty_local_27_4 => '20 г';

  @override
  String get recipeStep_local_27_0 => 'Выложите йогурт в миску.';

  @override
  String get recipeStep_local_27_1 =>
      'Украсьте гранолой, грецкими орехами и свежими ягодами.';

  @override
  String get recipeStep_local_27_2 => 'Полейте мёдом и подавайте сразу.';

  @override
  String get recipeTitle_local_28 => 'Боул с Курицей Тикка';

  @override
  String get recipeCat_local_28 => 'Обед';

  @override
  String get recipeIng_local_28_0 => 'Куриное бедро';

  @override
  String get recipeIngQty_local_28_0 => '200 г';

  @override
  String get recipeIng_local_28_1 => 'Маринад из греческого йогурта';

  @override
  String get recipeIngQty_local_28_1 => '50 г';

  @override
  String get recipeIng_local_28_2 => 'Смесь специй тикка';

  @override
  String get recipeIngQty_local_28_2 => '1 ст. л.';

  @override
  String get recipeIng_local_28_3 => 'Рис басмати';

  @override
  String get recipeIngQty_local_28_3 => '100 г сухой';

  @override
  String get recipeIng_local_28_4 => 'Огурец';

  @override
  String get recipeIngQty_local_28_4 => '½ шт';

  @override
  String get recipeIng_local_28_5 => 'Красный лук';

  @override
  String get recipeIngQty_local_28_5 => '¼ шт';

  @override
  String get recipeIng_local_28_6 => 'Свежая кинза';

  @override
  String get recipeIngQty_local_28_6 => 'пучок';

  @override
  String get recipeStep_local_28_0 =>
      'Замаринуйте нарезанную курицу в йогурте и специях тикка минимум на 30 минут.';

  @override
  String get recipeStep_local_28_1 =>
      'Отварите рис басмати по инструкции на упаковке.';

  @override
  String get recipeStep_local_28_2 =>
      'Обжарьте маринованную курицу на гриле или сковороде 6-8 минут до обугливания.';

  @override
  String get recipeStep_local_28_3 =>
      'Нарежьте огурец и красный лук для быстрого салата.';

  @override
  String get recipeStep_local_28_4 =>
      'Соберите боул: рис, курица, салат и свежая кинза.';

  @override
  String get recipeTitle_local_29 => 'Тост Капрезе';

  @override
  String get recipeCat_local_29 => 'Завтрак';

  @override
  String get recipeIng_local_29_0 => 'Хлеб на закваске';

  @override
  String get recipeIngQty_local_29_0 => '2 ломтика';

  @override
  String get recipeIng_local_29_1 => 'Свежая моцарелла';

  @override
  String get recipeIngQty_local_29_1 => '100 г';

  @override
  String get recipeIng_local_29_2 => 'Спелые помидоры';

  @override
  String get recipeIngQty_local_29_2 => '1 крупный';

  @override
  String get recipeIng_local_29_3 => 'Свежий базилик';

  @override
  String get recipeIngQty_local_29_3 => '4 листика';

  @override
  String get recipeIng_local_29_4 => 'Бальзамическая глазурь';

  @override
  String get recipeIngQty_local_29_4 => '1 ст. л.';

  @override
  String get recipeIng_local_29_5 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_29_5 => '1 ч. л.';

  @override
  String get recipeStep_local_29_0 =>
      'Поджарьте хлеб на закваске до золотистого цвета и хрустящей корочки.';

  @override
  String get recipeStep_local_29_1 =>
      'Нарежьте моцареллу и помидоры ровными кружочками.';

  @override
  String get recipeStep_local_29_2 =>
      'Выложите помидоры и моцареллу на тост, добавьте листья базилика.';

  @override
  String get recipeStep_local_29_3 =>
      'Сбрызните бальзамической глазурью и оливковым маслом, приправьте солью.';

  @override
  String get recipeTitle_local_30 => 'Точитура (Румынское Жаркое из Свинины)';

  @override
  String get recipeCat_local_30 => 'Ужин';

  @override
  String get recipeIng_local_30_0 => 'Свиная лопатка';

  @override
  String get recipeIngQty_local_30_0 => '400 г';

  @override
  String get recipeIng_local_30_1 => 'Копчёная колбаса';

  @override
  String get recipeIngQty_local_30_1 => '100 г';

  @override
  String get recipeIng_local_30_2 => 'Томатный соус';

  @override
  String get recipeIngQty_local_30_2 => '200 г';

  @override
  String get recipeIng_local_30_3 => 'Красный болгарский перец';

  @override
  String get recipeIngQty_local_30_3 => '1 шт';

  @override
  String get recipeIng_local_30_4 => 'Чеснок';

  @override
  String get recipeIngQty_local_30_4 => '4 зубчика';

  @override
  String get recipeIng_local_30_5 => 'Паприка';

  @override
  String get recipeIngQty_local_30_5 => '1 ст. л.';

  @override
  String get recipeIng_local_30_6 => 'Яйца';

  @override
  String get recipeIngQty_local_30_6 => '2 шт';

  @override
  String get recipeIng_local_30_7 => 'Полента';

  @override
  String get recipeIngQty_local_30_7 => 'для подачи';

  @override
  String get recipeStep_local_30_0 =>
      'Нарежьте свинину кубиками и обжарьте в толстостенной кастрюле на сильном огне.';

  @override
  String get recipeStep_local_30_1 =>
      'Добавьте нарезанную колбасу, нарезанный перец и измельчённый чеснок, готовьте 5 минут.';

  @override
  String get recipeStep_local_30_2 =>
      'Влейте томатный соус и паприку, долейте воды и тушите 30 минут.';

  @override
  String get recipeStep_local_30_3 =>
      'В последние 5 минут пожарьте яйца глазуньей на отдельной сковороде.';

  @override
  String get recipeStep_local_30_4 =>
      'Подавайте жаркое на поленте с яичницей сверху.';

  @override
  String get recipeTitle_local_31 => 'Смузи-боул с ягодами';

  @override
  String get recipeCat_local_31 => 'Завтрак';

  @override
  String get recipeIng_local_31_0 => 'Замороженные ягоды';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Замороженный банан';

  @override
  String get recipeIngQty_local_31_1 => '1 шт.';

  @override
  String get recipeIng_local_31_2 => 'Миндальное молоко';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Гранола';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Семена чиа';

  @override
  String get recipeIngQty_local_31_4 => '1 ч.л.';

  @override
  String get recipeIng_local_31_5 => 'Мёд';

  @override
  String get recipeIngQty_local_31_5 => '1 ч.л.';

  @override
  String get recipeStep_local_31_0 =>
      'Взбейте ягоды, банан и молоко в густой крем.';

  @override
  String get recipeStep_local_31_1 => 'Перелейте в широкую миску.';

  @override
  String get recipeStep_local_31_2 =>
      'Украсьте гранолой, семенами чиа и мёдом.';

  @override
  String get recipeStep_local_31_3 => 'Подавайте сразу.';

  @override
  String get recipeTitle_local_32 => 'Тыквенный крем-суп';

  @override
  String get recipeCat_local_32 => 'Обед';

  @override
  String get recipeIng_local_32_0 => 'Тыква';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Лук';

  @override
  String get recipeIngQty_local_32_1 => '1 шт.';

  @override
  String get recipeIng_local_32_2 => 'Чеснок';

  @override
  String get recipeIngQty_local_32_2 => '2 зубчика';

  @override
  String get recipeIng_local_32_3 => 'Овощной бульон';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Сливки для готовки';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_32_5 => '1 ст.л.';

  @override
  String get recipeIng_local_32_6 => 'Соль и перец';

  @override
  String get recipeIngQty_local_32_6 => 'по вкусу';

  @override
  String get recipeStep_local_32_0 =>
      'Очистите и нарежьте тыкву. Мелко порежьте лук и чеснок.';

  @override
  String get recipeStep_local_32_1 => 'Обжарьте лук и чеснок на масле 3 мин.';

  @override
  String get recipeStep_local_32_2 => 'Добавьте тыкву и бульон, варите 20 мин.';

  @override
  String get recipeStep_local_32_3 => 'Пюрируйте, добавьте сливки и специи.';

  @override
  String get recipeStep_local_32_4 =>
      'Подавайте горячим с жареными тыквенными семечками.';

  @override
  String get recipeTitle_local_33 => 'Боул с киноа и авокадо';

  @override
  String get recipeCat_local_33 => 'Обед';

  @override
  String get recipeIng_local_33_0 => 'Киноа';

  @override
  String get recipeIngQty_local_33_0 => '80 g (сухой)';

  @override
  String get recipeIng_local_33_1 => 'Авокадо';

  @override
  String get recipeIngQty_local_33_1 => '1 шт.';

  @override
  String get recipeIng_local_33_2 => 'Помидоры черри';

  @override
  String get recipeIngQty_local_33_2 => '8 шт.';

  @override
  String get recipeIng_local_33_3 => 'Консервированная кукуруза';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Консервированная чёрная фасоль';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Лайм';

  @override
  String get recipeIngQty_local_33_5 => '½ шт.';

  @override
  String get recipeIng_local_33_6 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_33_6 => '1 ст.л.';

  @override
  String get recipeStep_local_33_0 => 'Отварите киноа и остудите.';

  @override
  String get recipeStep_local_33_1 => 'Нарежьте авокадо и помидоры.';

  @override
  String get recipeStep_local_33_2 =>
      'Выложите в миску: киноа, авокадо, помидоры, кукурузу и фасоль.';

  @override
  String get recipeStep_local_33_3 =>
      'Полейте лаймом и маслом, приправьте по вкусу.';

  @override
  String get recipeTitle_local_34 => 'Протеиновые оладьи с бананом';

  @override
  String get recipeCat_local_34 => 'Завтрак';

  @override
  String get recipeIng_local_34_0 => 'Спелый банан';

  @override
  String get recipeIngQty_local_34_0 => '1 большой';

  @override
  String get recipeIng_local_34_1 => 'Яйца';

  @override
  String get recipeIngQty_local_34_1 => '2 шт.';

  @override
  String get recipeIng_local_34_2 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Сывороточный протеин';

  @override
  String get recipeIngQty_local_34_3 => '1 мерная ложка (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Корица';

  @override
  String get recipeIngQty_local_34_4 => '½ ч.л.';

  @override
  String get recipeIng_local_34_5 => 'Кокосовое масло';

  @override
  String get recipeIngQty_local_34_5 => 'для сковороды';

  @override
  String get recipeStep_local_34_0 =>
      'Разомните банан и смешайте с яйцами, хлопьями, протеином и корицей.';

  @override
  String get recipeStep_local_34_1 =>
      'Разогрейте сковороду с кокосовым маслом.';

  @override
  String get recipeStep_local_34_2 =>
      'Выкладывайте по 2-3 ложки теста, жарьте 2 мин с каждой стороны.';

  @override
  String get recipeStep_local_34_3 => 'Подавайте с фруктами и мёдом.';

  @override
  String get recipeTitle_local_35 => 'Ролл с хумусом и овощами';

  @override
  String get recipeCat_local_35 => 'Обед';

  @override
  String get recipeIng_local_35_0 => 'Цельнозерновая тортилья';

  @override
  String get recipeIngQty_local_35_0 => '1 большой';

  @override
  String get recipeIng_local_35_1 => 'Хумус';

  @override
  String get recipeIngQty_local_35_1 => '3 ст.л.';

  @override
  String get recipeIng_local_35_2 => 'Огурец';

  @override
  String get recipeIngQty_local_35_2 => '½ шт.';

  @override
  String get recipeIng_local_35_3 => 'Морковь';

  @override
  String get recipeIngQty_local_35_3 => '1 шт.';

  @override
  String get recipeIng_local_35_4 => 'Салат';

  @override
  String get recipeIngQty_local_35_4 => 'несколько листиков';

  @override
  String get recipeIng_local_35_5 => 'Вяленые томаты';

  @override
  String get recipeIngQty_local_35_5 => '3 шт.';

  @override
  String get recipeStep_local_35_0 => 'Намажьте хумус на тортилью.';

  @override
  String get recipeStep_local_35_1 =>
      'Натрите морковь, нарежьте огурец соломкой.';

  @override
  String get recipeStep_local_35_2 => 'Выложите овощи и салат на тортилью.';

  @override
  String get recipeStep_local_35_3 =>
      'Плотно сверните, разрежьте по диагонали.';

  @override
  String get recipeTitle_local_36 => 'Салат Цезарь с курицей';

  @override
  String get recipeCat_local_36 => 'Обед';

  @override
  String get recipeIng_local_36_0 => 'Куриная грудка';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Салат романо';

  @override
  String get recipeIngQty_local_36_1 => '1 кочан';

  @override
  String get recipeIng_local_36_2 => 'Пармезан';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Цельнозерновые сухарики';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Греческий йогурт';

  @override
  String get recipeIngQty_local_36_4 => '2 ст.л.';

  @override
  String get recipeIng_local_36_5 => 'Лимон';

  @override
  String get recipeIngQty_local_36_5 => '½ шт.';

  @override
  String get recipeIng_local_36_6 => 'Чеснок';

  @override
  String get recipeIngQty_local_36_6 => '1 зубчик';

  @override
  String get recipeStep_local_36_0 =>
      'Обжарьте куриную грудку, 5 мин с каждой стороны.';

  @override
  String get recipeStep_local_36_1 =>
      'Приготовьте соус: йогурт, лимон, чеснок и пармезан.';

  @override
  String get recipeStep_local_36_2 => 'Порвите салат на кусочки.';

  @override
  String get recipeStep_local_36_3 =>
      'Нарежьте курицу полосками, добавьте с сухариками.';

  @override
  String get recipeStep_local_36_4 => 'Полейте соусом и подавайте.';

  @override
  String get recipeTitle_local_37 => 'Тост с авокадо и яйцом';

  @override
  String get recipeCat_local_37 => 'Завтрак';

  @override
  String get recipeIng_local_37_0 => 'Хлеб с семечками';

  @override
  String get recipeIngQty_local_37_0 => '2 ломтика';

  @override
  String get recipeIng_local_37_1 => 'Спелое авокадо';

  @override
  String get recipeIngQty_local_37_1 => '1 шт.';

  @override
  String get recipeIng_local_37_2 => 'Яйца';

  @override
  String get recipeIngQty_local_37_2 => '2 шт.';

  @override
  String get recipeIng_local_37_3 => 'Хлопья чили';

  @override
  String get recipeIngQty_local_37_3 => 'щепотка';

  @override
  String get recipeIng_local_37_4 => 'Соль и перец';

  @override
  String get recipeIngQty_local_37_4 => 'по вкусу';

  @override
  String get recipeStep_local_37_0 => 'Поджарьте хлеб и приготовьте яйца.';

  @override
  String get recipeStep_local_37_1 => 'Разомните авокадо на тосте, приправьте.';

  @override
  String get recipeStep_local_37_2 => 'Положите яйца сверху и посыпьте чили.';

  @override
  String get recipeTitle_local_38 => 'Карри из красной чечевицы';

  @override
  String get recipeCat_local_38 => 'Ужин';

  @override
  String get recipeIng_local_38_0 => 'Красная чечевица';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Кокосовое молоко';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Лук';

  @override
  String get recipeIngQty_local_38_2 => '1 шт.';

  @override
  String get recipeIng_local_38_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_38_3 => '3 зубчика';

  @override
  String get recipeIng_local_38_4 => 'Паста карри';

  @override
  String get recipeIngQty_local_38_4 => '2 ст.л.';

  @override
  String get recipeIng_local_38_5 => 'Свежий шпинат';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Рис басмати';

  @override
  String get recipeIngQty_local_38_6 => 'для подачи';

  @override
  String get recipeStep_local_38_0 => 'Обжарьте лук и чеснок 3 мин.';

  @override
  String get recipeStep_local_38_1 => 'Добавьте пасту карри и помешайте 1 мин.';

  @override
  String get recipeStep_local_38_2 =>
      'Добавьте чечевицу, кокосовое молоко и 200 мл воды. Варите 20 мин.';

  @override
  String get recipeStep_local_38_3 => 'Добавьте шпинат, посолите.';

  @override
  String get recipeStep_local_38_4 => 'Подавайте с рисом басмати и лаймом.';

  @override
  String get recipeTitle_local_39 => 'Поке-боул с лососем';

  @override
  String get recipeCat_local_39 => 'Ужин';

  @override
  String get recipeIng_local_39_0 => 'Свежий лосось (сашими)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Рис для суши';

  @override
  String get recipeIngQty_local_39_1 => '100 g (сухой)';

  @override
  String get recipeIng_local_39_2 => 'Авокадо';

  @override
  String get recipeIngQty_local_39_2 => '½ шт.';

  @override
  String get recipeIng_local_39_3 => 'Эдамаме';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Огурец';

  @override
  String get recipeIngQty_local_39_4 => '½ шт.';

  @override
  String get recipeIng_local_39_5 => 'Соевый соус';

  @override
  String get recipeIngQty_local_39_5 => '2 ст.л.';

  @override
  String get recipeIng_local_39_6 => 'Семена кунжута';

  @override
  String get recipeIngQty_local_39_6 => '1 ч.л.';

  @override
  String get recipeStep_local_39_0 =>
      'Отварите рис и остудите. Приправьте рисовым уксусом.';

  @override
  String get recipeStep_local_39_1 =>
      'Нарежьте лосось кубиками 2 см, маринуйте 5 мин в соевом соусе.';

  @override
  String get recipeStep_local_39_2 => 'Нарежьте авокадо и огурец.';

  @override
  String get recipeStep_local_39_3 =>
      'Выложите в миску: рис, лосось, авокадо, огурец, эдамаме.';

  @override
  String get recipeStep_local_39_4 =>
      'Посыпьте кунжутом и полейте соевым соусом.';

  @override
  String get recipeTitle_local_40 => 'Чиа-пудинг с манго';

  @override
  String get recipeCat_local_40 => 'Перекус';

  @override
  String get recipeIng_local_40_0 => 'Семена чиа';

  @override
  String get recipeIngQty_local_40_0 => '3 ст.л.';

  @override
  String get recipeIng_local_40_1 => 'Кокосовое молоко';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Спелое манго';

  @override
  String get recipeIngQty_local_40_2 => '½ шт.';

  @override
  String get recipeIng_local_40_3 => 'Мёд';

  @override
  String get recipeIngQty_local_40_3 => '1 ч.л.';

  @override
  String get recipeIng_local_40_4 => 'Ваниль';

  @override
  String get recipeIngQty_local_40_4 => '½ ч.л. экстракт';

  @override
  String get recipeStep_local_40_0 =>
      'Смешайте семена чиа с кокосовым молоком, мёдом и ванилью.';

  @override
  String get recipeStep_local_40_1 =>
      'Накройте и поставьте в холодильник минимум на 4 часа.';

  @override
  String get recipeStep_local_40_2 =>
      'Нарежьте манго кубиками и украсьте перед подачей.';

  @override
  String get recipeTitle_local_41 => 'Цельнозерновая паста с песто';

  @override
  String get recipeCat_local_41 => 'Ужин';

  @override
  String get recipeIng_local_41_0 => 'Цельнозерновая паста';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Свежий базилик';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Пармезан';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Кедровые орехи';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Оливковое масло extra virgin';

  @override
  String get recipeIngQty_local_41_4 => '3 ст.л.';

  @override
  String get recipeIng_local_41_5 => 'Чеснок';

  @override
  String get recipeIngQty_local_41_5 => '1 зубчик';

  @override
  String get recipeStep_local_41_0 => 'Отварите пасту аль денте.';

  @override
  String get recipeStep_local_41_1 =>
      'Приготовьте песто: взбейте базилик, орехи, пармезан, чеснок и масло.';

  @override
  String get recipeStep_local_41_2 => 'Слейте воду, оставив 2-3 ложки.';

  @override
  String get recipeStep_local_41_3 =>
      'Смешайте пасту с песто и водой для кремовой консистенции.';

  @override
  String get recipeTitle_local_42 => 'Брускетта с томатами и базиликом';

  @override
  String get recipeCat_local_42 => 'Перекус';

  @override
  String get recipeIng_local_42_0 => 'Деревенский багет';

  @override
  String get recipeIngQty_local_42_0 => '½ шт.';

  @override
  String get recipeIng_local_42_1 => 'Спелые томаты';

  @override
  String get recipeIngQty_local_42_1 => '3 большой';

  @override
  String get recipeIng_local_42_2 => 'Свежий базилик';

  @override
  String get recipeIngQty_local_42_2 => 'несколько листиков';

  @override
  String get recipeIng_local_42_3 => 'Чеснок';

  @override
  String get recipeIngQty_local_42_3 => '1 зубчик';

  @override
  String get recipeIng_local_42_4 => 'Оливковое масло extra virgin';

  @override
  String get recipeIngQty_local_42_4 => '2 ст.л.';

  @override
  String get recipeIng_local_42_5 => 'Морская соль';

  @override
  String get recipeIngQty_local_42_5 => 'щепотка';

  @override
  String get recipeStep_local_42_0 => 'Нарежьте багет ломтиками и подсушите.';

  @override
  String get recipeStep_local_42_1 =>
      'Нарежьте помидоры, смешайте с базиликом, маслом и солью.';

  @override
  String get recipeStep_local_42_2 => 'Натрите каждый ломтик чесноком.';

  @override
  String get recipeStep_local_42_3 => 'Выложите томатную смесь и подавайте.';

  @override
  String get recipeTitle_local_43 => 'Полезное чили кон карне';

  @override
  String get recipeCat_local_43 => 'Ужин';

  @override
  String get recipeIng_local_43_0 => 'Нежирный говяжий фарш';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Консервированная красная фасоль';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Протёртые томаты';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Лук';

  @override
  String get recipeIngQty_local_43_3 => '1 шт.';

  @override
  String get recipeIng_local_43_4 => 'Красный перец';

  @override
  String get recipeIngQty_local_43_4 => '1 шт.';

  @override
  String get recipeIng_local_43_5 => 'Чеснок';

  @override
  String get recipeIngQty_local_43_5 => '3 зубчика';

  @override
  String get recipeIng_local_43_6 => 'Кумин';

  @override
  String get recipeIngQty_local_43_6 => '1 ч.л.';

  @override
  String get recipeIng_local_43_7 => 'Копчёная паприка';

  @override
  String get recipeIngQty_local_43_7 => '1 ч.л.';

  @override
  String get recipeStep_local_43_0 => 'Обжарьте фарш, слейте жир.';

  @override
  String get recipeStep_local_43_1 => 'Обжарьте лук, перец и чеснок 3-4 мин.';

  @override
  String get recipeStep_local_43_2 =>
      'Верните мясо, добавьте томаты, кумин и паприку.';

  @override
  String get recipeStep_local_43_3 =>
      'Добавьте фасоль и 100 мл воды, тушите 25 мин.';

  @override
  String get recipeStep_local_43_4 =>
      'Приправьте и подавайте с йогуртом или авокадо.';

  @override
  String get recipeTitle_local_44 => 'Овсянка на ночь с яблоком и корицей';

  @override
  String get recipeCat_local_44 => 'Завтрак';

  @override
  String get recipeIng_local_44_0 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Миндальное молоко';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Яблоко';

  @override
  String get recipeIngQty_local_44_2 => '1 шт.';

  @override
  String get recipeIng_local_44_3 => 'Греческий йогурт';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Корица';

  @override
  String get recipeIngQty_local_44_4 => '½ ч.л.';

  @override
  String get recipeIng_local_44_5 => 'Мёд';

  @override
  String get recipeIngQty_local_44_5 => '1 ч.л.';

  @override
  String get recipeStep_local_44_0 =>
      'Смешайте хлопья, молоко, йогурт, корицу и мёд в банке.';

  @override
  String get recipeStep_local_44_1 =>
      'Накройте и поставьте на ночь в холодильник (мин. 6 часов).';

  @override
  String get recipeStep_local_44_2 =>
      'Утром натрите яблоко и посыпьте корицей.';

  @override
  String get recipeTitle_local_45 => 'Куриная грудка на гриле с овощами';

  @override
  String get recipeCat_local_45 => 'Ужин';

  @override
  String get recipeIng_local_45_0 => 'Куриная грудка';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Цуккини';

  @override
  String get recipeIngQty_local_45_1 => '1 шт.';

  @override
  String get recipeIng_local_45_2 => 'Болгарский перец';

  @override
  String get recipeIngQty_local_45_2 => '1 шт.';

  @override
  String get recipeIng_local_45_3 => 'Шампиньоны';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Оливковое масло';

  @override
  String get recipeIngQty_local_45_4 => '2 ст.л.';

  @override
  String get recipeIng_local_45_5 => 'Свежий розмарин';

  @override
  String get recipeIngQty_local_45_5 => '1 веточка';

  @override
  String get recipeIng_local_45_6 => 'Соль и перец';

  @override
  String get recipeIngQty_local_45_6 => 'по вкусу';

  @override
  String get recipeStep_local_45_0 =>
      'Замаринуйте курицу с маслом, розмарином, солью и перцем на 10 мин.';

  @override
  String get recipeStep_local_45_1 => 'Нарежьте овощи для гриля.';

  @override
  String get recipeStep_local_45_2 => 'Жарьте курицу 6 мин с каждой стороны.';

  @override
  String get recipeStep_local_45_3 => 'Жарьте овощи с маслом 4-5 мин.';

  @override
  String get recipeStep_local_45_4 => 'Подавайте нарезанную курицу с овощами.';

  @override
  String get recipeTitle_local_46 => 'Полезные Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Завтрак';

  @override
  String get recipeIng_local_46_0 => 'Яйца';

  @override
  String get recipeIngQty_local_46_0 => '3 шт.';

  @override
  String get recipeIng_local_46_1 => 'Кукурузные тортильи';

  @override
  String get recipeIngQty_local_46_1 => '2 шт.';

  @override
  String get recipeIng_local_46_2 => 'Протёртые томаты';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Консервированная чёрная фасоль';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Авокадо';

  @override
  String get recipeIngQty_local_46_4 => '½ шт.';

  @override
  String get recipeIng_local_46_5 => 'Свежая кинза';

  @override
  String get recipeIngQty_local_46_5 => 'несколько листиков';

  @override
  String get recipeIng_local_46_6 => 'Кумин';

  @override
  String get recipeIngQty_local_46_6 => '½ ч.л.';

  @override
  String get recipeStep_local_46_0 => 'Нагрейте томаты с кумином и фасолью.';

  @override
  String get recipeStep_local_46_1 =>
      'Сделайте 3 лунки и разбейте в каждую яйцо.';

  @override
  String get recipeStep_local_46_2 => 'Накройте и готовьте 5-7 мин.';

  @override
  String get recipeStep_local_46_3 => 'Подогрейте тортильи.';

  @override
  String get recipeStep_local_46_4 =>
      'Подавайте яйца с соусом на тортильях с авокадо и кинзой.';

  @override
  String get recipeTitle_local_47 => 'Салат с тунцом и фасолью';

  @override
  String get recipeCat_local_47 => 'Обед';

  @override
  String get recipeIng_local_47_0 => 'Тунец в воде (консервы)';

  @override
  String get recipeIngQty_local_47_0 => '1 банка (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Консервированная белая фасоль';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Красный лук';

  @override
  String get recipeIngQty_local_47_2 => '½ шт.';

  @override
  String get recipeIng_local_47_3 => 'Помидоры';

  @override
  String get recipeIngQty_local_47_3 => '2 шт.';

  @override
  String get recipeIng_local_47_4 => 'Свежая петрушка';

  @override
  String get recipeIngQty_local_47_4 => '2 ст.л. нарезанная';

  @override
  String get recipeIng_local_47_5 => 'Оливковое масло и лимон';

  @override
  String get recipeIngQty_local_47_5 => '1 ст.л. каждого';

  @override
  String get recipeStep_local_47_0 => 'Слейте жидкость с тунца и фасоли.';

  @override
  String get recipeStep_local_47_1 =>
      'Нарежьте лук кольцами и помидоры кубиками.';

  @override
  String get recipeStep_local_47_2 =>
      'Всё смешайте, добавьте петрушку, масло и лимон.';

  @override
  String get recipeStep_local_47_3 =>
      'Аккуратно перемешайте, приправьте и подавайте.';

  @override
  String get recipeTitle_local_48 => 'Запечённый фалафель с соусом тахини';

  @override
  String get recipeCat_local_48 => 'Ужин';

  @override
  String get recipeIng_local_48_0 => 'Консервированный нут';

  @override
  String get recipeIngQty_local_48_0 => '400 g (без жидкости)';

  @override
  String get recipeIng_local_48_1 => 'Лук';

  @override
  String get recipeIngQty_local_48_1 => '½ шт.';

  @override
  String get recipeIng_local_48_2 => 'Чеснок';

  @override
  String get recipeIngQty_local_48_2 => '2 зубчика';

  @override
  String get recipeIng_local_48_3 => 'Свежая петрушка';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Кумин';

  @override
  String get recipeIngQty_local_48_4 => '1 ч.л.';

  @override
  String get recipeIng_local_48_5 => 'Нутовая мука';

  @override
  String get recipeIngQty_local_48_5 => '2 ст.л.';

  @override
  String get recipeIng_local_48_6 => 'Тахини';

  @override
  String get recipeIngQty_local_48_6 => '2 ст.л.';

  @override
  String get recipeStep_local_48_0 =>
      'Разогрейте духовку до 200°C. Измельчите нут, лук, чеснок, петрушку и кумин.';

  @override
  String get recipeStep_local_48_1 =>
      'Измельчите в грубую пасту, добавьте муку.';

  @override
  String get recipeStep_local_48_2 =>
      'Сформируйте шарики и выложите на противень.';

  @override
  String get recipeStep_local_48_3 =>
      'Запекайте 25 мин, перевернув на половине.';

  @override
  String get recipeStep_local_48_4 =>
      'Приготовьте соус тахини с водой и лимоном, подавайте с фалафелем.';

  @override
  String get recipeTitle_local_49 => 'Домашняя гранола';

  @override
  String get recipeCat_local_49 => 'Перекус';

  @override
  String get recipeIng_local_49_0 => 'Овсяные хлопья';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Мёд';

  @override
  String get recipeIngQty_local_49_1 => '3 ст.л.';

  @override
  String get recipeIng_local_49_2 => 'Кокосовое масло';

  @override
  String get recipeIngQty_local_49_2 => '2 ст.л.';

  @override
  String get recipeIng_local_49_3 => 'Миндаль';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Семена подсолнечника';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Изюм';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Разогрейте духовку до 160°C. Смешайте хлопья с миндалём и семечками.';

  @override
  String get recipeStep_local_49_1 => 'Нагрейте мёд с маслом и полейте смесь.';

  @override
  String get recipeStep_local_49_2 =>
      'Распределите на противне и запекайте 20 мин, помешивая.';

  @override
  String get recipeStep_local_49_3 =>
      'Остудите, добавьте изюм и храните в герметичной ёмкости.';

  @override
  String get recipeTitle_local_50 => 'Ризотто с грибами';

  @override
  String get recipeCat_local_50 => 'Ужин';

  @override
  String get recipeIng_local_50_0 => 'Рис арборио';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Шампиньоны';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Лук';

  @override
  String get recipeIngQty_local_50_2 => '1 шт.';

  @override
  String get recipeIng_local_50_3 => 'Сухое белое вино';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Овощной бульон';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (тёплый)';

  @override
  String get recipeIng_local_50_5 => 'Пармезан';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Сливочное масло';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Обжарьте лук на масле 3 мин. Добавьте грибы на 5 мин.';

  @override
  String get recipeStep_local_50_1 =>
      'Добавьте рис и обжаривайте 2 мин помешивая.';

  @override
  String get recipeStep_local_50_2 => 'Влейте вино и мешайте до впитывания.';

  @override
  String get recipeStep_local_50_3 =>
      'Добавляйте бульон черпаком, помешивая 18-20 мин.';

  @override
  String get recipeStep_local_50_4 =>
      'Снимите с огня, добавьте пармезан и подавайте.';

  @override
  String get socialFollowers => 'Подписчики';

  @override
  String get socialFollowing => 'Подписки';

  @override
  String get socialStreak => 'Серия';

  @override
  String get socialFollow => 'Подписаться';

  @override
  String get socialUnfollow => 'Отписаться';

  @override
  String get socialUserRecipes => 'Рецепты пользователя';

  @override
  String get socialCommunity => 'Сообщество';

  @override
  String get socialMyRecipes => 'Мои рецепты';

  @override
  String get socialSearchUsers => 'Найти людей';

  @override
  String get socialSearchHint => 'Поиск по имени...';

  @override
  String get socialNoUsers => 'Пользователи не найдены';

  @override
  String get socialFollowersList => 'Подписчики';

  @override
  String get socialFollowingList => 'Подписки';

  @override
  String get socialNoFollowers => 'Пока нет подписчиков';

  @override
  String get socialNoFollowing => 'Нет подписок';

  @override
  String get socialPublicRecipe => 'Публичный рецепт';

  @override
  String get socialPublicRecipeDesc => 'Виден сообществу';

  @override
  String get socialCommunityRecipes => 'Рецепты сообщества';

  @override
  String get socialNoCommunityRecipes => 'Пока нет рецептов сообщества';

  @override
  String get socialComingSoon => 'Рецепты сообщества скоро';

  @override
  String get socialComingSoonDesc =>
      'Делитесь и открывайте рецепты сообщества Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count подписчиков';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count подписок';
  }

  @override
  String get notifSettingsTitle => 'Настройки уведомлений';

  @override
  String get notifMealReminders => 'Напоминания о приёмах пищи';

  @override
  String get notifMealRemindersDesc =>
      'Получайте уведомления в время приёмов пищи';

  @override
  String get notifWaterReminders => 'Напоминания о воде';

  @override
  String get notifWaterRemindersDesc => 'Напоминание каждые 2 часа пить воду';

  @override
  String get notifDailySummary => 'Ежедневная сводка';

  @override
  String get notifDailySummaryDesc => 'Получайте сводку в 20:00';

  @override
  String get notifBreakfastTime => 'Время завтрака';

  @override
  String get notifLunchTime => 'Время обеда';

  @override
  String get notifDinnerTime => 'Время ужина';

  @override
  String get notifSnackTime => 'Время перекуса';

  @override
  String get notifMealReminderTitle => 'Время поесть!';

  @override
  String get notifMealReminderBody => 'Не забудьте записать приём пищи.';

  @override
  String get notifWaterReminderTitle => 'Выпейте воды!';

  @override
  String get notifWaterReminderBody => 'Стакан воды поддерживает вас в форме.';

  @override
  String get notifDailySummaryTitle => 'Ваша ежедневная сводка';

  @override
  String get notifDailySummaryBody =>
      'Проверьте свой прогресс сегодня в Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Достижение разблокировано!';

  @override
  String get achievementFirstMeal => 'Первый приём пищи записан';

  @override
  String get achievementStreak7 => 'Серия 7 дней';

  @override
  String get achievementStreak30 => 'Серия 30 дней';

  @override
  String get achievementMeals100 => '100 приёмов пищи записано';

  @override
  String get achievementFirstRecipe => 'Первый рецепт создан';

  @override
  String get achievementFirstFollow => 'Первый друг добавлен';

  @override
  String get achievementWellnessComplete => 'Здоровье в норме';

  @override
  String get achievementWeightGoal => 'Цель по весу достигнута';

  @override
  String get reportsTitle => 'Отчёты';

  @override
  String get reportsWeekly => 'Неделя';

  @override
  String get reportsMonthly => 'Месяц';

  @override
  String get reportsAverageCalories => 'Сред. калории';

  @override
  String get reportsTotalMeals => 'Записано приёмов пищи';

  @override
  String get reportsDaysLogged => 'Записано дней';

  @override
  String get reportsBestDay => 'Лучший день';

  @override
  String get reportsCaloriesPerDay => 'Калории / день';

  @override
  String get reportsMacroBreakdown => 'Макронутриенты';

  @override
  String get reportsVsPreviousWeek => 'по сравнению с прошлой неделей';

  @override
  String get reportsVsPreviousMonth => 'по сравнению с прошлым месяцем';

  @override
  String get reportsNoData => 'Недостаточно данных';

  @override
  String get reportsViewReports => 'Смотреть отчёты';

  @override
  String get reportsInsights => 'Аналитика';

  @override
  String get insightWeekendMore => 'Вы едите больше по выходным';

  @override
  String get insightProteinLow => 'Потребление белка ниже цели';

  @override
  String get insightGreatConsistency => 'Отличная стабильность!';

  @override
  String get insightCaloriesOnTarget => 'Калории в норме -- так держать!';

  @override
  String get insightCaloriesOver => 'Немного превышена дневная норма калорий';

  @override
  String get insightFatHigh => 'Потребление жиров выше цели';

  @override
  String get insightImprovingTrend =>
      'Улучшение по сравнению с предыдущим периодом';

  @override
  String get insightLowLogging =>
      'Старайтесь записывать приёмы пищи регулярнее';

  @override
  String get wellnessStreakExplanation =>
      'Дней подряд, когда вы записывали приёмы пищи';

  @override
  String get wellnessStreakTip =>
      'Записывайте приёмы пищи каждый день для серии';

  @override
  String get wellnessExerciseExplanation =>
      'Выполненные сегодня упражнения для здоровья';

  @override
  String get wellnessExerciseTip =>
      'Выполните все ежедневные упражнения для максимальных баллов';

  @override
  String get wellnessNutritionExplanation =>
      'Насколько близко к цели по калориям';

  @override
  String get wellnessNutritionTip =>
      'Оставайтесь в пределах 90-110% дневной цели';

  @override
  String get wellnessConsistencyExplanation =>
      'Долгосрочная последовательность отслеживания';

  @override
  String get wellnessConsistencyTip => 'Чем длиннее серия, тем выше значение';

  @override
  String get wellnessWhatIsLongevity => 'Что такое Индекс Долголетия?';

  @override
  String get wellnessTapToLearnMore => 'Нажмите, чтобы узнать больше';

  @override
  String get wellnessInfoWellnessTitle => 'Забота о здоровье';

  @override
  String get wellnessInfoWellnessDesc =>
      'Ваш Индекс Долголетия отражает, насколько последовательно вы отслеживаете питание, выполняете упражнения и придерживаетесь целей по нутриентам. Это ваша ежедневная оценка здоровья.';

  @override
  String get wellnessInfoBioAgeTitle => 'Биологический возраст';

  @override
  String get wellnessInfoBioAgeDesc =>
      'На основе вашего балла мы оцениваем биологический возраст моложе вашего реального возраста. Выше балл = больше вычтенных лет.';

  @override
  String get wellnessInfoBreakdownTitle => 'Разбивка по категориям';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Питание (25б) + Гидратация (15б) + Движение (25б) + Восстановление (15б) + Постоянство (20б) = 100 баллов. Среднее за 7 дней.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years лет';
  }

  @override
  String get wellnessScoreHydration => 'Гидратация';

  @override
  String get wellnessScoreMovement => 'Движение';

  @override
  String get wellnessScoreRecovery => 'Восстановление';

  @override
  String get wellnessHydrationExplanation =>
      'Ежедневное потребление воды vs цель';

  @override
  String get wellnessHydrationTip => 'Пейте минимум 8 стаканов воды в день';

  @override
  String get wellnessMovementExplanation =>
      'Шаги из Apple Health + выполненные упражнения';

  @override
  String get wellnessMovementExplanationNoHK =>
      'Выполненные сегодня упражнения';

  @override
  String get wellnessMovementTip =>
      'Стремитесь к 8 000 шагов и выполняйте все упражнения';

  @override
  String get wellnessRecoveryExplanation => 'Пульс покоя + ВСР с Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Хороший сон и управление стрессом улучшают восстановление';

  @override
  String get wellnessConnectAppleHealth => 'Подключить Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Получите шаги, пульс и ВСР для более точной оценки';

  @override
  String get wellnessBuildingScore => 'Формируется ваш балл';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days из 7 дней записано. Продолжайте для разблокировки вашего балла!';
  }

  @override
  String get dayMon => 'П';

  @override
  String get dayTue => 'В';

  @override
  String get dayWed => 'С';

  @override
  String get dayThu => 'Ч';

  @override
  String get dayFri => 'П';

  @override
  String get daySat => 'С';

  @override
  String get daySun => 'В';

  @override
  String get proverbEdimusUtVivamus =>
      'Мы едим, чтобы жить, а не живём, чтобы есть';

  @override
  String get proverbValetudobonum => 'Здоровье — величайшее благо';

  @override
  String get proverbNaturaNonFacit =>
      'Природа не делает скачков, прогресс постепенен';

  @override
  String get proverbViresAcquirit => 'Набирает силу по мере продвижения';

  @override
  String get proverbAnimaSana => 'Здоровая душа в здоровом теле';

  @override
  String get proverbQuiBeneBibit => 'Кто хорошо пьёт, тот хорошо спит';

  @override
  String get proverbMediceCura => 'Врач, исцели себя сам';

  @override
  String get proverbNonEstVivere => 'Жить — это не жизнь, а быть здоровым';

  @override
  String get proverbSanusPerAquam => 'Здоровье через воду';

  @override
  String get proverbSimiliaSimilibus => 'Подобное лечится подобным';

  @override
  String get proverbVitaBrevis => 'Жизнь коротка, искусство вечно';

  @override
  String get proverbMensAgitat => 'Разум приводит в движение материю';

  @override
  String get proverbLaborOmniaVincit => 'Труд побеждает всё';

  @override
  String get proverbCitiusAltiusFortius => 'Быстрее, выше, сильнее';

  @override
  String get proverbCibusEstMedicina => 'Пусть пища будет твоим лекарством';

  @override
  String get proverbVincitQuiPatitur => 'Побеждает тот, кто выдержит';

  @override
  String get proverbTempusFugit => 'Время летит, двигайся сегодня';

  @override
  String get proverbCarpeDiem => 'Лови момент';

  @override
  String get profileChangeName => 'Изменить имя';

  @override
  String get profileYourName => 'Ваше имя';

  @override
  String get profileGoalLabel => 'Цель';

  @override
  String get profileGoalQuestion => 'Какова ваша цель?';

  @override
  String get profilePlanRecalculate =>
      'Ваш план будет пересчитан автоматически';

  @override
  String get profileAlreadyThere => 'Вы уже там!';

  @override
  String get profileEstimateMonth => '~1 месяц';

  @override
  String profileEstimateMonths(int count) {
    return '~$count месяцев';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Ваш текущий вес: $weight кг';
  }

  @override
  String get profileTargetWeight => 'Целевой вес (кг)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Оценка: $estimate';
  }

  @override
  String get profileNewPlan => 'Ваш новый план';

  @override
  String get profileKcalPerDay => 'ккал / день';

  @override
  String get profileTips => 'Советы';

  @override
  String get profileConfirmGoal => 'Подтвердить цель';

  @override
  String get goalDescSlabesc =>
      'Дефицит калорий ~500 ккал/день. Упор на высокий белок для сохранения мышечной массы.';

  @override
  String get goalDescMentin =>
      'Калории на уровне TDEE. Сбалансированные макросы для стабильности.';

  @override
  String get goalDescMasa =>
      'Профицит калорий ~300 ккал/день. Высокий белок + силовые тренировки.';

  @override
  String get goalDescRemodelare =>
      'Калории на уровне TDEE с высоким белком. Замена жира мышцами.';

  @override
  String get goalDescLongevitate =>
      'Лёгкий дефицит калорий (~200 ккал). Противовоспалительная, богатая нутриентами диета.';

  @override
  String get goalDescPerformanta =>
      'Профицит калорий ~400 ккал/день. Высокие углеводы для энергии и восстановления.';

  @override
  String get goalTipSlabesc1 => 'Маленькие, частые приёмы пищи';

  @override
  String get goalTipSlabesc2 => 'Белок в каждом приёме пищи';

  @override
  String get goalTipSlabesc3 => 'Гидратация 2-3 л/день';

  @override
  String get goalTipMentin1 => 'Ежедневная последовательность';

  @override
  String get goalTipMentin2 => 'Разнообразие в питании';

  @override
  String get goalTipMentin3 => 'Умеренный спорт';

  @override
  String get goalTipMasa1 => 'После тренировки: белок + углеводы';

  @override
  String get goalTipMasa2 => 'Сон 7-8ч для восстановления';

  @override
  String get goalTipMasa3 => 'Прогрессивные тренировки';

  @override
  String get goalTipRemodelare1 => 'Силовые тренировки 4х/неделю';

  @override
  String get goalTipRemodelare2 => 'Белок 2г/кг массы тела';

  @override
  String get goalTipRemodelare3 => 'Терпение — занимает 3-6 месяцев';

  @override
  String get goalTipLongevitate1 => 'Красочные овощи ежедневно';

  @override
  String get goalTipLongevitate2 => 'Жирная рыба 2х/неделю';

  @override
  String get goalTipLongevitate3 => 'Ходьба 30 мин/день';

  @override
  String get goalTipPerformanta1 => 'Углеводы перед тренировкой';

  @override
  String get goalTipPerformanta2 => 'Активное восстановление';

  @override
  String get goalTipPerformanta3 => 'Нутритивная периодизация';

  @override
  String get authPasswordNeedsUppercase =>
      'Пароль должен содержать хотя бы одну заглавную букву';

  @override
  String get authPasswordNeedsNumber =>
      'Пароль должен содержать хотя бы одну цифру';

  @override
  String get authPasswordNeedsSpecial =>
      'Пароль должен содержать хотя бы один специальный символ';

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
  String get wellnessScoreSleep => 'Сон';

  @override
  String get wellnessSleepExplanation =>
      'Продолжительность и качество сна прошлой ночью';

  @override
  String get wellnessSleepTip =>
      'Старайтесь спать 7-9 часов для оптимального восстановления';

  @override
  String get sleepTrackingTitle => 'Сон';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Данных о сне пока нет';

  @override
  String get sleepLogManually => 'Записать сон';

  @override
  String get sleepFromAppleWatch => 'С Apple Watch';

  @override
  String get sleepDebtTitle => 'Дефицит сна';

  @override
  String sleepDebtHours(String hours) {
    return '$hoursч задолженность';
  }

  @override
  String get sleepNoDebt => 'Поздравляем! Нет дефицита сна';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Восстановление за ~$nights ночей';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Среднее за 7 дней: $hoursч';
  }

  @override
  String get sleepOptimalRange => 'Оптимальный диапазон: 7-9 часов';

  @override
  String get sleepDialogTitle => 'Сколько часов вы спали сегодня ночью?';

  @override
  String get sleepDialogSubtitle => 'Не переживайте, это шаг к улучшению!';

  @override
  String get sleepDialogSave => 'Сохранить';

  @override
  String get sleepDialogCancel => 'Отмена';

  @override
  String sleepDialogHours(String hours) {
    return '$hours часов';
  }

  @override
  String get sleepQualityGreat => 'Отличный сон!';

  @override
  String get sleepQualityGood => 'Хорошо поспали!';

  @override
  String get sleepQualityFair => 'Можно лучше';

  @override
  String get sleepQualityPoor => 'Вам нужно больше сна';

  @override
  String get sleepTipBedtime => 'Ложитесь спать в одно и то же время';

  @override
  String get sleepTipNoPhone => 'Без телефона за 30 мин до сна';

  @override
  String get sleepTipTemperature => 'Температура в комнате: 18-20°C';

  @override
  String get sleepSaved => 'Сон успешно сохранён!';

  @override
  String get privacySleepData =>
      'При подключении Apple Health мы также читаем данные о сне для расчёта показателя восстановления и дефицита сна.';

  @override
  String get paywallTitle => 'Раскройте свой потенциал';

  @override
  String get paywallSubtitle => 'Получите доступ ко всем премиум-функциям';

  @override
  String get levelBeginner => 'Новичок';

  @override
  String get levelWarrior => 'Воин';

  @override
  String get levelChampion => 'Чемпион';

  @override
  String get levelLegend => 'Легенда';

  @override
  String levelUp(String level) {
    return 'Вы достигли уровня $level!';
  }

  @override
  String get dailyMissions => 'Ежедневные миссии';

  @override
  String missionScanMeals(int count) {
    return 'Отсканируйте $count приёмов пищи';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Выпейте $count стаканов воды';
  }

  @override
  String get missionStayUnder => 'Не превышайте лимит калорий';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Хочу похудеть';

  @override
  String get onboardingGoalMuscle => 'Хочу набрать мышечную массу';

  @override
  String get onboardingGoalMaintain => 'Хочу поддерживать вес';

  @override
  String get onboardingAboutTitle => 'Несколько деталей о вас';

  @override
  String get onboardingPlanReady => 'Ваш план готов!';

  @override
  String get onboardingStartNow => 'Начать сейчас';

  @override
  String get scanLimitReached => 'Достигнут лимит бесплатных сканирований';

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
    return '$count сканирований осталось';
  }

  @override
  String get scansUnlimited => 'Безлимитное сканирование';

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
  String get gymWorkouts => 'Тренировки';

  @override
  String get gymNewWorkout => 'Новая тренировка';

  @override
  String get gymFromTemplate => 'Из шаблона';

  @override
  String get gymDiscoverPrograms => 'Найти программы';

  @override
  String get gymWorkoutHistory => 'История тренировок';

  @override
  String gymWorkoutCount(Object count) {
    return '$count тренировок';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume кг';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days дней подряд';
  }

  @override
  String get gymFinish => 'Завершить';

  @override
  String get gymDiscard => 'Отменить';

  @override
  String get gymDiscardTitle => 'Отменить тренировку?';

  @override
  String get gymDiscardMessage =>
      'Весь прогресс этой тренировки будет потерян.';

  @override
  String get gymContinue => 'Продолжить';

  @override
  String get gymWorkoutSummary => 'Итоги тренировки';

  @override
  String get gymDuration => 'Длительность';

  @override
  String get gymTotalVolume => 'Общий объём';

  @override
  String get gymCompletedSets => 'Выполненные подходы';

  @override
  String get gymRecords => 'Рекорды';

  @override
  String get gymSave => 'Сохранить';

  @override
  String get gymContinueWorkout => 'Продолжить тренировку';

  @override
  String get gymAddExercise => 'Добавить упражнение';

  @override
  String get gymAddExercises => 'Добавьте упражнения, чтобы начать';

  @override
  String get gymAddSet => 'Добавить подход';

  @override
  String get gymAddNote => 'Добавить заметку';

  @override
  String get gymDeleteExercise => 'Удалить упражнение';

  @override
  String get gymTapToComplete => 'Нажмите для завершения';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Предыдущий: $weightкг × $reps';
  }

  @override
  String get gymCompleteSet => 'Завершить подход';

  @override
  String get gymWeight => 'ВЕС (КГ)';

  @override
  String get gymReps => 'ПОВТОРЕНИЯ';

  @override
  String get gymSets => 'ПОДХОДЫ';

  @override
  String get gymWorkoutName => 'Название тренировки';

  @override
  String gymPersonalRecords(Object count) {
    return '$count личных рекордов побито!';
  }

  @override
  String get gymRestTimer => 'Отдых';

  @override
  String get gymSkip => 'Пропустить';

  @override
  String get gymSet => 'ПОДХОД';

  @override
  String get gymKg => 'КГ';

  @override
  String get gymRep => 'ПОВТ';

  @override
  String get pickerTitle => 'Выбрать упражнения';

  @override
  String get pickerReset => 'Сбросить';

  @override
  String get pickerSearch => 'Поиск упражнений...';

  @override
  String get pickerAdd => 'Добавить';

  @override
  String pickerSelected(Object count) {
    return '$count упражнение(-й) выбрано';
  }

  @override
  String get pickerAll => 'Все';

  @override
  String get pickerChest => 'Грудь';

  @override
  String get pickerBack => 'Спина';

  @override
  String get pickerShoulders => 'Плечи';

  @override
  String get pickerBiceps => 'Бицепс';

  @override
  String get pickerTriceps => 'Трицепс';

  @override
  String get pickerLegs => 'Ноги';

  @override
  String get pickerCore => 'Пресс';

  @override
  String get pickerCardio => 'Кардио';

  @override
  String get pickerFullBody => 'Всё тело';

  @override
  String get pickerNoResults => 'Упражнения не найдены';

  @override
  String get pickerTryAnother =>
      'Попробуйте другой запрос или создайте новое упражнение';

  @override
  String get pickerCreateExercise => 'Создать упражнение';

  @override
  String get pickerExerciseName => 'Название упражнения';

  @override
  String get pickerMuscleGroup => 'Группа мышц';

  @override
  String get pickerEquipment => 'Оборудование';

  @override
  String get pickerCreate => 'Создать';

  @override
  String get pickerBarbell => 'Штанга';

  @override
  String get pickerDumbbell => 'Гантели';

  @override
  String get pickerMachine => 'Тренажёр';

  @override
  String get pickerCable => 'Блок';

  @override
  String get pickerBodyweight => 'Собственный вес';

  @override
  String get pickerKettlebell => 'Гиря';

  @override
  String get pickerBand => 'Эспандер';

  @override
  String get leaderboardTitle => 'Рейтинг';

  @override
  String get leaderboardLongevity => 'Долголетие';

  @override
  String get leaderboardStreak => 'Серия';

  @override
  String get leaderboardExercises => 'Упражнения';

  @override
  String get leaderboardFriends => 'Друзья';

  @override
  String get leaderboardGlobal => 'Глобальный';

  @override
  String get leaderboardGroups => 'Группы';

  @override
  String get leaderboardPts => 'очки';

  @override
  String get leaderboardDays => 'дней';

  @override
  String get leaderboardMin => 'мин';

  @override
  String get leaderboardEmpty => 'Пригласите друзей для соревнования!';

  @override
  String get leaderboardEmptySubtitle =>
      'Отправляйте приглашения и вызовы друзьям,\nчтобы подняться в рейтинге.';

  @override
  String get leaderboardInviteFriends => 'Пригласить друзей';

  @override
  String get leaderboardError => 'Ошибка загрузки рейтинга';

  @override
  String get groupsTitle => 'Группы';

  @override
  String get groupsCode => 'Код';

  @override
  String get groupsCreateTitle => 'Создать новую группу';

  @override
  String get groupsCreateSubtitle => 'Пригласите друзей и соревнуйтесь вместе.';

  @override
  String get groupsName => 'Название группы';

  @override
  String get groupsNameHint => 'напр. Фитнес Команда';

  @override
  String get groupsDescription => 'Описание (необязательно)';

  @override
  String get groupsDescriptionHint => 'напр. Еженедельные челленджи';

  @override
  String get groupsCreate => 'Создать';

  @override
  String get groupsJoinTitle => 'Присоединиться к группе';

  @override
  String get groupsJoinSubtitle => 'Введите код приглашения от друга.';

  @override
  String get groupsInviteCode => 'Код приглашения';

  @override
  String get groupsInviteCodeHint => 'напр. ABC12345';

  @override
  String get groupsJoin => 'Присоединиться';

  @override
  String get groupsError => 'Ошибка загрузки групп';

  @override
  String groupsMembers(Object count) {
    return '$count участников';
  }

  @override
  String get groupsLeaveTitle => 'Покинуть группу';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Вы уверены, что хотите покинуть \"$name\"?\nВы можете вернуться в любой момент по коду приглашения.';
  }

  @override
  String get groupsCancel => 'Отмена';

  @override
  String get groupsLeave => 'Покинуть';

  @override
  String get groupsDetails => 'Детали группы';

  @override
  String get groupsCopied => 'Код скопирован!';

  @override
  String get groupsNoMembers => 'Нет участников';

  @override
  String get groupsInviteMembers => 'Пригласите друзей по коду приглашения.';

  @override
  String get groupsNoResults => 'Пока нет результатов';

  @override
  String get groupsLeaderboardWillAppear => 'Рейтинг группы появится здесь.';

  @override
  String get groupsCreator => 'Создатель';

  @override
  String get groupsAdmin => 'Админ';

  @override
  String get challengeTitle => 'Челлендж';

  @override
  String get challengeSteps => 'Шаги';

  @override
  String get challengeCalories => 'Калории';

  @override
  String get challengeExercises => 'Упражнения';

  @override
  String get challengeWater => 'Вода';

  @override
  String get challengeLeaderboard => 'Рейтинг челленджа';

  @override
  String challengeParticipants(Object count) {
    return '$count участников';
  }

  @override
  String get challengeError => 'Ошибка загрузки';

  @override
  String get challengeNotFound => 'Челлендж не найден';

  @override
  String get challengeNoParticipants => 'Пока нет участников';

  @override
  String get challengeCompleted => 'Завершён';

  @override
  String get challengeLastDay => 'Последний день';

  @override
  String get challengeOneDay => 'Остался 1 день';

  @override
  String challengeDaysLeft(Object days) {
    return 'Осталось $days дней';
  }

  @override
  String get challengeNewChallenge => 'Новый челлендж';

  @override
  String get challengeNoActive => 'Нет активных челленджей';

  @override
  String get challengeCreateMotivation =>
      'Создайте челлендж, чтобы мотивировать команду.';

  @override
  String get challengeYourProgress => 'Ваш прогресс';

  @override
  String get calorieRemaining => 'осталось';

  @override
  String calorieOf(Object target) {
    return 'из $target ккал';
  }

  @override
  String get paywallTerms => 'Условия';

  @override
  String get paywallPrivacy => 'Конфиденциальность';

  @override
  String get exerciseCompleted => 'Упражнение выполнено!';

  @override
  String get homeLeaderboardTitle => 'Рейтинг и челленджи';

  @override
  String get homeLeaderboardSubtitle => 'Соревнуйтесь с друзьями';

  @override
  String get challengeDefault => 'Челлендж';

  @override
  String get challengeFinished => 'Завершено';

  @override
  String get challengeLoadError => 'Ошибка загрузки челленджа';

  @override
  String get challengeParticipantsError => 'Ошибка загрузки участников';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% выполнено';
  }

  @override
  String get challengeStreak => 'Серия';

  @override
  String get challengeWorkouts => 'Тренировки';

  @override
  String get groupDetailAdmin => 'Админ';

  @override
  String get groupDetailCancel => 'Отмена';

  @override
  String get groupDetailChallenges => 'Челленджи';

  @override
  String get groupDetailChallengesError => 'Ошибка загрузки челленджей';

  @override
  String get groupDetailCodeCopied => 'Код скопирован!';

  @override
  String get groupDetailCompleted => 'Выполнено';

  @override
  String get groupDetailCreateChallengeHint =>
      'Создайте челлендж, чтобы мотивировать команду.';

  @override
  String get groupDetailCreator => 'Создатель';

  @override
  String get groupDetailInvite => 'Пригласить';

  @override
  String get groupDetailInviteHint =>
      'Пригласите друзей с помощью кода приглашения.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'С $date';
  }

  @override
  String get groupDetailLeaderboard => 'Рейтинг';

  @override
  String get groupDetailLeaderboardEmpty => 'Рейтинг группы появится здесь.';

  @override
  String get groupDetailLeave => 'Выйти';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Вы уверены, что хотите покинуть \"$name\"?\nВы можете вернуться в любое время по коду приглашения.';
  }

  @override
  String get groupDetailLeaveTitle => 'Покинуть группу';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count участников';
  }

  @override
  String get groupDetailMembers => 'Участники';

  @override
  String get groupDetailMembersError => 'Ошибка загрузки участников';

  @override
  String get groupDetailNewChallenge => 'Новый Челлендж';

  @override
  String get groupDetailNoChallenges => 'Нет активных челленджей';

  @override
  String get groupDetailNoMembers => 'Нет участников';

  @override
  String get groupDetailNoResults => 'Пока нет результатов';

  @override
  String get groupDetailTitle => 'Детали группы';

  @override
  String get groupsCodeHint => 'напр. ABC12345';

  @override
  String get groupsCodeLabel => 'Код приглашения';

  @override
  String get groupsCreateGroup => 'Создать';

  @override
  String get groupsCreateNew => 'Новая Группа';

  @override
  String get groupsDescriptionLabel => 'Описание (необязательно)';

  @override
  String get groupsEmptySubtitle =>
      'Создайте группу или присоединитесь по коду.';

  @override
  String get groupsEmptyTitle => 'Пока нет групп';

  @override
  String get groupsHaveCode => 'Есть код?';

  @override
  String groupsMemberCount(Object count) {
    return '$count участников';
  }

  @override
  String get groupsNameLabel => 'Название группы';

  @override
  String get groupsNewGroup => 'Новая Группа';

  @override
  String get gymActiveProgram => 'Активная Программа';

  @override
  String get gymActiveWorkout => 'Активная Тренировка';

  @override
  String get gymChooseTemplate => 'Выбрать Шаблон';

  @override
  String gymDaysAgo(Object days) {
    return '$daysд назад';
  }

  @override
  String get gymEmptySubtitle =>
      'Начните первую тренировку, чтобы отслеживать прогресс.';

  @override
  String get gymEmptyTitle => 'Пока нет тренировок';

  @override
  String get gymMyTemplates => 'Мои Шаблоны';

  @override
  String get gymNameWorkout => 'Назовите тренировку';

  @override
  String get gymNoTemplates => 'Нет сохраненных шаблонов';

  @override
  String get gymStartNow => 'Начать Сейчас';

  @override
  String get gymStartWorkout => 'Начать Тренировку';

  @override
  String get gymToday => 'сегодня';

  @override
  String gymWeeksAgo(Object weeks) {
    return '$weeksнед назад';
  }

  @override
  String get gymYesterday => 'вчера';

  @override
  String get leaderboardInviteSubtitle =>
      'Отправляйте приглашения и челленджи друзьям,\nчтобы подняться в рейтинге.';

  @override
  String get leaderboardInviteTitle => 'Пригласите друзей соревноваться!';

  @override
  String get paywallAppStoreRating => '4,8 в App Store';

  @override
  String get quoteText_mens_sana => 'В здоровом теле — здоровый дух';

  @override
  String get quoteSub_mens_sana => 'Основа хорошей жизни';

  @override
  String get quoteText_carpe_diem => 'Лови момент, не доверяй завтрашнему дню';

  @override
  String get quoteSub_carpe_diem => 'Используй каждый день по максимуму';

  @override
  String get quoteText_per_aspera => 'Через тернии к звёздам';

  @override
  String get quoteSub_per_aspera => 'Трудности делают тебя сильнее';

  @override
  String get quoteText_veni_vidi_vici => 'Пришёл, увидел, победил';

  @override
  String get quoteSub_veni_vidi_vici => 'Победа принадлежит решительным';

  @override
  String get quoteText_cibus_est_medicina =>
      'Пусть пища будет твоим лекарством';

  @override
  String get quoteSub_cibus_est_medicina => 'И тебе не понадобятся лекарства';

  @override
  String get quoteText_obstacles => 'Препятствие на пути становится путём';

  @override
  String get quoteSub_obstacles =>
      'То, что мешает действию, продвигает действие';

  @override
  String get quoteText_suffer_discipline =>
      'Выбери своё страдание: дисциплина или сожаление';

  @override
  String get quoteSub_suffer_discipline =>
      'Дисциплина весит граммы, сожаление — тонны';

  @override
  String get quoteText_socrates_shame => 'Какой позор — состариться';

  @override
  String get quoteSub_socrates_shame => 'Не увидев, чем может стать твоё тело';

  @override
  String get quoteText_seneca_body => 'Дело не в том, что у нас мало времени';

  @override
  String get quoteSub_seneca_body => 'А в том, что мы много его тратим впустую';

  @override
  String get quoteText_aristotle_habit => 'Мы — то, что мы делаем постоянно';

  @override
  String get quoteSub_aristotle_habit =>
      'Совершенство — это не действие, а привычка';

  @override
  String get quoteText_ali_impossible => 'Невозможно — это всего лишь мнение';

  @override
  String get quoteSub_ali_impossible => 'Это вызов, который помогает расти';

  @override
  String get quoteText_schwarzenegger =>
      'Последний подход — вот где происходит рост';

  @override
  String get quoteSub_schwarzenegger =>
      'Самые тяжёлые повторения — самые важные';

  @override
  String get quoteText_jordan_fail =>
      'Я терпел неудачу более 9 000 раз в карьере';

  @override
  String get quoteSub_jordan_fail => 'Именно поэтому я добился успеха';

  @override
  String get quoteText_nike => 'Твоё тело способно почти на всё';

  @override
  String get quoteSub_nike => 'Убедить нужно свой разум';

  @override
  String get quoteText_bruce_lee =>
      'Я не боюсь того, кто отработал 10 000 ударов';

  @override
  String get quoteSub_bruce_lee =>
      'Я боюсь того, кто отработал один удар 10 000 раз';

  @override
  String get quoteText_gutta_cavat => 'Капля камень точит';

  @override
  String get quoteSub_gutta_cavat => 'Не силой, а постоянством';

  @override
  String get quoteText_labor_omnia_vincit => 'Труд всё побеждает';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'Упорный труд преодолевает любое препятствие';

  @override
  String get quoteText_consistency => 'Неважно, как медленно ты идёшь';

  @override
  String get quoteSub_consistency => 'Главное — не останавливайся';

  @override
  String get quoteText_mandela => 'Всё кажется невозможным';

  @override
  String get quoteSub_mandela => 'Пока не сделано';

  @override
  String get quoteText_churchill =>
      'Успех не окончателен, неудача не смертельна';

  @override
  String get quoteSub_churchill => 'Важна лишь смелость продолжать';

  @override
  String get quoteText_da_vinci => 'Простота — высшая форма изысканности';

  @override
  String get quoteSub_da_vinci => 'Ешь просто, живи хорошо';

  @override
  String get quoteText_gandhi_health => 'Здоровье — это настоящее богатство';

  @override
  String get quoteSub_gandhi_health => 'А не кусочки золота и серебра';

  @override
  String get quoteText_water_life => 'Вода — движущая сила всей природы';

  @override
  String get quoteSub_water_life => 'Каждый стакан приближает тебя к балансу';

  @override
  String get quoteText_sleep_power => 'Сон — лучшее лекарство';

  @override
  String get quoteSub_sleep_power => 'Отдохнувшее тело — сильное тело';

  @override
  String get quoteText_beginning => 'Начало — половина всего';

  @override
  String get quoteSub_beginning =>
      'Самый трудный шаг — первый, и ты его уже сделал';

  @override
  String get workoutTitle => 'Тренируйся';

  @override
  String get workoutSelectProgram => 'Выбрать программу';

  @override
  String get workoutContinueWhereLeft =>
      'Продолжи с того места, где остановился';

  @override
  String get workoutExercisesIncluded => 'Включённые упражнения';

  @override
  String get workoutStartWorkout => 'Начать тренировку';

  @override
  String get workoutCustomize => 'Настроить';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min мин ориентировочно';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count упражнений';
  }

  @override
  String get workoutPause => 'Отдых';

  @override
  String get workoutSkipRest => 'Пропустить отдых';

  @override
  String get workoutFinishBtn => 'Завершить';

  @override
  String get workoutCompleteTitle => 'Тренировка завершена!';

  @override
  String get workoutExercises => 'Упражнения';

  @override
  String get workoutSets => 'Подходы';

  @override
  String get workoutVolume => 'Объём';

  @override
  String get workoutCalories => 'Калории';

  @override
  String get workoutSave => 'Сохранить тренировку';

  @override
  String get workoutReview => 'Обзор';

  @override
  String get workoutAddSet => 'Добавить подход';

  @override
  String get workoutSetLabel => 'ПОДХОД';

  @override
  String get workoutKgLabel => 'КГ';

  @override
  String get workoutRepLabel => 'ПОВТ';

  @override
  String get workoutDurationLabel => 'ДЛИТ.';

  @override
  String get workoutMinLabel => 'МИН';

  @override
  String get workoutUnfinishedTitle => 'Незавершённые подходы';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Осталось $count подходов. Всё равно завершить?';
  }

  @override
  String get workoutCancel => 'Отмена';

  @override
  String get workoutDiscardTitle => 'Отменить тренировку?';

  @override
  String get workoutDiscardMessage => 'Весь прогресс будет потерян.';

  @override
  String get workoutContinue => 'Продолжить';

  @override
  String get workoutDiscard => 'Отменить';

  @override
  String get workoutChooseFirst => 'Выбери свою первую тренировку';

  @override
  String workoutMinutes(int min) {
    return '$min минут';
  }

  @override
  String get workoutChest => 'Грудь';

  @override
  String get workoutBack => 'Спина';

  @override
  String get workoutLegs => 'Ноги';

  @override
  String get workoutShoulders => 'Плечи';

  @override
  String get workoutArms => 'Руки';

  @override
  String get workoutFullBody => 'Всё тело';

  @override
  String get workoutCardio => 'Кардио';

  @override
  String get workoutCustom => 'Своя';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Создай свою';

  @override
  String workoutWorkoutName(String name) {
    return 'Тренировка $name';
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
  String get sourcesTitle => 'Научные источники';

  @override
  String get sourcesCategoryCalories => 'Калории и метаболизм';

  @override
  String get sourcesCategoryMacros => 'Макронутриенты';

  @override
  String get sourcesCategoryBmi => 'Индекс массы тела';

  @override
  String get sourcesCategoryLongevity => 'Показатель долголетия';

  @override
  String get sourcesCaloriesDesc =>
      'Стандартное уравнение для расчёта базального уровня метаболизма (BMR), которое Calora Ai использует для оценки суточной потребности в калориях.';

  @override
  String get sourcesMacrosDesc =>
      'Диапазоны AMDR, установленные Институтом медицины, используемые для расчёта целевых показателей по белкам, углеводам и жирам.';

  @override
  String get sourcesBmiDesc =>
      'Классификация ИМТ, применяемая ВОЗ для категорий дефицита массы тела, нормального веса, избыточного веса и ожирения.';

  @override
  String get sourcesLongevityTitle => 'Предупреждение — Оценочный показатель';

  @override
  String get sourcesLongevityDesc =>
      'Показатель долголетия в Calora Ai является оценочным индикатором, рассчитанным на основе ИМТ, физической активности и целей питания. Он не является медицинским диагнозом и не заменяет консультацию врача.';

  @override
  String get planCitationsHeading => 'Научная основа';

  @override
  String get planCitationCalories =>
      '• Калории: уравнение Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Макронутриенты: диапазоны AMDR (NIH)';

  @override
  String get planCitationBmi => '• ИМТ: классификация ВОЗ';

  @override
  String get planCitationLongevityDisclaimer =>
      'Показатель долголетия — оценочный индикатор, а не медицинский диагноз. Для получения персональных рекомендаций проконсультируйтесь с врачом.';

  @override
  String get planCitationViewAll => 'Посмотреть все источники →';

  @override
  String get restorePurchasesTitle => 'Восстановить покупки';

  @override
  String get restoreSuccess => 'Покупки успешно восстановлены!';

  @override
  String get restoreNoneFound => 'Предыдущие покупки не найдены.';
}
