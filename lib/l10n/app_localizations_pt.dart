// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTagline => 'Coma bem. Viva muito.';

  @override
  String get navHome => 'Inicio';

  @override
  String get navRecipes => 'Receitas';

  @override
  String get navWellness => 'Bem-estar';

  @override
  String get navProfile => 'Perfil';

  @override
  String get authTagline => 'Coma bem. Viva muito.';

  @override
  String get authEmailHint => 'Insira o seu endereço de email';

  @override
  String get authEmailInvalid => 'Endereço de email inválido';

  @override
  String get authPasswordHint => 'Insira a sua palavra-passe';

  @override
  String get authPasswordMinLength =>
      'A palavra-passe deve ter pelo menos 6 caracteres';

  @override
  String get authSignIn => 'Entrar';

  @override
  String get authSignUp => 'Criar conta';

  @override
  String get authNoAccount => 'Não tem uma conta? Crie uma';

  @override
  String get authHasAccount => 'Já tem uma conta? Entre';

  @override
  String get onboardingWelcomeTitle => 'Coma bem. Viva muito.';

  @override
  String get onboardingStartJourney => 'Iniciar a jornada';

  @override
  String get onboardingTellUsAboutYou => 'Conte-nos sobre si';

  @override
  String get onboardingPersonalizeDesc =>
      'Precisamos de alguns dados para personalizar o seu plano.';

  @override
  String get onboardingFirstName => 'Primeiro nome';

  @override
  String get onboardingFirstNameHint => 'Qual é o seu nome?';

  @override
  String get onboardingSex => 'Sexo';

  @override
  String get onboardingSexMale => 'Masculino';

  @override
  String get onboardingSexFemale => 'Feminino';

  @override
  String get onboardingAge => 'Idade';

  @override
  String get onboardingWeightKg => 'Peso (kg)';

  @override
  String get onboardingHeightCm => 'Altura (cm)';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingGoalTitle => 'Qual é o seu objetivo?';

  @override
  String get onboardingActivityTitle => 'Quão ativo é?';

  @override
  String get onboardingDailyPlan => 'O seu plano diário';

  @override
  String get onboardingKcalPerDay => 'kcal / dia';

  @override
  String get onboardingProtein => 'Proteína';

  @override
  String get onboardingCarbs => 'Hidratos de carbono';

  @override
  String get onboardingFat => 'Gordura';

  @override
  String get onboardingLetsStart => 'Vamos começar!';

  @override
  String get goalLoseWeight => 'Perder peso';

  @override
  String get goalMaintain => 'Manter';

  @override
  String get goalMuscle => 'Ganhar massa muscular';

  @override
  String get goalRemodel => 'Recomposição corporal';

  @override
  String get goalLongevity => 'Longevidade';

  @override
  String get goalPerformance => 'Desempenho';

  @override
  String get activitySedentary => 'Sedentário';

  @override
  String get activitySedentaryDesc => 'Escritório, carro, sofá. Eu admito.';

  @override
  String get activityLightlyActive => 'Levemente ativo';

  @override
  String get activityLightlyActiveDesc =>
      'Caminhadas curtas, movimento diário leve.';

  @override
  String get activityModeratelyActive => 'Moderadamente ativo';

  @override
  String get activityModeratelyActiveDesc => 'Exercício 3-5 vezes por semana.';

  @override
  String get activityVeryActive => 'Muito ativo';

  @override
  String get activityVeryActiveDesc => 'Treinos intensos quase todos os dias.';

  @override
  String get activityAthlete => 'Atleta';

  @override
  String get activityAthleteDesc => 'Treino de alto desempenho diário.';

  @override
  String get greetingMorning => 'Bom dia';

  @override
  String get greetingAfternoon => 'Boa tarde';

  @override
  String get greetingEvening => 'Boa noite';

  @override
  String get mealTypeBreakfast => 'Pequeno-almoço';

  @override
  String get mealTypeLunch => 'Almoço';

  @override
  String get mealTypeDinner => 'Jantar';

  @override
  String get mealTypeSnack => 'Lanche';

  @override
  String get homeCaloriesConsumed => 'kcal consumidas';

  @override
  String homeRemainingCalories(int count) {
    return '$count restantes';
  }

  @override
  String get homeTodaysMeals => 'Refeições de hoje';

  @override
  String get homeAdd => 'Adicionar';

  @override
  String get homePhotographFirstMeal => 'Fotografe a sua primeira refeição';

  @override
  String get homeScanFood => 'Digitalize a sua comida';

  @override
  String get homeDeleteMealTitle => 'Eliminar refeição?';

  @override
  String get homeDeleteMealConfirm => 'Esta ação não pode ser desfeita.';

  @override
  String get homeLoadingMealsError => 'Erro ao carregar refeições.';

  @override
  String get waterTitle => 'Água';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target copos';
  }

  @override
  String get macroProtein => 'Proteína';

  @override
  String get macroCarbs => 'Hidratos de carbono';

  @override
  String get macroFat => 'Gordura';

  @override
  String get cameraAddMeal => 'Adicionar refeição';

  @override
  String get cameraPhotoOrGallery =>
      'Tire uma foto ou escolha uma imagem da sua comida';

  @override
  String get cameraPhotograph => 'Tirar uma foto';

  @override
  String get cameraOpenCamera => 'Abrir câmara';

  @override
  String get cameraChooseGallery => 'Escolher da galeria';

  @override
  String get cameraSelectExisting => 'Selecionar uma foto existente';

  @override
  String get cameraAnalyzing => 'O Calora Ai está a analisar...';

  @override
  String get cameraIdentifying => 'A identificar alimentos...';

  @override
  String get cameraCalculating => 'A calcular nutrientes...';

  @override
  String get cameraAnalysisError => 'Erro de análise:';

  @override
  String get analysisKilocalories => 'quilocalorias';

  @override
  String get analysisProtein => 'Proteína';

  @override
  String get analysisCarbs => 'Hidratos de carbono';

  @override
  String get analysisFat => 'Gordura';

  @override
  String get analysisTipTitle => 'Dica Calora Ai';

  @override
  String get analysisMealType => 'Tipo de refeição';

  @override
  String get analysisAddToJournal => 'Adicionar ao diário';

  @override
  String get analysisMealAdded => 'Refeição adicionada com sucesso!';

  @override
  String get analysisModify => 'Modificar';

  @override
  String get analysisRetakePhoto => 'Tirar nova foto';

  @override
  String get analysisUserNotAuth => 'Utilizador não autenticado';

  @override
  String get recipesTitle => 'Receitas';

  @override
  String get recipesSearchPlaceholder => 'Pesquisar receitas...';

  @override
  String get recipesCategoryAll => 'Todas';

  @override
  String get recipesCategoryBreakfast => 'Pequeno-almoço';

  @override
  String get recipesCategoryLunch => 'Almoço';

  @override
  String get recipesCategoryDinner => 'Jantar';

  @override
  String get recipesCategorySnack => 'Lanche';

  @override
  String get recipesCategoryQuick => 'Rápido';

  @override
  String get recipesCategoryVegetarian => 'Vegetariano';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Nenhuma receita encontrada';

  @override
  String get recipeNutritionPerServing => 'Informação nutricional por porção';

  @override
  String get recipeIngredients => 'Ingredientes';

  @override
  String get recipePreparationSteps => 'Passos de preparação';

  @override
  String get recipeServing => 'porção';

  @override
  String get recipeServings => 'porções';

  @override
  String get recipeAddToJournalToday => 'Adicionar ao diário de hoje';

  @override
  String get recipeAddedToJournal => 'Adicionado ao diário de hoje!';

  @override
  String get recipeMustBeAuth => 'Tem de ter sessão iniciada';

  @override
  String get recipeAddedFromCollection =>
      'Receita adicionada da coleção Calora Ai.';

  @override
  String get addRecipeTitle => 'Adicionar receita';

  @override
  String get addRecipeQuote => 'Não nascemos apenas para nós mesmos';

  @override
  String get addRecipeRecipeName => 'Título';

  @override
  String get addRecipeRecipeNameHint => 'Nome da receita';

  @override
  String get addRecipePhoto => 'Foto';

  @override
  String get addRecipeChoosePhoto => 'Escolher uma foto';

  @override
  String get addRecipeChangePhoto => 'Alterar foto';

  @override
  String get addRecipeIngredients => 'Ingredientes';

  @override
  String get addRecipeIngredient => 'Ingrediente';

  @override
  String get addRecipeQuantity => 'Quantidade';

  @override
  String get addRecipeAddIngredient => 'Adicionar ingrediente';

  @override
  String get addRecipeSteps => 'Passos de preparação';

  @override
  String get addRecipeDescribeStep => 'Descreva o passo...';

  @override
  String get addRecipeAddStep => 'Adicionar passo';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Tempo de preparação (min)';

  @override
  String get addRecipeServingsCount => 'Porções';

  @override
  String get addRecipeCaloriesPerServing => 'Calorias por porção';

  @override
  String get addRecipeMacrosPerServing => 'Macros por porção';

  @override
  String get addRecipeProteinG => 'Proteína (g)';

  @override
  String get addRecipeCarbsG => 'Hidratos de carbono (g)';

  @override
  String get addRecipeFatG => 'Gordura (g)';

  @override
  String get addRecipeCategory => 'Categoria';

  @override
  String get addRecipeSave => 'Guardar receita';

  @override
  String get addRecipeSuccess => 'Receita adicionada com sucesso!';

  @override
  String get addRecipeError => 'Erro ao guardar a receita. Tenta novamente.';

  @override
  String get addRecipeAtLeastOneIngredient =>
      'Adicione pelo menos um ingrediente.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Adicione pelo menos um passo de preparação.';

  @override
  String get addRecipeEnterTitle => 'Insira um título';

  @override
  String get addRecipeRequired => 'Obrigatório';

  @override
  String get wellnessExercisesForYou => 'Exercícios para si';

  @override
  String get wellnessLongevityTips => 'Dicas para uma vida longa';

  @override
  String get wellnessLongevityScore => 'A sua pontuação de longevidade';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calculada a partir da sequência, adesão calórica e exercícios';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count dias consecutivos';
  }

  @override
  String get wellnessBodyRemodeling => 'Recomposição corporal';

  @override
  String get wellnessRecommendedExercises => 'Exercícios recomendados';

  @override
  String get wellnessRomeNotBuilt => 'Roma não foi construída num dia';

  @override
  String get exerciseStretchingName => 'Alongamento matinal';

  @override
  String get exerciseStretchingDesc =>
      '10 minutos de alongamento para flexibilidade e energia.';

  @override
  String get exerciseSquatsName => 'Agachamentos';

  @override
  String get exerciseSquatsDesc =>
      '3 séries × 15 repetições. A base de um corpo forte.';

  @override
  String get exerciseGluteBridgeName => 'Ponte de glúteos';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 séries × 20 repetições. Excelente para recomposição corporal.';

  @override
  String get exercisePlankName => 'Prancha';

  @override
  String get exercisePlankDesc =>
      '3 × 45 segundos. Core forte = postura elegante.';

  @override
  String get exercisePostMealWalkName => 'Caminhada pós-refeição';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minutos de caminhada leve. Reduz o açúcar no sangue em 30%.';

  @override
  String get exerciseBreathingName => 'Respiração 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Inspire 4s, segure 7s, expire 8s. Reduz o stress.';

  @override
  String get tipHydrationTitle => 'Hidratação matinal';

  @override
  String get tipHydrationDesc =>
      'Um copo de água de manhã ativa o metabolismo.';

  @override
  String get tipHarvardPlateTitle => 'Prato de Harvard';

  @override
  String get tipHarvardPlateDesc =>
      '½ legumes, ¼ proteína, ¼ cereais integrais.';

  @override
  String get tipPostMealWalkTitle => 'Caminhada pós-refeição';

  @override
  String get tipPostMealWalkDesc =>
      '15 minutos de caminhada reduzem o açúcar no sangue em 30%.';

  @override
  String get tipSleepTitle => 'Dormir 7-8h';

  @override
  String get tipSleepDesc => 'O sono de qualidade é a base da saúde.';

  @override
  String get tipOmega3Title => 'Ómega-3';

  @override
  String get tipOmega3Desc => 'Peixe gordo 2-3 vezes por semana.';

  @override
  String get tipStressTitle => 'Stress e cortisol';

  @override
  String get tipStressDesc => 'A meditação reduz o cortisol e a inflamação.';

  @override
  String get tipEatRainbowTitle => 'Coma o arco-íris';

  @override
  String get tipEatRainbowDesc =>
      'Quanto mais coloridos forem os seus pratos, mais saudáveis serão.';

  @override
  String get tipMuscleTitle => 'Músculo = longevidade';

  @override
  String get tipMuscleDesc =>
      'A massa muscular é o melhor preditor de longevidade.';

  @override
  String get tipSocialTitle => 'Relações sociais';

  @override
  String get tipSocialDesc =>
      'Relações sociais saudáveis aumentam a esperança de vida.';

  @override
  String get tipHydrationStudy =>
      'A hidratação adequada é essencial para o metabolismo, regulação da temperatura corporal e função dos órgãos. Mesmo a desidratação leve pode prejudicar o desempenho cognitivo e físico.';

  @override
  String get tipHarvardPlateStudy =>
      'Uma dieta rica em vegetais (metade do prato), grãos integrais e proteínas magras reduz o risco de doenças crônicas em até 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Apenas 2-5 minutos de caminhada leve após as refeições reduz significativamente os picos de glicose no sangue.';

  @override
  String get tipSleepStudy =>
      'Meta-análise de 1,3 milhão de participantes: dormir 7-8 horas está associado ao menor risco de mortalidade.';

  @override
  String get tipOmega3Study =>
      'O consumo regular de ácidos graxos ômega-3 de peixes reduz a mortalidade cardiovascular em 8%.';

  @override
  String get tipStressStudy =>
      'Revisão sistemática mostrando que a meditação mindfulness reduz significativamente os níveis de cortisol.';

  @override
  String get tipEatRainbowStudy =>
      'Consumir 5 porções diversas de frutas e vegetais por dia foi associado a 13% menos mortalidade geral.';

  @override
  String get tipMuscleStudy =>
      'A força de preensão é um preditor mais forte de mortalidade do que a pressão arterial sistólica.';

  @override
  String get tipSocialStudy =>
      'Meta-análise de 308.849 participantes: relações sociais fortes aumentam as chances de sobrevivência em 50%.';

  @override
  String get wellnessTapToReadStudy => 'Toque para ler o estudo';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Estudo de $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Ler estudo completo';

  @override
  String get profileActiveDays => 'Dias ativos';

  @override
  String get profileMealsLogged => 'Refeições registadas';

  @override
  String get profileAverageCalories => 'Calorias médias';

  @override
  String get profileAchievements => 'Conquistas';

  @override
  String get profileBadgeFirstStep => 'Primeiro passo';

  @override
  String get profileBadge7Days => '7 dias consecutivos';

  @override
  String get profileBadge30Days => '30 dias';

  @override
  String get profileBadge50Meals => '50 refeições registadas';

  @override
  String get profileBadgeFirstRecipe => 'Primeira receita';

  @override
  String get profileBadge100Days => '100 dias';

  @override
  String get profileYourWeight => 'O seu peso';

  @override
  String get profileNoRecordYet => 'Ainda sem registos';

  @override
  String get profileAddWeight => 'Adicionar peso';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Guardar';

  @override
  String get profileWeeklyCalories => 'Calorias semanais';

  @override
  String get profileSettings => 'Definições';

  @override
  String get profileDarkMode => 'Modo escuro';

  @override
  String get profileDarkModeAutomatic => 'Muda automaticamente com o sistema';

  @override
  String get profileNotifications => 'Notificações';

  @override
  String get profileUnits => 'Unidades';

  @override
  String get profileMetric => 'Métrico';

  @override
  String get profileSignOut => 'Sair';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonError => 'Erro';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonMeal => 'Refeição';

  @override
  String get commonExcellentChoice => 'Excelente escolha!';

  @override
  String get proverbMensSana => 'Mente sã em corpo são';

  @override
  String get proverbNullaDies => 'Nenhum dia sem progresso';

  @override
  String get proverbGuttaCavat =>
      'A gota cava a pedra, a constância vence a intensidade';

  @override
  String get proverbFestinaLente =>
      'Apressa-te devagar, os resultados vêm gradualmente';

  @override
  String get proverbFaberEst => 'Cada um é o arquitecto do seu próprio destino';

  @override
  String get proverbPerAspera => 'Através das dificuldades até às estrelas';

  @override
  String get proverbInMedio => 'A virtude está no equilíbrio';

  @override
  String get proverbOmulSfinteste => 'Você dá valor aos seus hábitos';

  @override
  String get proverbGrijaDeAzi =>
      'O cuidado de hoje previne os danos de amanhã';

  @override
  String get proverbCineSeScola => 'Deus ajuda quem cedo madruga';

  @override
  String get proverbPicaturaMica => 'A pequena gota cava a grande pedra';

  @override
  String get cameraAddFood => 'Adicionar alimento';

  @override
  String get cameraAddFoodDesc => 'Escolha como adicionar';

  @override
  String get cameraScanFood => 'Digitalizar alimento';

  @override
  String get cameraScanFoodDesc => 'Tire uma foto ou escolha da galeria';

  @override
  String get cameraScanBarcode => 'Código de barras';

  @override
  String get cameraScanBarcodeDesc =>
      'Digitalize o código de barras do produto';

  @override
  String get cameraScanLabel => 'Rótulo nutricional';

  @override
  String get cameraScanLabelDesc => 'Tire uma foto do rótulo';

  @override
  String get cameraManualEntry => 'Inserção manual';

  @override
  String get cameraManualEntryDesc => 'Insira os valores nutricionais';

  @override
  String get cameraScanFridge => 'Digitalizar frigorífico';

  @override
  String get cameraScanFridgeDesc =>
      'Descubra receitas a partir dos ingredientes';

  @override
  String get manualEntryTitle => 'Adicionar manualmente';

  @override
  String get manualEntryFoodName => 'Nome do alimento';

  @override
  String get manualEntryFoodNameHint => 'ex. Peito de frango';

  @override
  String get manualEntryEstimate => 'Estimar com IA';

  @override
  String get manualEntryEstimating => 'Estimando valores...';

  @override
  String get manualEntryEstimated => 'Valores estimados pela IA';

  @override
  String get manualEntryOrManual => 'ou preencher manualmente';

  @override
  String get manualEntryCalories => 'Calorias (kcal)';

  @override
  String get manualEntryProtein => 'Proteína (g)';

  @override
  String get manualEntryCarbs => 'Hidratos de carbono (g)';

  @override
  String get manualEntryFat => 'Gordura (g)';

  @override
  String get manualEntryQuantity => 'Quantidade';

  @override
  String get manualEntryQuantityHint => 'ex. 200g, 1 unidade';

  @override
  String get manualEntryAdd => 'Adicionar ao diário';

  @override
  String get manualEntrySuccess => 'Alimento adicionado com sucesso!';

  @override
  String get manualEntryRequiredField => 'Campo obrigatório';

  @override
  String get manualEntryInvalidNumber => 'Introduz um número válido';

  @override
  String get manualEntryNegativeError => 'Não pode ser negativo';

  @override
  String get manualEntryHighCalorieWarning => 'Mais de 2000 kcal por refeição';

  @override
  String get wellnessScoreStreak => 'Sequência';

  @override
  String get wellnessScoreExercises => 'Exercícios';

  @override
  String get wellnessScoreNutrition => 'Nutrição';

  @override
  String get wellnessScoreConsistency => 'Consistência';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points pontos';
  }

  @override
  String get wellnessProfileError => 'Erro ao carregar o perfil.';

  @override
  String get barcodeTitle => 'Digitalizar código de barras';

  @override
  String get barcodePointCamera => 'Aponte a câmara para um código de barras';

  @override
  String get barcodeProductNotFound => 'Produto não encontrado';

  @override
  String get barcodeProductNotFoundDesc =>
      'Este produto não está na base de dados';

  @override
  String get barcodeTryAgain => 'Tentar novamente';

  @override
  String get barcodeAddToJournal => 'Adicionar ao diário';

  @override
  String get barcodeNutritionPer100g => 'Informação nutricional por 100g';

  @override
  String get barcodeServingSize => 'Tamanho da porção';

  @override
  String get barcodeNoNutrition => 'Informação nutricional não disponível';

  @override
  String get barcodeProductAdded => 'Produto adicionado com sucesso!';

  @override
  String get barcodeServings => 'Porções';

  @override
  String get labelScanTitle => 'Digitalizar rótulo';

  @override
  String get labelScanDesc => 'Tire uma foto do rótulo nutricional';

  @override
  String get labelAnalyzing => 'A ler o rótulo nutricional...';

  @override
  String get fridgeScanTitle => 'Digitalizar frigorífico';

  @override
  String get fridgeScanDesc => 'Tire uma foto do conteúdo do seu frigorífico';

  @override
  String get fridgeAnalyzing => 'A analisar o conteúdo do frigorífico...';

  @override
  String get fridgeIdentifying => 'A identificar ingredientes...';

  @override
  String get fridgeFindingRecipes => 'A procurar receitas compatíveis...';

  @override
  String get fridgeIngredientsFound => 'Ingredientes encontrados';

  @override
  String get fridgeSuggestedRecipes => 'Receitas sugeridas';

  @override
  String get fridgeNoRecipesFound => 'Nenhuma receita compatível encontrada';

  @override
  String get fridgeCookThis => 'Cozinhar isto';

  @override
  String fridgeServings(int count) {
    return '$count porções';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Escolher idioma';

  @override
  String get languageSelectionContinue => 'Continuar';

  @override
  String get recipeCatBreakfast => 'Café da manhã';

  @override
  String get recipeCatLunch => 'Almoço';

  @override
  String get recipeCatDinner => 'Jantar';

  @override
  String get recipeCatSnack => 'Lanche';

  @override
  String get recipeByAuthor => 'por';

  @override
  String get recipeDetailError => 'Erro';

  @override
  String get recipeTitle_local_1 => 'Omelete de Legumes';

  @override
  String get recipeCat_local_1 => 'Café da manhã';

  @override
  String get recipeIng_local_1_0 => 'Ovos';

  @override
  String get recipeIngQty_local_1_0 => '3 un';

  @override
  String get recipeIng_local_1_1 => 'Pimentão vermelho';

  @override
  String get recipeIngQty_local_1_1 => '½ un';

  @override
  String get recipeIng_local_1_2 => 'Tomates cereja';

  @override
  String get recipeIngQty_local_1_2 => '5 un';

  @override
  String get recipeIng_local_1_3 => 'Cebolinha';

  @override
  String get recipeIngQty_local_1_3 => '2 talos';

  @override
  String get recipeIng_local_1_4 => 'Queijo feta';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Azeite';

  @override
  String get recipeIngQty_local_1_5 => '1 colher de sopa';

  @override
  String get recipeIng_local_1_6 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_1_6 => 'a gosto';

  @override
  String get recipeStep_local_1_0 =>
      'Bata os ovos em uma tigela com uma pitada de sal e pimenta.';

  @override
  String get recipeStep_local_1_1 =>
      'Corte o pimentão e os tomates cereja em cubos pequenos, fatie a cebolinha em rodelas finas.';

  @override
  String get recipeStep_local_1_2 =>
      'Aqueça o azeite em uma frigideira antiaderente em fogo médio.';

  @override
  String get recipeStep_local_1_3 =>
      'Despeje os ovos batidos e deixe firmar por 1-2 minutos.';

  @override
  String get recipeStep_local_1_4 =>
      'Adicione os legumes e o queijo feta esfarelado, dobre a omelete e cozinhe por mais 2 minutos.';

  @override
  String get recipeTitle_local_2 => 'Peito de Frango Grelhado';

  @override
  String get recipeCat_local_2 => 'Almoço';

  @override
  String get recipeIng_local_2_0 => 'Peito de frango';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Azeite';

  @override
  String get recipeIngQty_local_2_1 => '1 colher de sopa';

  @override
  String get recipeIng_local_2_2 => 'Alho';

  @override
  String get recipeIngQty_local_2_2 => '2 dentes';

  @override
  String get recipeIng_local_2_3 => 'Limão';

  @override
  String get recipeIngQty_local_2_3 => '½ un';

  @override
  String get recipeIng_local_2_4 => 'Orégano seco';

  @override
  String get recipeIngQty_local_2_4 => '1 colher de chá';

  @override
  String get recipeIng_local_2_5 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_2_5 => 'a gosto';

  @override
  String get recipeIng_local_2_6 => 'Salada verde';

  @override
  String get recipeIngQty_local_2_6 => 'para servir';

  @override
  String get recipeStep_local_2_0 =>
      'Marine o peito de frango com azeite, alho amassado, suco de limão, orégano, sal e pimenta por 10 minutos.';

  @override
  String get recipeStep_local_2_1 =>
      'Aqueça a grelha ou frigideira grill em fogo alto.';

  @override
  String get recipeStep_local_2_2 =>
      'Cozinhe o frango por 5-6 minutos de cada lado até formar marcas douradas.';

  @override
  String get recipeStep_local_2_3 =>
      'Deixe a carne descansar por 3 minutos antes de fatiar.';

  @override
  String get recipeStep_local_2_4 =>
      'Sirva fatiado sobre uma cama de salada verde com uma fatia de limão.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Café da manhã';

  @override
  String get recipeIng_local_3_0 => 'Aveia em flocos';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Leite de amêndoas';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Iogurte grego';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Sementes de chia';

  @override
  String get recipeIngQty_local_3_3 => '1 colher de sopa';

  @override
  String get recipeIng_local_3_4 => 'Mel';

  @override
  String get recipeIngQty_local_3_4 => '1 colher de chá';

  @override
  String get recipeIng_local_3_5 => 'Frutas vermelhas';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Banana';

  @override
  String get recipeIngQty_local_3_6 => '½ un';

  @override
  String get recipeStep_local_3_0 =>
      'Misture a aveia em flocos, o leite de amêndoas, o iogurte e as sementes de chia em um pote.';

  @override
  String get recipeStep_local_3_1 => 'Adicione o mel e mexa bem.';

  @override
  String get recipeStep_local_3_2 =>
      'Tampe e refrigere durante a noite (pelo menos 6 horas).';

  @override
  String get recipeStep_local_3_3 =>
      'De manhã, cubra com rodelas de banana e frutas vermelhas.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Café da manhã';

  @override
  String get recipeIng_local_4_0 => 'Banana congelada';

  @override
  String get recipeIngQty_local_4_0 => '1 un';

  @override
  String get recipeIng_local_4_1 => 'Frutas vermelhas congeladas';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Leite de coco';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Sementes de linhaça';

  @override
  String get recipeIngQty_local_4_4 => '1 colher de chá';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ un';

  @override
  String get recipeStep_local_4_0 =>
      'Bata a banana congelada, as frutas vermelhas e o leite de coco até obter uma mistura cremosa e espessa.';

  @override
  String get recipeStep_local_4_1 => 'Despeje a mistura em uma tigela.';

  @override
  String get recipeStep_local_4_2 =>
      'Cubra com granola, fatias de kiwi e sementes de linhaça.';

  @override
  String get recipeTitle_local_5 => 'Avocado Toast';

  @override
  String get recipeCat_local_5 => 'Café da manhã';

  @override
  String get recipeIng_local_5_0 => 'Pão integral';

  @override
  String get recipeIngQty_local_5_0 => '2 fatias';

  @override
  String get recipeIng_local_5_1 => 'Abacate maduro';

  @override
  String get recipeIngQty_local_5_1 => '1 un';

  @override
  String get recipeIng_local_5_2 => 'Limão';

  @override
  String get recipeIngQty_local_5_2 => 'algumas gotas';

  @override
  String get recipeIng_local_5_3 => 'Tomates cereja';

  @override
  String get recipeIngQty_local_5_3 => '4 un';

  @override
  String get recipeIng_local_5_4 => 'Flocos de pimenta';

  @override
  String get recipeIngQty_local_5_4 => 'opcional';

  @override
  String get recipeIng_local_5_5 => 'Sal marinho';

  @override
  String get recipeIngQty_local_5_5 => 'uma pitada';

  @override
  String get recipeStep_local_5_0 =>
      'Torre as fatias de pão integral até ficarem crocantes.';

  @override
  String get recipeStep_local_5_1 =>
      'Descasque o abacate e amasse com um garfo, adicione suco de limão e sal.';

  @override
  String get recipeStep_local_5_2 =>
      'Espalhe o abacate amassado sobre o pão torrado.';

  @override
  String get recipeStep_local_5_3 =>
      'Cubra com tomates cereja cortados ao meio e flocos de pimenta.';

  @override
  String get recipeTitle_local_6 => 'Salada Grega';

  @override
  String get recipeCat_local_6 => 'Almoço';

  @override
  String get recipeIng_local_6_0 => 'Pepino';

  @override
  String get recipeIngQty_local_6_0 => '1 un';

  @override
  String get recipeIng_local_6_1 => 'Tomates';

  @override
  String get recipeIngQty_local_6_1 => '2 un';

  @override
  String get recipeIng_local_6_2 => 'Pimentão verde';

  @override
  String get recipeIngQty_local_6_2 => '1 un';

  @override
  String get recipeIng_local_6_3 => 'Cebola roxa';

  @override
  String get recipeIngQty_local_6_3 => '½ un';

  @override
  String get recipeIng_local_6_4 => 'Azeitonas Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Queijo feta';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Azeite extravirgem';

  @override
  String get recipeIngQty_local_6_6 => '2 colheres de sopa';

  @override
  String get recipeIng_local_6_7 => 'Orégano seco';

  @override
  String get recipeIngQty_local_6_7 => '½ colher de chá';

  @override
  String get recipeStep_local_6_0 =>
      'Corte o pepino, os tomates e o pimentão em pedaços grandes.';

  @override
  String get recipeStep_local_6_1 => 'Fatie a cebola roxa em meias-luas finas.';

  @override
  String get recipeStep_local_6_2 =>
      'Combine os legumes em uma tigela grande e adicione as azeitonas.';

  @override
  String get recipeStep_local_6_3 =>
      'Coloque o queijo feta por cima (inteiro ou esfarelado).';

  @override
  String get recipeStep_local_6_4 => 'Regue com azeite e polvilhe com orégano.';

  @override
  String get recipeTitle_local_7 => 'Massa com Atum';

  @override
  String get recipeCat_local_7 => 'Jantar';

  @override
  String get recipeIng_local_7_0 => 'Penne integral';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Atum em conserva';

  @override
  String get recipeIngQty_local_7_1 => '1 lata';

  @override
  String get recipeIng_local_7_2 => 'Tomates cereja';

  @override
  String get recipeIngQty_local_7_2 => '8 un';

  @override
  String get recipeIng_local_7_3 => 'Alho';

  @override
  String get recipeIngQty_local_7_3 => '2 dentes';

  @override
  String get recipeIng_local_7_4 => 'Azeite';

  @override
  String get recipeIngQty_local_7_4 => '1 colher de sopa';

  @override
  String get recipeIng_local_7_5 => 'Manjericão fresco';

  @override
  String get recipeIngQty_local_7_5 => 'algumas folhas';

  @override
  String get recipeIng_local_7_6 => 'Parmesão';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Cozinhe a massa conforme as instruções da embalagem. Escorra e reserve 50 ml da água do cozimento.';

  @override
  String get recipeStep_local_7_1 =>
      'Em uma frigideira grande, refogue o alho no azeite por 30 segundos.';

  @override
  String get recipeStep_local_7_2 =>
      'Adicione os tomates cereja cortados ao meio e cozinhe por 3-4 minutos.';

  @override
  String get recipeStep_local_7_3 =>
      'Adicione o atum escorrido e a massa cozida, junto com um pouco da água do cozimento.';

  @override
  String get recipeStep_local_7_4 =>
      'Sirva com parmesão ralado e manjericão fresco por cima.';

  @override
  String get recipeTitle_local_8 => 'Sopa Creme de Tomate';

  @override
  String get recipeCat_local_8 => 'Almoço';

  @override
  String get recipeIng_local_8_0 => 'Tomates assados em lata';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Cebola';

  @override
  String get recipeIngQty_local_8_1 => '1 un';

  @override
  String get recipeIng_local_8_2 => 'Alho';

  @override
  String get recipeIngQty_local_8_2 => '3 dentes';

  @override
  String get recipeIng_local_8_3 => 'Caldo de legumes';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Creme de leite';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Azeite';

  @override
  String get recipeIngQty_local_8_5 => '1 colher de sopa';

  @override
  String get recipeIng_local_8_6 => 'Manjericão seco';

  @override
  String get recipeIngQty_local_8_6 => '1 colher de chá';

  @override
  String get recipeIng_local_8_7 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_8_7 => 'a gosto';

  @override
  String get recipeStep_local_8_0 =>
      'Refogue a cebola picada e o alho no azeite por 3-4 minutos.';

  @override
  String get recipeStep_local_8_1 =>
      'Adicione os tomates em lata, o caldo e o manjericão. Cozinhe por 15 minutos.';

  @override
  String get recipeStep_local_8_2 =>
      'Bata tudo com um mixer de imersão até ficar cremoso.';

  @override
  String get recipeStep_local_8_3 =>
      'Adicione o creme de leite e tempere com sal e pimenta.';

  @override
  String get recipeStep_local_8_4 =>
      'Sirva quente com um fio de creme e croutons.';

  @override
  String get recipeTitle_local_9 => 'Salmão Grelhado';

  @override
  String get recipeCat_local_9 => 'Jantar';

  @override
  String get recipeIng_local_9_0 => 'Filé de salmão';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Azeite';

  @override
  String get recipeIngQty_local_9_1 => '1 colher de sopa';

  @override
  String get recipeIng_local_9_2 => 'Limão';

  @override
  String get recipeIngQty_local_9_2 => '1 un';

  @override
  String get recipeIng_local_9_3 => 'Endro fresco';

  @override
  String get recipeIngQty_local_9_3 => '2 colheres de sopa';

  @override
  String get recipeIng_local_9_4 => 'Aspargos';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_9_5 => 'a gosto';

  @override
  String get recipeStep_local_9_0 =>
      'Tempere o filé de salmão com sal, pimenta e suco de limão.';

  @override
  String get recipeStep_local_9_1 =>
      'Aqueça a grelha em fogo alto. Pincele o salmão com azeite.';

  @override
  String get recipeStep_local_9_2 =>
      'Grelhe o salmão com a pele para baixo por 4 minutos, depois vire e cozinhe por mais 3 minutos.';

  @override
  String get recipeStep_local_9_3 =>
      'Enquanto isso, grelhe os aspargos pincelados com azeite por 3-4 minutos.';

  @override
  String get recipeStep_local_9_4 =>
      'Sirva o salmão sobre os aspargos com endro fresco e uma fatia de limão.';

  @override
  String get recipeTitle_local_10 => 'Salada César';

  @override
  String get recipeCat_local_10 => 'Almoço';

  @override
  String get recipeIng_local_10_0 => 'Alface romana';

  @override
  String get recipeIngQty_local_10_0 => '1 grande';

  @override
  String get recipeIng_local_10_1 => 'Peito de frango grelhado';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmesão';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Croutons';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Molho César';

  @override
  String get recipeIngQty_local_10_4 => '2 colheres de sopa';

  @override
  String get recipeIng_local_10_5 => 'Limão';

  @override
  String get recipeIngQty_local_10_5 => 'algumas gotas';

  @override
  String get recipeStep_local_10_0 =>
      'Lave e rasgue a alface romana em pedaços grandes.';

  @override
  String get recipeStep_local_10_1 =>
      'Fatie o peito de frango cozido em tiras finas.';

  @override
  String get recipeStep_local_10_2 => 'Misture a alface com o molho César.';

  @override
  String get recipeStep_local_10_3 =>
      'Cubra com o frango, croutons e parmesão ralado.';

  @override
  String get recipeStep_local_10_4 =>
      'Regue com algumas gotas de suco de limão e sirva imediatamente.';

  @override
  String get recipeTitle_local_11 => 'Polenta com Queijo';

  @override
  String get recipeCat_local_11 => 'Jantar';

  @override
  String get recipeIng_local_11_0 => 'Fubá';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Água';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Queijo telemea';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Creme de leite';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Manteiga';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Sal';

  @override
  String get recipeIngQty_local_11_5 => '½ colher de chá';

  @override
  String get recipeStep_local_11_0 => 'Ferva a água com sal em uma panela.';

  @override
  String get recipeStep_local_11_1 =>
      'Quando ferver, adicione o fubá gradualmente, mexendo sem parar.';

  @override
  String get recipeStep_local_11_2 =>
      'Cozinhe em fogo baixo por 20 minutos, mexendo de vez em quando.';

  @override
  String get recipeStep_local_11_3 =>
      'Sirva a polenta quente com queijo telemea esfarelado, creme de leite e uma porção de manteiga por cima.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Almoço';

  @override
  String get recipeIng_local_12_0 => 'Arroz integral';

  @override
  String get recipeIngQty_local_12_0 => '80 g (seco)';

  @override
  String get recipeIng_local_12_1 => 'Grão-de-bico em lata';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Abacate';

  @override
  String get recipeIngQty_local_12_2 => '½ un';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Cenoura';

  @override
  String get recipeIngQty_local_12_4 => '1 un';

  @override
  String get recipeIng_local_12_5 => 'Repolho roxo';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Molho tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 colheres de sopa';

  @override
  String get recipeIng_local_12_7 => 'Sementes de gergelim';

  @override
  String get recipeIngQty_local_12_7 => '1 colher de chá';

  @override
  String get recipeStep_local_12_0 =>
      'Cozinhe o arroz integral conforme as instruções da embalagem.';

  @override
  String get recipeStep_local_12_1 =>
      'Rale a cenoura e corte o repolho roxo em tiras finas. Fatie o abacate.';

  @override
  String get recipeStep_local_12_2 =>
      'Aqueça o grão-de-bico em uma frigideira com uma pitada de páprica e sal por 3 minutos.';

  @override
  String get recipeStep_local_12_3 =>
      'Arrume tudo em uma tigela: arroz, grão-de-bico, abacate, edamame, cenoura, repolho.';

  @override
  String get recipeStep_local_12_4 =>
      'Regue com molho tahini e polvilhe com sementes de gergelim.';

  @override
  String get recipeTitle_local_13 => 'Panquecas Proteicas';

  @override
  String get recipeCat_local_13 => 'Café da manhã';

  @override
  String get recipeIng_local_13_0 => 'Banana madura';

  @override
  String get recipeIngQty_local_13_0 => '1 un';

  @override
  String get recipeIng_local_13_1 => 'Ovos';

  @override
  String get recipeIngQty_local_13_1 => '2 un';

  @override
  String get recipeIng_local_13_2 => 'Whey protein baunilha';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Aveia em flocos';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bicarbonato de sódio';

  @override
  String get recipeIngQty_local_13_4 => 'uma pitada';

  @override
  String get recipeIng_local_13_5 => 'Frutas vermelhas';

  @override
  String get recipeIngQty_local_13_5 => 'para cobertura';

  @override
  String get recipeIng_local_13_6 => 'Xarope de bordo';

  @override
  String get recipeIngQty_local_13_6 => '1 colher de chá';

  @override
  String get recipeStep_local_13_0 =>
      'Bata a banana, os ovos, o whey protein, a aveia e o bicarbonato até obter uma massa homogênea.';

  @override
  String get recipeStep_local_13_1 =>
      'Aqueça uma frigideira antiaderente em fogo médio-baixo.';

  @override
  String get recipeStep_local_13_2 =>
      'Despeje cerca de 2 colheres de sopa de massa para cada panqueca.';

  @override
  String get recipeStep_local_13_3 =>
      'Cozinhe por 2 minutos de um lado (até formar bolhas), depois vire por 1 minuto.';

  @override
  String get recipeStep_local_13_4 =>
      'Sirva empilhadas com frutas vermelhas e um fio de xarope de bordo.';

  @override
  String get recipeTitle_local_14 => 'Wrap de Frango';

  @override
  String get recipeCat_local_14 => 'Almoço';

  @override
  String get recipeIng_local_14_0 => 'Tortilha integral';

  @override
  String get recipeIngQty_local_14_0 => '1 grande';

  @override
  String get recipeIng_local_14_1 => 'Peito de frango cozido';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Alface americana';

  @override
  String get recipeIngQty_local_14_2 => '2 folhas';

  @override
  String get recipeIng_local_14_3 => 'Tomate';

  @override
  String get recipeIngQty_local_14_3 => '½ un';

  @override
  String get recipeIng_local_14_4 => 'Iogurte grego';

  @override
  String get recipeIngQty_local_14_4 => '2 colheres de sopa';

  @override
  String get recipeIng_local_14_5 => 'Mostarda Dijon';

  @override
  String get recipeIngQty_local_14_5 => '1 colher de chá';

  @override
  String get recipeIng_local_14_6 => 'Milho em grãos';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Misture o iogurte com a mostarda para o molho.';

  @override
  String get recipeStep_local_14_1 => 'Espalhe o molho sobre a tortilha.';

  @override
  String get recipeStep_local_14_2 =>
      'Adicione a alface rasgada, o frango fatiado, o tomate em rodelas e o milho.';

  @override
  String get recipeStep_local_14_3 =>
      'Enrole a tortilha bem firme, dobrando as pontas primeiro.';

  @override
  String get recipeStep_local_14_4 => 'Corte na diagonal ao meio e sirva.';

  @override
  String get recipeTitle_local_15 => 'Bowl de Quinoa';

  @override
  String get recipeCat_local_15 => 'Jantar';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (seca)';

  @override
  String get recipeIng_local_15_1 => 'Batata-doce';

  @override
  String get recipeIngQty_local_15_1 => '1 média';

  @override
  String get recipeIng_local_15_2 => 'Espinafre fresco';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Grão-de-bico em lata';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Tomates secos';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Azeite';

  @override
  String get recipeIngQty_local_15_5 => '1 colher de sopa';

  @override
  String get recipeIng_local_15_6 => 'Limão';

  @override
  String get recipeIngQty_local_15_6 => '½ un';

  @override
  String get recipeIng_local_15_7 => 'Sementes de abóbora';

  @override
  String get recipeIngQty_local_15_7 => '1 colher de sopa';

  @override
  String get recipeStep_local_15_0 =>
      'Cozinhe a quinoa conforme as instruções da embalagem (geralmente 15 minutos com o dobro de água).';

  @override
  String get recipeStep_local_15_1 =>
      'Corte a batata-doce em cubos e asse a 200°C por 15 minutos com um pouco de azeite.';

  @override
  String get recipeStep_local_15_2 =>
      'Aqueça o grão-de-bico em uma frigideira com uma pitada de páprica.';

  @override
  String get recipeStep_local_15_3 =>
      'Arrume tudo em uma tigela: quinoa, batata-doce, espinafre, grão-de-bico, tomates secos.';

  @override
  String get recipeStep_local_15_4 =>
      'Regue com azeite e suco de limão, polvilhe com sementes de abóbora.';

  @override
  String get profileBmi => 'IMC';

  @override
  String get profileBmiSubtitle => 'Índice de massa corporal';

  @override
  String get profileBmiUnderweight => 'Abaixo do peso';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Excesso de peso';

  @override
  String get profileBmiObese => 'Obeso';

  @override
  String get homeLongevityScore => 'Pontuação de longevidade';

  @override
  String homeBiologicalAge(int age) {
    return 'O seu corpo tem $age anos';
  }

  @override
  String get homeLongevityMotivationHigh => 'Excelente! Continue assim!';

  @override
  String get homeLongevityMotivationMedium => 'Bom progresso, continue!';

  @override
  String get homeLongevityMotivationLow => 'Cada passo conta!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Está a adicionar $years anos à sua vida';
  }

  @override
  String homeStreakDays(int count) {
    return '$count dias';
  }

  @override
  String get profileBadge200Meals => '200 refeições';

  @override
  String get profileBadge365Days => '365 dias';

  @override
  String get profileBadgeHealthyBmi => 'IMC saudável';

  @override
  String get wellnessAiGuidance => 'Orientação personalizada';

  @override
  String get aiGuidanceLowCalories =>
      'Não comeu o suficiente hoje. Não se esqueça de alimentar o seu corpo!';

  @override
  String get aiGuidanceHighCalories =>
      'Passou um pouco do objetivo. Amanhã é um novo dia!';

  @override
  String get aiGuidanceGoodCalories =>
      'Excelente! Está no caminho certo com as calorias hoje.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count dias consecutivos! Os seus hábitos estão a construir longevidade.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Todos os exercícios concluídos! A sua pontuação de longevidade está a subir.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Ainda tem exercícios para fazer hoje. Cada movimento conta!';

  @override
  String get aiGuidanceHydration =>
      'Não se esqueça da água! A hidratação é a chave da energia.';

  @override
  String get aiGuidanceWalk =>
      'Uma caminhada de 15 min após comer reduz o açúcar no sangue em 30%.';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Senha';

  @override
  String get languageSelectionSubtitle =>
      'Pode alterar mais tarde nas definições';

  @override
  String get offlineBanner => 'Sem conexão à internet';

  @override
  String get onboardingDietaryTitle => 'Preferências alimentares?';

  @override
  String get onboardingDietarySubtitle =>
      'Vamos adaptar receitas e dicas para si';

  @override
  String get onboardingDietaryNone => 'Sem restrições';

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
  String get onboardingWaterTitle => 'Meta diária de água';

  @override
  String get onboardingWaterSubtitle => 'Quantos copos de água por dia?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count copos';
  }

  @override
  String get onboardingMealsTitle => 'Refeições por dia';

  @override
  String get onboardingMealsSubtitle => 'Quantas refeições costuma fazer?';

  @override
  String onboardingMealsCount(int count) {
    return '$count refeições';
  }

  @override
  String get onboardingNotifTitle => 'Mantenha o foco';

  @override
  String get onboardingNotifSubtitle =>
      'Receba lembretes suaves para refeições, água e exercícios';

  @override
  String get onboardingNotifEnable => 'Ativar notificações';

  @override
  String get onboardingNotifSkip => 'Talvez mais tarde';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Rolinhos de Couve Recheados)';

  @override
  String get recipeCat_local_16 => 'Jantar';

  @override
  String get recipeIng_local_16_0 => 'Folhas de couve azeda';

  @override
  String get recipeIngQty_local_16_0 => '8 un';

  @override
  String get recipeIng_local_16_1 => 'Carne moída mista';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Arroz';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Cebola';

  @override
  String get recipeIngQty_local_16_3 => '1 un';

  @override
  String get recipeIng_local_16_4 => 'Extrato de tomate';

  @override
  String get recipeIngQty_local_16_4 => '2 colheres de sopa';

  @override
  String get recipeIng_local_16_5 => 'Creme de leite';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_16_6 => 'a gosto';

  @override
  String get recipeStep_local_16_0 =>
      'Prepare o recheio misturando a carne moída com o arroz cozido, a cebola picada, sal e pimenta.';

  @override
  String get recipeStep_local_16_1 =>
      'Coloque uma colher de recheio em cada folha de couve e enrole bem, dobrando as pontas.';

  @override
  String get recipeStep_local_16_2 =>
      'Disponha os rolinhos em uma panela pesada, adicionando extrato de tomate diluído em água entre as camadas.';

  @override
  String get recipeStep_local_16_3 =>
      'Tampe e cozinhe em fogo baixo por 2 horas, verificando o nível do líquido periodicamente.';

  @override
  String get recipeStep_local_16_4 =>
      'Sirva quente com creme de leite por cima.';

  @override
  String get recipeTitle_local_17 => 'Sopa de Tripas';

  @override
  String get recipeCat_local_17 => 'Almoço';

  @override
  String get recipeIng_local_17_0 => 'Tripas de boi';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Cebola';

  @override
  String get recipeIngQty_local_17_1 => '1 un';

  @override
  String get recipeIng_local_17_2 => 'Cenoura';

  @override
  String get recipeIngQty_local_17_2 => '1 un';

  @override
  String get recipeIng_local_17_3 => 'Alho';

  @override
  String get recipeIngQty_local_17_3 => '4 dentes';

  @override
  String get recipeIng_local_17_4 => 'Creme de leite';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Gemas de ovo';

  @override
  String get recipeIngQty_local_17_5 => '2 un';

  @override
  String get recipeIng_local_17_6 => 'Vinagre';

  @override
  String get recipeIngQty_local_17_6 => '2 colheres de sopa';

  @override
  String get recipeIng_local_17_7 => 'Pimentas picantes';

  @override
  String get recipeIngQty_local_17_7 => 'a gosto';

  @override
  String get recipeStep_local_17_0 =>
      'Cozinhe as tripas limpas em água salgada por 2-3 horas até ficarem macias.';

  @override
  String get recipeStep_local_17_1 => 'Corte as tripas cozidas em tiras finas.';

  @override
  String get recipeStep_local_17_2 =>
      'Refogue a cebola picada e a cenoura ralada, adicione ao caldo das tripas.';

  @override
  String get recipeStep_local_17_3 =>
      'Cozinhe por 15 minutos, depois adicione as tiras de tripas.';

  @override
  String get recipeStep_local_17_4 =>
      'Misture as gemas com o creme de leite e o vinagre, tempere com um pouco de caldo quente, depois junte à sopa.';

  @override
  String get recipeStep_local_17_5 =>
      'Sirva quente com pimentas picantes e vinagre extra à parte.';

  @override
  String get recipeTitle_local_18 => 'Pimentões Recheados';

  @override
  String get recipeCat_local_18 => 'Jantar';

  @override
  String get recipeIng_local_18_0 => 'Pimentões';

  @override
  String get recipeIngQty_local_18_0 => '4 un';

  @override
  String get recipeIng_local_18_1 => 'Carne moída de porco e boi';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Arroz';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Cebola';

  @override
  String get recipeIngQty_local_18_3 => '1 un';

  @override
  String get recipeIng_local_18_4 => 'Tomates em lata';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Creme de leite';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Salsa fresca';

  @override
  String get recipeIngQty_local_18_6 => 'um punhado';

  @override
  String get recipeStep_local_18_0 =>
      'Limpe os pimentões, removendo sementes e membranas.';

  @override
  String get recipeStep_local_18_1 =>
      'Misture a carne moída com o arroz cozido, a cebola picada, a salsa picada, sal e pimenta.';

  @override
  String get recipeStep_local_18_2 =>
      'Recheie cada pimentão e coloque-os em pé numa panela.';

  @override
  String get recipeStep_local_18_3 =>
      'Despeje os tomates em lata sobre os pimentões, adicione água até metade e cozinhe em fogo baixo por 45 minutos.';

  @override
  String get recipeStep_local_18_4 => 'Sirva com creme de leite por cima.';

  @override
  String get recipeTitle_local_19 => 'Bolinhas Energéticas';

  @override
  String get recipeCat_local_19 => 'Lanche';

  @override
  String get recipeIng_local_19_0 => 'Aveia em flocos';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Manteiga de amendoim';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Mel';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Gotas de chocolate amargo';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Sementes de chia';

  @override
  String get recipeIngQty_local_19_4 => '1 colher de sopa';

  @override
  String get recipeIng_local_19_5 => 'Flocos de coco';

  @override
  String get recipeIngQty_local_19_5 => 'para envolver';

  @override
  String get recipeStep_local_19_0 =>
      'Misture a aveia, a manteiga de amendoim, o mel, as gotas de chocolate e as sementes de chia em uma tigela.';

  @override
  String get recipeStep_local_19_1 =>
      'Refrigere a mistura por 15 minutos até ficar firme.';

  @override
  String get recipeStep_local_19_2 =>
      'Modele em bolinhas com as mãos molhadas.';

  @override
  String get recipeStep_local_19_3 =>
      'Passe cada bolinha nos flocos de coco e refrigere por pelo menos 30 minutos.';

  @override
  String get recipeTitle_local_20 => 'Bowl de Salmão Teriyaki';

  @override
  String get recipeCat_local_20 => 'Jantar';

  @override
  String get recipeIng_local_20_0 => 'Filé de salmão';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Molho de soja';

  @override
  String get recipeIngQty_local_20_1 => '2 colheres de sopa';

  @override
  String get recipeIng_local_20_2 => 'Mel';

  @override
  String get recipeIngQty_local_20_2 => '1 colher de sopa';

  @override
  String get recipeIng_local_20_3 => 'Óleo de gergelim';

  @override
  String get recipeIngQty_local_20_3 => '1 colher de chá';

  @override
  String get recipeIng_local_20_4 => 'Brócolis no vapor';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Arroz jasmine';

  @override
  String get recipeIngQty_local_20_5 => '100 g seco';

  @override
  String get recipeIng_local_20_6 => 'Sementes de gergelim';

  @override
  String get recipeIngQty_local_20_6 => '1 colher de chá';

  @override
  String get recipeStep_local_20_0 =>
      'Misture o molho de soja, o mel e o óleo de gergelim para o molho teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Marine o salmão na metade do molho por 10 minutos.';

  @override
  String get recipeStep_local_20_2 =>
      'Cozinhe o arroz conforme as instruções da embalagem, cozinhe o brócolis no vapor.';

  @override
  String get recipeStep_local_20_3 =>
      'Sele o salmão na frigideira por 3-4 minutos de cada lado, pincelando com o molho restante.';

  @override
  String get recipeStep_local_20_4 =>
      'Sirva em uma tigela com arroz e brócolis, polvilhado com sementes de gergelim.';

  @override
  String get recipeTitle_local_21 => 'Gaspacho';

  @override
  String get recipeCat_local_21 => 'Almoço';

  @override
  String get recipeIng_local_21_0 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Pepino';

  @override
  String get recipeIngQty_local_21_1 => '1 un';

  @override
  String get recipeIng_local_21_2 => 'Pimentão vermelho';

  @override
  String get recipeIngQty_local_21_2 => '1 un';

  @override
  String get recipeIng_local_21_3 => 'Alho';

  @override
  String get recipeIngQty_local_21_3 => '1 dente';

  @override
  String get recipeIng_local_21_4 => 'Azeite';

  @override
  String get recipeIngQty_local_21_4 => '2 colheres de sopa';

  @override
  String get recipeIng_local_21_5 => 'Vinagre de Jerez';

  @override
  String get recipeIngQty_local_21_5 => '1 colher de sopa';

  @override
  String get recipeStep_local_21_0 =>
      'Corte grosseiramente os tomates, o pepino e o pimentão.';

  @override
  String get recipeStep_local_21_1 =>
      'Bata todos os legumes com alho, azeite e vinagre até ficar homogêneo.';

  @override
  String get recipeStep_local_21_2 =>
      'Tempere com sal e pimenta, refrigere por pelo menos 1 hora.';

  @override
  String get recipeStep_local_21_3 =>
      'Sirva frio com um fio de azeite e cubos de pepino por cima.';

  @override
  String get recipeTitle_local_22 => 'Peru Salteado';

  @override
  String get recipeCat_local_22 => 'Jantar';

  @override
  String get recipeIng_local_22_0 => 'Peito de peru';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Pimentões variados';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Floretes de brócolis';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Molho de soja';

  @override
  String get recipeIngQty_local_22_3 => '2 colheres de sopa';

  @override
  String get recipeIng_local_22_4 => 'Gengibre';

  @override
  String get recipeIngQty_local_22_4 => '1 colher de chá ralado';

  @override
  String get recipeIng_local_22_5 => 'Alho';

  @override
  String get recipeIngQty_local_22_5 => '2 dentes';

  @override
  String get recipeIng_local_22_6 => 'Arroz integral';

  @override
  String get recipeIngQty_local_22_6 => '100 g seco';

  @override
  String get recipeStep_local_22_0 =>
      'Cozinhe o arroz integral conforme as instruções da embalagem.';

  @override
  String get recipeStep_local_22_1 =>
      'Corte o peru em tiras, salteie no wok bem quente por 3-4 minutos.';

  @override
  String get recipeStep_local_22_2 =>
      'Adicione os pimentões fatiados, o brócolis, o alho picado e o gengibre ralado, cozinhe por 4 minutos.';

  @override
  String get recipeStep_local_22_3 =>
      'Despeje o molho de soja e mexa para distribuir uniformemente.';

  @override
  String get recipeStep_local_22_4 =>
      'Sirva o salteado sobre o arroz integral.';

  @override
  String get recipeTitle_local_23 => 'Omelete de Claras';

  @override
  String get recipeCat_local_23 => 'Café da manhã';

  @override
  String get recipeIng_local_23_0 => 'Claras de ovo';

  @override
  String get recipeIngQty_local_23_0 => '5 un';

  @override
  String get recipeIng_local_23_1 => 'Espinafre fresco';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Cogumelos';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Queijo magro';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Tomates cereja';

  @override
  String get recipeIngQty_local_23_4 => '4 un';

  @override
  String get recipeIng_local_23_5 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_23_5 => 'a gosto';

  @override
  String get recipeStep_local_23_0 =>
      'Bata as claras com sal e pimenta até ficarem levemente espumosas.';

  @override
  String get recipeStep_local_23_1 =>
      'Salteie os cogumelos fatiados e o espinafre em uma frigideira antiaderente por 2 minutos.';

  @override
  String get recipeStep_local_23_2 =>
      'Despeje as claras e cozinhe em fogo médio-baixo até quase firmar.';

  @override
  String get recipeStep_local_23_3 =>
      'Adicione os tomates cortados ao meio e o queijo, dobre e sirva imediatamente.';

  @override
  String get recipeTitle_local_24 => 'Costeletas de Cordeiro com Ervas';

  @override
  String get recipeCat_local_24 => 'Jantar';

  @override
  String get recipeIng_local_24_0 => 'Costeletas de cordeiro';

  @override
  String get recipeIngQty_local_24_0 => '4 un';

  @override
  String get recipeIng_local_24_1 => 'Alecrim fresco';

  @override
  String get recipeIngQty_local_24_1 => '2 ramos';

  @override
  String get recipeIng_local_24_2 => 'Tomilho fresco';

  @override
  String get recipeIngQty_local_24_2 => '2 ramos';

  @override
  String get recipeIng_local_24_3 => 'Alho';

  @override
  String get recipeIngQty_local_24_3 => '3 dentes';

  @override
  String get recipeIng_local_24_4 => 'Azeite';

  @override
  String get recipeIngQty_local_24_4 => '2 colheres de sopa';

  @override
  String get recipeIng_local_24_5 => 'Limão';

  @override
  String get recipeIngQty_local_24_5 => '1 un';

  @override
  String get recipeIng_local_24_6 => 'Batata-doce';

  @override
  String get recipeIngQty_local_24_6 => '1 média';

  @override
  String get recipeIng_local_24_7 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_24_7 => 'a gosto';

  @override
  String get recipeStep_local_24_0 =>
      'Esfregue as costeletas com azeite, alho picado, alecrim e tomilho picados, sal e pimenta.';

  @override
  String get recipeStep_local_24_1 =>
      'Deixe marinar à temperatura ambiente por 20 minutos.';

  @override
  String get recipeStep_local_24_2 =>
      'Enquanto isso, corte a batata-doce em cubos e asse a 200 °C por 20 minutos.';

  @override
  String get recipeStep_local_24_3 =>
      'Aqueça uma frigideira de ferro em fogo alto. Sele as costeletas por 3 minutos de cada lado para o ponto mal passado.';

  @override
  String get recipeStep_local_24_4 =>
      'Deixe a carne descansar por 5 minutos antes de servir.';

  @override
  String get recipeStep_local_24_5 =>
      'Sirva com a batata-doce assada e um fio de suco de limão.';

  @override
  String get recipeTitle_local_25 => 'Smoothie de Banana e Aveia';

  @override
  String get recipeCat_local_25 => 'Café da manhã';

  @override
  String get recipeIng_local_25_0 => 'Banana madura';

  @override
  String get recipeIngQty_local_25_0 => '1 un';

  @override
  String get recipeIng_local_25_1 => 'Aveia em flocos';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Leite';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Canela';

  @override
  String get recipeIngQty_local_25_3 => '½ colher de chá';

  @override
  String get recipeIng_local_25_4 => 'Mel';

  @override
  String get recipeIngQty_local_25_4 => '1 colher de chá';

  @override
  String get recipeIng_local_25_5 => 'Cubos de gelo';

  @override
  String get recipeIngQty_local_25_5 => '4 un';

  @override
  String get recipeStep_local_25_0 =>
      'Adicione a banana, a aveia, o leite, a canela e o mel no liquidificador.';

  @override
  String get recipeStep_local_25_1 =>
      'Adicione os cubos de gelo e bata na velocidade máxima por 45 segundos até ficar homogêneo.';

  @override
  String get recipeStep_local_25_2 => 'Despeje em um copo alto.';

  @override
  String get recipeStep_local_25_3 =>
      'Polvilhe com canela e sirva imediatamente.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Moussaka Romena)';

  @override
  String get recipeCat_local_26 => 'Jantar';

  @override
  String get recipeIng_local_26_0 => 'Batatas';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Carne moída de boi';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Cebola';

  @override
  String get recipeIngQty_local_26_2 => '1 un';

  @override
  String get recipeIng_local_26_3 => 'Ovos';

  @override
  String get recipeIngQty_local_26_3 => '3 un';

  @override
  String get recipeIng_local_26_4 => 'Creme de leite';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Tomates em lata';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Manteiga';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Endro fresco';

  @override
  String get recipeIngQty_local_26_7 => 'um punhado';

  @override
  String get recipeStep_local_26_0 =>
      'Descasque e fatie as batatas finamente, cozinhe parcialmente por 5 minutos.';

  @override
  String get recipeStep_local_26_1 =>
      'Doure a carne moída com a cebola picada, adicione os tomates em lata, tempere e cozinhe por 10 minutos.';

  @override
  String get recipeStep_local_26_2 =>
      'Unte uma travessa com manteiga, alterne camadas de batata e molho de carne.';

  @override
  String get recipeStep_local_26_3 =>
      'Bata os ovos com o creme de leite e despeje sobre a última camada.';

  @override
  String get recipeStep_local_26_4 =>
      'Asse a 180 °C por 35-40 minutos até dourar por cima.';

  @override
  String get recipeStep_local_26_5 =>
      'Deixe descansar 5 minutos, decore com endro fresco e sirva.';

  @override
  String get recipeTitle_local_27 => 'Bowl de Iogurte Grego';

  @override
  String get recipeCat_local_27 => 'Café da manhã';

  @override
  String get recipeIng_local_27_0 => 'Iogurte grego';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Mel';

  @override
  String get recipeIngQty_local_27_1 => '1 colher de sopa';

  @override
  String get recipeIng_local_27_2 => 'Nozes';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Frutas vermelhas frescas';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Coloque o iogurte em uma tigela.';

  @override
  String get recipeStep_local_27_1 =>
      'Cubra com granola, nozes e frutas vermelhas frescas.';

  @override
  String get recipeStep_local_27_2 => 'Regue com mel e sirva imediatamente.';

  @override
  String get recipeTitle_local_28 => 'Bowl de Frango Tikka';

  @override
  String get recipeCat_local_28 => 'Almoço';

  @override
  String get recipeIng_local_28_0 => 'Coxa de frango';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Marinada de iogurte grego';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Mix de especiarias tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 colher de sopa';

  @override
  String get recipeIng_local_28_3 => 'Arroz basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g seco';

  @override
  String get recipeIng_local_28_4 => 'Pepino';

  @override
  String get recipeIngQty_local_28_4 => '½ un';

  @override
  String get recipeIng_local_28_5 => 'Cebola roxa';

  @override
  String get recipeIngQty_local_28_5 => '¼ un';

  @override
  String get recipeIng_local_28_6 => 'Coentro fresco';

  @override
  String get recipeIngQty_local_28_6 => 'um punhado';

  @override
  String get recipeStep_local_28_0 =>
      'Marine o frango cortado em cubos no iogurte e nas especiarias tikka por pelo menos 30 minutos.';

  @override
  String get recipeStep_local_28_1 =>
      'Cozinhe o arroz basmati conforme as instruções da embalagem.';

  @override
  String get recipeStep_local_28_2 =>
      'Grelhe ou salteie o frango marinado por 6-8 minutos até dourar.';

  @override
  String get recipeStep_local_28_3 =>
      'Corte o pepino e a cebola roxa em cubos para uma saladinha rápida.';

  @override
  String get recipeStep_local_28_4 =>
      'Monte a tigela com arroz, frango, saladinha e coentro fresco.';

  @override
  String get recipeTitle_local_29 => 'Torrada Caprese';

  @override
  String get recipeCat_local_29 => 'Café da manhã';

  @override
  String get recipeIng_local_29_0 => 'Pão de fermentação natural';

  @override
  String get recipeIngQty_local_29_0 => '2 fatias';

  @override
  String get recipeIng_local_29_1 => 'Mozzarella fresca';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_29_2 => '1 grande';

  @override
  String get recipeIng_local_29_3 => 'Manjericão fresco';

  @override
  String get recipeIngQty_local_29_3 => '4 folhas';

  @override
  String get recipeIng_local_29_4 => 'Redução de vinagre balsâmico';

  @override
  String get recipeIngQty_local_29_4 => '1 colher de sopa';

  @override
  String get recipeIng_local_29_5 => 'Azeite';

  @override
  String get recipeIngQty_local_29_5 => '1 colher de chá';

  @override
  String get recipeStep_local_29_0 =>
      'Torre o pão até ficar dourado e crocante.';

  @override
  String get recipeStep_local_29_1 =>
      'Fatie a mozzarella e os tomates em rodelas uniformes.';

  @override
  String get recipeStep_local_29_2 =>
      'Disponha tomate e mozzarella sobre a torrada, adicione as folhas de manjericão.';

  @override
  String get recipeStep_local_29_3 =>
      'Regue com redução de balsâmico e azeite, tempere com sal.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Ensopado Romeno de Porco)';

  @override
  String get recipeCat_local_30 => 'Jantar';

  @override
  String get recipeIng_local_30_0 => 'Paleta de porco';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Linguiça defumada';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Molho de tomate';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Pimentão vermelho';

  @override
  String get recipeIngQty_local_30_3 => '1 un';

  @override
  String get recipeIng_local_30_4 => 'Alho';

  @override
  String get recipeIngQty_local_30_4 => '4 dentes';

  @override
  String get recipeIng_local_30_5 => 'Páprica';

  @override
  String get recipeIngQty_local_30_5 => '1 colher de sopa';

  @override
  String get recipeIng_local_30_6 => 'Ovos';

  @override
  String get recipeIngQty_local_30_6 => '2 un';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'para servir';

  @override
  String get recipeStep_local_30_0 =>
      'Corte a carne de porco em cubos e doure em uma panela pesada em fogo alto.';

  @override
  String get recipeStep_local_30_1 =>
      'Adicione a linguiça fatiada, o pimentão picado e o alho picado, cozinhe por 5 minutos.';

  @override
  String get recipeStep_local_30_2 =>
      'Acrescente o molho de tomate e a páprica, adicione água para cobrir e cozinhe em fogo baixo por 30 minutos.';

  @override
  String get recipeStep_local_30_3 =>
      'Nos últimos 5 minutos, frite os ovos estrelados em uma frigideira separada.';

  @override
  String get recipeStep_local_30_4 =>
      'Sirva o ensopado sobre a polenta, coberto com os ovos fritos.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl de Frutos Vermelhos';

  @override
  String get recipeCat_local_31 => 'Pequeno-almoço';

  @override
  String get recipeIng_local_31_0 => 'Frutos vermelhos congelados';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Banana congelada';

  @override
  String get recipeIngQty_local_31_1 => '1 un.';

  @override
  String get recipeIng_local_31_2 => 'Leite de amêndoa';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Sementes de chia';

  @override
  String get recipeIngQty_local_31_4 => '1 col. chá';

  @override
  String get recipeIng_local_31_5 => 'Mel';

  @override
  String get recipeIngQty_local_31_5 => '1 col. chá';

  @override
  String get recipeStep_local_31_0 =>
      'Tritura os frutos vermelhos, a banana e o leite até ficar cremoso.';

  @override
  String get recipeStep_local_31_1 => 'Verte numa tigela larga.';

  @override
  String get recipeStep_local_31_2 =>
      'Decora com granola, sementes de chia e mel.';

  @override
  String get recipeStep_local_31_3 => 'Serve imediatamente.';

  @override
  String get recipeTitle_local_32 => 'Creme de Abóbora';

  @override
  String get recipeCat_local_32 => 'Almoço';

  @override
  String get recipeIng_local_32_0 => 'Abóbora';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Cebola';

  @override
  String get recipeIngQty_local_32_1 => '1 un.';

  @override
  String get recipeIng_local_32_2 => 'Alho';

  @override
  String get recipeIngQty_local_32_2 => '2 dentes';

  @override
  String get recipeIng_local_32_3 => 'Caldo de legumes';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Natas';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Azeite';

  @override
  String get recipeIngQty_local_32_5 => '1 col. sopa';

  @override
  String get recipeIng_local_32_6 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_32_6 => 'a gosto';

  @override
  String get recipeStep_local_32_0 =>
      'Descasca e corta a abóbora. Pica a cebola e o alho.';

  @override
  String get recipeStep_local_32_1 =>
      'Refoga a cebola e o alho no azeite 3 minutos.';

  @override
  String get recipeStep_local_32_2 =>
      'Junta a abóbora e o caldo, cozinha 20 min.';

  @override
  String get recipeStep_local_32_3 => 'Tritura tudo, junta as natas e tempera.';

  @override
  String get recipeStep_local_32_4 =>
      'Serve quente com sementes de abóbora torradas.';

  @override
  String get recipeTitle_local_33 => 'Bowl de Quinoa e Abacate';

  @override
  String get recipeCat_local_33 => 'Almoço';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (seco)';

  @override
  String get recipeIng_local_33_1 => 'Abacate';

  @override
  String get recipeIngQty_local_33_1 => '1 un.';

  @override
  String get recipeIng_local_33_2 => 'Tomate cereja';

  @override
  String get recipeIngQty_local_33_2 => '8 un.';

  @override
  String get recipeIng_local_33_3 => 'Milho em lata';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Feijão preto em lata';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Lima';

  @override
  String get recipeIngQty_local_33_5 => '½ un.';

  @override
  String get recipeIng_local_33_6 => 'Azeite';

  @override
  String get recipeIngQty_local_33_6 => '1 col. sopa';

  @override
  String get recipeStep_local_33_0 =>
      'Cozinha a quinoa conforme as instruções e deixa arrefecer.';

  @override
  String get recipeStep_local_33_1 =>
      'Corta o abacate e os tomates em metades.';

  @override
  String get recipeStep_local_33_2 =>
      'Monta a bowl: quinoa, abacate, tomates, milho e feijão.';

  @override
  String get recipeStep_local_33_3 =>
      'Tempera com sumo de lima e azeite a gosto.';

  @override
  String get recipeTitle_local_34 => 'Panquecas Proteicas de Banana';

  @override
  String get recipeCat_local_34 => 'Pequeno-almoço';

  @override
  String get recipeIng_local_34_0 => 'Banana madura';

  @override
  String get recipeIngQty_local_34_0 => '1 grande';

  @override
  String get recipeIng_local_34_1 => 'Ovos';

  @override
  String get recipeIngQty_local_34_1 => '2 un.';

  @override
  String get recipeIng_local_34_2 => 'Flocos de aveia';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Proteína whey';

  @override
  String get recipeIngQty_local_34_3 => '1 dose (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Canela';

  @override
  String get recipeIngQty_local_34_4 => '½ col. chá';

  @override
  String get recipeIng_local_34_5 => 'Óleo de coco';

  @override
  String get recipeIngQty_local_34_5 => 'para a frigideira';

  @override
  String get recipeStep_local_34_0 =>
      'Esmaga a banana e mistura com ovos, aveia, proteína e canela.';

  @override
  String get recipeStep_local_34_1 =>
      'Aquece uma frigideira antiaderente com óleo de coco.';

  @override
  String get recipeStep_local_34_2 =>
      'Deita 2-3 colheres de massa e cozinha 2 min por lado.';

  @override
  String get recipeStep_local_34_3 => 'Serve com fruta fresca e um fio de mel.';

  @override
  String get recipeTitle_local_35 => 'Wrap de Hummus e Legumes';

  @override
  String get recipeCat_local_35 => 'Almoço';

  @override
  String get recipeIng_local_35_0 => 'Tortilha integral';

  @override
  String get recipeIngQty_local_35_0 => '1 grande';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 col. sopa';

  @override
  String get recipeIng_local_35_2 => 'Pepino';

  @override
  String get recipeIngQty_local_35_2 => '½ un.';

  @override
  String get recipeIng_local_35_3 => 'Cenoura';

  @override
  String get recipeIngQty_local_35_3 => '1 un.';

  @override
  String get recipeIng_local_35_4 => 'Alface';

  @override
  String get recipeIngQty_local_35_4 => 'algumas folhas';

  @override
  String get recipeIng_local_35_5 => 'Tomates secos';

  @override
  String get recipeIngQty_local_35_5 => '3 un.';

  @override
  String get recipeStep_local_35_0 => 'Espalha o hummus na tortilha.';

  @override
  String get recipeStep_local_35_1 =>
      'Rala a cenoura, corta o pepino em palitos.';

  @override
  String get recipeStep_local_35_2 =>
      'Distribui os legumes e a alface na tortilha.';

  @override
  String get recipeStep_local_35_3 => 'Enrola bem, corta na diagonal e serve.';

  @override
  String get recipeTitle_local_36 => 'Salada César com Frango';

  @override
  String get recipeCat_local_36 => 'Almoço';

  @override
  String get recipeIng_local_36_0 => 'Peito de frango';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Alface romana';

  @override
  String get recipeIngQty_local_36_1 => '1 un.';

  @override
  String get recipeIng_local_36_2 => 'Parmesão';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Croutons integrais';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Iogurte grego';

  @override
  String get recipeIngQty_local_36_4 => '2 col. sopa';

  @override
  String get recipeIng_local_36_5 => 'Limão';

  @override
  String get recipeIngQty_local_36_5 => '½ un.';

  @override
  String get recipeIng_local_36_6 => 'Alho';

  @override
  String get recipeIngQty_local_36_6 => '1 dente';

  @override
  String get recipeStep_local_36_0 =>
      'Grelha o peito de frango temperado, 5 min por lado.';

  @override
  String get recipeStep_local_36_1 =>
      'Prepara o molho: iogurte, limão, alho e parmesão.';

  @override
  String get recipeStep_local_36_2 => 'Parte a alface em pedaços numa tigela.';

  @override
  String get recipeStep_local_36_3 =>
      'Corta o frango em tiras, junta com os croutons.';

  @override
  String get recipeStep_local_36_4 => 'Rega com o molho e serve.';

  @override
  String get recipeTitle_local_37 => 'Torrada de Abacate e Ovo';

  @override
  String get recipeCat_local_37 => 'Pequeno-almoço';

  @override
  String get recipeIng_local_37_0 => 'Pão de sementes';

  @override
  String get recipeIngQty_local_37_0 => '2 fatias';

  @override
  String get recipeIng_local_37_1 => 'Abacate maduro';

  @override
  String get recipeIngQty_local_37_1 => '1 un.';

  @override
  String get recipeIng_local_37_2 => 'Ovos';

  @override
  String get recipeIngQty_local_37_2 => '2 un.';

  @override
  String get recipeIng_local_37_3 => 'Flocos de malagueta';

  @override
  String get recipeIngQty_local_37_3 => 'uma pitada';

  @override
  String get recipeIng_local_37_4 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_37_4 => 'a gosto';

  @override
  String get recipeStep_local_37_0 =>
      'Tosta o pão e prepara os ovos escalfados ou estrelados.';

  @override
  String get recipeStep_local_37_1 => 'Esmaga o abacate na torrada, tempera.';

  @override
  String get recipeStep_local_37_2 =>
      'Coloca os ovos por cima e polvilha com malagueta.';

  @override
  String get recipeTitle_local_38 => 'Caril de Lentilhas Vermelhas';

  @override
  String get recipeCat_local_38 => 'Jantar';

  @override
  String get recipeIng_local_38_0 => 'Lentilhas vermelhas';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Leite de coco';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Cebola';

  @override
  String get recipeIngQty_local_38_2 => '1 un.';

  @override
  String get recipeIng_local_38_3 => 'Alho';

  @override
  String get recipeIngQty_local_38_3 => '3 dentes';

  @override
  String get recipeIng_local_38_4 => 'Pasta de caril';

  @override
  String get recipeIngQty_local_38_4 => '2 col. sopa';

  @override
  String get recipeIng_local_38_5 => 'Espinafres frescos';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Arroz basmati';

  @override
  String get recipeIngQty_local_38_6 => 'para servir';

  @override
  String get recipeStep_local_38_0 =>
      'Refoga a cebola e o alho picados 3 minutos.';

  @override
  String get recipeStep_local_38_1 => 'Junta a pasta de caril e mexe 1 minuto.';

  @override
  String get recipeStep_local_38_2 =>
      'Adiciona as lentilhas, leite de coco e 200 ml de água. Cozinha 20 min.';

  @override
  String get recipeStep_local_38_3 => 'Junta os espinafres e retifica o sal.';

  @override
  String get recipeStep_local_38_4 =>
      'Serve sobre arroz basmati com uma rodela de lima.';

  @override
  String get recipeTitle_local_39 => 'Poke Bowl de Salmão';

  @override
  String get recipeCat_local_39 => 'Jantar';

  @override
  String get recipeIng_local_39_0 => 'Salmão fresco (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Arroz para sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (seco)';

  @override
  String get recipeIng_local_39_2 => 'Abacate';

  @override
  String get recipeIngQty_local_39_2 => '½ un.';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Pepino';

  @override
  String get recipeIngQty_local_39_4 => '½ un.';

  @override
  String get recipeIng_local_39_5 => 'Molho de soja';

  @override
  String get recipeIngQty_local_39_5 => '2 col. sopa';

  @override
  String get recipeIng_local_39_6 => 'Sementes de sésamo';

  @override
  String get recipeIngQty_local_39_6 => '1 col. chá';

  @override
  String get recipeStep_local_39_0 =>
      'Cozinha o arroz e deixa arrefecer. Tempera com vinagre de arroz.';

  @override
  String get recipeStep_local_39_1 =>
      'Corta o salmão em cubos de 2 cm e marina 5 min em molho de soja.';

  @override
  String get recipeStep_local_39_2 => 'Fatiia o abacate e o pepino.';

  @override
  String get recipeStep_local_39_3 =>
      'Monta a bowl: arroz, salmão, abacate, pepino, edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Polvilha com sésamo e rega com molho de soja.';

  @override
  String get recipeTitle_local_40 => 'Pudim de Chia com Manga';

  @override
  String get recipeCat_local_40 => 'Lanche';

  @override
  String get recipeIng_local_40_0 => 'Sementes de chia';

  @override
  String get recipeIngQty_local_40_0 => '3 col. sopa';

  @override
  String get recipeIng_local_40_1 => 'Leite de coco';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Manga madura';

  @override
  String get recipeIngQty_local_40_2 => '½ un.';

  @override
  String get recipeIng_local_40_3 => 'Mel';

  @override
  String get recipeIngQty_local_40_3 => '1 col. chá';

  @override
  String get recipeIng_local_40_4 => 'Baunilha';

  @override
  String get recipeIngQty_local_40_4 => '½ col. chá extrato';

  @override
  String get recipeStep_local_40_0 =>
      'Mistura as sementes de chia com leite de coco, mel e baunilha.';

  @override
  String get recipeStep_local_40_1 => 'Tapa e refrigera pelo menos 4 horas.';

  @override
  String get recipeStep_local_40_2 =>
      'Corta a manga em cubos e decora antes de servir.';

  @override
  String get recipeTitle_local_41 => 'Massa Integral com Pesto de Manjericão';

  @override
  String get recipeCat_local_41 => 'Jantar';

  @override
  String get recipeIng_local_41_0 => 'Massa integral';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Manjericão fresco';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesão';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Pinhões';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Azeite virgem extra';

  @override
  String get recipeIngQty_local_41_4 => '3 col. sopa';

  @override
  String get recipeIng_local_41_5 => 'Alho';

  @override
  String get recipeIngQty_local_41_5 => '1 dente';

  @override
  String get recipeStep_local_41_0 => 'Cozinha a massa al dente.';

  @override
  String get recipeStep_local_41_1 =>
      'Prepara o pesto: tritura manjericão, pinhões, parmesão, alho e azeite.';

  @override
  String get recipeStep_local_41_2 =>
      'Escorre a massa, guarda 2-3 colheres de água.';

  @override
  String get recipeStep_local_41_3 =>
      'Mistura a massa com o pesto e a água para ficar cremoso.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta de Tomate e Manjericão';

  @override
  String get recipeCat_local_42 => 'Lanche';

  @override
  String get recipeIng_local_42_0 => 'Baguete rústica';

  @override
  String get recipeIngQty_local_42_0 => '½ un.';

  @override
  String get recipeIng_local_42_1 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_42_1 => '3 grande';

  @override
  String get recipeIng_local_42_2 => 'Manjericão fresco';

  @override
  String get recipeIngQty_local_42_2 => 'algumas folhas';

  @override
  String get recipeIng_local_42_3 => 'Alho';

  @override
  String get recipeIngQty_local_42_3 => '1 dente';

  @override
  String get recipeIng_local_42_4 => 'Azeite virgem extra';

  @override
  String get recipeIngQty_local_42_4 => '2 col. sopa';

  @override
  String get recipeIng_local_42_5 => 'Sal marinho';

  @override
  String get recipeIngQty_local_42_5 => 'uma pitada';

  @override
  String get recipeStep_local_42_0 =>
      'Corta a baguete em fatias de 2 cm e tosta.';

  @override
  String get recipeStep_local_42_1 =>
      'Corta os tomates em cubos, mistura com manjericão, azeite e sal.';

  @override
  String get recipeStep_local_42_2 => 'Esfrega cada fatia com alho.';

  @override
  String get recipeStep_local_42_3 => 'Distribui o tomate por cima e serve.';

  @override
  String get recipeTitle_local_43 => 'Chili con Carne Saudável';

  @override
  String get recipeCat_local_43 => 'Jantar';

  @override
  String get recipeIng_local_43_0 => 'Carne moída magra';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Feijão vermelho em lata';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Tomate triturado';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Cebola';

  @override
  String get recipeIngQty_local_43_3 => '1 un.';

  @override
  String get recipeIng_local_43_4 => 'Pimento vermelho';

  @override
  String get recipeIngQty_local_43_4 => '1 un.';

  @override
  String get recipeIng_local_43_5 => 'Alho';

  @override
  String get recipeIngQty_local_43_5 => '3 dentes';

  @override
  String get recipeIng_local_43_6 => 'Cominhos';

  @override
  String get recipeIngQty_local_43_6 => '1 col. chá';

  @override
  String get recipeIng_local_43_7 => 'Pimentão fumado';

  @override
  String get recipeIngQty_local_43_7 => '1 col. chá';

  @override
  String get recipeStep_local_43_0 =>
      'Doura a carne a lume alto, retira a gordura.';

  @override
  String get recipeStep_local_43_1 => 'Refoga cebola, pimento e alho 3-4 min.';

  @override
  String get recipeStep_local_43_2 =>
      'Volta a pôr a carne, junta tomate, cominhos e pimentão.';

  @override
  String get recipeStep_local_43_3 =>
      'Adiciona o feijão e 100 ml de água, cozinha 25 min.';

  @override
  String get recipeStep_local_43_4 => 'Tempera e serve com iogurte ou abacate.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats de Maçã e Canela';

  @override
  String get recipeCat_local_44 => 'Pequeno-almoço';

  @override
  String get recipeIng_local_44_0 => 'Flocos de aveia';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Leite de amêndoa';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Maçã';

  @override
  String get recipeIngQty_local_44_2 => '1 un.';

  @override
  String get recipeIng_local_44_3 => 'Iogurte grego';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Canela';

  @override
  String get recipeIngQty_local_44_4 => '½ col. chá';

  @override
  String get recipeIng_local_44_5 => 'Mel';

  @override
  String get recipeIngQty_local_44_5 => '1 col. chá';

  @override
  String get recipeStep_local_44_0 =>
      'Mistura aveia, leite, iogurte, canela e mel num frasco.';

  @override
  String get recipeStep_local_44_1 =>
      'Tapa e refrigera durante a noite (mín. 6 horas).';

  @override
  String get recipeStep_local_44_2 =>
      'De manhã, rala a maçã por cima e polvilha canela.';

  @override
  String get recipeTitle_local_45 => 'Peito de Frango Grelhado com Legumes';

  @override
  String get recipeCat_local_45 => 'Jantar';

  @override
  String get recipeIng_local_45_0 => 'Peito de frango';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Courgette';

  @override
  String get recipeIngQty_local_45_1 => '1 un.';

  @override
  String get recipeIng_local_45_2 => 'Pimento';

  @override
  String get recipeIngQty_local_45_2 => '1 un.';

  @override
  String get recipeIng_local_45_3 => 'Cogumelos';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Azeite';

  @override
  String get recipeIngQty_local_45_4 => '2 col. sopa';

  @override
  String get recipeIng_local_45_5 => 'Alecrim fresco';

  @override
  String get recipeIngQty_local_45_5 => '1 ramo';

  @override
  String get recipeIng_local_45_6 => 'Sal e pimenta';

  @override
  String get recipeIngQty_local_45_6 => 'a gosto';

  @override
  String get recipeStep_local_45_0 =>
      'Marina o frango com azeite, alecrim, sal e pimenta 10 min.';

  @override
  String get recipeStep_local_45_1 => 'Corta os legumes para grelhar.';

  @override
  String get recipeStep_local_45_2 => 'Grelha o frango 6 min por lado.';

  @override
  String get recipeStep_local_45_3 => 'Grelha os legumes com azeite 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Serve o frango fatiado com legumes grelhados.';

  @override
  String get recipeTitle_local_46 => 'Huevos Rancheros Saudáveis';

  @override
  String get recipeCat_local_46 => 'Pequeno-almoço';

  @override
  String get recipeIng_local_46_0 => 'Ovos';

  @override
  String get recipeIngQty_local_46_0 => '3 un.';

  @override
  String get recipeIng_local_46_1 => 'Tortilhas de milho';

  @override
  String get recipeIngQty_local_46_1 => '2 un.';

  @override
  String get recipeIng_local_46_2 => 'Tomate triturado';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Feijão preto em lata';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Abacate';

  @override
  String get recipeIngQty_local_46_4 => '½ un.';

  @override
  String get recipeIng_local_46_5 => 'Coentros frescos';

  @override
  String get recipeIngQty_local_46_5 => 'algumas folhas';

  @override
  String get recipeIng_local_46_6 => 'Cominhos';

  @override
  String get recipeIngQty_local_46_6 => '½ col. chá';

  @override
  String get recipeStep_local_46_0 =>
      'Aquece o tomate com cominhos e feijão em lume médio.';

  @override
  String get recipeStep_local_46_1 =>
      'Faz 3 buracos no molho e parte um ovo em cada.';

  @override
  String get recipeStep_local_46_2 =>
      'Tapa e cozinha 5-7 min até os ovos coagularem.';

  @override
  String get recipeStep_local_46_3 =>
      'Aquece as tortilhas na grelha ou frigideira seca.';

  @override
  String get recipeStep_local_46_4 =>
      'Serve os ovos com molho nas tortilhas, com abacate e coentros.';

  @override
  String get recipeTitle_local_47 => 'Salada de Atum com Feijão';

  @override
  String get recipeCat_local_47 => 'Almoço';

  @override
  String get recipeIng_local_47_0 => 'Atum em água (lata)';

  @override
  String get recipeIngQty_local_47_0 => '1 lata (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Feijão branco em lata';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Cebola roxa';

  @override
  String get recipeIngQty_local_47_2 => '½ un.';

  @override
  String get recipeIng_local_47_3 => 'Tomates';

  @override
  String get recipeIngQty_local_47_3 => '2 un.';

  @override
  String get recipeIng_local_47_4 => 'Salsa fresca';

  @override
  String get recipeIngQty_local_47_4 => '2 col. sopa picado';

  @override
  String get recipeIng_local_47_5 => 'Azeite e limão';

  @override
  String get recipeIngQty_local_47_5 => '1 col. sopa de cada';

  @override
  String get recipeStep_local_47_0 =>
      'Escorre o atum e o feijão, põe numa tigela.';

  @override
  String get recipeStep_local_47_1 =>
      'Corta a cebola em rodelas finas e os tomates em cubos.';

  @override
  String get recipeStep_local_47_2 =>
      'Combina tudo, junta salsa, azeite e sumo de limão.';

  @override
  String get recipeStep_local_47_3 => 'Mexe com cuidado, tempera e serve.';

  @override
  String get recipeTitle_local_48 => 'Falafel no Forno com Molho de Tahini';

  @override
  String get recipeCat_local_48 => 'Jantar';

  @override
  String get recipeIng_local_48_0 => 'Grão-de-bico em lata';

  @override
  String get recipeIngQty_local_48_0 => '400 g (escorridos)';

  @override
  String get recipeIng_local_48_1 => 'Cebola';

  @override
  String get recipeIngQty_local_48_1 => '½ un.';

  @override
  String get recipeIng_local_48_2 => 'Alho';

  @override
  String get recipeIngQty_local_48_2 => '2 dentes';

  @override
  String get recipeIng_local_48_3 => 'Salsa fresca';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Cominhos';

  @override
  String get recipeIngQty_local_48_4 => '1 col. chá';

  @override
  String get recipeIng_local_48_5 => 'Farinha de grão';

  @override
  String get recipeIngQty_local_48_5 => '2 col. sopa';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 col. sopa';

  @override
  String get recipeStep_local_48_0 =>
      'Pré-aquece o forno a 200°C. Tritura grão, cebola, alho, salsa e cominhos.';

  @override
  String get recipeStep_local_48_1 =>
      'Tritura numa pasta grosseira, junta a farinha.';

  @override
  String get recipeStep_local_48_2 =>
      'Forma bolas e coloca em tabuleiro com papel vegetal.';

  @override
  String get recipeStep_local_48_3 => 'Cozinha 25 min, virando a meio.';

  @override
  String get recipeStep_local_48_4 =>
      'Prepara o molho de tahini com água e limão, serve com os falafel.';

  @override
  String get recipeTitle_local_49 => 'Granola Caseira';

  @override
  String get recipeCat_local_49 => 'Lanche';

  @override
  String get recipeIng_local_49_0 => 'Flocos de aveia';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Mel';

  @override
  String get recipeIngQty_local_49_1 => '3 col. sopa';

  @override
  String get recipeIng_local_49_2 => 'Óleo de coco';

  @override
  String get recipeIngQty_local_49_2 => '2 col. sopa';

  @override
  String get recipeIng_local_49_3 => 'Amêndoas';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Sementes de girassol';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Passas';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Pré-aquece o forno a 160°C. Mistura aveia com amêndoas e sementes.';

  @override
  String get recipeStep_local_49_1 =>
      'Aquece o mel com o óleo de coco e verte sobre a mistura.';

  @override
  String get recipeStep_local_49_2 =>
      'Espalha no tabuleiro e cozinha 20 min, mexendo a meio.';

  @override
  String get recipeStep_local_49_3 =>
      'Deixa arrefecer, junta passas e guarda em frasco hermético.';

  @override
  String get recipeTitle_local_50 => 'Risotto de Cogumelos';

  @override
  String get recipeCat_local_50 => 'Jantar';

  @override
  String get recipeIng_local_50_0 => 'Arroz arbório';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Cogumelos';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Cebola';

  @override
  String get recipeIngQty_local_50_2 => '1 un.';

  @override
  String get recipeIng_local_50_3 => 'Vinho branco seco';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Caldo de legumes';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (quente)';

  @override
  String get recipeIng_local_50_5 => 'Parmesão';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Manteiga';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Refoga a cebola na manteiga 3 min. Junta os cogumelos 5 min.';

  @override
  String get recipeStep_local_50_1 => 'Adiciona o arroz e tosta 2 min mexendo.';

  @override
  String get recipeStep_local_50_2 =>
      'Verte o vinho branco e mexe até absorver.';

  @override
  String get recipeStep_local_50_3 =>
      'Vai adicionando caldo quente concha a concha, mexendo 18-20 min.';

  @override
  String get recipeStep_local_50_4 =>
      'Retira do lume, incorpora o parmesão e serve.';

  @override
  String get socialFollowers => 'Seguidores';

  @override
  String get socialFollowing => 'Seguindo';

  @override
  String get socialStreak => 'Sequência';

  @override
  String get socialFollow => 'Seguir';

  @override
  String get socialUnfollow => 'Deixar de seguir';

  @override
  String get socialUserRecipes => 'Receitas do utilizador';

  @override
  String get socialCommunity => 'Comunidade';

  @override
  String get socialMyRecipes => 'As minhas receitas';

  @override
  String get socialSearchUsers => 'Encontrar pessoas';

  @override
  String get socialSearchHint => 'Pesquisar por nome...';

  @override
  String get socialNoUsers => 'Nenhum utilizador encontrado';

  @override
  String get socialFollowersList => 'Seguidores';

  @override
  String get socialFollowingList => 'Seguindo';

  @override
  String get socialNoFollowers => 'Ainda sem seguidores';

  @override
  String get socialNoFollowing => 'Não segue ninguém';

  @override
  String get socialPublicRecipe => 'Receita pública';

  @override
  String get socialPublicRecipeDesc => 'Visível para a comunidade';

  @override
  String get socialCommunityRecipes => 'Receitas da comunidade';

  @override
  String get socialNoCommunityRecipes => 'Ainda sem receitas da comunidade';

  @override
  String get socialComingSoon => 'Receitas da comunidade em breve';

  @override
  String get socialComingSoonDesc =>
      'Partilhe e descubra receitas da comunidade Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count seguidores';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count seguindo';
  }

  @override
  String get notifSettingsTitle => 'Configurações de notificação';

  @override
  String get notifMealReminders => 'Lembretes de refeição';

  @override
  String get notifMealRemindersDesc =>
      'Receba notificações na hora das refeições';

  @override
  String get notifWaterReminders => 'Lembretes de água';

  @override
  String get notifWaterRemindersDesc =>
      'Um lembrete a cada 2 horas para beber água';

  @override
  String get notifDailySummary => 'Resumo diário';

  @override
  String get notifDailySummaryDesc => 'Receba um resumo às 20:00';

  @override
  String get notifBreakfastTime => 'Hora do café da manhã';

  @override
  String get notifLunchTime => 'Hora do almoço';

  @override
  String get notifDinnerTime => 'Hora do jantar';

  @override
  String get notifSnackTime => 'Hora do lanche';

  @override
  String get notifMealReminderTitle => 'Hora de comer!';

  @override
  String get notifMealReminderBody =>
      'Não se esqueça de registrar sua refeição.';

  @override
  String get notifWaterReminderTitle => 'Beba água!';

  @override
  String get notifWaterReminderBody => 'Um copo de água mantém você em forma.';

  @override
  String get notifDailySummaryTitle => 'Seu resumo diário';

  @override
  String get notifDailySummaryBody =>
      'Confira seu progresso de hoje no Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Conquista desbloqueada!';

  @override
  String get achievementFirstMeal => 'Primeira refeição registrada';

  @override
  String get achievementStreak7 => 'Sequência de 7 dias';

  @override
  String get achievementStreak30 => 'Sequência de 30 dias';

  @override
  String get achievementMeals100 => '100 refeições registradas';

  @override
  String get achievementFirstRecipe => 'Primeira receita criada';

  @override
  String get achievementFirstFollow => 'Primeiro amigo seguido';

  @override
  String get achievementWellnessComplete => 'Bem-estar completo';

  @override
  String get achievementWeightGoal => 'Meta de peso alcançada';

  @override
  String get reportsTitle => 'Relatórios';

  @override
  String get reportsWeekly => 'Semanal';

  @override
  String get reportsMonthly => 'Mensal';

  @override
  String get reportsAverageCalories => 'Cal. médias';

  @override
  String get reportsTotalMeals => 'Refeições registadas';

  @override
  String get reportsDaysLogged => 'Dias registados';

  @override
  String get reportsBestDay => 'Melhor dia';

  @override
  String get reportsCaloriesPerDay => 'Calorias / dia';

  @override
  String get reportsMacroBreakdown => 'Macronutrientes';

  @override
  String get reportsVsPreviousWeek => 'vs. semana anterior';

  @override
  String get reportsVsPreviousMonth => 'vs. mês anterior';

  @override
  String get reportsNoData => 'Dados insuficientes';

  @override
  String get reportsViewReports => 'Ver relatórios';

  @override
  String get reportsInsights => 'Observações';

  @override
  String get insightWeekendMore => 'Comes mais ao fim de semana';

  @override
  String get insightProteinLow =>
      'A ingestão de proteína está abaixo do objetivo';

  @override
  String get insightGreatConsistency => 'Excelente consistência!';

  @override
  String get insightCaloriesOnTarget =>
      'Calorias no objetivo -- continua assim!';

  @override
  String get insightCaloriesOver =>
      'Ligeiramente acima do objetivo calórico diário';

  @override
  String get insightFatHigh => 'A ingestão de gordura está acima do objetivo';

  @override
  String get insightImprovingTrend =>
      'Tendência de melhoria vs. período anterior';

  @override
  String get insightLowLogging =>
      'Tenta registar as refeições com mais regularidade';

  @override
  String get wellnessStreakExplanation =>
      'Dias seguidos em que registaste refeições';

  @override
  String get wellnessStreakTip =>
      'Regista refeições todos os dias para construir a série';

  @override
  String get wellnessExerciseExplanation =>
      'Exercícios de bem-estar completados hoje';

  @override
  String get wellnessExerciseTip =>
      'Completa todos os exercícios diários para pontuação máxima';

  @override
  String get wellnessNutritionExplanation =>
      'Quão perto estás do teu objetivo calórico';

  @override
  String get wellnessNutritionTip =>
      'Mantém-te entre 90-110% do teu objetivo diário';

  @override
  String get wellnessConsistencyExplanation =>
      'Consistência de acompanhamento a longo prazo';

  @override
  String get wellnessConsistencyTip =>
      'Quanto mais longa a série, mais alto o resultado';

  @override
  String get wellnessWhatIsLongevity => 'O que é o Score de Longevidade?';

  @override
  String get wellnessTapToLearnMore => 'Toca para saber mais';

  @override
  String get wellnessInfoWellnessTitle => 'Compromisso com o bem-estar';

  @override
  String get wellnessInfoWellnessDesc =>
      'O teu Score de Longevidade reflete quão consistentemente registas refeições, completas exercícios e cumpres os teus objetivos nutricionais. É a tua nota diária de bem-estar.';

  @override
  String get wellnessInfoBioAgeTitle => 'Idade biológica';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Com base no teu score, estimamos uma idade biológica mais jovem que a tua idade real. Score mais alto = mais anos subtraídos.';

  @override
  String get wellnessInfoBreakdownTitle => 'Divisão por categorias';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutrição (25pts) + Hidratação (15pts) + Movimento (25pts) + Recuperação (15pts) + Consistência (20pts) = 100 pontos. Média de 7 dias.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years anos';
  }

  @override
  String get wellnessScoreHydration => 'Hidratação';

  @override
  String get wellnessScoreMovement => 'Movimento';

  @override
  String get wellnessScoreRecovery => 'Recuperação';

  @override
  String get wellnessHydrationExplanation =>
      'Consumo diário de água vs seu objetivo';

  @override
  String get wellnessHydrationTip => 'Beba pelo menos 8 copos de água por dia';

  @override
  String get wellnessMovementExplanation =>
      'Passos do Apple Health + exercícios completados';

  @override
  String get wellnessMovementExplanationNoHK => 'Exercícios completados hoje';

  @override
  String get wellnessMovementTip =>
      'Mire em 8.000 passos e complete todos os exercícios';

  @override
  String get wellnessRecoveryExplanation =>
      'Frequência cardíaca em repouso + VFC do Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Bom sono e gestão do estresse melhoram a recuperação';

  @override
  String get wellnessConnectAppleHealth => 'Conectar Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Obtenha passos, frequência cardíaca e VFC para uma pontuação mais precisa';

  @override
  String get wellnessBuildingScore => 'Construindo sua pontuação';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days de 7 dias registrados. Continue registrando para desbloquear sua pontuação!';
  }

  @override
  String get dayMon => 'S';

  @override
  String get dayTue => 'T';

  @override
  String get dayWed => 'Q';

  @override
  String get dayThu => 'Q';

  @override
  String get dayFri => 'S';

  @override
  String get daySat => 'S';

  @override
  String get daySun => 'D';

  @override
  String get proverbEdimusUtVivamus =>
      'Comemos para viver, não vivemos para comer';

  @override
  String get proverbValetudobonum => 'A saúde é o maior bem';

  @override
  String get proverbNaturaNonFacit =>
      'A natureza não dá saltos, o progresso é gradual';

  @override
  String get proverbViresAcquirit => 'Ganha força à medida que avança';

  @override
  String get proverbAnimaSana => 'Uma alma sã num corpo são';

  @override
  String get proverbQuiBeneBibit => 'Quem bebe bem, dorme bem';

  @override
  String get proverbMediceCura => 'Médico, cura-te a ti mesmo';

  @override
  String get proverbNonEstVivere => 'Viver não é vida, mas ser saudável';

  @override
  String get proverbSanusPerAquam => 'Saúde pela água';

  @override
  String get proverbSimiliaSimilibus => 'O semelhante cura o semelhante';

  @override
  String get proverbVitaBrevis => 'A vida é breve, a arte é longa';

  @override
  String get proverbMensAgitat => 'A mente move a matéria';

  @override
  String get proverbLaborOmniaVincit => 'O trabalho vence tudo';

  @override
  String get proverbCitiusAltiusFortius => 'Mais rápido, mais alto, mais forte';

  @override
  String get proverbCibusEstMedicina => 'Deixa a comida ser o teu remédio';

  @override
  String get proverbVincitQuiPatitur => 'Quem persevera, vence';

  @override
  String get proverbTempusFugit => 'O tempo voa, mexe-te hoje';

  @override
  String get proverbCarpeDiem => 'Aproveita o dia';

  @override
  String get profileChangeName => 'Alterar nome';

  @override
  String get profileYourName => 'O teu nome';

  @override
  String get profileGoalLabel => 'Objetivo';

  @override
  String get profileGoalQuestion => 'Qual é o teu objetivo?';

  @override
  String get profilePlanRecalculate =>
      'O teu plano será recalculado automaticamente';

  @override
  String get profileAlreadyThere => 'Já estás lá!';

  @override
  String get profileEstimateMonth => '~1 mês';

  @override
  String profileEstimateMonths(int count) {
    return '~$count meses';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'O teu peso atual: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Peso alvo (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Estimativa: $estimate';
  }

  @override
  String get profileNewPlan => 'O teu novo plano';

  @override
  String get profileKcalPerDay => 'kcal / dia';

  @override
  String get profileTips => 'Dicas';

  @override
  String get profileConfirmGoal => 'Confirmar objetivo';

  @override
  String get goalDescSlabesc =>
      'Déficit calórico de ~500 kcal/dia. Foco em proteínas altas para preservar massa muscular.';

  @override
  String get goalDescMentin =>
      'Calorias ao nível TDEE. Equilíbrio de macros para estabilidade.';

  @override
  String get goalDescMasa =>
      'Superávit calórico de ~300 kcal/dia. Proteínas elevadas + treino de força.';

  @override
  String get goalDescRemodelare =>
      'Calorias ao nível TDEE com proteínas elevadas. Substituir gordura por músculo.';

  @override
  String get goalDescLongevitate =>
      'Ligeiro déficit calórico (~200 kcal). Dieta anti-inflamatória, rica em nutrientes.';

  @override
  String get goalDescPerformanta =>
      'Superávit calórico de ~400 kcal/dia. Carboidratos elevados para energia e recuperação.';

  @override
  String get goalTipSlabesc1 => 'Refeições pequenas e frequentes';

  @override
  String get goalTipSlabesc2 => 'Proteína em cada refeição';

  @override
  String get goalTipSlabesc3 => 'Hidratação 2-3L/dia';

  @override
  String get goalTipMentin1 => 'Consistência diária';

  @override
  String get goalTipMentin2 => 'Variedade na alimentação';

  @override
  String get goalTipMentin3 => 'Exercício moderado';

  @override
  String get goalTipMasa1 => 'Pós-treino: proteína + carboidratos';

  @override
  String get goalTipMasa2 => 'Sono 7-8h para recuperação';

  @override
  String get goalTipMasa3 => 'Treino progressivo';

  @override
  String get goalTipRemodelare1 => 'Treino de força 4x/semana';

  @override
  String get goalTipRemodelare2 => 'Proteína 2g/kg de peso';

  @override
  String get goalTipRemodelare3 => 'Paciência — leva 3-6 meses';

  @override
  String get goalTipLongevitate1 => 'Vegetais coloridos diariamente';

  @override
  String get goalTipLongevitate2 => 'Peixe gordo 2x/semana';

  @override
  String get goalTipLongevitate3 => 'Caminhar 30 min/dia';

  @override
  String get goalTipPerformanta1 => 'Carboidratos antes do treino';

  @override
  String get goalTipPerformanta2 => 'Recuperação ativa';

  @override
  String get goalTipPerformanta3 => 'Periodização nutricional';

  @override
  String get authPasswordNeedsUppercase =>
      'A palavra-passe deve conter pelo menos uma letra maiúscula';

  @override
  String get authPasswordNeedsNumber =>
      'A palavra-passe deve conter pelo menos um número';

  @override
  String get authPasswordNeedsSpecial =>
      'A palavra-passe deve conter pelo menos um carácter especial';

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
  String get wellnessScoreSleep => 'Sono';

  @override
  String get wellnessSleepExplanation =>
      'Duração e qualidade do sono da noite passada';

  @override
  String get wellnessSleepTip =>
      'Tenta dormir 7-9 horas para uma recuperação ideal';

  @override
  String get sleepTrackingTitle => 'Sono';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Ainda sem dados de sono';

  @override
  String get sleepLogManually => 'Registar sono';

  @override
  String get sleepFromAppleWatch => 'Do Apple Watch';

  @override
  String get sleepDebtTitle => 'Dívida de sono';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h pendentes';
  }

  @override
  String get sleepNoDebt => 'Parabéns! Sem dívida de sono';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Recuperação em ~$nights noites';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Média de 7 dias: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Faixa ideal: 7-9 horas';

  @override
  String get sleepDialogTitle => 'Quantas horas dormiste esta noite?';

  @override
  String get sleepDialogSubtitle =>
      'Não te preocupes, é um passo para melhorar!';

  @override
  String get sleepDialogSave => 'Guardar';

  @override
  String get sleepDialogCancel => 'Cancelar';

  @override
  String sleepDialogHours(String hours) {
    return '$hours horas';
  }

  @override
  String get sleepQualityGreat => 'Sono excelente!';

  @override
  String get sleepQualityGood => 'Dormiste bem!';

  @override
  String get sleepQualityFair => 'Podes melhorar';

  @override
  String get sleepQualityPoor => 'Precisas de dormir mais';

  @override
  String get sleepTipBedtime => 'Deita-te à mesma hora todos os dias';

  @override
  String get sleepTipNoPhone => 'Sem telemóvel 30 min antes de dormir';

  @override
  String get sleepTipTemperature => 'Temperatura do quarto: 18-20°C';

  @override
  String get sleepSaved => 'Sono registado com sucesso!';

  @override
  String get privacySleepData =>
      'Se ligares o Apple Health, também lemos dados de sono para calcular a tua pontuação de recuperação e dívida de sono.';

  @override
  String get paywallTitle => 'Desbloqueia todo o teu potencial';

  @override
  String get paywallSubtitle => 'Acede a todas as funcionalidades premium';

  @override
  String get levelBeginner => 'Iniciante';

  @override
  String get levelWarrior => 'Guerreiro';

  @override
  String get levelChampion => 'Campeão';

  @override
  String get levelLegend => 'Lenda';

  @override
  String levelUp(String level) {
    return 'Subiste para o nível $level!';
  }

  @override
  String get dailyMissions => 'Missões diárias';

  @override
  String missionScanMeals(int count) {
    return 'Digitaliza $count refeições';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Bebe $count copos de água';
  }

  @override
  String get missionStayUnder => 'Mantém-te abaixo do limite de calorias';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Quero perder peso';

  @override
  String get onboardingGoalMuscle => 'Quero ganhar músculo';

  @override
  String get onboardingGoalMaintain => 'Quero manter o peso';

  @override
  String get onboardingAboutTitle => 'Alguns detalhes sobre ti';

  @override
  String get onboardingPlanReady => 'O teu plano está pronto!';

  @override
  String get onboardingStartNow => 'Começar agora';

  @override
  String get scanLimitReached => 'Limite de scans gratuitos atingido';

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
    return '$count scans restantes';
  }

  @override
  String get scansUnlimited => 'Scans ilimitados';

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
  String get gymWorkouts => 'Treinos';

  @override
  String get gymNewWorkout => 'Novo Treino';

  @override
  String get gymFromTemplate => 'A Partir de Modelo';

  @override
  String get gymDiscoverPrograms => 'Descobrir Programas';

  @override
  String get gymWorkoutHistory => 'Histórico de Treinos';

  @override
  String gymWorkoutCount(Object count) {
    return '$count treinos';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days dias consecutivos';
  }

  @override
  String get gymFinish => 'Terminar';

  @override
  String get gymDiscard => 'Descartar';

  @override
  String get gymDiscardTitle => 'Descartar treino?';

  @override
  String get gymDiscardMessage => 'Todo o progresso deste treino será perdido.';

  @override
  String get gymContinue => 'Continuar';

  @override
  String get gymWorkoutSummary => 'Resumo do treino';

  @override
  String get gymDuration => 'Duração';

  @override
  String get gymTotalVolume => 'Volume total';

  @override
  String get gymCompletedSets => 'Séries concluídas';

  @override
  String get gymRecords => 'Recordes';

  @override
  String get gymSave => 'Guardar';

  @override
  String get gymContinueWorkout => 'Continuar treino';

  @override
  String get gymAddExercise => 'Adicionar Exercício';

  @override
  String get gymAddExercises => 'Adiciona exercícios para começar';

  @override
  String get gymAddSet => 'Adicionar série';

  @override
  String get gymAddNote => 'Adicionar nota';

  @override
  String get gymDeleteExercise => 'Eliminar exercício';

  @override
  String get gymTapToComplete => 'Toca para completar';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Anterior: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Completar Série';

  @override
  String get gymWeight => 'PESO (KG)';

  @override
  String get gymReps => 'REPETIÇÕES';

  @override
  String get gymSets => 'SÉRIES';

  @override
  String get gymWorkoutName => 'Nome do treino';

  @override
  String gymPersonalRecords(Object count) {
    return '$count recorde(s) pessoal(is) batido(s)!';
  }

  @override
  String get gymRestTimer => 'Descanso';

  @override
  String get gymSkip => 'Saltar';

  @override
  String get gymSet => 'SÉRIE';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'REP';

  @override
  String get pickerTitle => 'Escolher Exercícios';

  @override
  String get pickerReset => 'Repor';

  @override
  String get pickerSearch => 'Procurar exercícios...';

  @override
  String get pickerAdd => 'Adicionar';

  @override
  String pickerSelected(Object count) {
    return '$count exercício(s) selecionado(s)';
  }

  @override
  String get pickerAll => 'Todos';

  @override
  String get pickerChest => 'Peito';

  @override
  String get pickerBack => 'Costas';

  @override
  String get pickerShoulders => 'Ombros';

  @override
  String get pickerBiceps => 'Bíceps';

  @override
  String get pickerTriceps => 'Tríceps';

  @override
  String get pickerLegs => 'Pernas';

  @override
  String get pickerCore => 'Abdominais';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Corpo inteiro';

  @override
  String get pickerNoResults => 'Nenhum exercício encontrado';

  @override
  String get pickerTryAnother =>
      'Tenta outro termo de pesquisa ou cria um novo';

  @override
  String get pickerCreateExercise => 'Criar Exercício';

  @override
  String get pickerExerciseName => 'Nome do exercício';

  @override
  String get pickerMuscleGroup => 'Grupo muscular';

  @override
  String get pickerEquipment => 'Equipamento';

  @override
  String get pickerCreate => 'Criar';

  @override
  String get pickerBarbell => 'Barra';

  @override
  String get pickerDumbbell => 'Haltere';

  @override
  String get pickerMachine => 'Máquina';

  @override
  String get pickerCable => 'Cabo';

  @override
  String get pickerBodyweight => 'Peso corporal';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Elástico';

  @override
  String get leaderboardTitle => 'Classificação';

  @override
  String get leaderboardLongevity => 'Longevidade';

  @override
  String get leaderboardStreak => 'Sequência';

  @override
  String get leaderboardExercises => 'Exercícios';

  @override
  String get leaderboardFriends => 'Amigos';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Grupos';

  @override
  String get leaderboardPts => 'pts';

  @override
  String get leaderboardDays => 'dias';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => 'Convida amigos para competir!';

  @override
  String get leaderboardEmptySubtitle =>
      'Envia convites e desafios aos teus amigos\npara subir na classificação.';

  @override
  String get leaderboardInviteFriends => 'Convidar Amigos';

  @override
  String get leaderboardError => 'Erro ao carregar a classificação';

  @override
  String get groupsTitle => 'Grupos';

  @override
  String get groupsCode => 'Código';

  @override
  String get groupsCreateTitle => 'Criar Novo Grupo';

  @override
  String get groupsCreateSubtitle => 'Convida amigos e compitam juntos.';

  @override
  String get groupsName => 'Nome do grupo';

  @override
  String get groupsNameHint => 'ex. Equipa Fitness';

  @override
  String get groupsDescription => 'Descrição (opcional)';

  @override
  String get groupsDescriptionHint => 'ex. Desafios semanais';

  @override
  String get groupsCreate => 'Criar';

  @override
  String get groupsJoinTitle => 'Entrar num Grupo';

  @override
  String get groupsJoinSubtitle => 'Introduz o código de convite de um amigo.';

  @override
  String get groupsInviteCode => 'Código de convite';

  @override
  String get groupsInviteCodeHint => 'ex. ABC12345';

  @override
  String get groupsJoin => 'Entrar';

  @override
  String get groupsError => 'Erro ao carregar os grupos';

  @override
  String groupsMembers(Object count) {
    return '$count membros';
  }

  @override
  String get groupsLeaveTitle => 'Sair do Grupo';

  @override
  String groupsLeaveMessage(Object name) {
    return 'Tens a certeza que queres sair de \"$name\"?\nPodes voltar a qualquer momento com o código de convite.';
  }

  @override
  String get groupsCancel => 'Cancelar';

  @override
  String get groupsLeave => 'Sair';

  @override
  String get groupsDetails => 'Detalhes do Grupo';

  @override
  String get groupsCopied => 'Código copiado!';

  @override
  String get groupsNoMembers => 'Sem membros';

  @override
  String get groupsInviteMembers => 'Convida amigos com o código de convite.';

  @override
  String get groupsNoResults => 'Sem resultados ainda';

  @override
  String get groupsLeaderboardWillAppear =>
      'A classificação do grupo aparecerá aqui.';

  @override
  String get groupsCreator => 'Criador';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Desafio';

  @override
  String get challengeSteps => 'Passos';

  @override
  String get challengeCalories => 'Calorias';

  @override
  String get challengeExercises => 'Exercícios';

  @override
  String get challengeWater => 'Água';

  @override
  String get challengeLeaderboard => 'Classificação do Desafio';

  @override
  String challengeParticipants(Object count) {
    return '$count participantes';
  }

  @override
  String get challengeError => 'Erro ao carregar';

  @override
  String get challengeNotFound => 'Desafio não encontrado';

  @override
  String get challengeNoParticipants => 'Ainda sem participantes';

  @override
  String get challengeCompleted => 'Concluído';

  @override
  String get challengeLastDay => 'Último dia';

  @override
  String get challengeOneDay => '1 dia restante';

  @override
  String challengeDaysLeft(Object days) {
    return '$days dias restantes';
  }

  @override
  String get challengeNewChallenge => 'Novo Desafio';

  @override
  String get challengeNoActive => 'Sem desafios ativos';

  @override
  String get challengeCreateMotivation =>
      'Cria um desafio para motivar a equipa.';

  @override
  String get challengeYourProgress => 'O Teu Progresso';

  @override
  String get calorieRemaining => 'restantes';

  @override
  String calorieOf(Object target) {
    return 'de $target kcal';
  }

  @override
  String get paywallTerms => 'Termos';

  @override
  String get paywallPrivacy => 'Privacidade';

  @override
  String get exerciseCompleted => 'Exercício concluído!';

  @override
  String get homeLeaderboardTitle => 'Classificação & Desafios';

  @override
  String get homeLeaderboardSubtitle => 'Compete com os teus amigos';

  @override
  String get challengeDefault => 'Desafio';

  @override
  String get challengeFinished => 'Concluído';

  @override
  String get challengeLoadError => 'Erro ao carregar desafio';

  @override
  String get challengeParticipantsError => 'Erro ao carregar participantes';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% concluído';
  }

  @override
  String get challengeStreak => 'Sequência';

  @override
  String get challengeWorkouts => 'Treinos';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Cancelar';

  @override
  String get groupDetailChallenges => 'Desafios';

  @override
  String get groupDetailChallengesError => 'Erro ao carregar desafios';

  @override
  String get groupDetailCodeCopied => 'Código copiado!';

  @override
  String get groupDetailCompleted => 'Concluído';

  @override
  String get groupDetailCreateChallengeHint =>
      'Cria um desafio para motivar a equipa.';

  @override
  String get groupDetailCreator => 'Criador';

  @override
  String get groupDetailInvite => 'Convidar';

  @override
  String get groupDetailInviteHint => 'Convida amigos com o código de convite.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Desde $date';
  }

  @override
  String get groupDetailLeaderboard => 'Classificação';

  @override
  String get groupDetailLeaderboardEmpty =>
      'A classificação do grupo aparecerá aqui.';

  @override
  String get groupDetailLeave => 'Sair';

  @override
  String groupDetailLeaveMessage(Object name) {
    return 'Tens a certeza que queres sair de \"$name\"?\nPodes voltar a qualquer momento com o código de convite.';
  }

  @override
  String get groupDetailLeaveTitle => 'Sair do Grupo';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count membros';
  }

  @override
  String get groupDetailMembers => 'Membros';

  @override
  String get groupDetailMembersError => 'Erro ao carregar membros';

  @override
  String get groupDetailNewChallenge => 'Novo Desafio';

  @override
  String get groupDetailNoChallenges => 'Sem desafios ativos';

  @override
  String get groupDetailNoMembers => 'Sem membros';

  @override
  String get groupDetailNoResults => 'Sem resultados ainda';

  @override
  String get groupDetailTitle => 'Detalhes do Grupo';

  @override
  String get groupsCodeHint => 'ex. ABC12345';

  @override
  String get groupsCodeLabel => 'Código de convite';

  @override
  String get groupsCreateGroup => 'Criar';

  @override
  String get groupsCreateNew => 'Novo Grupo';

  @override
  String get groupsDescriptionLabel => 'Descrição (opcional)';

  @override
  String get groupsEmptySubtitle =>
      'Cria um grupo ou junta-te a um com um código.';

  @override
  String get groupsEmptyTitle => 'Sem grupos ainda';

  @override
  String get groupsHaveCode => 'Tens um código?';

  @override
  String groupsMemberCount(Object count) {
    return '$count membros';
  }

  @override
  String get groupsNameLabel => 'Nome do grupo';

  @override
  String get groupsNewGroup => 'Novo Grupo';

  @override
  String get gymActiveProgram => 'Programa Ativo';

  @override
  String get gymActiveWorkout => 'Treino Ativo';

  @override
  String get gymChooseTemplate => 'Escolher Modelo';

  @override
  String gymDaysAgo(Object days) {
    return 'há ${days}d';
  }

  @override
  String get gymEmptySubtitle =>
      'Começa o primeiro treino para acompanhar o progresso.';

  @override
  String get gymEmptyTitle => 'Sem treinos ainda';

  @override
  String get gymMyTemplates => 'Os Meus Modelos';

  @override
  String get gymNameWorkout => 'Dá um nome ao treino';

  @override
  String get gymNoTemplates => 'Sem modelos guardados';

  @override
  String get gymStartNow => 'Começar Agora';

  @override
  String get gymStartWorkout => 'Iniciar Treino';

  @override
  String get gymToday => 'hoje';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'há ${weeks}sem';
  }

  @override
  String get gymYesterday => 'ontem';

  @override
  String get leaderboardInviteSubtitle =>
      'Envia convites e desafios a amigos\npara subir na classificação.';

  @override
  String get leaderboardInviteTitle => 'Convida amigos para competir!';

  @override
  String get paywallAppStoreRating => '4,8 na App Store';

  @override
  String get quoteText_mens_sana => 'Mente sã em corpo são';

  @override
  String get quoteSub_mens_sana => 'A base de uma boa vida';

  @override
  String get quoteText_carpe_diem =>
      'Aproveita o dia, confia o mínimo no amanhã';

  @override
  String get quoteSub_carpe_diem => 'Aproveita cada momento';

  @override
  String get quoteText_per_aspera => 'Através das dificuldades até às estrelas';

  @override
  String get quoteSub_per_aspera => 'Os desafios tornam-te mais forte';

  @override
  String get quoteText_veni_vidi_vici => 'Vim, vi, venci';

  @override
  String get quoteSub_veni_vidi_vici => 'A vitória pertence aos determinados';

  @override
  String get quoteText_cibus_est_medicina =>
      'Que o teu alimento seja o teu remédio';

  @override
  String get quoteSub_cibus_est_medicina => 'E não precisarás de remédios';

  @override
  String get quoteText_obstacles => 'O obstáculo no caminho torna-se o caminho';

  @override
  String get quoteSub_obstacles => 'O impedimento à ação impulsiona a ação';

  @override
  String get quoteText_suffer_discipline =>
      'Escolhe o teu sofrimento: disciplina ou arrependimento';

  @override
  String get quoteSub_suffer_discipline =>
      'A disciplina pesa gramas, o arrependimento pesa toneladas';

  @override
  String get quoteText_socrates_shame => 'Que vergonha envelhecer';

  @override
  String get quoteSub_socrates_shame =>
      'Sem ver o que o teu corpo pode tornar-se';

  @override
  String get quoteText_seneca_body =>
      'Não é que tenhamos pouco tempo para viver';

  @override
  String get quoteSub_seneca_body => 'Mas desperdiçamos muito dele';

  @override
  String get quoteText_aristotle_habit =>
      'Nós somos o que fazemos repetidamente';

  @override
  String get quoteSub_aristotle_habit =>
      'A excelência não é um ato, mas um hábito';

  @override
  String get quoteText_ali_impossible => 'Impossível é apenas uma opinião';

  @override
  String get quoteSub_ali_impossible => 'É um desafio que te faz crescer';

  @override
  String get quoteText_schwarzenegger =>
      'A última repetição é onde acontece o crescimento';

  @override
  String get quoteSub_schwarzenegger =>
      'As repetições mais difíceis são as que contam';

  @override
  String get quoteText_jordan_fail =>
      'Falhei mais de 9.000 vezes na minha carreira';

  @override
  String get quoteSub_jordan_fail => 'Por isso tive sucesso';

  @override
  String get quoteText_nike => 'O teu corpo pode fazer quase tudo';

  @override
  String get quoteSub_nike => 'É a tua mente que tens de convencer';

  @override
  String get quoteText_bruce_lee =>
      'Não temo o homem que praticou 10.000 chutos';

  @override
  String get quoteSub_bruce_lee =>
      'Temo o homem que praticou um chuto 10.000 vezes';

  @override
  String get quoteText_gutta_cavat => 'A gota de água fura a pedra';

  @override
  String get quoteSub_gutta_cavat => 'Não pela força, mas pela persistência';

  @override
  String get quoteText_labor_omnia_vincit => 'O trabalho árduo vence tudo';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'O esforço constante supera qualquer obstáculo';

  @override
  String get quoteText_consistency => 'Não importa quão devagar vás';

  @override
  String get quoteSub_consistency => 'Desde que não pares';

  @override
  String get quoteText_mandela => 'Parece sempre impossível';

  @override
  String get quoteSub_mandela => 'Até estar feito';

  @override
  String get quoteText_churchill =>
      'O sucesso não é definitivo, o fracasso não é fatal';

  @override
  String get quoteSub_churchill => 'O que conta é a coragem de continuar';

  @override
  String get quoteText_da_vinci => 'A simplicidade é a sofisticação suprema';

  @override
  String get quoteSub_da_vinci => 'Come simples, vive bem';

  @override
  String get quoteText_gandhi_health => 'A saúde é a verdadeira riqueza';

  @override
  String get quoteSub_gandhi_health => 'Não pedaços de ouro e prata';

  @override
  String get quoteText_water_life =>
      'A água é a força motriz de toda a natureza';

  @override
  String get quoteSub_water_life => 'Cada copo aproxima-te do equilíbrio';

  @override
  String get quoteText_sleep_power => 'O sono é o melhor remédio';

  @override
  String get quoteSub_sleep_power => 'Um corpo descansado é um corpo forte';

  @override
  String get quoteText_beginning => 'O começo é metade de tudo';

  @override
  String get quoteSub_beginning =>
      'O passo mais difícil é o primeiro — já o deste';

  @override
  String get workoutTitle => 'Treina';

  @override
  String get workoutSelectProgram => 'Selecionar programa';

  @override
  String get workoutContinueWhereLeft => 'Continua de onde paraste';

  @override
  String get workoutExercisesIncluded => 'Exercícios incluídos';

  @override
  String get workoutStartWorkout => 'Iniciar treino';

  @override
  String get workoutCustomize => 'Personalizar';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min estimado';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count exercícios';
  }

  @override
  String get workoutPause => 'Descanso';

  @override
  String get workoutSkipRest => 'Saltar descanso';

  @override
  String get workoutFinishBtn => 'Terminar';

  @override
  String get workoutCompleteTitle => 'Treino completo!';

  @override
  String get workoutExercises => 'Exercícios';

  @override
  String get workoutSets => 'Séries';

  @override
  String get workoutVolume => 'Volume';

  @override
  String get workoutCalories => 'Calorias';

  @override
  String get workoutSave => 'Guardar treino';

  @override
  String get workoutReview => 'Rever';

  @override
  String get workoutAddSet => 'Adicionar série';

  @override
  String get workoutSetLabel => 'SÉRIE';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'REP';

  @override
  String get workoutDurationLabel => 'DURAÇÃO';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Séries incompletas';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Tens $count séries restantes. Terminar mesmo assim?';
  }

  @override
  String get workoutCancel => 'Cancelar';

  @override
  String get workoutDiscardTitle => 'Descartar treino?';

  @override
  String get workoutDiscardMessage => 'Todo o progresso será perdido.';

  @override
  String get workoutContinue => 'Continuar';

  @override
  String get workoutDiscard => 'Descartar';

  @override
  String get workoutChooseFirst => 'Escolhe o teu primeiro treino';

  @override
  String workoutMinutes(int min) {
    return '$min minutos';
  }

  @override
  String get workoutChest => 'Peito';

  @override
  String get workoutBack => 'Costas';

  @override
  String get workoutLegs => 'Pernas';

  @override
  String get workoutShoulders => 'Ombros';

  @override
  String get workoutArms => 'Braços';

  @override
  String get workoutFullBody => 'Corpo inteiro';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Personalizado';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Cria o teu';

  @override
  String workoutWorkoutName(String name) {
    return 'Treino $name';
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
  String get sourcesTitle => 'Fontes científicas';

  @override
  String get sourcesCategoryCalories => 'Calorias e metabolismo';

  @override
  String get sourcesCategoryMacros => 'Macronutrientes';

  @override
  String get sourcesCategoryBmi => 'Índice de Massa Corporal';

  @override
  String get sourcesCategoryLongevity => 'Pontuação de longevidade';

  @override
  String get sourcesCaloriesDesc =>
      'Equação padrão para o cálculo da Taxa Metabólica Basal (TMB), utilizada pelo Calora Ai para estimar as necessidades calóricas diárias.';

  @override
  String get sourcesMacrosDesc =>
      'Faixas de AMDR estabelecidas pelo Institute of Medicine, usadas para calcular as metas de proteínas, carboidratos e gorduras.';

  @override
  String get sourcesBmiDesc =>
      'Classificação do IMC utilizada pela OMS para as categorias de baixo peso, peso normal, sobrepeso e obesidade.';

  @override
  String get sourcesLongevityTitle => 'Aviso — Indicador estimativo';

  @override
  String get sourcesLongevityDesc =>
      'A pontuação de longevidade exibida no Calora Ai é um indicador estimativo baseado no IMC, na atividade física e nos objetivos nutricionais. Não representa um diagnóstico médico e não substitui a consulta com um médico.';

  @override
  String get planCitationsHeading => 'Base científica';

  @override
  String get planCitationCalories =>
      '• Calorias: equação Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutrientes: faixas AMDR (NIH)';

  @override
  String get planCitationBmi => '• IMC: classificação da OMS';

  @override
  String get planCitationLongevityDisclaimer =>
      'A pontuação de longevidade é um indicador estimativo, não um diagnóstico médico. Consulte um médico para orientações personalizadas.';

  @override
  String get planCitationViewAll => 'Ver todas as fontes →';

  @override
  String get restorePurchasesTitle => 'Restaurar compras';

  @override
  String get restoreSuccess => 'Compras restauradas com sucesso!';

  @override
  String get restoreNoneFound => 'Nenhuma compra anterior encontrada.';
}
