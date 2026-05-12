// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTagline => 'Come bien. Vive más.';

  @override
  String get navHome => 'Inicio';

  @override
  String get navRecipes => 'Recetas';

  @override
  String get navWellness => 'Bienestar';

  @override
  String get navProfile => 'Perfil';

  @override
  String get authTagline => 'Come bien. Vive más.';

  @override
  String get authEmailHint => 'Introduce tu correo electrónico';

  @override
  String get authEmailInvalid => 'Correo electrónico no válido';

  @override
  String get authPasswordHint => 'Introduce tu contraseña';

  @override
  String get authPasswordMinLength =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get authSignIn => 'Iniciar sesión';

  @override
  String get authSignUp => 'Crear cuenta';

  @override
  String get authNoAccount => '¿No tienes cuenta? Crea una';

  @override
  String get authHasAccount => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get onboardingWelcomeTitle => 'Come bien. Vive más.';

  @override
  String get onboardingStartJourney => 'Comenzar el viaje';

  @override
  String get onboardingTellUsAboutYou => 'Cuéntanos sobre ti';

  @override
  String get onboardingPersonalizeDesc =>
      'Necesitamos algunos datos para personalizar tu plan.';

  @override
  String get onboardingFirstName => 'Nombre';

  @override
  String get onboardingFirstNameHint => '¿Cómo te llamas?';

  @override
  String get onboardingSex => 'Sexo';

  @override
  String get onboardingSexMale => 'Masculino';

  @override
  String get onboardingSexFemale => 'Femenino';

  @override
  String get onboardingAge => 'Edad';

  @override
  String get onboardingWeightKg => 'Peso (kg)';

  @override
  String get onboardingHeightCm => 'Altura (cm)';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingGoalTitle => '¿Cuál es tu objetivo?';

  @override
  String get onboardingActivityTitle => '¿Qué tan activo eres?';

  @override
  String get onboardingDailyPlan => 'Tu plan diario';

  @override
  String get onboardingKcalPerDay => 'kcal / día';

  @override
  String get onboardingProtein => 'Proteína';

  @override
  String get onboardingCarbs => 'Carbohidratos';

  @override
  String get onboardingFat => 'Grasa';

  @override
  String get onboardingLetsStart => '¡Empecemos!';

  @override
  String get goalLoseWeight => 'Perder peso';

  @override
  String get goalMaintain => 'Mantener';

  @override
  String get goalMuscle => 'Ganar músculo';

  @override
  String get goalRemodel => 'Recomposición corporal';

  @override
  String get goalLongevity => 'Longevidad';

  @override
  String get goalPerformance => 'Rendimiento';

  @override
  String get activitySedentary => 'Sedentario';

  @override
  String get activitySedentaryDesc => 'Oficina, coche, sofá. Lo admito.';

  @override
  String get activityLightlyActive => 'Ligeramente activo';

  @override
  String get activityLightlyActiveDesc =>
      'Caminatas cortas, movimiento diario ligero.';

  @override
  String get activityModeratelyActive => 'Moderadamente activo';

  @override
  String get activityModeratelyActiveDesc => 'Ejercicio 3-5 veces por semana.';

  @override
  String get activityVeryActive => 'Muy activo';

  @override
  String get activityVeryActiveDesc => 'Entrenamientos intensos casi a diario.';

  @override
  String get activityAthlete => 'Atleta';

  @override
  String get activityAthleteDesc => 'Entrenamiento de rendimiento diario.';

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String get mealTypeBreakfast => 'Desayuno';

  @override
  String get mealTypeLunch => 'Almuerzo';

  @override
  String get mealTypeDinner => 'Cena';

  @override
  String get mealTypeSnack => 'Snack';

  @override
  String get homeCaloriesConsumed => 'kcal consumidas';

  @override
  String homeRemainingCalories(int count) {
    return '$count restantes';
  }

  @override
  String get homeTodaysMeals => 'Comidas de hoy';

  @override
  String get homeAdd => 'Añadir';

  @override
  String get homePhotographFirstMeal => 'Fotografía tu primera comida';

  @override
  String get homeScanFood => 'Escanea tu comida';

  @override
  String get homeDeleteMealTitle => '¿Eliminar comida?';

  @override
  String get homeDeleteMealConfirm => 'Esta acción no se puede deshacer.';

  @override
  String get homeLoadingMealsError => 'Error al cargar las comidas.';

  @override
  String get waterTitle => 'Agua';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target vasos';
  }

  @override
  String get macroProtein => 'Proteína';

  @override
  String get macroCarbs => 'Carbohidratos';

  @override
  String get macroFat => 'Grasa';

  @override
  String get cameraAddMeal => 'Añadir una comida';

  @override
  String get cameraPhotoOrGallery =>
      'Toma una foto o elige una imagen de tu comida';

  @override
  String get cameraPhotograph => 'Tomar una foto';

  @override
  String get cameraOpenCamera => 'Abrir cámara';

  @override
  String get cameraChooseGallery => 'Elegir de la galería';

  @override
  String get cameraSelectExisting => 'Seleccionar una foto existente';

  @override
  String get cameraAnalyzing => 'Calora Ai está analizando...';

  @override
  String get cameraIdentifying => 'Identificando alimentos...';

  @override
  String get cameraCalculating => 'Calculando nutrientes...';

  @override
  String get cameraAnalysisError => 'Error de análisis:';

  @override
  String get analysisKilocalories => 'kilocalorías';

  @override
  String get analysisProtein => 'Proteína';

  @override
  String get analysisCarbs => 'Carbohidratos';

  @override
  String get analysisFat => 'Grasa';

  @override
  String get analysisTipTitle => 'Consejo Calora Ai';

  @override
  String get analysisMealType => 'Tipo de comida';

  @override
  String get analysisAddToJournal => 'Añadir al diario';

  @override
  String get analysisMealAdded => '¡Comida añadida con éxito!';

  @override
  String get analysisModify => 'Modificar';

  @override
  String get analysisRetakePhoto => 'Repetir foto';

  @override
  String get analysisUserNotAuth => 'Usuario no autenticado';

  @override
  String get recipesTitle => 'Recetas';

  @override
  String get recipesSearchPlaceholder => 'Buscar recetas...';

  @override
  String get recipesCategoryAll => 'Todas';

  @override
  String get recipesCategoryBreakfast => 'Desayuno';

  @override
  String get recipesCategoryLunch => 'Almuerzo';

  @override
  String get recipesCategoryDinner => 'Cena';

  @override
  String get recipesCategorySnack => 'Snack';

  @override
  String get recipesCategoryQuick => 'Rápidas';

  @override
  String get recipesCategoryVegetarian => 'Vegetarianas';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'No se encontraron recetas';

  @override
  String get recipeNutritionPerServing => 'Información nutricional por ración';

  @override
  String get recipeIngredients => 'Ingredientes';

  @override
  String get recipePreparationSteps => 'Pasos de preparación';

  @override
  String get recipeServing => 'ración';

  @override
  String get recipeServings => 'raciones';

  @override
  String get recipeAddToJournalToday => 'Añadir al diario de hoy';

  @override
  String get recipeAddedToJournal => '¡Añadida al diario de hoy!';

  @override
  String get recipeMustBeAuth => 'Debes iniciar sesión';

  @override
  String get recipeAddedFromCollection =>
      'Receta añadida de la colección Calora Ai.';

  @override
  String get addRecipeTitle => 'Añadir receta';

  @override
  String get addRecipeQuote => 'No nacimos solo para nosotros mismos';

  @override
  String get addRecipeRecipeName => 'Título';

  @override
  String get addRecipeRecipeNameHint => 'Nombre de la receta';

  @override
  String get addRecipePhoto => 'Foto';

  @override
  String get addRecipeChoosePhoto => 'Elegir una foto';

  @override
  String get addRecipeChangePhoto => 'Cambiar foto';

  @override
  String get addRecipeIngredients => 'Ingredientes';

  @override
  String get addRecipeIngredient => 'Ingrediente';

  @override
  String get addRecipeQuantity => 'Cantidad';

  @override
  String get addRecipeAddIngredient => 'Añadir ingrediente';

  @override
  String get addRecipeSteps => 'Pasos de preparación';

  @override
  String get addRecipeDescribeStep => 'Describe el paso...';

  @override
  String get addRecipeAddStep => 'Añadir paso';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Tiempo de preparación (min)';

  @override
  String get addRecipeServingsCount => 'Raciones';

  @override
  String get addRecipeCaloriesPerServing => 'Calorías por ración';

  @override
  String get addRecipeMacrosPerServing => 'Macros por ración';

  @override
  String get addRecipeProteinG => 'Proteína (g)';

  @override
  String get addRecipeCarbsG => 'Carbohidratos (g)';

  @override
  String get addRecipeFatG => 'Grasa (g)';

  @override
  String get addRecipeCategory => 'Categoría';

  @override
  String get addRecipeSave => 'Guardar receta';

  @override
  String get addRecipeSuccess => '¡Receta añadida con éxito!';

  @override
  String get addRecipeError =>
      'Error al guardar la receta. Inténtalo de nuevo.';

  @override
  String get addRecipeAtLeastOneIngredient => 'Añade al menos un ingrediente.';

  @override
  String get addRecipeAtLeastOneStep =>
      'Añade al menos un paso de preparación.';

  @override
  String get addRecipeEnterTitle => 'Introduce un título';

  @override
  String get addRecipeRequired => 'Obligatorio';

  @override
  String get wellnessExercisesForYou => 'Ejercicios para ti';

  @override
  String get wellnessLongevityTips => 'Consejos para una vida larga';

  @override
  String get wellnessLongevityScore => 'Tu puntuación de longevidad';

  @override
  String get wellnessLongevityScoreDesc =>
      'Calculada a partir de la racha, adherencia calórica y ejercicios';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count días consecutivos';
  }

  @override
  String get wellnessBodyRemodeling => 'Recomposición corporal';

  @override
  String get wellnessRecommendedExercises => 'Ejercicios recomendados';

  @override
  String get wellnessRomeNotBuilt => 'Roma no se construyó en un día';

  @override
  String get exerciseStretchingName => 'Estiramientos matutinos';

  @override
  String get exerciseStretchingDesc =>
      '10 minutos de estiramientos para flexibilidad y energía.';

  @override
  String get exerciseSquatsName => 'Sentadillas';

  @override
  String get exerciseSquatsDesc =>
      '3 series × 15 repeticiones. La base de un cuerpo fuerte.';

  @override
  String get exerciseGluteBridgeName => 'Puente de glúteos';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 series × 20 repeticiones. Excelente para la recomposición corporal.';

  @override
  String get exercisePlankName => 'Plancha';

  @override
  String get exercisePlankDesc =>
      '3 × 45 segundos. Core fuerte = postura elegante.';

  @override
  String get exercisePostMealWalkName => 'Caminata después de comer';

  @override
  String get exercisePostMealWalkDesc =>
      '15 minutos de caminata suave. Reduce el azúcar en sangre un 30%.';

  @override
  String get exerciseBreathingName => 'Respiración 4-7-8';

  @override
  String get exerciseBreathingDesc =>
      'Inhala 4s, mantén 7s, exhala 8s. Reduce el estrés.';

  @override
  String get tipHydrationTitle => 'Hidratación matutina';

  @override
  String get tipHydrationDesc =>
      'Un vaso de agua por la mañana activa tu metabolismo.';

  @override
  String get tipHarvardPlateTitle => 'Plato de Harvard';

  @override
  String get tipHarvardPlateDesc =>
      '½ verduras, ¼ proteína, ¼ cereales integrales.';

  @override
  String get tipPostMealWalkTitle => 'Caminata después de comer';

  @override
  String get tipPostMealWalkDesc =>
      '15 minutos de caminata reducen el azúcar en sangre un 30%.';

  @override
  String get tipSleepTitle => 'Dormir 7-8h';

  @override
  String get tipSleepDesc => 'El sueño de calidad es la base de la salud.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Pescado azul 2-3 veces por semana.';

  @override
  String get tipStressTitle => 'Estrés y cortisol';

  @override
  String get tipStressDesc =>
      'La meditación reduce el cortisol y la inflamación.';

  @override
  String get tipEatRainbowTitle => 'Come el arcoíris';

  @override
  String get tipEatRainbowDesc =>
      'Cuanto más coloridos tus platos, más saludables.';

  @override
  String get tipMuscleTitle => 'Músculo = longevidad';

  @override
  String get tipMuscleDesc =>
      'La masa muscular es el mejor predictor de longevidad.';

  @override
  String get tipSocialTitle => 'Conexiones sociales';

  @override
  String get tipSocialDesc =>
      'Las relaciones sociales saludables aumentan la esperanza de vida.';

  @override
  String get tipHydrationStudy =>
      'La hidratación adecuada es esencial para el metabolismo, la regulación de la temperatura corporal y la función de los órganos. Incluso la deshidratación leve puede afectar el rendimiento cognitivo y físico.';

  @override
  String get tipHarvardPlateStudy =>
      'Una dieta rica en verduras (mitad del plato), cereales integrales y proteínas magras reduce el riesgo de enfermedades crónicas hasta un 25%.';

  @override
  String get tipPostMealWalkStudy =>
      'Solo 2-5 minutos de caminata ligera después de las comidas reduce significativamente los picos de glucosa en sangre.';

  @override
  String get tipSleepStudy =>
      'Meta-análisis de 1,3 millones de participantes: dormir 7-8 horas está asociado con el menor riesgo de mortalidad.';

  @override
  String get tipOmega3Study =>
      'El consumo regular de ácidos grasos omega-3 del pescado reduce la mortalidad cardiovascular en un 8%.';

  @override
  String get tipStressStudy =>
      'Revisión sistemática que muestra que la meditación mindfulness reduce significativamente los niveles de cortisol.';

  @override
  String get tipEatRainbowStudy =>
      'Consumir 5 porciones diversas de frutas y verduras al día se asoció con un 13% menos de mortalidad.';

  @override
  String get tipMuscleStudy =>
      'La fuerza de agarre es un predictor más fuerte de mortalidad que la presión arterial sistólica.';

  @override
  String get tipSocialStudy =>
      'Meta-análisis de 308.849 participantes: las relaciones sociales fuertes aumentan las probabilidades de supervivencia en un 50%.';

  @override
  String get wellnessTapToReadStudy => 'Toca para leer el estudio';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return 'Estudio de $authors, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Leer estudio completo';

  @override
  String get profileActiveDays => 'Días activos';

  @override
  String get profileMealsLogged => 'Comidas registradas';

  @override
  String get profileAverageCalories => 'Calorías prom.';

  @override
  String get profileAchievements => 'Logros';

  @override
  String get profileBadgeFirstStep => 'Primer paso';

  @override
  String get profileBadge7Days => '7 días consecutivos';

  @override
  String get profileBadge30Days => '30 días';

  @override
  String get profileBadge50Meals => '50 comidas registradas';

  @override
  String get profileBadgeFirstRecipe => 'Primera receta';

  @override
  String get profileBadge100Days => '100 días';

  @override
  String get profileYourWeight => 'Tu peso';

  @override
  String get profileNoRecordYet => 'Aún no hay registros';

  @override
  String get profileAddWeight => 'Añadir peso';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Guardar';

  @override
  String get profileWeeklyCalories => 'Calorías semanales';

  @override
  String get profileSettings => 'Ajustes';

  @override
  String get profileDarkMode => 'Modo oscuro';

  @override
  String get profileDarkModeAutomatic =>
      'Cambia automáticamente con el sistema';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profileUnits => 'Unidades';

  @override
  String get profileMetric => 'Métrico';

  @override
  String get profileSignOut => 'Cerrar sesión';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonError => 'Error';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonMeal => 'Comida';

  @override
  String get commonExcellentChoice => '¡Excelente elección!';

  @override
  String get proverbMensSana => 'Mente sana en cuerpo sano';

  @override
  String get proverbNullaDies => 'Ningún día sin progreso';

  @override
  String get proverbGuttaCavat =>
      'La gota horada la piedra, la constancia vence a la intensidad';

  @override
  String get proverbFestinaLente =>
      'Apresúrate despacio, los resultados llegan gradualmente';

  @override
  String get proverbFaberEst =>
      'Cada uno es el arquitecto de su propio destino';

  @override
  String get proverbPerAspera =>
      'A través de las dificultades hasta las estrellas';

  @override
  String get proverbInMedio => 'La virtud está en el equilibrio';

  @override
  String get proverbOmulSfinteste => 'Tú das valor a tus hábitos';

  @override
  String get proverbGrijaDeAzi =>
      'El cuidado de hoy previene el daño de mañana';

  @override
  String get proverbCineSeScola => 'Al que madruga, Dios le ayuda';

  @override
  String get proverbPicaturaMica => 'La pequeña gota horada la gran piedra';

  @override
  String get cameraAddFood => 'Añadir alimento';

  @override
  String get cameraAddFoodDesc => 'Elige cómo añadir';

  @override
  String get cameraScanFood => 'Escanear alimento';

  @override
  String get cameraScanFoodDesc => 'Toma una foto o elige de la galería';

  @override
  String get cameraScanBarcode => 'Código de barras';

  @override
  String get cameraScanBarcodeDesc => 'Escanear código de barras del producto';

  @override
  String get cameraScanLabel => 'Etiqueta nutricional';

  @override
  String get cameraScanLabelDesc => 'Toma una foto de la etiqueta';

  @override
  String get cameraManualEntry => 'Entrada manual';

  @override
  String get cameraManualEntryDesc => 'Introduce los valores nutricionales';

  @override
  String get cameraScanFridge => 'Escanear nevera';

  @override
  String get cameraScanFridgeDesc =>
      'Descubre recetas a partir de los ingredientes';

  @override
  String get manualEntryTitle => 'Añadir manualmente';

  @override
  String get manualEntryFoodName => 'Nombre del alimento';

  @override
  String get manualEntryFoodNameHint => 'p. ej. Pechuga de pollo';

  @override
  String get manualEntryEstimate => 'Estimar con IA';

  @override
  String get manualEntryEstimating => 'Estimando valores...';

  @override
  String get manualEntryEstimated => 'Valores estimados por IA';

  @override
  String get manualEntryOrManual => 'o rellenar manualmente';

  @override
  String get manualEntryCalories => 'Calorías (kcal)';

  @override
  String get manualEntryProtein => 'Proteína (g)';

  @override
  String get manualEntryCarbs => 'Carbohidratos (g)';

  @override
  String get manualEntryFat => 'Grasa (g)';

  @override
  String get manualEntryQuantity => 'Cantidad';

  @override
  String get manualEntryQuantityHint => 'p. ej. 200 g, 1 pieza';

  @override
  String get manualEntryAdd => 'Añadir al diario';

  @override
  String get manualEntrySuccess => '¡Alimento añadido con éxito!';

  @override
  String get manualEntryRequiredField => 'Campo obligatorio';

  @override
  String get manualEntryInvalidNumber => 'Introduce un número válido';

  @override
  String get manualEntryNegativeError => 'No puede ser negativo';

  @override
  String get manualEntryHighCalorieWarning => 'Más de 2000 kcal por comida';

  @override
  String get wellnessScoreStreak => 'Racha';

  @override
  String get wellnessScoreExercises => 'Ejercicios';

  @override
  String get wellnessScoreNutrition => 'Nutrición';

  @override
  String get wellnessScoreConsistency => 'Constancia';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points puntos';
  }

  @override
  String get wellnessProfileError => 'Error al cargar el perfil.';

  @override
  String get barcodeTitle => 'Escanear código de barras';

  @override
  String get barcodePointCamera => 'Apunta la cámara a un código de barras';

  @override
  String get barcodeProductNotFound => 'Producto no encontrado';

  @override
  String get barcodeProductNotFoundDesc =>
      'Este producto no está en la base de datos';

  @override
  String get barcodeTryAgain => 'Intentar de nuevo';

  @override
  String get barcodeAddToJournal => 'Añadir al diario';

  @override
  String get barcodeNutritionPer100g => 'Información nutricional por 100 g';

  @override
  String get barcodeServingSize => 'Tamaño de la ración';

  @override
  String get barcodeNoNutrition => 'Información nutricional no disponible';

  @override
  String get barcodeProductAdded => '¡Producto añadido con éxito!';

  @override
  String get barcodeServings => 'Porciones';

  @override
  String get labelScanTitle => 'Escanear etiqueta';

  @override
  String get labelScanDesc => 'Toma una foto de la etiqueta nutricional';

  @override
  String get labelAnalyzing => 'Leyendo la etiqueta nutricional...';

  @override
  String get fridgeScanTitle => 'Escanear nevera';

  @override
  String get fridgeScanDesc => 'Toma una foto del contenido de tu nevera';

  @override
  String get fridgeAnalyzing => 'Analizando el contenido de la nevera...';

  @override
  String get fridgeIdentifying => 'Identificando ingredientes...';

  @override
  String get fridgeFindingRecipes => 'Buscando recetas compatibles...';

  @override
  String get fridgeIngredientsFound => 'Ingredientes encontrados';

  @override
  String get fridgeSuggestedRecipes => 'Recetas sugeridas';

  @override
  String get fridgeNoRecipesFound => 'No se encontraron recetas compatibles';

  @override
  String get fridgeCookThis => 'Cocinar esto';

  @override
  String fridgeServings(int count) {
    return '$count raciones';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count min';
  }

  @override
  String get languageSelectionTitle => 'Elegir idioma';

  @override
  String get languageSelectionContinue => 'Continuar';

  @override
  String get recipeCatBreakfast => 'Desayuno';

  @override
  String get recipeCatLunch => 'Almuerzo';

  @override
  String get recipeCatDinner => 'Cena';

  @override
  String get recipeCatSnack => 'Merienda';

  @override
  String get recipeByAuthor => 'por';

  @override
  String get recipeDetailError => 'Error';

  @override
  String get recipeTitle_local_1 => 'Tortilla de Verduras';

  @override
  String get recipeCat_local_1 => 'Desayuno';

  @override
  String get recipeIng_local_1_0 => 'Huevos';

  @override
  String get recipeIngQty_local_1_0 => '3 uds';

  @override
  String get recipeIng_local_1_1 => 'Pimiento rojo';

  @override
  String get recipeIngQty_local_1_1 => '½ ud';

  @override
  String get recipeIng_local_1_2 => 'Tomates cherry';

  @override
  String get recipeIngQty_local_1_2 => '5 uds';

  @override
  String get recipeIng_local_1_3 => 'Cebolleta';

  @override
  String get recipeIngQty_local_1_3 => '2 tallos';

  @override
  String get recipeIng_local_1_4 => 'Queso feta';

  @override
  String get recipeIngQty_local_1_4 => '30 g';

  @override
  String get recipeIng_local_1_5 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_1_5 => '1 cda';

  @override
  String get recipeIng_local_1_6 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_1_6 => 'al gusto';

  @override
  String get recipeStep_local_1_0 =>
      'Bate los huevos en un bol con una pizca de sal y pimienta.';

  @override
  String get recipeStep_local_1_1 =>
      'Corta el pimiento y los tomates cherry en cubos pequeños, corta la cebolleta en rodajas finas.';

  @override
  String get recipeStep_local_1_2 =>
      'Calienta el aceite en una sartén antiadherente a fuego medio.';

  @override
  String get recipeStep_local_1_3 =>
      'Vierte los huevos batidos y deja que cuajen durante 1-2 minutos.';

  @override
  String get recipeStep_local_1_4 =>
      'Añade las verduras y el queso feta desmenuzado, dobla la tortilla y cocina 2 minutos más.';

  @override
  String get recipeTitle_local_2 => 'Pechuga de Pollo a la Plancha';

  @override
  String get recipeCat_local_2 => 'Almuerzo';

  @override
  String get recipeIng_local_2_0 => 'Pechuga de pollo';

  @override
  String get recipeIngQty_local_2_0 => '200 g';

  @override
  String get recipeIng_local_2_1 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_2_1 => '1 cda';

  @override
  String get recipeIng_local_2_2 => 'Ajo';

  @override
  String get recipeIngQty_local_2_2 => '2 dientes';

  @override
  String get recipeIng_local_2_3 => 'Limón';

  @override
  String get recipeIngQty_local_2_3 => '½ ud';

  @override
  String get recipeIng_local_2_4 => 'Orégano seco';

  @override
  String get recipeIngQty_local_2_4 => '1 cdta';

  @override
  String get recipeIng_local_2_5 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_2_5 => 'al gusto';

  @override
  String get recipeIng_local_2_6 => 'Mezcla de hojas verdes';

  @override
  String get recipeIngQty_local_2_6 => 'para servir';

  @override
  String get recipeStep_local_2_0 =>
      'Marina la pechuga de pollo con aceite, ajo prensado, zumo de limón, orégano, sal y pimienta durante 10 minutos.';

  @override
  String get recipeStep_local_2_1 =>
      'Precalienta la parrilla o sartén grill a fuego alto.';

  @override
  String get recipeStep_local_2_2 =>
      'Cocina el pollo durante 5-6 minutos por cada lado hasta que se formen marcas doradas.';

  @override
  String get recipeStep_local_2_3 =>
      'Deja reposar la carne 3 minutos antes de cortarla.';

  @override
  String get recipeStep_local_2_4 =>
      'Sirve en rodajas sobre una cama de hojas verdes con una rodaja de limón.';

  @override
  String get recipeTitle_local_3 => 'Avena Nocturna';

  @override
  String get recipeCat_local_3 => 'Desayuno';

  @override
  String get recipeIng_local_3_0 => 'Copos de avena';

  @override
  String get recipeIngQty_local_3_0 => '60 g';

  @override
  String get recipeIng_local_3_1 => 'Leche de almendras';

  @override
  String get recipeIngQty_local_3_1 => '150 ml';

  @override
  String get recipeIng_local_3_2 => 'Yogur griego';

  @override
  String get recipeIngQty_local_3_2 => '50 g';

  @override
  String get recipeIng_local_3_3 => 'Semillas de chía';

  @override
  String get recipeIngQty_local_3_3 => '1 cda';

  @override
  String get recipeIng_local_3_4 => 'Miel';

  @override
  String get recipeIngQty_local_3_4 => '1 cdta';

  @override
  String get recipeIng_local_3_5 => 'Frutos rojos variados';

  @override
  String get recipeIngQty_local_3_5 => '50 g';

  @override
  String get recipeIng_local_3_6 => 'Plátano';

  @override
  String get recipeIngQty_local_3_6 => '½ ud';

  @override
  String get recipeStep_local_3_0 =>
      'Mezcla los copos de avena, la leche de almendras, el yogur y las semillas de chía en un tarro.';

  @override
  String get recipeStep_local_3_1 => 'Añade la miel y remueve bien.';

  @override
  String get recipeStep_local_3_2 =>
      'Tapa y refrigera durante la noche (al menos 6 horas).';

  @override
  String get recipeStep_local_3_3 =>
      'Por la mañana, decora con rodajas de plátano y frutos rojos.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Desayuno';

  @override
  String get recipeIng_local_4_0 => 'Plátano congelado';

  @override
  String get recipeIngQty_local_4_0 => '1 ud';

  @override
  String get recipeIng_local_4_1 => 'Frutos rojos congelados';

  @override
  String get recipeIngQty_local_4_1 => '100 g';

  @override
  String get recipeIng_local_4_2 => 'Leche de coco';

  @override
  String get recipeIngQty_local_4_2 => '80 ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30 g';

  @override
  String get recipeIng_local_4_4 => 'Semillas de lino';

  @override
  String get recipeIngQty_local_4_4 => '1 cdta';

  @override
  String get recipeIng_local_4_5 => 'Kiwi';

  @override
  String get recipeIngQty_local_4_5 => '½ ud';

  @override
  String get recipeStep_local_4_0 =>
      'Tritura el plátano congelado, los frutos rojos y la leche de coco hasta obtener una mezcla espesa y cremosa.';

  @override
  String get recipeStep_local_4_1 => 'Vierte la mezcla en un bol.';

  @override
  String get recipeStep_local_4_2 =>
      'Decora con granola, rodajas de kiwi y semillas de lino.';

  @override
  String get recipeTitle_local_5 => 'Tostada de Aguacate';

  @override
  String get recipeCat_local_5 => 'Desayuno';

  @override
  String get recipeIng_local_5_0 => 'Pan integral';

  @override
  String get recipeIngQty_local_5_0 => '2 rebanadas';

  @override
  String get recipeIng_local_5_1 => 'Aguacate maduro';

  @override
  String get recipeIngQty_local_5_1 => '1 ud';

  @override
  String get recipeIng_local_5_2 => 'Limón';

  @override
  String get recipeIngQty_local_5_2 => 'unas gotas';

  @override
  String get recipeIng_local_5_3 => 'Tomates cherry';

  @override
  String get recipeIngQty_local_5_3 => '4 uds';

  @override
  String get recipeIng_local_5_4 => 'Copos de chile';

  @override
  String get recipeIngQty_local_5_4 => 'opcional';

  @override
  String get recipeIng_local_5_5 => 'Sal marina';

  @override
  String get recipeIngQty_local_5_5 => 'una pizca';

  @override
  String get recipeStep_local_5_0 =>
      'Tuesta las rebanadas de pan integral hasta que estén crujientes.';

  @override
  String get recipeStep_local_5_1 =>
      'Pela el aguacate y aplástalo con un tenedor, añade zumo de limón y sal.';

  @override
  String get recipeStep_local_5_2 => 'Extiende el aguacate sobre las tostadas.';

  @override
  String get recipeStep_local_5_3 =>
      'Decora con los tomates cherry cortados por la mitad y los copos de chile.';

  @override
  String get recipeTitle_local_6 => 'Ensalada Griega';

  @override
  String get recipeCat_local_6 => 'Almuerzo';

  @override
  String get recipeIng_local_6_0 => 'Pepinos';

  @override
  String get recipeIngQty_local_6_0 => '1 ud';

  @override
  String get recipeIng_local_6_1 => 'Tomates';

  @override
  String get recipeIngQty_local_6_1 => '2 uds';

  @override
  String get recipeIng_local_6_2 => 'Pimiento verde';

  @override
  String get recipeIngQty_local_6_2 => '1 ud';

  @override
  String get recipeIng_local_6_3 => 'Cebolla morada';

  @override
  String get recipeIngQty_local_6_3 => '½ ud';

  @override
  String get recipeIng_local_6_4 => 'Aceitunas Kalamata';

  @override
  String get recipeIngQty_local_6_4 => '50 g';

  @override
  String get recipeIng_local_6_5 => 'Queso feta';

  @override
  String get recipeIngQty_local_6_5 => '80 g';

  @override
  String get recipeIng_local_6_6 => 'Aceite de oliva virgen extra';

  @override
  String get recipeIngQty_local_6_6 => '2 cdas';

  @override
  String get recipeIng_local_6_7 => 'Orégano seco';

  @override
  String get recipeIngQty_local_6_7 => '½ cdta';

  @override
  String get recipeStep_local_6_0 =>
      'Corta los pepinos, los tomates y el pimiento en trozos grandes.';

  @override
  String get recipeStep_local_6_1 =>
      'Corta la cebolla morada en medias lunas finas.';

  @override
  String get recipeStep_local_6_2 =>
      'Mezcla las verduras en un bol grande y añade las aceitunas.';

  @override
  String get recipeStep_local_6_3 =>
      'Coloca el queso feta encima (en bloque o desmenuzado).';

  @override
  String get recipeStep_local_6_4 =>
      'Aliña con aceite de oliva y espolvorea con orégano.';

  @override
  String get recipeTitle_local_7 => 'Pasta con Atún';

  @override
  String get recipeCat_local_7 => 'Cena';

  @override
  String get recipeIng_local_7_0 => 'Penne integral';

  @override
  String get recipeIngQty_local_7_0 => '100 g';

  @override
  String get recipeIng_local_7_1 => 'Atún en conserva al natural';

  @override
  String get recipeIngQty_local_7_1 => '1 lata';

  @override
  String get recipeIng_local_7_2 => 'Tomates cherry';

  @override
  String get recipeIngQty_local_7_2 => '8 uds';

  @override
  String get recipeIng_local_7_3 => 'Ajo';

  @override
  String get recipeIngQty_local_7_3 => '2 dientes';

  @override
  String get recipeIng_local_7_4 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_7_4 => '1 cda';

  @override
  String get recipeIng_local_7_5 => 'Albahaca fresca';

  @override
  String get recipeIngQty_local_7_5 => 'unas hojas';

  @override
  String get recipeIng_local_7_6 => 'Parmesano';

  @override
  String get recipeIngQty_local_7_6 => '15 g';

  @override
  String get recipeStep_local_7_0 =>
      'Cocina la pasta según las instrucciones del paquete. Escurre y reserva 50 ml del agua de cocción.';

  @override
  String get recipeStep_local_7_1 =>
      'En una sartén grande, sofríe el ajo en aceite de oliva durante 30 segundos.';

  @override
  String get recipeStep_local_7_2 =>
      'Añade los tomates cherry cortados por la mitad y cocina 3-4 minutos.';

  @override
  String get recipeStep_local_7_3 =>
      'Agrega el atún escurrido y la pasta cocida, más un chorrito del agua de cocción.';

  @override
  String get recipeStep_local_7_4 =>
      'Sirve con parmesano rallado y albahaca fresca por encima.';

  @override
  String get recipeTitle_local_8 => 'Crema de Tomate';

  @override
  String get recipeCat_local_8 => 'Almuerzo';

  @override
  String get recipeIng_local_8_0 => 'Tomates asados en conserva';

  @override
  String get recipeIngQty_local_8_0 => '400 g';

  @override
  String get recipeIng_local_8_1 => 'Cebolla';

  @override
  String get recipeIngQty_local_8_1 => '1 ud';

  @override
  String get recipeIng_local_8_2 => 'Ajo';

  @override
  String get recipeIngQty_local_8_2 => '3 dientes';

  @override
  String get recipeIng_local_8_3 => 'Caldo de verduras';

  @override
  String get recipeIngQty_local_8_3 => '200 ml';

  @override
  String get recipeIng_local_8_4 => 'Nata para cocinar';

  @override
  String get recipeIngQty_local_8_4 => '50 ml';

  @override
  String get recipeIng_local_8_5 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_8_5 => '1 cda';

  @override
  String get recipeIng_local_8_6 => 'Albahaca seca';

  @override
  String get recipeIngQty_local_8_6 => '1 cdta';

  @override
  String get recipeIng_local_8_7 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_8_7 => 'al gusto';

  @override
  String get recipeStep_local_8_0 =>
      'Sofríe la cebolla picada y el ajo en aceite de oliva durante 3-4 minutos.';

  @override
  String get recipeStep_local_8_1 =>
      'Añade los tomates en conserva, el caldo y la albahaca. Cocina a fuego lento 15 minutos.';

  @override
  String get recipeStep_local_8_2 =>
      'Tritura todo con una batidora de mano hasta obtener una textura suave.';

  @override
  String get recipeStep_local_8_3 =>
      'Incorpora la nata y sazona con sal y pimienta.';

  @override
  String get recipeStep_local_8_4 =>
      'Sirve caliente con un chorrito de nata y picatostes.';

  @override
  String get recipeTitle_local_9 => 'Salmón a la Parrilla';

  @override
  String get recipeCat_local_9 => 'Cena';

  @override
  String get recipeIng_local_9_0 => 'Filete de salmón';

  @override
  String get recipeIngQty_local_9_0 => '180 g';

  @override
  String get recipeIng_local_9_1 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_9_1 => '1 cda';

  @override
  String get recipeIng_local_9_2 => 'Limón';

  @override
  String get recipeIngQty_local_9_2 => '1 ud';

  @override
  String get recipeIng_local_9_3 => 'Eneldo fresco';

  @override
  String get recipeIngQty_local_9_3 => '2 cdas';

  @override
  String get recipeIng_local_9_4 => 'Espárragos';

  @override
  String get recipeIngQty_local_9_4 => '100 g';

  @override
  String get recipeIng_local_9_5 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_9_5 => 'al gusto';

  @override
  String get recipeStep_local_9_0 =>
      'Sazona el filete de salmón con sal, pimienta y zumo de limón.';

  @override
  String get recipeStep_local_9_1 =>
      'Precalienta la parrilla a fuego alto. Pincela el salmón con aceite de oliva.';

  @override
  String get recipeStep_local_9_2 =>
      'Asa el salmón con la piel hacia abajo durante 4 minutos, luego dale la vuelta y cocina 3 minutos más.';

  @override
  String get recipeStep_local_9_3 =>
      'Mientras tanto, asa los espárragos pincelados con aceite durante 3-4 minutos.';

  @override
  String get recipeStep_local_9_4 =>
      'Sirve el salmón sobre los espárragos con eneldo fresco y una rodaja de limón.';

  @override
  String get recipeTitle_local_10 => 'Ensalada César';

  @override
  String get recipeCat_local_10 => 'Almuerzo';

  @override
  String get recipeIng_local_10_0 => 'Lechuga romana';

  @override
  String get recipeIngQty_local_10_0 => '1 grande';

  @override
  String get recipeIng_local_10_1 => 'Pechuga de pollo a la plancha';

  @override
  String get recipeIngQty_local_10_1 => '120 g';

  @override
  String get recipeIng_local_10_2 => 'Parmesano';

  @override
  String get recipeIngQty_local_10_2 => '30 g';

  @override
  String get recipeIng_local_10_3 => 'Picatostes';

  @override
  String get recipeIngQty_local_10_3 => '30 g';

  @override
  String get recipeIng_local_10_4 => 'Salsa César';

  @override
  String get recipeIngQty_local_10_4 => '2 cdas';

  @override
  String get recipeIng_local_10_5 => 'Limón';

  @override
  String get recipeIngQty_local_10_5 => 'unas gotas';

  @override
  String get recipeStep_local_10_0 =>
      'Lava y trocea la lechuga romana en trozos grandes.';

  @override
  String get recipeStep_local_10_1 =>
      'Corta la pechuga de pollo cocida en tiras finas.';

  @override
  String get recipeStep_local_10_2 => 'Mezcla la lechuga con la salsa César.';

  @override
  String get recipeStep_local_10_3 =>
      'Decora con el pollo, los picatostes y el parmesano rallado.';

  @override
  String get recipeStep_local_10_4 =>
      'Aliña con unas gotas de zumo de limón y sirve inmediatamente.';

  @override
  String get recipeTitle_local_11 => 'Polenta con Queso';

  @override
  String get recipeCat_local_11 => 'Cena';

  @override
  String get recipeIng_local_11_0 => 'Harina de maíz';

  @override
  String get recipeIngQty_local_11_0 => '100 g';

  @override
  String get recipeIng_local_11_1 => 'Agua';

  @override
  String get recipeIngQty_local_11_1 => '400 ml';

  @override
  String get recipeIng_local_11_2 => 'Queso telemea';

  @override
  String get recipeIngQty_local_11_2 => '80 g';

  @override
  String get recipeIng_local_11_3 => 'Nata agria';

  @override
  String get recipeIngQty_local_11_3 => '50 g';

  @override
  String get recipeIng_local_11_4 => 'Mantequilla';

  @override
  String get recipeIngQty_local_11_4 => '15 g';

  @override
  String get recipeIng_local_11_5 => 'Sal';

  @override
  String get recipeIngQty_local_11_5 => '½ cdta';

  @override
  String get recipeStep_local_11_0 =>
      'Lleva el agua con sal a ebullición en una olla.';

  @override
  String get recipeStep_local_11_1 =>
      'Cuando hierva, añade la harina de maíz gradualmente sin dejar de remover.';

  @override
  String get recipeStep_local_11_2 =>
      'Cocina a fuego lento durante 20 minutos, removiendo de vez en cuando.';

  @override
  String get recipeStep_local_11_3 =>
      'Sirve la polenta caliente con queso telemea desmenuzado, nata agria y un trozo de mantequilla por encima.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Almuerzo';

  @override
  String get recipeIng_local_12_0 => 'Arroz integral';

  @override
  String get recipeIngQty_local_12_0 => '80 g (seco)';

  @override
  String get recipeIng_local_12_1 => 'Garbanzos en conserva';

  @override
  String get recipeIngQty_local_12_1 => '100 g';

  @override
  String get recipeIng_local_12_2 => 'Aguacate';

  @override
  String get recipeIngQty_local_12_2 => '½ ud';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50 g';

  @override
  String get recipeIng_local_12_4 => 'Zanahoria';

  @override
  String get recipeIngQty_local_12_4 => '1 ud';

  @override
  String get recipeIng_local_12_5 => 'Lombarda';

  @override
  String get recipeIngQty_local_12_5 => '50 g';

  @override
  String get recipeIng_local_12_6 => 'Salsa de tahini';

  @override
  String get recipeIngQty_local_12_6 => '2 cdas';

  @override
  String get recipeIng_local_12_7 => 'Semillas de sésamo';

  @override
  String get recipeIngQty_local_12_7 => '1 cdta';

  @override
  String get recipeStep_local_12_0 =>
      'Cocina el arroz integral según las instrucciones del paquete.';

  @override
  String get recipeStep_local_12_1 =>
      'Ralla la zanahoria y corta la lombarda en juliana. Corta el aguacate en láminas.';

  @override
  String get recipeStep_local_12_2 =>
      'Calienta los garbanzos en una sartén con una pizca de pimentón y sal durante 3 minutos.';

  @override
  String get recipeStep_local_12_3 =>
      'Dispón todo en un bol: arroz, garbanzos, aguacate, edamame, zanahoria, lombarda.';

  @override
  String get recipeStep_local_12_4 =>
      'Aliña con salsa de tahini y espolvorea con semillas de sésamo.';

  @override
  String get recipeTitle_local_13 => 'Tortitas Proteicas';

  @override
  String get recipeCat_local_13 => 'Desayuno';

  @override
  String get recipeIng_local_13_0 => 'Plátano maduro';

  @override
  String get recipeIngQty_local_13_0 => '1 ud';

  @override
  String get recipeIng_local_13_1 => 'Huevos';

  @override
  String get recipeIngQty_local_13_1 => '2 uds';

  @override
  String get recipeIng_local_13_2 => 'Proteína whey de vainilla';

  @override
  String get recipeIngQty_local_13_2 => '30 g';

  @override
  String get recipeIng_local_13_3 => 'Copos de avena';

  @override
  String get recipeIngQty_local_13_3 => '30 g';

  @override
  String get recipeIng_local_13_4 => 'Bicarbonato de sodio';

  @override
  String get recipeIngQty_local_13_4 => 'una pizca';

  @override
  String get recipeIng_local_13_5 => 'Frutos rojos variados';

  @override
  String get recipeIngQty_local_13_5 => 'para topping';

  @override
  String get recipeIng_local_13_6 => 'Sirope de arce';

  @override
  String get recipeIngQty_local_13_6 => '1 cdta';

  @override
  String get recipeStep_local_13_0 =>
      'Tritura el plátano, los huevos, la proteína en polvo, los copos de avena y el bicarbonato hasta obtener una masa homogénea.';

  @override
  String get recipeStep_local_13_1 =>
      'Calienta una sartén antiadherente a fuego medio-bajo.';

  @override
  String get recipeStep_local_13_2 =>
      'Vierte unas 2 cucharadas de masa por cada tortita.';

  @override
  String get recipeStep_local_13_3 =>
      'Cocina 2 minutos por un lado (hasta que se formen burbujas), luego dale la vuelta 1 minuto.';

  @override
  String get recipeStep_local_13_4 =>
      'Sirve apiladas con frutos rojos y un chorrito de sirope de arce.';

  @override
  String get recipeTitle_local_14 => 'Wrap de Pollo';

  @override
  String get recipeCat_local_14 => 'Almuerzo';

  @override
  String get recipeIng_local_14_0 => 'Tortilla integral';

  @override
  String get recipeIngQty_local_14_0 => '1 grande';

  @override
  String get recipeIng_local_14_1 => 'Pechuga de pollo cocida';

  @override
  String get recipeIngQty_local_14_1 => '120 g';

  @override
  String get recipeIng_local_14_2 => 'Lechuga iceberg';

  @override
  String get recipeIngQty_local_14_2 => '2 hojas';

  @override
  String get recipeIng_local_14_3 => 'Tomates';

  @override
  String get recipeIngQty_local_14_3 => '½ ud';

  @override
  String get recipeIng_local_14_4 => 'Yogur griego';

  @override
  String get recipeIngQty_local_14_4 => '2 cdas';

  @override
  String get recipeIng_local_14_5 => 'Mostaza Dijon';

  @override
  String get recipeIngQty_local_14_5 => '1 cdta';

  @override
  String get recipeIng_local_14_6 => 'Granos de maíz dulce';

  @override
  String get recipeIngQty_local_14_6 => '30 g';

  @override
  String get recipeStep_local_14_0 =>
      'Mezcla el yogur con la mostaza para preparar el aliño.';

  @override
  String get recipeStep_local_14_1 => 'Extiende el aliño sobre la tortilla.';

  @override
  String get recipeStep_local_14_2 =>
      'Añade la lechuga troceada, el pollo en rodajas, los tomates en rodajas y el maíz.';

  @override
  String get recipeStep_local_14_3 =>
      'Enrolla la tortilla apretando bien, doblando primero los extremos.';

  @override
  String get recipeStep_local_14_4 => 'Corta en diagonal por la mitad y sirve.';

  @override
  String get recipeTitle_local_15 => 'Bowl de Quinoa';

  @override
  String get recipeCat_local_15 => 'Cena';

  @override
  String get recipeIng_local_15_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_15_0 => '80 g (seca)';

  @override
  String get recipeIng_local_15_1 => 'Boniato';

  @override
  String get recipeIngQty_local_15_1 => '1 mediano';

  @override
  String get recipeIng_local_15_2 => 'Espinacas frescas';

  @override
  String get recipeIngQty_local_15_2 => '50 g';

  @override
  String get recipeIng_local_15_3 => 'Garbanzos en conserva';

  @override
  String get recipeIngQty_local_15_3 => '80 g';

  @override
  String get recipeIng_local_15_4 => 'Tomates secos';

  @override
  String get recipeIngQty_local_15_4 => '30 g';

  @override
  String get recipeIng_local_15_5 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_15_5 => '1 cda';

  @override
  String get recipeIng_local_15_6 => 'Limón';

  @override
  String get recipeIngQty_local_15_6 => '½ ud';

  @override
  String get recipeIng_local_15_7 => 'Semillas de calabaza';

  @override
  String get recipeIngQty_local_15_7 => '1 cda';

  @override
  String get recipeStep_local_15_0 =>
      'Cocina la quinoa según las instrucciones del paquete (normalmente 15 minutos con el doble de agua).';

  @override
  String get recipeStep_local_15_1 =>
      'Corta el boniato en dados y ásalo a 200 °C durante 15 minutos con un poco de aceite.';

  @override
  String get recipeStep_local_15_2 =>
      'Calienta los garbanzos en una sartén con una pizca de pimentón.';

  @override
  String get recipeStep_local_15_3 =>
      'Dispón en un bol: quinoa, boniato, espinacas, garbanzos, tomates secos.';

  @override
  String get recipeStep_local_15_4 =>
      'Aliña con aceite de oliva y zumo de limón, espolvorea con semillas de calabaza.';

  @override
  String get profileBmi => 'IMC';

  @override
  String get profileBmiSubtitle => 'Índice de masa corporal';

  @override
  String get profileBmiUnderweight => 'Bajo peso';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Sobrepeso';

  @override
  String get profileBmiObese => 'Obeso';

  @override
  String get homeLongevityScore => 'Puntuación de longevidad';

  @override
  String homeBiologicalAge(int age) {
    return 'Tu cuerpo tiene $age años';
  }

  @override
  String get homeLongevityMotivationHigh => 'Excelente! Sigue así!';

  @override
  String get homeLongevityMotivationMedium => 'Buen progreso, sigue adelante!';

  @override
  String get homeLongevityMotivationLow => 'Cada paso cuenta!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Estás añadiendo $years años a tu vida';
  }

  @override
  String homeStreakDays(int count) {
    return '$count días';
  }

  @override
  String get profileBadge200Meals => '200 comidas';

  @override
  String get profileBadge365Days => '365 días';

  @override
  String get profileBadgeHealthyBmi => 'IMC saludable';

  @override
  String get wellnessAiGuidance => 'Consejos personalizados';

  @override
  String get aiGuidanceLowCalories =>
      'No has comido suficiente hoy. No olvides alimentar tu cuerpo!';

  @override
  String get aiGuidanceHighCalories =>
      'Te pasaste un poco del objetivo. Mañana es un nuevo día!';

  @override
  String get aiGuidanceGoodCalories =>
      'Excelente! Vas bien con las calorías hoy.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count días consecutivos! Tus hábitos construyen longevidad.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Todos los ejercicios completados! Tu puntuación de longevidad está subiendo.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Aún tienes ejercicios por hacer hoy. Cada movimiento cuenta!';

  @override
  String get aiGuidanceHydration =>
      'No olvides el agua! La hidratación es la clave de la energía.';

  @override
  String get aiGuidanceWalk =>
      'Una caminata de 15 min después de comer reduce el azúcar en sangre un 30%.';

  @override
  String get authEmailLabel => 'Correo';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get languageSelectionSubtitle =>
      'Puedes cambiarlo más tarde en ajustes';

  @override
  String get offlineBanner => 'Sin conexión a internet';

  @override
  String get onboardingDietaryTitle => '¿Preferencias alimentarias?';

  @override
  String get onboardingDietarySubtitle =>
      'Adaptaremos recetas y consejos para ti';

  @override
  String get onboardingDietaryNone => 'Sin restricciones';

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
  String get onboardingWaterTitle => 'Meta diaria de agua';

  @override
  String get onboardingWaterSubtitle => '¿Cuántos vasos de agua al día?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count vasos';
  }

  @override
  String get onboardingMealsTitle => 'Comidas por día';

  @override
  String get onboardingMealsSubtitle => '¿Cuántas comidas haces normalmente?';

  @override
  String onboardingMealsCount(int count) {
    return '$count comidas';
  }

  @override
  String get onboardingNotifTitle => 'Mantén el rumbo';

  @override
  String get onboardingNotifSubtitle =>
      'Recibe recordatorios suaves para comidas, agua y ejercicios';

  @override
  String get onboardingNotifEnable => 'Activar notificaciones';

  @override
  String get onboardingNotifSkip => 'Quizás más tarde';

  @override
  String get recipeTitle_local_16 => 'Sarmale (Rollitos de Repollo Rellenos)';

  @override
  String get recipeCat_local_16 => 'Cena';

  @override
  String get recipeIng_local_16_0 => 'Hojas de repollo en salmuera';

  @override
  String get recipeIngQty_local_16_0 => '8 uds';

  @override
  String get recipeIng_local_16_1 => 'Carne picada mixta';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Arroz';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Cebolla';

  @override
  String get recipeIngQty_local_16_3 => '1 ud';

  @override
  String get recipeIng_local_16_4 => 'Concentrado de tomate';

  @override
  String get recipeIngQty_local_16_4 => '2 cdas';

  @override
  String get recipeIng_local_16_5 => 'Nata agria';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_16_6 => 'al gusto';

  @override
  String get recipeStep_local_16_0 =>
      'Prepara el relleno mezclando la carne picada con el arroz cocido, la cebolla finamente picada, sal y pimienta.';

  @override
  String get recipeStep_local_16_1 =>
      'Coloca una cucharada de relleno en cada hoja de repollo y enrolla firmemente, doblando los extremos.';

  @override
  String get recipeStep_local_16_2 =>
      'Coloca los rollitos en capas en una olla pesada, añadiendo el concentrado de tomate diluido en agua entre las capas.';

  @override
  String get recipeStep_local_16_3 =>
      'Tapa y cocina a fuego lento durante 2 horas, revisando el nivel de líquido periódicamente.';

  @override
  String get recipeStep_local_16_4 =>
      'Sirve caliente con nata agria por encima.';

  @override
  String get recipeTitle_local_17 => 'Ciorba de Burta (Sopa de Callos)';

  @override
  String get recipeCat_local_17 => 'Almuerzo';

  @override
  String get recipeIng_local_17_0 => 'Callos de ternera';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Cebolla';

  @override
  String get recipeIngQty_local_17_1 => '1 ud';

  @override
  String get recipeIng_local_17_2 => 'Zanahoria';

  @override
  String get recipeIngQty_local_17_2 => '1 ud';

  @override
  String get recipeIng_local_17_3 => 'Ajo';

  @override
  String get recipeIngQty_local_17_3 => '4 dientes';

  @override
  String get recipeIng_local_17_4 => 'Nata agria';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Yemas de huevo';

  @override
  String get recipeIngQty_local_17_5 => '2 uds';

  @override
  String get recipeIng_local_17_6 => 'Vinagre';

  @override
  String get recipeIngQty_local_17_6 => '2 cdas';

  @override
  String get recipeIng_local_17_7 => 'Guindillas';

  @override
  String get recipeIngQty_local_17_7 => 'al gusto';

  @override
  String get recipeStep_local_17_0 =>
      'Hierve los callos limpios en agua con sal durante 2-3 horas hasta que estén tiernos.';

  @override
  String get recipeStep_local_17_1 =>
      'Corta los callos cocidos en tiras finas.';

  @override
  String get recipeStep_local_17_2 =>
      'Sofríe la cebolla picada y la zanahoria rallada, añádelas al caldo de callos.';

  @override
  String get recipeStep_local_17_3 =>
      'Cocina a fuego lento 15 minutos y luego añade las tiras de callos.';

  @override
  String get recipeStep_local_17_4 =>
      'Mezcla las yemas de huevo con la nata agria y el vinagre, templa con caldo caliente y luego incorpora a la sopa.';

  @override
  String get recipeStep_local_17_5 =>
      'Sirve caliente con guindillas y vinagre extra aparte.';

  @override
  String get recipeTitle_local_18 => 'Ardei Umpluti (Pimientos Rellenos)';

  @override
  String get recipeCat_local_18 => 'Cena';

  @override
  String get recipeIng_local_18_0 => 'Pimientos';

  @override
  String get recipeIngQty_local_18_0 => '4 uds';

  @override
  String get recipeIng_local_18_1 =>
      'Mezcla de carne picada de cerdo y ternera';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Arroz';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Cebolla';

  @override
  String get recipeIngQty_local_18_3 => '1 ud';

  @override
  String get recipeIng_local_18_4 => 'Tomate en conserva';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Nata agria';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Perejil fresco';

  @override
  String get recipeIngQty_local_18_6 => 'un puñado';

  @override
  String get recipeStep_local_18_0 =>
      'Vacía los pimientos quitando las semillas y las membranas.';

  @override
  String get recipeStep_local_18_1 =>
      'Mezcla la carne picada con el arroz cocido, la cebolla picada, el perejil picado, sal y pimienta.';

  @override
  String get recipeStep_local_18_2 =>
      'Rellena cada pimiento con la mezcla y colócalos de pie en una olla.';

  @override
  String get recipeStep_local_18_3 =>
      'Vierte el tomate en conserva sobre los pimientos, añade agua hasta la mitad y cocina a fuego lento durante 45 minutos.';

  @override
  String get recipeStep_local_18_4 => 'Sirve con nata agria por encima.';

  @override
  String get recipeTitle_local_19 => 'Bolitas Energéticas';

  @override
  String get recipeCat_local_19 => 'Merienda';

  @override
  String get recipeIng_local_19_0 => 'Copos de avena';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Mantequilla de cacahuete';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Miel';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Pepitas de chocolate negro';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Semillas de chía';

  @override
  String get recipeIngQty_local_19_4 => '1 cda';

  @override
  String get recipeIng_local_19_5 => 'Coco rallado';

  @override
  String get recipeIngQty_local_19_5 => 'para rebozar';

  @override
  String get recipeStep_local_19_0 =>
      'Mezcla los copos de avena, la mantequilla de cacahuete, la miel, las pepitas de chocolate y las semillas de chía en un bol.';

  @override
  String get recipeStep_local_19_1 =>
      'Refrigera la mezcla durante 15 minutos hasta que esté firme.';

  @override
  String get recipeStep_local_19_2 =>
      'Forma bolitas del tamaño de un bocado con las manos húmedas.';

  @override
  String get recipeStep_local_19_3 =>
      'Reboza cada bolita en coco rallado y refrigera al menos 30 minutos.';

  @override
  String get recipeTitle_local_20 => 'Bowl de Salmón Teriyaki';

  @override
  String get recipeCat_local_20 => 'Cena';

  @override
  String get recipeIng_local_20_0 => 'Filete de salmón';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Salsa de soja';

  @override
  String get recipeIngQty_local_20_1 => '2 cdas';

  @override
  String get recipeIng_local_20_2 => 'Miel';

  @override
  String get recipeIngQty_local_20_2 => '1 cda';

  @override
  String get recipeIng_local_20_3 => 'Aceite de sésamo';

  @override
  String get recipeIngQty_local_20_3 => '1 cdta';

  @override
  String get recipeIng_local_20_4 => 'Brócoli al vapor';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Arroz jazmín';

  @override
  String get recipeIngQty_local_20_5 => '100 g (seco)';

  @override
  String get recipeIng_local_20_6 => 'Semillas de sésamo';

  @override
  String get recipeIngQty_local_20_6 => '1 cdta';

  @override
  String get recipeStep_local_20_0 =>
      'Mezcla la salsa de soja, la miel y el aceite de sésamo para preparar la salsa teriyaki.';

  @override
  String get recipeStep_local_20_1 =>
      'Marina el salmón en la mitad de la salsa durante 10 minutos.';

  @override
  String get recipeStep_local_20_2 =>
      'Cocina el arroz según las instrucciones y cocina el brócoli al vapor.';

  @override
  String get recipeStep_local_20_3 =>
      'Cocina el salmón a la plancha 3-4 minutos por cada lado, pincelando con el resto de la salsa.';

  @override
  String get recipeStep_local_20_4 =>
      'Sirve en un bol con el arroz y el brócoli, espolvoreado con semillas de sésamo.';

  @override
  String get recipeTitle_local_21 => 'Gazpacho';

  @override
  String get recipeCat_local_21 => 'Almuerzo';

  @override
  String get recipeIng_local_21_0 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Pepino';

  @override
  String get recipeIngQty_local_21_1 => '1 ud';

  @override
  String get recipeIng_local_21_2 => 'Pimiento rojo';

  @override
  String get recipeIngQty_local_21_2 => '1 ud';

  @override
  String get recipeIng_local_21_3 => 'Ajo';

  @override
  String get recipeIngQty_local_21_3 => '1 diente';

  @override
  String get recipeIng_local_21_4 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_21_4 => '2 cdas';

  @override
  String get recipeIng_local_21_5 => 'Vinagre de Jerez';

  @override
  String get recipeIngQty_local_21_5 => '1 cda';

  @override
  String get recipeStep_local_21_0 =>
      'Corta los tomates, el pepino y el pimiento en trozos grandes.';

  @override
  String get recipeStep_local_21_1 =>
      'Tritura todas las verduras con el ajo, el aceite de oliva y el vinagre hasta obtener una textura suave.';

  @override
  String get recipeStep_local_21_2 =>
      'Sazona con sal y pimienta, refrigera durante al menos 1 hora.';

  @override
  String get recipeStep_local_21_3 =>
      'Sirve frío con un chorrito de aceite de oliva y dados de pepino por encima.';

  @override
  String get recipeTitle_local_22 => 'Salteado de Pavo';

  @override
  String get recipeCat_local_22 => 'Cena';

  @override
  String get recipeIng_local_22_0 => 'Pechuga de pavo';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Pimientos variados';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Ramilletes de brócoli';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Salsa de soja';

  @override
  String get recipeIngQty_local_22_3 => '2 cdas';

  @override
  String get recipeIng_local_22_4 => 'Jengibre';

  @override
  String get recipeIngQty_local_22_4 => '1 cdta rallado';

  @override
  String get recipeIng_local_22_5 => 'Ajo';

  @override
  String get recipeIngQty_local_22_5 => '2 dientes';

  @override
  String get recipeIng_local_22_6 => 'Arroz integral';

  @override
  String get recipeIngQty_local_22_6 => '100 g (seco)';

  @override
  String get recipeStep_local_22_0 =>
      'Cocina el arroz integral según las instrucciones del paquete.';

  @override
  String get recipeStep_local_22_1 =>
      'Corta el pavo en tiras y saltéalo en un wok caliente durante 3-4 minutos.';

  @override
  String get recipeStep_local_22_2 =>
      'Añade los pimientos en tiras, el brócoli, el ajo picado y el jengibre rallado, cocina 4 minutos.';

  @override
  String get recipeStep_local_22_3 =>
      'Vierte la salsa de soja y mezcla bien para cubrir uniformemente.';

  @override
  String get recipeStep_local_22_4 =>
      'Sirve el salteado sobre el arroz integral.';

  @override
  String get recipeTitle_local_23 => 'Tortilla de Claras';

  @override
  String get recipeCat_local_23 => 'Desayuno';

  @override
  String get recipeIng_local_23_0 => 'Claras de huevo';

  @override
  String get recipeIngQty_local_23_0 => '5 uds';

  @override
  String get recipeIng_local_23_1 => 'Espinacas frescas';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Champiñones';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Queso bajo en grasa';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Tomates cherry';

  @override
  String get recipeIngQty_local_23_4 => '4 uds';

  @override
  String get recipeIng_local_23_5 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_23_5 => 'al gusto';

  @override
  String get recipeStep_local_23_0 =>
      'Bate las claras con sal y pimienta hasta que estén ligeramente espumosas.';

  @override
  String get recipeStep_local_23_1 =>
      'Saltea los champiñones laminados y las espinacas en una sartén antiadherente durante 2 minutos.';

  @override
  String get recipeStep_local_23_2 =>
      'Vierte las claras y cocina a fuego medio-bajo hasta que estén casi cuajadas.';

  @override
  String get recipeStep_local_23_3 =>
      'Añade los tomates cortados por la mitad y el queso, dobla y sirve inmediatamente.';

  @override
  String get recipeTitle_local_24 => 'Chuletas de Cordero con Hierbas';

  @override
  String get recipeCat_local_24 => 'Cena';

  @override
  String get recipeIng_local_24_0 => 'Chuletas de cordero';

  @override
  String get recipeIngQty_local_24_0 => '4 uds';

  @override
  String get recipeIng_local_24_1 => 'Romero fresco';

  @override
  String get recipeIngQty_local_24_1 => '2 ramitas';

  @override
  String get recipeIng_local_24_2 => 'Tomillo fresco';

  @override
  String get recipeIngQty_local_24_2 => '2 ramitas';

  @override
  String get recipeIng_local_24_3 => 'Ajo';

  @override
  String get recipeIngQty_local_24_3 => '3 dientes';

  @override
  String get recipeIng_local_24_4 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_24_4 => '2 cdas';

  @override
  String get recipeIng_local_24_5 => 'Limón';

  @override
  String get recipeIngQty_local_24_5 => '1 ud';

  @override
  String get recipeIng_local_24_6 => 'Boniato';

  @override
  String get recipeIngQty_local_24_6 => '1 mediano';

  @override
  String get recipeIng_local_24_7 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_24_7 => 'al gusto';

  @override
  String get recipeStep_local_24_0 =>
      'Frota las chuletas de cordero con aceite de oliva, ajo picado, romero y tomillo picados, sal y pimienta.';

  @override
  String get recipeStep_local_24_1 =>
      'Deja marinar a temperatura ambiente durante 20 minutos.';

  @override
  String get recipeStep_local_24_2 =>
      'Mientras tanto, corta el boniato en dados y ásalo a 200 °C durante 20 minutos.';

  @override
  String get recipeStep_local_24_3 =>
      'Calienta una sartén de hierro fundido a fuego alto. Sella las chuletas 3 minutos por cada lado para un punto medio-poco hecho.';

  @override
  String get recipeStep_local_24_4 =>
      'Deja reposar la carne 5 minutos antes de servir.';

  @override
  String get recipeStep_local_24_5 =>
      'Emplata con el boniato asado y un chorrito de limón.';

  @override
  String get recipeTitle_local_25 => 'Batido de Plátano y Avena';

  @override
  String get recipeCat_local_25 => 'Desayuno';

  @override
  String get recipeIng_local_25_0 => 'Plátano maduro';

  @override
  String get recipeIngQty_local_25_0 => '1 ud';

  @override
  String get recipeIng_local_25_1 => 'Copos de avena';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Leche';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Canela';

  @override
  String get recipeIngQty_local_25_3 => '½ cdta';

  @override
  String get recipeIng_local_25_4 => 'Miel';

  @override
  String get recipeIngQty_local_25_4 => '1 cdta';

  @override
  String get recipeIng_local_25_5 => 'Cubitos de hielo';

  @override
  String get recipeIngQty_local_25_5 => '4 uds';

  @override
  String get recipeStep_local_25_0 =>
      'Añade el plátano, los copos de avena, la leche, la canela y la miel a una batidora.';

  @override
  String get recipeStep_local_25_1 =>
      'Añade los cubitos de hielo y bate a máxima potencia durante 45 segundos hasta obtener una textura suave.';

  @override
  String get recipeStep_local_25_2 => 'Vierte en un vaso alto.';

  @override
  String get recipeStep_local_25_3 =>
      'Espolvorea con un poco de canela y sirve inmediatamente.';

  @override
  String get recipeTitle_local_26 => 'Musaca (Musaka Rumana)';

  @override
  String get recipeCat_local_26 => 'Cena';

  @override
  String get recipeIng_local_26_0 => 'Patatas';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Carne picada de ternera';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Cebolla';

  @override
  String get recipeIngQty_local_26_2 => '1 ud';

  @override
  String get recipeIng_local_26_3 => 'Huevos';

  @override
  String get recipeIngQty_local_26_3 => '3 uds';

  @override
  String get recipeIng_local_26_4 => 'Nata agria';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Tomate en conserva';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Mantequilla';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Eneldo fresco';

  @override
  String get recipeIngQty_local_26_7 => 'un puñado';

  @override
  String get recipeStep_local_26_0 =>
      'Pela y corta las patatas en rodajas finas, precuécelas 5 minutos.';

  @override
  String get recipeStep_local_26_1 =>
      'Dora la carne picada con la cebolla picada, añade el tomate en conserva, sazona y cocina a fuego lento 10 minutos.';

  @override
  String get recipeStep_local_26_2 =>
      'Engrasa una fuente de horno con mantequilla, alterna capas de patatas y salsa de carne.';

  @override
  String get recipeStep_local_26_3 =>
      'Bate los huevos con la nata agria y vierte sobre la última capa.';

  @override
  String get recipeStep_local_26_4 =>
      'Hornea a 180 °C durante 35-40 minutos hasta que esté dorado por encima.';

  @override
  String get recipeStep_local_26_5 =>
      'Deja reposar 5 minutos, decora con eneldo fresco y sirve.';

  @override
  String get recipeTitle_local_27 => 'Bowl de Yogur Griego';

  @override
  String get recipeCat_local_27 => 'Desayuno';

  @override
  String get recipeIng_local_27_0 => 'Yogur griego';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Miel';

  @override
  String get recipeIngQty_local_27_1 => '1 cda';

  @override
  String get recipeIng_local_27_2 => 'Nueces';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Frutos rojos frescos';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Vierte el yogur en un bol.';

  @override
  String get recipeStep_local_27_1 =>
      'Decora con granola, nueces y frutos rojos frescos.';

  @override
  String get recipeStep_local_27_2 => 'Aliña con miel y sirve inmediatamente.';

  @override
  String get recipeTitle_local_28 => 'Bowl de Pollo Tikka';

  @override
  String get recipeCat_local_28 => 'Almuerzo';

  @override
  String get recipeIng_local_28_0 => 'Muslo de pollo';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Marinada de yogur griego';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Mezcla de especias tikka';

  @override
  String get recipeIngQty_local_28_2 => '1 cda';

  @override
  String get recipeIng_local_28_3 => 'Arroz basmati';

  @override
  String get recipeIngQty_local_28_3 => '100 g (seco)';

  @override
  String get recipeIng_local_28_4 => 'Pepino';

  @override
  String get recipeIngQty_local_28_4 => '½ ud';

  @override
  String get recipeIng_local_28_5 => 'Cebolla morada';

  @override
  String get recipeIngQty_local_28_5 => '¼ ud';

  @override
  String get recipeIng_local_28_6 => 'Cilantro fresco';

  @override
  String get recipeIngQty_local_28_6 => 'un puñado';

  @override
  String get recipeStep_local_28_0 =>
      'Marina el pollo cortado en dados en el yogur y las especias tikka durante al menos 30 minutos.';

  @override
  String get recipeStep_local_28_1 =>
      'Cocina el arroz basmati según las instrucciones del paquete.';

  @override
  String get recipeStep_local_28_2 =>
      'Asa a la parrilla o saltea el pollo marinado durante 6-8 minutos hasta que esté bien dorado.';

  @override
  String get recipeStep_local_28_3 =>
      'Corta el pepino y la cebolla morada en dados para una ensalada rápida.';

  @override
  String get recipeStep_local_28_4 =>
      'Monta el bol con el arroz, el pollo, la ensalada y el cilantro fresco.';

  @override
  String get recipeTitle_local_29 => 'Tostada Caprese';

  @override
  String get recipeCat_local_29 => 'Desayuno';

  @override
  String get recipeIng_local_29_0 => 'Pan de masa madre';

  @override
  String get recipeIngQty_local_29_0 => '2 rebanadas';

  @override
  String get recipeIng_local_29_1 => 'Mozzarella fresca';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_29_2 => '1 grande';

  @override
  String get recipeIng_local_29_3 => 'Albahaca fresca';

  @override
  String get recipeIngQty_local_29_3 => '4 hojas';

  @override
  String get recipeIng_local_29_4 => 'Crema de balsámico';

  @override
  String get recipeIngQty_local_29_4 => '1 cda';

  @override
  String get recipeIng_local_29_5 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_29_5 => '1 cdta';

  @override
  String get recipeStep_local_29_0 =>
      'Tuesta el pan de masa madre hasta que esté dorado y crujiente.';

  @override
  String get recipeStep_local_29_1 =>
      'Corta la mozzarella y los tomates en rodajas uniformes.';

  @override
  String get recipeStep_local_29_2 =>
      'Coloca el tomate y la mozzarella sobre las tostadas, añade las hojas de albahaca.';

  @override
  String get recipeStep_local_29_3 =>
      'Aliña con crema de balsámico y aceite de oliva, sazona con sal.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Guiso de Cerdo Rumano)';

  @override
  String get recipeCat_local_30 => 'Cena';

  @override
  String get recipeIng_local_30_0 => 'Paleta de cerdo';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Salchicha ahumada';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Salsa de tomate';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Pimiento rojo';

  @override
  String get recipeIngQty_local_30_3 => '1 ud';

  @override
  String get recipeIng_local_30_4 => 'Ajo';

  @override
  String get recipeIngQty_local_30_4 => '4 dientes';

  @override
  String get recipeIng_local_30_5 => 'Pimentón';

  @override
  String get recipeIngQty_local_30_5 => '1 cda';

  @override
  String get recipeIng_local_30_6 => 'Huevos';

  @override
  String get recipeIngQty_local_30_6 => '2 uds';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'para servir';

  @override
  String get recipeStep_local_30_0 =>
      'Corta el cerdo en dados y dóralos en una olla pesada a fuego alto.';

  @override
  String get recipeStep_local_30_1 =>
      'Añade la salchicha en rodajas, el pimiento picado y el ajo picado, cocina 5 minutos.';

  @override
  String get recipeStep_local_30_2 =>
      'Incorpora la salsa de tomate y el pimentón, añade agua hasta cubrir y cocina a fuego lento 30 minutos.';

  @override
  String get recipeStep_local_30_3 =>
      'En los últimos 5 minutos, fríe los huevos a la plancha en una sartén aparte.';

  @override
  String get recipeStep_local_30_4 =>
      'Sirve el guiso sobre la polenta, coronado con los huevos fritos.';

  @override
  String get recipeTitle_local_31 => 'Smoothie Bowl de Frutos Rojos';

  @override
  String get recipeCat_local_31 => 'Desayuno';

  @override
  String get recipeIng_local_31_0 => 'Frutos rojos congelados';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Plátano congelado';

  @override
  String get recipeIngQty_local_31_1 => '1 ud.';

  @override
  String get recipeIng_local_31_2 => 'Leche de almendras';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Semillas de chía';

  @override
  String get recipeIngQty_local_31_4 => '1 cdta.';

  @override
  String get recipeIng_local_31_5 => 'Miel';

  @override
  String get recipeIngQty_local_31_5 => '1 cdta.';

  @override
  String get recipeStep_local_31_0 =>
      'Tritura los frutos rojos, el plátano y la leche de almendras hasta obtener una crema espesa.';

  @override
  String get recipeStep_local_31_1 => 'Vierte la mezcla en un bol amplio.';

  @override
  String get recipeStep_local_31_2 =>
      'Decora con granola, semillas de chía y un hilo de miel.';

  @override
  String get recipeStep_local_31_3 =>
      'Sirve inmediatamente para mantener la textura cremosa.';

  @override
  String get recipeTitle_local_32 => 'Crema de Calabaza';

  @override
  String get recipeCat_local_32 => 'Almuerzo';

  @override
  String get recipeIng_local_32_0 => 'Calabaza';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Cebolla';

  @override
  String get recipeIngQty_local_32_1 => '1 ud.';

  @override
  String get recipeIng_local_32_2 => 'Ajo';

  @override
  String get recipeIngQty_local_32_2 => '2 dientes';

  @override
  String get recipeIng_local_32_3 => 'Caldo de verduras';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Nata para cocinar';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_32_5 => '1 cda.';

  @override
  String get recipeIng_local_32_6 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_32_6 => 'al gusto';

  @override
  String get recipeStep_local_32_0 =>
      'Pela y corta la calabaza en cubos. Pica la cebolla y el ajo.';

  @override
  String get recipeStep_local_32_1 =>
      'Sofríe la cebolla y el ajo en aceite de oliva 3 minutos.';

  @override
  String get recipeStep_local_32_2 =>
      'Añade la calabaza y el caldo, cocina 20 minutos.';

  @override
  String get recipeStep_local_32_3 => 'Tritura todo, añade la nata y sazona.';

  @override
  String get recipeStep_local_32_4 =>
      'Sirve caliente con pipas de calabaza tostadas.';

  @override
  String get recipeTitle_local_33 => 'Bowl de Quinoa y Aguacate';

  @override
  String get recipeCat_local_33 => 'Almuerzo';

  @override
  String get recipeIng_local_33_0 => 'Quinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (seco)';

  @override
  String get recipeIng_local_33_1 => 'Aguacate';

  @override
  String get recipeIngQty_local_33_1 => '1 ud.';

  @override
  String get recipeIng_local_33_2 => 'Tomates cherry';

  @override
  String get recipeIngQty_local_33_2 => '8 uds.';

  @override
  String get recipeIng_local_33_3 => 'Maíz en lata';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Frijoles negros en lata';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Lima';

  @override
  String get recipeIngQty_local_33_5 => '½ ud.';

  @override
  String get recipeIng_local_33_6 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_33_6 => '1 cda.';

  @override
  String get recipeStep_local_33_0 =>
      'Cocina la quinoa según las instrucciones y déjala enfriar.';

  @override
  String get recipeStep_local_33_1 =>
      'Corta el aguacate en láminas y los tomates cherry por la mitad.';

  @override
  String get recipeStep_local_33_2 =>
      'Monta el bol: quinoa, aguacate, tomates, maíz y frijoles.';

  @override
  String get recipeStep_local_33_3 =>
      'Aliña con zumo de lima y aceite de oliva al gusto.';

  @override
  String get recipeTitle_local_34 => 'Tortitas Proteicas de Plátano';

  @override
  String get recipeCat_local_34 => 'Desayuno';

  @override
  String get recipeIng_local_34_0 => 'Plátano maduro';

  @override
  String get recipeIngQty_local_34_0 => '1 grande';

  @override
  String get recipeIng_local_34_1 => 'Huevos';

  @override
  String get recipeIngQty_local_34_1 => '2 uds.';

  @override
  String get recipeIng_local_34_2 => 'Copos de avena';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Proteína whey';

  @override
  String get recipeIngQty_local_34_3 => '1 medida (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Canela';

  @override
  String get recipeIngQty_local_34_4 => '½ cdta.';

  @override
  String get recipeIng_local_34_5 => 'Aceite de coco';

  @override
  String get recipeIngQty_local_34_5 => 'para la sartén';

  @override
  String get recipeStep_local_34_0 =>
      'Machaca el plátano y mezcla con huevos, avena, proteína y canela.';

  @override
  String get recipeStep_local_34_1 =>
      'Calienta una sartén antiadherente con aceite de coco a fuego medio.';

  @override
  String get recipeStep_local_34_2 =>
      'Vierte 2-3 cucharadas de masa y cocina 2 minutos por lado.';

  @override
  String get recipeStep_local_34_3 =>
      'Sirve con fruta fresca y un hilo de miel o sirope de arce.';

  @override
  String get recipeTitle_local_35 => 'Wrap de Hummus y Verduras';

  @override
  String get recipeCat_local_35 => 'Almuerzo';

  @override
  String get recipeIng_local_35_0 => 'Tortilla integral';

  @override
  String get recipeIngQty_local_35_0 => '1 grande';

  @override
  String get recipeIng_local_35_1 => 'Hummus';

  @override
  String get recipeIngQty_local_35_1 => '3 cdas.';

  @override
  String get recipeIng_local_35_2 => 'Pepino';

  @override
  String get recipeIngQty_local_35_2 => '½ ud.';

  @override
  String get recipeIng_local_35_3 => 'Zanahoria';

  @override
  String get recipeIngQty_local_35_3 => '1 ud.';

  @override
  String get recipeIng_local_35_4 => 'Lechuga';

  @override
  String get recipeIngQty_local_35_4 => 'unas hojas';

  @override
  String get recipeIng_local_35_5 => 'Tomates secos';

  @override
  String get recipeIngQty_local_35_5 => '3 uds.';

  @override
  String get recipeStep_local_35_0 => 'Extiende el hummus sobre la tortilla.';

  @override
  String get recipeStep_local_35_1 =>
      'Ralla la zanahoria, corta el pepino en bastones y pica los tomates.';

  @override
  String get recipeStep_local_35_2 =>
      'Coloca las verduras y la lechuga sobre la tortilla.';

  @override
  String get recipeStep_local_35_3 =>
      'Enrolla firmemente, corta en diagonal y sirve.';

  @override
  String get recipeTitle_local_36 => 'Ensalada César con Pollo';

  @override
  String get recipeCat_local_36 => 'Almuerzo';

  @override
  String get recipeIng_local_36_0 => 'Pechuga de pollo';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Lechuga romana';

  @override
  String get recipeIngQty_local_36_1 => '1 ud.';

  @override
  String get recipeIng_local_36_2 => 'Parmesano';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Crutones integrales';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Yogur griego';

  @override
  String get recipeIngQty_local_36_4 => '2 cdas.';

  @override
  String get recipeIng_local_36_5 => 'Limón';

  @override
  String get recipeIngQty_local_36_5 => '½ ud.';

  @override
  String get recipeIng_local_36_6 => 'Ajo';

  @override
  String get recipeIngQty_local_36_6 => '1 diente';

  @override
  String get recipeStep_local_36_0 =>
      'Asa la pechuga con sal y pimienta, 5 min por lado.';

  @override
  String get recipeStep_local_36_1 =>
      'Prepara el aliño: mezcla yogur, zumo de limón, ajo y parmesano.';

  @override
  String get recipeStep_local_36_2 =>
      'Trocea la lechuga romana y ponla en un bol.';

  @override
  String get recipeStep_local_36_3 =>
      'Corta el pollo en tiras, añade con los crutones.';

  @override
  String get recipeStep_local_36_4 => 'Aliña y sirve inmediatamente.';

  @override
  String get recipeTitle_local_37 => 'Tostada de Aguacate y Huevo';

  @override
  String get recipeCat_local_37 => 'Desayuno';

  @override
  String get recipeIng_local_37_0 => 'Pan con semillas';

  @override
  String get recipeIngQty_local_37_0 => '2 rebanadas';

  @override
  String get recipeIng_local_37_1 => 'Aguacate maduro';

  @override
  String get recipeIngQty_local_37_1 => '1 ud.';

  @override
  String get recipeIng_local_37_2 => 'Huevos';

  @override
  String get recipeIngQty_local_37_2 => '2 uds.';

  @override
  String get recipeIng_local_37_3 => 'Escamas de chile';

  @override
  String get recipeIngQty_local_37_3 => 'una pizca';

  @override
  String get recipeIng_local_37_4 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_37_4 => 'al gusto';

  @override
  String get recipeStep_local_37_0 =>
      'Tuesta el pan y prepara los huevos escalfados o fritos.';

  @override
  String get recipeStep_local_37_1 =>
      'Aplasta el aguacate sobre el pan, sazona.';

  @override
  String get recipeStep_local_37_2 =>
      'Coloca los huevos encima y espolvorea con escamas de chile.';

  @override
  String get recipeTitle_local_38 => 'Curry de Lentejas Rojas';

  @override
  String get recipeCat_local_38 => 'Cena';

  @override
  String get recipeIng_local_38_0 => 'Lentejas rojas';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Leche de coco';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Cebolla';

  @override
  String get recipeIngQty_local_38_2 => '1 ud.';

  @override
  String get recipeIng_local_38_3 => 'Ajo';

  @override
  String get recipeIngQty_local_38_3 => '3 dientes';

  @override
  String get recipeIng_local_38_4 => 'Pasta de curry';

  @override
  String get recipeIngQty_local_38_4 => '2 cdas.';

  @override
  String get recipeIng_local_38_5 => 'Espinacas frescas';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Arroz basmati';

  @override
  String get recipeIngQty_local_38_6 => 'para acompañar';

  @override
  String get recipeStep_local_38_0 =>
      'Sofríe la cebolla y el ajo picados en aceite 3 minutos.';

  @override
  String get recipeStep_local_38_1 =>
      'Añade la pasta de curry y remueve 1 minuto.';

  @override
  String get recipeStep_local_38_2 =>
      'Agrega las lentejas, la leche de coco y 200 ml de agua. Cocina 20 min.';

  @override
  String get recipeStep_local_38_3 =>
      'Añade las espinacas frescas, rectifica de sal.';

  @override
  String get recipeStep_local_38_4 =>
      'Sirve sobre arroz basmati con una rodaja de lima.';

  @override
  String get recipeTitle_local_39 => 'Poke Bowl de Salmón';

  @override
  String get recipeCat_local_39 => 'Cena';

  @override
  String get recipeIng_local_39_0 => 'Salmón fresco (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Arroz para sushi';

  @override
  String get recipeIngQty_local_39_1 => '100 g (seco)';

  @override
  String get recipeIng_local_39_2 => 'Aguacate';

  @override
  String get recipeIngQty_local_39_2 => '½ ud.';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Pepino';

  @override
  String get recipeIngQty_local_39_4 => '½ ud.';

  @override
  String get recipeIng_local_39_5 => 'Salsa de soja';

  @override
  String get recipeIngQty_local_39_5 => '2 cdas.';

  @override
  String get recipeIng_local_39_6 => 'Semillas de sésamo';

  @override
  String get recipeIngQty_local_39_6 => '1 cdta.';

  @override
  String get recipeStep_local_39_0 =>
      'Cocina el arroz para sushi y deja enfriar. Aliña con vinagre de arroz.';

  @override
  String get recipeStep_local_39_1 =>
      'Corta el salmón en cubos de 2 cm y marina 5 min en salsa de soja.';

  @override
  String get recipeStep_local_39_2 => 'Lamina el aguacate y el pepino.';

  @override
  String get recipeStep_local_39_3 =>
      'Monta el bol: arroz, salmón, aguacate, pepino y edamame.';

  @override
  String get recipeStep_local_39_4 =>
      'Espolvorea semillas de sésamo y rocía con salsa de soja.';

  @override
  String get recipeTitle_local_40 => 'Pudín de Chía con Mango';

  @override
  String get recipeCat_local_40 => 'Snack';

  @override
  String get recipeIng_local_40_0 => 'Semillas de chía';

  @override
  String get recipeIngQty_local_40_0 => '3 cdas.';

  @override
  String get recipeIng_local_40_1 => 'Leche de coco';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Mango maduro';

  @override
  String get recipeIngQty_local_40_2 => '½ ud.';

  @override
  String get recipeIng_local_40_3 => 'Miel';

  @override
  String get recipeIngQty_local_40_3 => '1 cdta.';

  @override
  String get recipeIng_local_40_4 => 'Vainilla';

  @override
  String get recipeIngQty_local_40_4 => '½ cdta. de extracto';

  @override
  String get recipeStep_local_40_0 =>
      'Mezcla las semillas de chía con la leche de coco, miel y vainilla.';

  @override
  String get recipeStep_local_40_1 =>
      'Tapa y refrigera mínimo 4 horas o toda la noche.';

  @override
  String get recipeStep_local_40_2 =>
      'Corta el mango en cubitos y decora antes de servir.';

  @override
  String get recipeTitle_local_41 => 'Pasta Integral con Pesto de Albahaca';

  @override
  String get recipeCat_local_41 => 'Cena';

  @override
  String get recipeIng_local_41_0 => 'Pasta integral';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Albahaca fresca';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesano';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Piñones';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Aceite de oliva virgen extra';

  @override
  String get recipeIngQty_local_41_4 => '3 cdas.';

  @override
  String get recipeIng_local_41_5 => 'Ajo';

  @override
  String get recipeIngQty_local_41_5 => '1 diente';

  @override
  String get recipeStep_local_41_0 =>
      'Cocina la pasta al dente según las instrucciones.';

  @override
  String get recipeStep_local_41_1 =>
      'Prepara el pesto: tritura albahaca, piñones, parmesano, ajo y aceite.';

  @override
  String get recipeStep_local_41_2 =>
      'Escurre la pasta, reserva 2-3 cucharadas del agua de cocción.';

  @override
  String get recipeStep_local_41_3 =>
      'Mezcla la pasta con el pesto y el agua para una textura cremosa.';

  @override
  String get recipeTitle_local_42 => 'Bruschetta de Tomate y Albahaca';

  @override
  String get recipeCat_local_42 => 'Snack';

  @override
  String get recipeIng_local_42_0 => 'Baguette rústica';

  @override
  String get recipeIngQty_local_42_0 => '½ ud.';

  @override
  String get recipeIng_local_42_1 => 'Tomates maduros';

  @override
  String get recipeIngQty_local_42_1 => '3 grandes';

  @override
  String get recipeIng_local_42_2 => 'Albahaca fresca';

  @override
  String get recipeIngQty_local_42_2 => 'unas hojas';

  @override
  String get recipeIng_local_42_3 => 'Ajo';

  @override
  String get recipeIngQty_local_42_3 => '1 diente';

  @override
  String get recipeIng_local_42_4 => 'Aceite de oliva virgen extra';

  @override
  String get recipeIngQty_local_42_4 => '2 cdas.';

  @override
  String get recipeIng_local_42_5 => 'Sal marina';

  @override
  String get recipeIngQty_local_42_5 => 'una pizca';

  @override
  String get recipeStep_local_42_0 =>
      'Corta la baguette en rodajas de 2 cm y tuéstalas.';

  @override
  String get recipeStep_local_42_1 =>
      'Corta los tomates en cubitos, mezcla con albahaca, aceite y sal.';

  @override
  String get recipeStep_local_42_2 => 'Frota cada rebanada con ajo.';

  @override
  String get recipeStep_local_42_3 =>
      'Pon la mezcla de tomate encima y sirve inmediatamente.';

  @override
  String get recipeTitle_local_43 => 'Chili con Carne Saludable';

  @override
  String get recipeCat_local_43 => 'Cena';

  @override
  String get recipeIng_local_43_0 => 'Carne picada magra de ternera';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Alubias rojas en lata';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Tomate triturado';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Cebolla';

  @override
  String get recipeIngQty_local_43_3 => '1 ud.';

  @override
  String get recipeIng_local_43_4 => 'Pimiento rojo';

  @override
  String get recipeIngQty_local_43_4 => '1 ud.';

  @override
  String get recipeIng_local_43_5 => 'Ajo';

  @override
  String get recipeIngQty_local_43_5 => '3 dientes';

  @override
  String get recipeIng_local_43_6 => 'Comino';

  @override
  String get recipeIngQty_local_43_6 => '1 cdta.';

  @override
  String get recipeIng_local_43_7 => 'Pimentón ahumado';

  @override
  String get recipeIngQty_local_43_7 => '1 cdta.';

  @override
  String get recipeStep_local_43_0 =>
      'Dora la carne picada a fuego alto, retira el exceso de grasa.';

  @override
  String get recipeStep_local_43_1 =>
      'Sofríe la cebolla, el pimiento y el ajo 3-4 minutos.';

  @override
  String get recipeStep_local_43_2 =>
      'Devuelve la carne, añade tomate, comino y pimentón.';

  @override
  String get recipeStep_local_43_3 =>
      'Agrega las alubias y 100 ml de agua, cocina 25 min a fuego lento.';

  @override
  String get recipeStep_local_43_4 =>
      'Rectifica de sal y sirve con yogur griego o aguacate.';

  @override
  String get recipeTitle_local_44 => 'Overnight Oats de Manzana y Canela';

  @override
  String get recipeCat_local_44 => 'Desayuno';

  @override
  String get recipeIng_local_44_0 => 'Copos de avena';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Leche de almendras';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Manzana';

  @override
  String get recipeIngQty_local_44_2 => '1 ud.';

  @override
  String get recipeIng_local_44_3 => 'Yogur griego';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Canela';

  @override
  String get recipeIngQty_local_44_4 => '½ cdta.';

  @override
  String get recipeIng_local_44_5 => 'Miel';

  @override
  String get recipeIngQty_local_44_5 => '1 cdta.';

  @override
  String get recipeStep_local_44_0 =>
      'Mezcla la avena, leche de almendras, yogur, canela y miel en un tarro.';

  @override
  String get recipeStep_local_44_1 =>
      'Tapa y refrigera toda la noche (mínimo 6 horas).';

  @override
  String get recipeStep_local_44_2 =>
      'Por la mañana, ralla la manzana encima y espolvorea más canela.';

  @override
  String get recipeTitle_local_45 =>
      'Pechuga de Pollo a la Plancha con Verduras';

  @override
  String get recipeCat_local_45 => 'Cena';

  @override
  String get recipeIng_local_45_0 => 'Pechuga de pollo';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Calabacín';

  @override
  String get recipeIngQty_local_45_1 => '1 ud.';

  @override
  String get recipeIng_local_45_2 => 'Pimiento';

  @override
  String get recipeIngQty_local_45_2 => '1 ud.';

  @override
  String get recipeIng_local_45_3 => 'Champiñones';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Aceite de oliva';

  @override
  String get recipeIngQty_local_45_4 => '2 cdas.';

  @override
  String get recipeIng_local_45_5 => 'Romero fresco';

  @override
  String get recipeIngQty_local_45_5 => '1 ramita';

  @override
  String get recipeIng_local_45_6 => 'Sal y pimienta';

  @override
  String get recipeIngQty_local_45_6 => 'al gusto';

  @override
  String get recipeStep_local_45_0 =>
      'Marina la pechuga con aceite, romero, sal y pimienta 10 min.';

  @override
  String get recipeStep_local_45_1 => 'Corta las verduras para la plancha.';

  @override
  String get recipeStep_local_45_2 =>
      'Asa el pollo 6 min por lado a fuego medio-alto.';

  @override
  String get recipeStep_local_45_3 => 'Asa las verduras con aceite 4-5 min.';

  @override
  String get recipeStep_local_45_4 =>
      'Sirve el pollo cortado con las verduras a la plancha.';

  @override
  String get recipeTitle_local_46 => 'Huevos Rancheros Saludables';

  @override
  String get recipeCat_local_46 => 'Desayuno';

  @override
  String get recipeIng_local_46_0 => 'Huevos';

  @override
  String get recipeIngQty_local_46_0 => '3 uds.';

  @override
  String get recipeIng_local_46_1 => 'Tortillas de maíz';

  @override
  String get recipeIngQty_local_46_1 => '2 uds.';

  @override
  String get recipeIng_local_46_2 => 'Tomate triturado';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Frijoles negros en lata';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Aguacate';

  @override
  String get recipeIngQty_local_46_4 => '½ ud.';

  @override
  String get recipeIng_local_46_5 => 'Cilantro fresco';

  @override
  String get recipeIngQty_local_46_5 => 'unas hojas';

  @override
  String get recipeIng_local_46_6 => 'Comino';

  @override
  String get recipeIngQty_local_46_6 => '½ cdta.';

  @override
  String get recipeStep_local_46_0 =>
      'Calienta el tomate con comino y frijoles a fuego medio.';

  @override
  String get recipeStep_local_46_1 =>
      'Haz 3 huecos en la salsa y casca un huevo en cada uno.';

  @override
  String get recipeStep_local_46_2 =>
      'Tapa y cocina 5-7 min hasta que cuajen los huevos.';

  @override
  String get recipeStep_local_46_3 =>
      'Calienta las tortillas en plancha o sartén seca.';

  @override
  String get recipeStep_local_46_4 =>
      'Sirve los huevos con salsa sobre las tortillas, con aguacate y cilantro.';

  @override
  String get recipeTitle_local_47 => 'Ensalada de Atún con Alubias';

  @override
  String get recipeCat_local_47 => 'Almuerzo';

  @override
  String get recipeIng_local_47_0 => 'Atún en agua (lata)';

  @override
  String get recipeIngQty_local_47_0 => '1 lata (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Alubias blancas en lata';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Cebolla morada';

  @override
  String get recipeIngQty_local_47_2 => '½ ud.';

  @override
  String get recipeIng_local_47_3 => 'Tomates';

  @override
  String get recipeIngQty_local_47_3 => '2 uds.';

  @override
  String get recipeIng_local_47_4 => 'Perejil fresco';

  @override
  String get recipeIngQty_local_47_4 => '2 cdas. picado';

  @override
  String get recipeIng_local_47_5 => 'Aceite de oliva y limón';

  @override
  String get recipeIngQty_local_47_5 => '1 cda. de cada';

  @override
  String get recipeStep_local_47_0 =>
      'Escurre el atún y las alubias, ponlos en un bol.';

  @override
  String get recipeStep_local_47_1 =>
      'Corta la cebolla en aros finos y los tomates en cubos.';

  @override
  String get recipeStep_local_47_2 =>
      'Combina todo, añade perejil, aceite y zumo de limón.';

  @override
  String get recipeStep_local_47_3 => 'Mezcla con cuidado, sazona y sirve.';

  @override
  String get recipeTitle_local_48 => 'Falafel al Horno con Salsa Tahini';

  @override
  String get recipeCat_local_48 => 'Cena';

  @override
  String get recipeIng_local_48_0 => 'Garbanzos en lata';

  @override
  String get recipeIngQty_local_48_0 => '400 g (escurridos)';

  @override
  String get recipeIng_local_48_1 => 'Cebolla';

  @override
  String get recipeIngQty_local_48_1 => '½ ud.';

  @override
  String get recipeIng_local_48_2 => 'Ajo';

  @override
  String get recipeIngQty_local_48_2 => '2 dientes';

  @override
  String get recipeIng_local_48_3 => 'Perejil fresco';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Comino';

  @override
  String get recipeIngQty_local_48_4 => '1 cdta.';

  @override
  String get recipeIng_local_48_5 => 'Harina de garbanzo';

  @override
  String get recipeIngQty_local_48_5 => '2 cdas.';

  @override
  String get recipeIng_local_48_6 => 'Tahini';

  @override
  String get recipeIngQty_local_48_6 => '2 cdas.';

  @override
  String get recipeStep_local_48_0 =>
      'Precalienta el horno a 200°C. Tritura garbanzos, cebolla, ajo, perejil y comino.';

  @override
  String get recipeStep_local_48_1 =>
      'Mezcla hasta obtener una pasta gruesa, añade la harina.';

  @override
  String get recipeStep_local_48_2 =>
      'Forma bolas del tamaño de una nuez y colócalas en bandeja con papel de horno.';

  @override
  String get recipeStep_local_48_3 =>
      'Hornea 25 minutos, dándoles la vuelta a la mitad.';

  @override
  String get recipeStep_local_48_4 =>
      'Prepara la salsa tahini con agua y limón, sirve junto al falafel.';

  @override
  String get recipeTitle_local_49 => 'Granola Casera';

  @override
  String get recipeCat_local_49 => 'Snack';

  @override
  String get recipeIng_local_49_0 => 'Copos de avena';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Miel';

  @override
  String get recipeIngQty_local_49_1 => '3 cdas.';

  @override
  String get recipeIng_local_49_2 => 'Aceite de coco';

  @override
  String get recipeIngQty_local_49_2 => '2 cdas.';

  @override
  String get recipeIng_local_49_3 => 'Almendras';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Pipas de girasol';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Pasas';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Precalienta el horno a 160°C. Mezcla la avena con almendras y pipas.';

  @override
  String get recipeStep_local_49_1 =>
      'Calienta la miel con el aceite de coco y vierte sobre la mezcla.';

  @override
  String get recipeStep_local_49_2 =>
      'Extiende en bandeja y hornea 20 min, removiendo a mitad.';

  @override
  String get recipeStep_local_49_3 =>
      'Deja enfriar, añade pasas y guarda en tarro hermético.';

  @override
  String get recipeTitle_local_50 => 'Risotto de Champiñones';

  @override
  String get recipeCat_local_50 => 'Cena';

  @override
  String get recipeIng_local_50_0 => 'Arroz arborio';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Champiñones';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Cebolla';

  @override
  String get recipeIngQty_local_50_2 => '1 ud.';

  @override
  String get recipeIng_local_50_3 => 'Vino blanco seco';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Caldo de verduras';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (caliente)';

  @override
  String get recipeIng_local_50_5 => 'Parmesano';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Mantequilla';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Sofríe la cebolla en mantequilla 3 min. Añade champiñones laminados y cocina 5 min.';

  @override
  String get recipeStep_local_50_1 =>
      'Añade el arroz y rehoga 2 min removiendo.';

  @override
  String get recipeStep_local_50_2 =>
      'Vierte el vino blanco y remueve hasta que se absorba.';

  @override
  String get recipeStep_local_50_3 =>
      'Ve añadiendo caldo caliente cucharón a cucharón, removiendo 18-20 min.';

  @override
  String get recipeStep_local_50_4 =>
      'Retira del fuego, incorpora el parmesano y sirve al momento.';

  @override
  String get socialFollowers => 'Seguidores';

  @override
  String get socialFollowing => 'Siguiendo';

  @override
  String get socialStreak => 'Racha';

  @override
  String get socialFollow => 'Seguir';

  @override
  String get socialUnfollow => 'Dejar de seguir';

  @override
  String get socialUserRecipes => 'Recetas del usuario';

  @override
  String get socialCommunity => 'Comunidad';

  @override
  String get socialMyRecipes => 'Mis recetas';

  @override
  String get socialSearchUsers => 'Buscar personas';

  @override
  String get socialSearchHint => 'Buscar por nombre...';

  @override
  String get socialNoUsers => 'No se encontraron usuarios';

  @override
  String get socialFollowersList => 'Seguidores';

  @override
  String get socialFollowingList => 'Siguiendo';

  @override
  String get socialNoFollowers => 'Aún no hay seguidores';

  @override
  String get socialNoFollowing => 'No sigue a nadie';

  @override
  String get socialPublicRecipe => 'Receta pública';

  @override
  String get socialPublicRecipeDesc => 'Visible para la comunidad';

  @override
  String get socialCommunityRecipes => 'Recetas de la comunidad';

  @override
  String get socialNoCommunityRecipes => 'Aún no hay recetas de la comunidad';

  @override
  String get socialComingSoon => 'Recetas de la comunidad proximamente';

  @override
  String get socialComingSoonDesc =>
      'Comparte y descubre recetas de la comunidad Calora Ai';

  @override
  String socialProfileFollowers(int count) {
    return '$count seguidores';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count siguiendo';
  }

  @override
  String get notifSettingsTitle => 'Ajustes de notificaciones';

  @override
  String get notifMealReminders => 'Recordatorios de comidas';

  @override
  String get notifMealRemindersDesc =>
      'Recibe notificaciones a la hora de tus comidas';

  @override
  String get notifWaterReminders => 'Recordatorios de agua';

  @override
  String get notifWaterRemindersDesc =>
      'Un recordatorio cada 2 horas para beber agua';

  @override
  String get notifDailySummary => 'Resumen diario';

  @override
  String get notifDailySummaryDesc => 'Recibe un resumen a las 20:00';

  @override
  String get notifBreakfastTime => 'Hora del desayuno';

  @override
  String get notifLunchTime => 'Hora del almuerzo';

  @override
  String get notifDinnerTime => 'Hora de la cena';

  @override
  String get notifSnackTime => 'Hora de la merienda';

  @override
  String get notifMealReminderTitle => 'Hora de comer!';

  @override
  String get notifMealReminderBody => 'No olvides registrar tu comida.';

  @override
  String get notifWaterReminderTitle => 'Bebe agua!';

  @override
  String get notifWaterReminderBody => 'Un vaso de agua te mantiene en forma.';

  @override
  String get notifDailySummaryTitle => 'Tu resumen diario';

  @override
  String get notifDailySummaryBody => 'Revisa tu progreso de hoy en Calora Ai!';

  @override
  String get achievementUnlockedTitle => 'Logro desbloqueado!';

  @override
  String get achievementFirstMeal => 'Primera comida registrada';

  @override
  String get achievementStreak7 => 'Racha de 7 días';

  @override
  String get achievementStreak30 => 'Racha de 30 días';

  @override
  String get achievementMeals100 => '100 comidas registradas';

  @override
  String get achievementFirstRecipe => 'Primera receta creada';

  @override
  String get achievementFirstFollow => 'Primer amigo seguido';

  @override
  String get achievementWellnessComplete => 'Bienestar completado';

  @override
  String get achievementWeightGoal => 'Objetivo de peso alcanzado';

  @override
  String get reportsTitle => 'Informes';

  @override
  String get reportsWeekly => 'Semanal';

  @override
  String get reportsMonthly => 'Mensual';

  @override
  String get reportsAverageCalories => 'Cal. promedio';

  @override
  String get reportsTotalMeals => 'Comidas registradas';

  @override
  String get reportsDaysLogged => 'Días registrados';

  @override
  String get reportsBestDay => 'Mejor día';

  @override
  String get reportsCaloriesPerDay => 'Calorías / día';

  @override
  String get reportsMacroBreakdown => 'Macronutrientes';

  @override
  String get reportsVsPreviousWeek => 'vs. semana anterior';

  @override
  String get reportsVsPreviousMonth => 'vs. mes anterior';

  @override
  String get reportsNoData => 'No hay suficientes datos';

  @override
  String get reportsViewReports => 'Ver informes';

  @override
  String get reportsInsights => 'Observaciones';

  @override
  String get insightWeekendMore => 'Comes más los fines de semana';

  @override
  String get insightProteinLow =>
      'La ingesta de proteínas está por debajo del objetivo';

  @override
  String get insightGreatConsistency => 'Excelente constancia!';

  @override
  String get insightCaloriesOnTarget => 'Calorías en el objetivo -- sigue así!';

  @override
  String get insightCaloriesOver =>
      'Ligeramente por encima del objetivo calórico diario';

  @override
  String get insightFatHigh =>
      'La ingesta de grasas está por encima del objetivo';

  @override
  String get insightImprovingTrend =>
      'Tendencia de mejora vs. periodo anterior';

  @override
  String get insightLowLogging =>
      'Intenta registrar las comidas con más frecuencia';

  @override
  String get wellnessStreakExplanation => 'Días seguidos registrando comidas';

  @override
  String get wellnessStreakTip =>
      'Registra comidas todos los días para construir tu racha';

  @override
  String get wellnessExerciseExplanation =>
      'Ejercicios de bienestar completados hoy';

  @override
  String get wellnessExerciseTip =>
      'Completa todos los ejercicios diarios para puntuación máxima';

  @override
  String get wellnessNutritionExplanation =>
      'Qué tan cerca estás de tu meta calórica';

  @override
  String get wellnessNutritionTip => 'Mantente entre 90-110% de tu meta diaria';

  @override
  String get wellnessConsistencyExplanation =>
      'Consistencia de seguimiento a largo plazo';

  @override
  String get wellnessConsistencyTip =>
      'Cuanto más larga tu racha, más alto el puntaje';

  @override
  String get wellnessWhatIsLongevity => '¿Qué es el Puntaje de Longevidad?';

  @override
  String get wellnessTapToLearnMore => 'Toca para saber más';

  @override
  String get wellnessInfoWellnessTitle => 'Compromiso con el bienestar';

  @override
  String get wellnessInfoWellnessDesc =>
      'Tu Puntaje de Longevidad refleja cuán consistentemente registras comidas, completas ejercicios y cumples tus metas nutricionales. Es tu nota diaria de bienestar.';

  @override
  String get wellnessInfoBioAgeTitle => 'Edad biológica';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Según tu puntaje, estimamos una edad biológica más joven que tu edad real. Mayor puntaje = más años restados.';

  @override
  String get wellnessInfoBreakdownTitle => 'Desglose por categorías';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Nutrición (25pts) + Hidratación (15pts) + Movimiento (25pts) + Recuperación (15pts) + Consistencia (20pts) = 100 puntos. Promedio de 7 días.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years años';
  }

  @override
  String get wellnessScoreHydration => 'Hidratación';

  @override
  String get wellnessScoreMovement => 'Movimiento';

  @override
  String get wellnessScoreRecovery => 'Recuperación';

  @override
  String get wellnessHydrationExplanation =>
      'Consumo diario de agua vs tu objetivo';

  @override
  String get wellnessHydrationTip => 'Bebe al menos 8 vasos de agua al día';

  @override
  String get wellnessMovementExplanation =>
      'Pasos de Apple Health + ejercicios completados';

  @override
  String get wellnessMovementExplanationNoHK => 'Ejercicios completados hoy';

  @override
  String get wellnessMovementTip =>
      'Apunta a 8.000 pasos y completa todos los ejercicios';

  @override
  String get wellnessRecoveryExplanation =>
      'Frecuencia cardíaca en reposo + VFC de Apple Watch';

  @override
  String get wellnessRecoveryTip =>
      'Buen sueño y manejo del estrés mejoran la recuperación';

  @override
  String get wellnessConnectAppleHealth => 'Conectar Apple Health';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Obtén pasos, frecuencia cardíaca y VFC para un puntaje más preciso';

  @override
  String get wellnessBuildingScore => 'Construyendo tu puntaje';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '$days de 7 días registrados. ¡Sigue registrando para desbloquear tu puntaje!';
  }

  @override
  String get dayMon => 'L';

  @override
  String get dayTue => 'M';

  @override
  String get dayWed => 'X';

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
      'Comemos para vivir, no vivimos para comer';

  @override
  String get proverbValetudobonum => 'La salud es el mayor bien';

  @override
  String get proverbNaturaNonFacit =>
      'La naturaleza no da saltos, el progreso es gradual';

  @override
  String get proverbViresAcquirit => 'Gana fuerza a medida que avanza';

  @override
  String get proverbAnimaSana => 'Un alma sana en un cuerpo sano';

  @override
  String get proverbQuiBeneBibit => 'Quien bebe bien, duerme bien';

  @override
  String get proverbMediceCura => 'Médico, cúrate a ti mismo';

  @override
  String get proverbNonEstVivere => 'Vivir no es vida, sino estar sano';

  @override
  String get proverbSanusPerAquam => 'Salud a través del agua';

  @override
  String get proverbSimiliaSimilibus => 'Lo semejante cura lo semejante';

  @override
  String get proverbVitaBrevis => 'La vida es breve, el arte es largo';

  @override
  String get proverbMensAgitat => 'La mente mueve la materia';

  @override
  String get proverbLaborOmniaVincit => 'El trabajo lo vence todo';

  @override
  String get proverbCitiusAltiusFortius => 'Más rápido, más alto, más fuerte';

  @override
  String get proverbCibusEstMedicina => 'Deja que tu comida sea tu medicina';

  @override
  String get proverbVincitQuiPatitur => 'Quien resiste, vence';

  @override
  String get proverbTempusFugit => 'El tiempo vuela, muévete hoy';

  @override
  String get proverbCarpeDiem => 'Aprovecha el día';

  @override
  String get profileChangeName => 'Cambiar nombre';

  @override
  String get profileYourName => 'Tu nombre';

  @override
  String get profileGoalLabel => 'Objetivo';

  @override
  String get profileGoalQuestion => '¿Cuál es tu objetivo?';

  @override
  String get profilePlanRecalculate => 'Tu plan se recalculará automáticamente';

  @override
  String get profileAlreadyThere => '¡Ya estás ahí!';

  @override
  String get profileEstimateMonth => '~1 mes';

  @override
  String profileEstimateMonths(int count) {
    return '~$count meses';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Tu peso actual: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Peso objetivo (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Estimación: $estimate';
  }

  @override
  String get profileNewPlan => 'Tu nuevo plan';

  @override
  String get profileKcalPerDay => 'kcal / día';

  @override
  String get profileTips => 'Consejos';

  @override
  String get profileConfirmGoal => 'Confirmar objetivo';

  @override
  String get goalDescSlabesc =>
      'Déficit calórico de ~500 kcal/día. Enfoque en proteínas altas para preservar masa muscular.';

  @override
  String get goalDescMentin =>
      'Calorías a nivel TDEE. Equilibrio de macros para estabilidad.';

  @override
  String get goalDescMasa =>
      'Superávit calórico de ~300 kcal/día. Proteínas altas + entrenamiento de fuerza.';

  @override
  String get goalDescRemodelare =>
      'Calorías a nivel TDEE con proteínas altas. Reemplazar grasa con músculo.';

  @override
  String get goalDescLongevitate =>
      'Ligero déficit calórico (~200 kcal). Dieta antiinflamatoria, rica en nutrientes.';

  @override
  String get goalDescPerformanta =>
      'Superávit calórico de ~400 kcal/día. Carbohidratos altos para energía y recuperación.';

  @override
  String get goalTipSlabesc1 => 'Comidas pequeñas y frecuentes';

  @override
  String get goalTipSlabesc2 => 'Proteína en cada comida';

  @override
  String get goalTipSlabesc3 => 'Hidratación 2-3L/día';

  @override
  String get goalTipMentin1 => 'Consistencia diaria';

  @override
  String get goalTipMentin2 => 'Variedad en la alimentación';

  @override
  String get goalTipMentin3 => 'Ejercicio moderado';

  @override
  String get goalTipMasa1 => 'Post-entreno: proteína + carbohidratos';

  @override
  String get goalTipMasa2 => 'Sueño 7-8h para recuperación';

  @override
  String get goalTipMasa3 => 'Entrenamiento progresivo';

  @override
  String get goalTipRemodelare1 => 'Entrenamiento de fuerza 4x/semana';

  @override
  String get goalTipRemodelare2 => 'Proteína 2g/kg de peso';

  @override
  String get goalTipRemodelare3 => 'Paciencia — toma 3-6 meses';

  @override
  String get goalTipLongevitate1 => 'Vegetales coloridos diariamente';

  @override
  String get goalTipLongevitate2 => 'Pescado graso 2x/semana';

  @override
  String get goalTipLongevitate3 => 'Caminar 30 min/día';

  @override
  String get goalTipPerformanta1 => 'Carbohidratos antes del entreno';

  @override
  String get goalTipPerformanta2 => 'Recuperación activa';

  @override
  String get goalTipPerformanta3 => 'Periodización nutricional';

  @override
  String get authPasswordNeedsUppercase =>
      'La contraseña debe contener al menos una mayúscula';

  @override
  String get authPasswordNeedsNumber =>
      'La contraseña debe contener al menos un número';

  @override
  String get authPasswordNeedsSpecial =>
      'La contraseña debe contener al menos un carácter especial';

  @override
  String get authSignInWithApple => 'Continuar con Apple';

  @override
  String get authSignInWithGoogle => 'Continuar con Google';

  @override
  String get authOrDivider => 'o';

  @override
  String get authLegalNotice =>
      'Al iniciar sesión, aceptas nuestra Política de Privacidad y Términos de Servicio.';

  @override
  String get profilePrivacyPolicy => 'Política de privacidad';

  @override
  String get profileDeleteAccount => 'Eliminar cuenta';

  @override
  String get profileDeleteAccountTitle => '¿Eliminar cuenta?';

  @override
  String get profileDeleteAccountConfirm =>
      'Esta acción eliminará permanentemente tu cuenta y todos tus datos. No se puede deshacer.';

  @override
  String get profileDeleteAccountAction => 'Eliminar';

  @override
  String get privacyPolicyTitle => 'Política de Privacidad';

  @override
  String get privacyLastUpdated => 'Última actualización: Marzo 2026';

  @override
  String get privacySection1Title => '1. Información recopilada';

  @override
  String get privacySection1Body =>
      'Recopilamos la información que proporcionas: nombre, email, edad, peso, altura, sexo, objetivos dietéticos y fotos de comidas. También recopilamos datos de Apple Health (pasos, frecuencia cardíaca, VFC) si otorgas permiso.';

  @override
  String get privacySection2Title => '2. Uso de la información';

  @override
  String get privacySection2Body =>
      'Tus datos se utilizan para: calcular objetivos personalizados, seguimiento nutricional, cálculo del puntaje de longevidad y consejos alimentarios con IA. No vendemos tus datos.';

  @override
  String get privacySection3Title => '3. Almacenamiento y seguridad';

  @override
  String get privacySection3Body =>
      'Tus datos se almacenan de forma segura en Supabase con políticas de seguridad a nivel de fila. Todas las transmisiones están cifradas vía HTTPS/TLS.';

  @override
  String get privacySection4Title => '4. Integración con Apple Health';

  @override
  String get privacySection4Body =>
      'Si conectas Apple Health, leemos pasos, frecuencia cardíaca en reposo, VFC y energía activa. Estos datos no se comparten con terceros.';

  @override
  String get privacySection5Title => '5. Tus derechos';

  @override
  String get privacySection5Body =>
      'Puedes eliminar tu cuenta y todos los datos asociados en cualquier momento desde los ajustes. Puedes revocar permisos de Apple Health desde Ajustes de iOS.';

  @override
  String get privacySection6Title => '6. Retención de datos';

  @override
  String get privacySection6Body =>
      'Tus datos se conservan mientras tu cuenta esté activa. Al eliminar la cuenta, todos los datos se eliminan permanentemente en 30 días.';

  @override
  String get privacyContact => '¿Preguntas? Contáctanos: support@caloraai.com';

  @override
  String get wellnessScoreSleep => 'Sueño';

  @override
  String get wellnessSleepExplanation =>
      'Duración y calidad del sueño de anoche';

  @override
  String get wellnessSleepTip =>
      'Intenta dormir entre 7 y 9 horas para una recuperación óptima';

  @override
  String get sleepTrackingTitle => 'Sueño';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Aún no hay datos de sueño';

  @override
  String get sleepLogManually => 'Registrar sueño';

  @override
  String get sleepFromAppleWatch => 'Desde el Apple Watch';

  @override
  String get sleepDebtTitle => 'Deuda de sueño';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}h pendientes';
  }

  @override
  String get sleepNoDebt => '¡Felicidades! Sin deuda de sueño';

  @override
  String sleepRecoveryEstimate(int nights) {
    return 'Recuperación en ~$nights noches';
  }

  @override
  String sleepAverage7Days(String hours) {
    return 'Media de 7 días: ${hours}h';
  }

  @override
  String get sleepOptimalRange => 'Rango óptimo: 7-9 horas';

  @override
  String get sleepDialogTitle => '¿Cuántas horas dormiste anoche?';

  @override
  String get sleepDialogSubtitle =>
      '¡No te preocupes, es un paso hacia la mejora!';

  @override
  String get sleepDialogSave => 'Guardar';

  @override
  String get sleepDialogCancel => 'Cancelar';

  @override
  String sleepDialogHours(String hours) {
    return '$hours horas';
  }

  @override
  String get sleepQualityGreat => '¡Sueño excelente!';

  @override
  String get sleepQualityGood => '¡Has dormido bien!';

  @override
  String get sleepQualityFair => 'Puedes mejorar';

  @override
  String get sleepQualityPoor => 'Necesitas dormir más';

  @override
  String get sleepTipBedtime => 'Acuéstate a la misma hora cada día';

  @override
  String get sleepTipNoPhone => 'Sin teléfono 30 min antes de dormir';

  @override
  String get sleepTipTemperature => 'Temperatura ambiente: 18-20°C';

  @override
  String get sleepSaved => '¡Sueño registrado correctamente!';

  @override
  String get privacySleepData =>
      'Si conectas Apple Health, también leemos datos de sueño para calcular tu puntuación de recuperación y deuda de sueño.';

  @override
  String get paywallTitle => 'Desbloquea tu máximo potencial';

  @override
  String get paywallSubtitle => 'Accede a todas las funciones premium';

  @override
  String get levelBeginner => 'Principiante';

  @override
  String get levelWarrior => 'Guerrero';

  @override
  String get levelChampion => 'Campeón';

  @override
  String get levelLegend => 'Leyenda';

  @override
  String levelUp(String level) {
    return '¡Has subido al nivel $level!';
  }

  @override
  String get dailyMissions => 'Misiones diarias';

  @override
  String missionScanMeals(int count) {
    return 'Escanea $count comidas';
  }

  @override
  String missionDrinkWater(int count) {
    return 'Bebe $count vasos de agua';
  }

  @override
  String get missionStayUnder => 'Mantente por debajo del límite de calorías';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Quiero perder peso';

  @override
  String get onboardingGoalMuscle => 'Quiero ganar músculo';

  @override
  String get onboardingGoalMaintain => 'Quiero mantenerme';

  @override
  String get onboardingAboutTitle => 'Algunos datos sobre ti';

  @override
  String get onboardingPlanReady => '¡Tu plan está listo!';

  @override
  String get onboardingStartNow => 'Empezar ahora';

  @override
  String get scanLimitReached =>
      'Has alcanzado el límite de escaneos gratuitos';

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
    return '$count escaneos restantes';
  }

  @override
  String get scansUnlimited => 'Escaneos ilimitados';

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
  String get gymWorkouts => 'Entrenamientos';

  @override
  String get gymNewWorkout => 'Nuevo Entrenamiento';

  @override
  String get gymFromTemplate => 'Desde Plantilla';

  @override
  String get gymDiscoverPrograms => 'Descubrir Programas';

  @override
  String get gymWorkoutHistory => 'Historial de Entrenamientos';

  @override
  String gymWorkoutCount(Object count) {
    return '$count entrenamientos';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days días de racha';
  }

  @override
  String get gymFinish => 'Terminar';

  @override
  String get gymDiscard => 'Descartar';

  @override
  String get gymDiscardTitle => '¿Descartar entrenamiento?';

  @override
  String get gymDiscardMessage =>
      'Se perderá todo el progreso de este entrenamiento.';

  @override
  String get gymContinue => 'Continuar';

  @override
  String get gymWorkoutSummary => 'Resumen del entrenamiento';

  @override
  String get gymDuration => 'Duración';

  @override
  String get gymTotalVolume => 'Volumen total';

  @override
  String get gymCompletedSets => 'Series completadas';

  @override
  String get gymRecords => 'Récords';

  @override
  String get gymSave => 'Guardar';

  @override
  String get gymContinueWorkout => 'Continuar entrenamiento';

  @override
  String get gymAddExercise => 'Añadir Ejercicio';

  @override
  String get gymAddExercises => 'Añade ejercicios para empezar';

  @override
  String get gymAddSet => 'Añadir serie';

  @override
  String get gymAddNote => 'Añadir nota';

  @override
  String get gymDeleteExercise => 'Eliminar ejercicio';

  @override
  String get gymTapToComplete => 'Toca para completar';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Anterior: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Completar Serie';

  @override
  String get gymWeight => 'PESO (KG)';

  @override
  String get gymReps => 'REPETICIONES';

  @override
  String get gymSets => 'SERIES';

  @override
  String get gymWorkoutName => 'Nombre del entrenamiento';

  @override
  String gymPersonalRecords(Object count) {
    return '¡$count récord(s) personal(es) superado(s)!';
  }

  @override
  String get gymRestTimer => 'Descanso';

  @override
  String get gymSkip => 'Saltar';

  @override
  String get gymSet => 'SERIE';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'REP';

  @override
  String get pickerTitle => 'Elegir Ejercicios';

  @override
  String get pickerReset => 'Restablecer';

  @override
  String get pickerSearch => 'Buscar ejercicios...';

  @override
  String get pickerAdd => 'Añadir';

  @override
  String pickerSelected(Object count) {
    return '$count ejercicio(s) seleccionado(s)';
  }

  @override
  String get pickerAll => 'Todos';

  @override
  String get pickerChest => 'Pecho';

  @override
  String get pickerBack => 'Espalda';

  @override
  String get pickerShoulders => 'Hombros';

  @override
  String get pickerBiceps => 'Bíceps';

  @override
  String get pickerTriceps => 'Tríceps';

  @override
  String get pickerLegs => 'Piernas';

  @override
  String get pickerCore => 'Abdominales';

  @override
  String get pickerCardio => 'Cardio';

  @override
  String get pickerFullBody => 'Cuerpo completo';

  @override
  String get pickerNoResults => 'No se encontraron ejercicios';

  @override
  String get pickerTryAnother =>
      'Prueba otro término de búsqueda o crea uno nuevo';

  @override
  String get pickerCreateExercise => 'Crear Ejercicio';

  @override
  String get pickerExerciseName => 'Nombre del ejercicio';

  @override
  String get pickerMuscleGroup => 'Grupo muscular';

  @override
  String get pickerEquipment => 'Equipamiento';

  @override
  String get pickerCreate => 'Crear';

  @override
  String get pickerBarbell => 'Barra';

  @override
  String get pickerDumbbell => 'Mancuerna';

  @override
  String get pickerMachine => 'Máquina';

  @override
  String get pickerCable => 'Cable';

  @override
  String get pickerBodyweight => 'Peso corporal';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Banda';

  @override
  String get leaderboardTitle => 'Clasificación';

  @override
  String get leaderboardLongevity => 'Longevidad';

  @override
  String get leaderboardStreak => 'Racha';

  @override
  String get leaderboardExercises => 'Ejercicios';

  @override
  String get leaderboardFriends => 'Amigos';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Grupos';

  @override
  String get leaderboardPts => 'pts';

  @override
  String get leaderboardDays => 'días';

  @override
  String get leaderboardMin => 'min';

  @override
  String get leaderboardEmpty => '¡Invita a amigos a competir!';

  @override
  String get leaderboardEmptySubtitle =>
      'Envía invitaciones y retos a tus amigos\npara subir en la clasificación.';

  @override
  String get leaderboardInviteFriends => 'Invitar Amigos';

  @override
  String get leaderboardError => 'Error al cargar la clasificación';

  @override
  String get groupsTitle => 'Grupos';

  @override
  String get groupsCode => 'Código';

  @override
  String get groupsCreateTitle => 'Crear Nuevo Grupo';

  @override
  String get groupsCreateSubtitle => 'Invita a amigos y compitan juntos.';

  @override
  String get groupsName => 'Nombre del grupo';

  @override
  String get groupsNameHint => 'ej. Equipo Fitness';

  @override
  String get groupsDescription => 'Descripción (opcional)';

  @override
  String get groupsDescriptionHint => 'ej. Retos semanales';

  @override
  String get groupsCreate => 'Crear';

  @override
  String get groupsJoinTitle => 'Unirse a un Grupo';

  @override
  String get groupsJoinSubtitle =>
      'Introduce el código de invitación de un amigo.';

  @override
  String get groupsInviteCode => 'Código de invitación';

  @override
  String get groupsInviteCodeHint => 'ej. ABC12345';

  @override
  String get groupsJoin => 'Unirse';

  @override
  String get groupsError => 'Error al cargar los grupos';

  @override
  String groupsMembers(Object count) {
    return '$count miembros';
  }

  @override
  String get groupsLeaveTitle => 'Abandonar Grupo';

  @override
  String groupsLeaveMessage(Object name) {
    return '¿Seguro que quieres abandonar \"$name\"?\nPuedes volver a unirte en cualquier momento con el código de invitación.';
  }

  @override
  String get groupsCancel => 'Cancelar';

  @override
  String get groupsLeave => 'Abandonar';

  @override
  String get groupsDetails => 'Detalles del Grupo';

  @override
  String get groupsCopied => '¡Código copiado!';

  @override
  String get groupsNoMembers => 'Sin miembros';

  @override
  String get groupsInviteMembers =>
      'Invita a amigos con el código de invitación.';

  @override
  String get groupsNoResults => 'Aún no hay resultados';

  @override
  String get groupsLeaderboardWillAppear =>
      'La clasificación del grupo aparecerá aquí.';

  @override
  String get groupsCreator => 'Creador';

  @override
  String get groupsAdmin => 'Admin';

  @override
  String get challengeTitle => 'Reto';

  @override
  String get challengeSteps => 'Pasos';

  @override
  String get challengeCalories => 'Calorías';

  @override
  String get challengeExercises => 'Ejercicios';

  @override
  String get challengeWater => 'Agua';

  @override
  String get challengeLeaderboard => 'Clasificación del Reto';

  @override
  String challengeParticipants(Object count) {
    return '$count participantes';
  }

  @override
  String get challengeError => 'Error al cargar';

  @override
  String get challengeNotFound => 'Reto no encontrado';

  @override
  String get challengeNoParticipants => 'Aún no hay participantes';

  @override
  String get challengeCompleted => 'Completado';

  @override
  String get challengeLastDay => 'Último día';

  @override
  String get challengeOneDay => '1 día restante';

  @override
  String challengeDaysLeft(Object days) {
    return '$days días restantes';
  }

  @override
  String get challengeNewChallenge => 'Nuevo Reto';

  @override
  String get challengeNoActive => 'No hay retos activos';

  @override
  String get challengeCreateMotivation =>
      'Crea un reto para motivar al equipo.';

  @override
  String get challengeYourProgress => 'Tu Progreso';

  @override
  String get calorieRemaining => 'restantes';

  @override
  String calorieOf(Object target) {
    return 'de $target kcal';
  }

  @override
  String get paywallTerms => 'Términos';

  @override
  String get paywallPrivacy => 'Privacidad';

  @override
  String get exerciseCompleted => '¡Ejercicio completado!';

  @override
  String get homeLeaderboardTitle => 'Clasificación y Retos';

  @override
  String get homeLeaderboardSubtitle => 'Compite con tus amigos';

  @override
  String get challengeDefault => 'Reto';

  @override
  String get challengeFinished => 'Terminado';

  @override
  String get challengeLoadError => 'Error al cargar el reto';

  @override
  String get challengeParticipantsError => 'Error al cargar los participantes';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% completado';
  }

  @override
  String get challengeStreak => 'Racha';

  @override
  String get challengeWorkouts => 'Entrenamientos';

  @override
  String get groupDetailAdmin => 'Admin';

  @override
  String get groupDetailCancel => 'Cancelar';

  @override
  String get groupDetailChallenges => 'Retos';

  @override
  String get groupDetailChallengesError => 'Error al cargar los retos';

  @override
  String get groupDetailCodeCopied => '¡Código copiado!';

  @override
  String get groupDetailCompleted => 'Completado';

  @override
  String get groupDetailCreateChallengeHint =>
      'Crea un reto para motivar al equipo.';

  @override
  String get groupDetailCreator => 'Creador';

  @override
  String get groupDetailInvite => 'Invitar';

  @override
  String get groupDetailInviteHint =>
      'Invita a amigos con el código de invitación.';

  @override
  String groupDetailJoinedDate(Object date) {
    return 'Desde $date';
  }

  @override
  String get groupDetailLeaderboard => 'Clasificación';

  @override
  String get groupDetailLeaderboardEmpty =>
      'La clasificación del grupo aparecerá aquí.';

  @override
  String get groupDetailLeave => 'Salir';

  @override
  String groupDetailLeaveMessage(Object name) {
    return '¿Seguro que quieres salir de \"$name\"?\nPuedes volver en cualquier momento con el código de invitación.';
  }

  @override
  String get groupDetailLeaveTitle => 'Salir del Grupo';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count miembros';
  }

  @override
  String get groupDetailMembers => 'Miembros';

  @override
  String get groupDetailMembersError => 'Error al cargar los miembros';

  @override
  String get groupDetailNewChallenge => 'Nuevo Reto';

  @override
  String get groupDetailNoChallenges => 'Sin retos activos';

  @override
  String get groupDetailNoMembers => 'Sin miembros';

  @override
  String get groupDetailNoResults => 'Sin resultados aún';

  @override
  String get groupDetailTitle => 'Detalles del Grupo';

  @override
  String get groupsCodeHint => 'ej. ABC12345';

  @override
  String get groupsCodeLabel => 'Código de invitación';

  @override
  String get groupsCreateGroup => 'Crear';

  @override
  String get groupsCreateNew => 'Nuevo Grupo';

  @override
  String get groupsDescriptionLabel => 'Descripción (opcional)';

  @override
  String get groupsEmptySubtitle =>
      'Crea un grupo o únete a uno con un código.';

  @override
  String get groupsEmptyTitle => 'Sin grupos aún';

  @override
  String get groupsHaveCode => '¿Tienes un código?';

  @override
  String groupsMemberCount(Object count) {
    return '$count miembros';
  }

  @override
  String get groupsNameLabel => 'Nombre del grupo';

  @override
  String get groupsNewGroup => 'Nuevo Grupo';

  @override
  String get gymActiveProgram => 'Programa Activo';

  @override
  String get gymActiveWorkout => 'Entrenamiento Activo';

  @override
  String get gymChooseTemplate => 'Elegir Plantilla';

  @override
  String gymDaysAgo(Object days) {
    return 'hace ${days}d';
  }

  @override
  String get gymEmptySubtitle =>
      'Empieza tu primer entrenamiento para seguir tu progreso.';

  @override
  String get gymEmptyTitle => 'Sin entrenamientos aún';

  @override
  String get gymMyTemplates => 'Mis Plantillas';

  @override
  String get gymNameWorkout => 'Nombra tu entrenamiento';

  @override
  String get gymNoTemplates => 'Sin plantillas guardadas';

  @override
  String get gymStartNow => 'Empezar Ahora';

  @override
  String get gymStartWorkout => 'Iniciar Entrenamiento';

  @override
  String get gymToday => 'hoy';

  @override
  String gymWeeksAgo(Object weeks) {
    return 'hace ${weeks}sem';
  }

  @override
  String get gymYesterday => 'ayer';

  @override
  String get leaderboardInviteSubtitle =>
      'Envía invitaciones y retos a tus amigos\npara subir en la clasificación.';

  @override
  String get leaderboardInviteTitle => '¡Invita a amigos a competir!';

  @override
  String get paywallAppStoreRating => '4.8 en App Store';

  @override
  String get quoteText_mens_sana => 'Mente sana en cuerpo sano';

  @override
  String get quoteSub_mens_sana => 'El fundamento de una buena vida';

  @override
  String get quoteText_carpe_diem =>
      'Aprovecha el día, no confíes en el mañana';

  @override
  String get quoteSub_carpe_diem => 'Aprovecha cada momento';

  @override
  String get quoteText_per_aspera =>
      'A través de las dificultades hasta las estrellas';

  @override
  String get quoteSub_per_aspera => 'Los desafíos te hacen más fuerte';

  @override
  String get quoteText_veni_vidi_vici => 'Vine, vi, vencí';

  @override
  String get quoteSub_veni_vidi_vici => 'La victoria pertenece a los decididos';

  @override
  String get quoteText_cibus_est_medicina => 'Que tu alimento sea tu medicina';

  @override
  String get quoteSub_cibus_est_medicina => 'Y no necesitarás medicamentos';

  @override
  String get quoteText_obstacles =>
      'El obstáculo en el camino se convierte en el camino';

  @override
  String get quoteSub_obstacles =>
      'El impedimento a la acción impulsa la acción';

  @override
  String get quoteText_suffer_discipline =>
      'Elige tu sufrimiento: disciplina o arrepentimiento';

  @override
  String get quoteSub_suffer_discipline =>
      'La disciplina pesa gramos, el arrepentimiento pesa toneladas';

  @override
  String get quoteText_socrates_shame => 'Qué vergüenza envejecer';

  @override
  String get quoteSub_socrates_shame =>
      'Sin ver lo que tu cuerpo puede llegar a ser';

  @override
  String get quoteText_seneca_body =>
      'No es que tengamos poco tiempo para vivir';

  @override
  String get quoteSub_seneca_body => 'Sino que desperdiciamos mucho';

  @override
  String get quoteText_aristotle_habit => 'Somos lo que hacemos repetidamente';

  @override
  String get quoteSub_aristotle_habit =>
      'La excelencia no es un acto, sino un hábito';

  @override
  String get quoteText_ali_impossible => 'Imposible es solo una opinión';

  @override
  String get quoteSub_ali_impossible => 'Es un desafío que te hace crecer';

  @override
  String get quoteText_schwarzenegger => 'La última repetición es donde creces';

  @override
  String get quoteSub_schwarzenegger =>
      'Las repeticiones más difíciles son las que cuentan';

  @override
  String get quoteText_jordan_fail =>
      'He fallado más de 9.000 veces en mi carrera';

  @override
  String get quoteSub_jordan_fail => 'Por eso he triunfado';

  @override
  String get quoteText_nike => 'Tu cuerpo puede hacer casi cualquier cosa';

  @override
  String get quoteSub_nike => 'Es tu mente la que debes convencer';

  @override
  String get quoteText_bruce_lee => 'No temo al que practicó 10.000 patadas';

  @override
  String get quoteSub_bruce_lee =>
      'Temo al que practicó una patada 10.000 veces';

  @override
  String get quoteText_gutta_cavat => 'La gota de agua perfora la piedra';

  @override
  String get quoteSub_gutta_cavat =>
      'No por la fuerza, sino por la perseverancia';

  @override
  String get quoteText_labor_omnia_vincit =>
      'El trabajo duro lo conquista todo';

  @override
  String get quoteSub_labor_omnia_vincit =>
      'El esfuerzo constante supera cualquier obstáculo';

  @override
  String get quoteText_consistency => 'No importa lo lento que vayas';

  @override
  String get quoteSub_consistency => 'Mientras no te detengas';

  @override
  String get quoteText_mandela => 'Todo parece imposible';

  @override
  String get quoteSub_mandela => 'Hasta que se hace';

  @override
  String get quoteText_churchill =>
      'El éxito no es definitivo, el fracaso no es fatal';

  @override
  String get quoteSub_churchill => 'Lo que cuenta es el coraje de continuar';

  @override
  String get quoteText_da_vinci => 'La simplicidad es la máxima sofisticación';

  @override
  String get quoteSub_da_vinci => 'Come simple, vive bien';

  @override
  String get quoteText_gandhi_health => 'La salud es la verdadera riqueza';

  @override
  String get quoteSub_gandhi_health => 'No las piezas de oro y plata';

  @override
  String get quoteText_water_life =>
      'El agua es la fuerza motriz de toda la naturaleza';

  @override
  String get quoteSub_water_life => 'Cada vaso te acerca más al equilibrio';

  @override
  String get quoteText_sleep_power => 'El sueño es la mejor medicina';

  @override
  String get quoteSub_sleep_power => 'Un cuerpo descansado es un cuerpo fuerte';

  @override
  String get quoteText_beginning => 'El comienzo es la mitad de todo';

  @override
  String get quoteSub_beginning =>
      'El paso más difícil es el primero — ya lo has dado';

  @override
  String get workoutTitle => 'Entrena';

  @override
  String get workoutSelectProgram => 'Seleccionar programa';

  @override
  String get workoutContinueWhereLeft => 'Continúa donde lo dejaste';

  @override
  String get workoutExercisesIncluded => 'Ejercicios incluidos';

  @override
  String get workoutStartWorkout => 'Iniciar entrenamiento';

  @override
  String get workoutCustomize => 'Personalizar';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min min estimado';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count ejercicios';
  }

  @override
  String get workoutPause => 'Descanso';

  @override
  String get workoutSkipRest => 'Saltar descanso';

  @override
  String get workoutFinishBtn => 'Terminar';

  @override
  String get workoutCompleteTitle => '¡Entrenamiento completo!';

  @override
  String get workoutExercises => 'Ejercicios';

  @override
  String get workoutSets => 'Series';

  @override
  String get workoutVolume => 'Volumen';

  @override
  String get workoutCalories => 'Calorías';

  @override
  String get workoutSave => 'Guardar entrenamiento';

  @override
  String get workoutReview => 'Revisar';

  @override
  String get workoutAddSet => 'Añadir serie';

  @override
  String get workoutSetLabel => 'SERIE';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'REP';

  @override
  String get workoutDurationLabel => 'DURACIÓN';

  @override
  String get workoutMinLabel => 'MIN';

  @override
  String get workoutUnfinishedTitle => 'Series incompletas';

  @override
  String workoutUnfinishedMessage(int count) {
    return 'Tienes $count series restantes. ¿Terminar de todos modos?';
  }

  @override
  String get workoutCancel => 'Cancelar';

  @override
  String get workoutDiscardTitle => '¿Descartar entrenamiento?';

  @override
  String get workoutDiscardMessage => 'Todo el progreso se perderá.';

  @override
  String get workoutContinue => 'Continuar';

  @override
  String get workoutDiscard => 'Descartar';

  @override
  String get workoutChooseFirst => 'Elige tu primer entrenamiento';

  @override
  String workoutMinutes(int min) {
    return '$min minutos';
  }

  @override
  String get workoutChest => 'Pecho';

  @override
  String get workoutBack => 'Espalda';

  @override
  String get workoutLegs => 'Piernas';

  @override
  String get workoutShoulders => 'Hombros';

  @override
  String get workoutArms => 'Brazos';

  @override
  String get workoutFullBody => 'Cuerpo completo';

  @override
  String get workoutCardio => 'Cardio';

  @override
  String get workoutCustom => 'Personalizado';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Crea el tuyo';

  @override
  String workoutWorkoutName(String name) {
    return 'Entrenamiento $name';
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
  String get sourcesTitle => 'Fuentes científicas';

  @override
  String get sourcesCategoryCalories => 'Calorías y metabolismo';

  @override
  String get sourcesCategoryMacros => 'Macronutrientes';

  @override
  String get sourcesCategoryBmi => 'Índice de Masa Corporal';

  @override
  String get sourcesCategoryLongevity => 'Puntuación de longevidad';

  @override
  String get sourcesCaloriesDesc =>
      'Ecuación estándar para calcular la Tasa Metabólica Basal (TMB), utilizada por Calora Ai para estimar las necesidades calóricas diarias.';

  @override
  String get sourcesMacrosDesc =>
      'Rangos AMDR establecidos por el Institute of Medicine, utilizados para calcular los objetivos de proteínas, carbohidratos y grasas.';

  @override
  String get sourcesBmiDesc =>
      'Clasificación del IMC utilizada por la OMS para las categorías de bajo peso, peso normal, sobrepeso y obesidad.';

  @override
  String get sourcesLongevityTitle => 'Aviso legal — Indicador estimativo';

  @override
  String get sourcesLongevityDesc =>
      'La puntuación de longevidad que muestra Calora Ai es un indicador estimativo basado en el IMC, la actividad física y los objetivos nutricionales. No constituye un diagnóstico médico ni reemplaza la consulta con un médico.';

  @override
  String get planCitationsHeading => 'Base científica';

  @override
  String get planCitationCalories =>
      '• Calorías: ecuación Mifflin-St Jeor (PMID 2305711)';

  @override
  String get planCitationMacros => '• Macronutrientes: rangos AMDR (NIH)';

  @override
  String get planCitationBmi => '• IMC: clasificación de la OMS';

  @override
  String get planCitationLongevityDisclaimer =>
      'La puntuación de longevidad es un indicador estimativo, no un diagnóstico médico. Consulta a un médico para obtener asesoramiento personalizado.';

  @override
  String get planCitationViewAll => 'Ver todas las fuentes →';

  @override
  String get restorePurchasesTitle => 'Restaurar compras';

  @override
  String get restoreSuccess => '¡Compras restauradas correctamente!';

  @override
  String get restoreNoneFound => 'No se encontraron compras anteriores.';
}
