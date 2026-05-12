// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTagline => 'İyi beslen. Uzun yaşa.';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navRecipes => 'Tarifler';

  @override
  String get navWellness => 'Sağlık';

  @override
  String get navProfile => 'Profil';

  @override
  String get authTagline => 'İyi beslen. Uzun yaşa.';

  @override
  String get authEmailHint => 'E-posta adresinizi girin';

  @override
  String get authEmailInvalid => 'Geçersiz e-posta adresi';

  @override
  String get authPasswordHint => 'Şifrenizi girin';

  @override
  String get authPasswordMinLength => 'Şifre en az 6 karakter olmalıdır';

  @override
  String get authSignIn => 'Giriş yap';

  @override
  String get authSignUp => 'Hesap oluştur';

  @override
  String get authNoAccount => 'Hesabınız yok mu? Oluşturun';

  @override
  String get authHasAccount => 'Zaten hesabınız var mı? Giriş yapın';

  @override
  String get onboardingWelcomeTitle => 'İyi beslen. Uzun yaşa.';

  @override
  String get onboardingStartJourney => 'Yolculuğa başla';

  @override
  String get onboardingTellUsAboutYou => 'Bize kendinizden bahsedin';

  @override
  String get onboardingPersonalizeDesc =>
      'Planınızı kişiselleştirmek için birkaç bilgiye ihtiyacımız var.';

  @override
  String get onboardingFirstName => 'Ad';

  @override
  String get onboardingFirstNameHint => 'Adınız nedir?';

  @override
  String get onboardingSex => 'Cinsiyet';

  @override
  String get onboardingSexMale => 'Erkek';

  @override
  String get onboardingSexFemale => 'Kadın';

  @override
  String get onboardingAge => 'Yaş';

  @override
  String get onboardingWeightKg => 'Kilo (kg)';

  @override
  String get onboardingHeightCm => 'Boy (cm)';

  @override
  String get onboardingContinue => 'Devam';

  @override
  String get onboardingGoalTitle => 'Hedefiniz ne?';

  @override
  String get onboardingActivityTitle => 'Ne kadar aktifsiniz?';

  @override
  String get onboardingDailyPlan => 'Günlük planınız';

  @override
  String get onboardingKcalPerDay => 'kcal / gün';

  @override
  String get onboardingProtein => 'Protein';

  @override
  String get onboardingCarbs => 'Karbonhidrat';

  @override
  String get onboardingFat => 'Yağ';

  @override
  String get onboardingLetsStart => 'Hadi başlayalım!';

  @override
  String get goalLoseWeight => 'Kilo vermek';

  @override
  String get goalMaintain => 'Korumak';

  @override
  String get goalMuscle => 'Kas yapmak';

  @override
  String get goalRemodel => 'Vücut rekomposizyonu';

  @override
  String get goalLongevity => 'Uzun ömür';

  @override
  String get goalPerformance => 'Performans';

  @override
  String get activitySedentary => 'Hareketsiz';

  @override
  String get activitySedentaryDesc => 'Ofis, araba, kanepe. İtiraf ediyorum.';

  @override
  String get activityLightlyActive => 'Hafif aktif';

  @override
  String get activityLightlyActiveDesc =>
      'Kısa yürüyüşler, hafif günlük hareket.';

  @override
  String get activityModeratelyActive => 'Orta düzey aktif';

  @override
  String get activityModeratelyActiveDesc => 'Haftada 3-5 kez egzersiz.';

  @override
  String get activityVeryActive => 'Çok aktif';

  @override
  String get activityVeryActiveDesc => 'Neredeyse her gün yoğun antrenman.';

  @override
  String get activityAthlete => 'Sporcu';

  @override
  String get activityAthleteDesc => 'Günlük performans antrenmanı.';

  @override
  String get greetingMorning => 'Günaydın';

  @override
  String get greetingAfternoon => 'İyi günler';

  @override
  String get greetingEvening => 'İyi akşamlar';

  @override
  String get mealTypeBreakfast => 'Kahvaltı';

  @override
  String get mealTypeLunch => 'Öğle yemeği';

  @override
  String get mealTypeDinner => 'Akşam yemeği';

  @override
  String get mealTypeSnack => 'Atıştırmalık';

  @override
  String get homeCaloriesConsumed => 'kcal tüketildi';

  @override
  String homeRemainingCalories(int count) {
    return '$count kalan';
  }

  @override
  String get homeTodaysMeals => 'Bugünkü öğünler';

  @override
  String get homeAdd => 'Ekle';

  @override
  String get homePhotographFirstMeal => 'İlk öğününüzü fotoğraflayın';

  @override
  String get homeScanFood => 'Yemeğinizi tarayın';

  @override
  String get homeDeleteMealTitle => 'Öğün silinsin mi?';

  @override
  String get homeDeleteMealConfirm => 'Bu işlem geri alınamaz.';

  @override
  String get homeLoadingMealsError => 'Öğünler yüklenirken hata oluştu.';

  @override
  String get waterTitle => 'Su';

  @override
  String waterGlasses(int current, int target) {
    return '$current/$target bardak';
  }

  @override
  String get macroProtein => 'Protein';

  @override
  String get macroCarbs => 'Karbonhidrat';

  @override
  String get macroFat => 'Yağ';

  @override
  String get cameraAddMeal => 'Öğün ekle';

  @override
  String get cameraPhotoOrGallery =>
      'Yemeğinizin fotoğrafını çekin veya bir resim seçin';

  @override
  String get cameraPhotograph => 'Fotoğraf çek';

  @override
  String get cameraOpenCamera => 'Kamerayı aç';

  @override
  String get cameraChooseGallery => 'Galeriden seç';

  @override
  String get cameraSelectExisting => 'Mevcut bir fotoğraf seç';

  @override
  String get cameraAnalyzing => 'Calora Ai analiz ediyor...';

  @override
  String get cameraIdentifying => 'Yiyecekler tanımlanıyor...';

  @override
  String get cameraCalculating => 'Besin değerleri hesaplanıyor...';

  @override
  String get cameraAnalysisError => 'Analiz hatası:';

  @override
  String get analysisKilocalories => 'kilokalori';

  @override
  String get analysisProtein => 'Protein';

  @override
  String get analysisCarbs => 'Karbonhidrat';

  @override
  String get analysisFat => 'Yağ';

  @override
  String get analysisTipTitle => 'Calora Ai İpucu';

  @override
  String get analysisMealType => 'Öğün türü';

  @override
  String get analysisAddToJournal => 'Günlüğe ekle';

  @override
  String get analysisMealAdded => 'Öğün başarıyla eklendi!';

  @override
  String get analysisModify => 'Düzenle';

  @override
  String get analysisRetakePhoto => 'Fotoğrafı yeniden çek';

  @override
  String get analysisUserNotAuth => 'Kullanıcı kimliği doğrulanmamış';

  @override
  String get recipesTitle => 'Tarifler';

  @override
  String get recipesSearchPlaceholder => 'Tarif ara...';

  @override
  String get recipesCategoryAll => 'Tümü';

  @override
  String get recipesCategoryBreakfast => 'Kahvaltı';

  @override
  String get recipesCategoryLunch => 'Öğle yemeği';

  @override
  String get recipesCategoryDinner => 'Akşam yemeği';

  @override
  String get recipesCategorySnack => 'Atıştırmalık';

  @override
  String get recipesCategoryQuick => 'Hızlı';

  @override
  String get recipesCategoryVegetarian => 'Vejetaryen';

  @override
  String get recipesCategoryFavorite => 'Favorites';

  @override
  String get recipesNoResults => 'Tarif bulunamadı';

  @override
  String get recipeNutritionPerServing => 'Porsiyon başına besin değeri';

  @override
  String get recipeIngredients => 'Malzemeler';

  @override
  String get recipePreparationSteps => 'Hazırlık adımları';

  @override
  String get recipeServing => 'porsiyon';

  @override
  String get recipeServings => 'porsiyon';

  @override
  String get recipeAddToJournalToday => 'Bugünkü günlüğe ekle';

  @override
  String get recipeAddedToJournal => 'Bugünkü günlüğe eklendi!';

  @override
  String get recipeMustBeAuth => 'Giriş yapmış olmalısınız';

  @override
  String get recipeAddedFromCollection =>
      'Calora Ai koleksiyonundan tarif eklendi.';

  @override
  String get addRecipeTitle => 'Tarif ekle';

  @override
  String get addRecipeQuote => 'Yalnız kendimiz için doğmadık';

  @override
  String get addRecipeRecipeName => 'Başlık';

  @override
  String get addRecipeRecipeNameHint => 'Tarif adı';

  @override
  String get addRecipePhoto => 'Fotoğraf';

  @override
  String get addRecipeChoosePhoto => 'Fotoğraf seç';

  @override
  String get addRecipeChangePhoto => 'Fotoğrafı değiştir';

  @override
  String get addRecipeIngredients => 'Malzemeler';

  @override
  String get addRecipeIngredient => 'Malzeme';

  @override
  String get addRecipeQuantity => 'Miktar';

  @override
  String get addRecipeAddIngredient => 'Malzeme ekle';

  @override
  String get addRecipeSteps => 'Hazırlık adımları';

  @override
  String get addRecipeDescribeStep => 'Adımı açıklayın...';

  @override
  String get addRecipeAddStep => 'Adım ekle';

  @override
  String get addRecipeNextStep => 'Add next step';

  @override
  String get addRecipePrepTime => 'Hazırlık süresi (dk)';

  @override
  String get addRecipeServingsCount => 'Porsiyon';

  @override
  String get addRecipeCaloriesPerServing => 'Porsiyon başına kalori';

  @override
  String get addRecipeMacrosPerServing => 'Porsiyon başına makrolar';

  @override
  String get addRecipeProteinG => 'Protein (g)';

  @override
  String get addRecipeCarbsG => 'Karbonhidrat (g)';

  @override
  String get addRecipeFatG => 'Yağ (g)';

  @override
  String get addRecipeCategory => 'Kategori';

  @override
  String get addRecipeSave => 'Tarifi kaydet';

  @override
  String get addRecipeSuccess => 'Tarif başarıyla eklendi!';

  @override
  String get addRecipeError => 'Kayıt hatası. Tekrar deneyin.';

  @override
  String get addRecipeAtLeastOneIngredient => 'En az bir malzeme ekleyin.';

  @override
  String get addRecipeAtLeastOneStep => 'En az bir hazırlık adımı ekleyin.';

  @override
  String get addRecipeEnterTitle => 'Bir başlık girin';

  @override
  String get addRecipeRequired => 'Zorunlu';

  @override
  String get wellnessExercisesForYou => 'Sizin için egzersizler';

  @override
  String get wellnessLongevityTips => 'Uzun yaşam için ipuçları';

  @override
  String get wellnessLongevityScore => 'Uzun ömür puanınız';

  @override
  String get wellnessLongevityScoreDesc =>
      'Seri, kalori uyumu ve egzersizlere göre hesaplanır';

  @override
  String wellnessConsecutiveDays(int count) {
    return '$count ardışık gün';
  }

  @override
  String get wellnessBodyRemodeling => 'Vücut rekomposizyonu';

  @override
  String get wellnessRecommendedExercises => 'Önerilen egzersizler';

  @override
  String get wellnessRomeNotBuilt => 'Roma bir günde kurulmadı';

  @override
  String get exerciseStretchingName => 'Sabah esneme';

  @override
  String get exerciseStretchingDesc =>
      'Esneklik ve enerji için 10 dakika esneme.';

  @override
  String get exerciseSquatsName => 'Squat';

  @override
  String get exerciseSquatsDesc =>
      '3 set × 15 tekrar. Güçlü bir vücudun temeli.';

  @override
  String get exerciseGluteBridgeName => 'Kalça Köprüsü';

  @override
  String get exerciseGluteBridgeDesc =>
      '3 set × 20 tekrar. Vücut rekomposizyonu için mükemmel.';

  @override
  String get exercisePlankName => 'Plank';

  @override
  String get exercisePlankDesc => '3 × 45 saniye. Güçlü merkez = zarif duruş.';

  @override
  String get exercisePostMealWalkName => 'Yemek sonrası yürüyüş';

  @override
  String get exercisePostMealWalkDesc =>
      '15 dakika hafif yürüyüş. Kan şekerini %30 düşürür.';

  @override
  String get exerciseBreathingName => '4-7-8 Nefes Egzersizi';

  @override
  String get exerciseBreathingDesc =>
      '4 sn nefes al, 7 sn tut, 8 sn ver. Stresi azaltır.';

  @override
  String get tipHydrationTitle => 'Sabah hidrasyonu';

  @override
  String get tipHydrationDesc =>
      'Sabah bir bardak su metabolizmanızı harekete geçirir.';

  @override
  String get tipHarvardPlateTitle => 'Harvard Tabağı';

  @override
  String get tipHarvardPlateDesc => '½ sebze, ¼ protein, ¼ tam tahıl.';

  @override
  String get tipPostMealWalkTitle => 'Yemek sonrası yürüyüş';

  @override
  String get tipPostMealWalkDesc =>
      '15 dakika yürüyüş kan şekerini %30 düşürür.';

  @override
  String get tipSleepTitle => '7-8 saat uyku';

  @override
  String get tipSleepDesc => 'Kaliteli uyku sağlığın temelidir.';

  @override
  String get tipOmega3Title => 'Omega-3';

  @override
  String get tipOmega3Desc => 'Haftada 2-3 kez yağlı balık.';

  @override
  String get tipStressTitle => 'Stres ve kortizol';

  @override
  String get tipStressDesc => 'Meditasyon kortizolü ve iltihabı azaltır.';

  @override
  String get tipEatRainbowTitle => 'Gökkuşağını yiyin';

  @override
  String get tipEatRainbowDesc =>
      'Tabaklarınız ne kadar renkli olursa o kadar sağlıklı.';

  @override
  String get tipMuscleTitle => 'Kas = uzun ömür';

  @override
  String get tipMuscleDesc => 'Kas kütlesi uzun ömrün en iyi göstergesidir.';

  @override
  String get tipSocialTitle => 'Sosyal bağlantılar';

  @override
  String get tipSocialDesc =>
      'Sağlıklı sosyal ilişkiler yaşam süresini uzatır.';

  @override
  String get tipHydrationStudy =>
      'Yeterli hidrasyon metabolizma, vücut sıcaklığı düzenleme ve organ fonksiyonu için gereklidir. Hafif dehidrasyon bile bilişsel ve fiziksel performansı bozabilir.';

  @override
  String get tipHarvardPlateStudy =>
      'Sebzeler (tabağın yarısı), tam tahıllar ve yağsız protein açısından zengin bir diyet kronik hastalık riskini %25\'e kadar azaltır.';

  @override
  String get tipPostMealWalkStudy =>
      'Yemeklerden sonra sadece 2-5 dakika hafif yürüyüş kan şekeri artışlarını önemli ölçüde azaltır.';

  @override
  String get tipSleepStudy =>
      '1,3 milyon katılımcıyla meta-analiz: 7-8 saat uyku en düşük ölüm riskiyle ilişkilidir.';

  @override
  String get tipOmega3Study =>
      'Balıktan düzenli omega-3 yağ asidi tüketimi kardiyovasküler ölüm oranını %8 azaltır.';

  @override
  String get tipStressStudy =>
      'Farkındalık meditasyonunun kortizol seviyelerini önemli ölçüde düşürdüğünü gösteren sistematik derleme.';

  @override
  String get tipEatRainbowStudy =>
      'Günde 5 çeşitli meyve ve sebze tüketimi %13 daha düşük genel ölüm oranıyla ilişkilendirildi.';

  @override
  String get tipMuscleStudy =>
      'Kavrama gücü, sistolik kan basıncından daha güçlü bir ölüm tahmincisidir.';

  @override
  String get tipSocialStudy =>
      '308.849 katılımcıyla meta-analiz: güçlü sosyal ilişkiler hayatta kalma olasılığını %50 artırır.';

  @override
  String get wellnessTapToReadStudy => 'Çalışmayı okumak için dokunun';

  @override
  String wellnessStudyBy(String authors, String journal, String year) {
    return '$authors çalışması, $journal ($year)';
  }

  @override
  String get wellnessReadFullStudy => 'Tam çalışmayı oku';

  @override
  String get profileActiveDays => 'Aktif günler';

  @override
  String get profileMealsLogged => 'Kaydedilen öğünler';

  @override
  String get profileAverageCalories => 'Ort. kalori';

  @override
  String get profileAchievements => 'Başarılar';

  @override
  String get profileBadgeFirstStep => 'İlk adım';

  @override
  String get profileBadge7Days => '7 ardışık gün';

  @override
  String get profileBadge30Days => '30 gün';

  @override
  String get profileBadge50Meals => '50 öğün kaydı';

  @override
  String get profileBadgeFirstRecipe => 'İlk tarif';

  @override
  String get profileBadge100Days => '100 gün';

  @override
  String get profileYourWeight => 'Kilonuz';

  @override
  String get profileNoRecordYet => 'Henüz kayıt yok';

  @override
  String get profileAddWeight => 'Kilo ekle';

  @override
  String get profileWeightKgPlaceholder => 'kg';

  @override
  String get profileSave => 'Kaydet';

  @override
  String get profileWeeklyCalories => 'Haftalık kaloriler';

  @override
  String get profileSettings => 'Ayarlar';

  @override
  String get profileDarkMode => 'Karanlık mod';

  @override
  String get profileDarkModeAutomatic => 'Sistemle otomatik olarak değişir';

  @override
  String get profileNotifications => 'Bildirimler';

  @override
  String get profileUnits => 'Birimler';

  @override
  String get profileMetric => 'Metrik';

  @override
  String get profileSignOut => 'Çıkış yap';

  @override
  String get profileLanguage => 'Dil';

  @override
  String get commonCancel => 'İptal';

  @override
  String get commonDelete => 'Sil';

  @override
  String get commonError => 'Hata';

  @override
  String get commonSave => 'Kaydet';

  @override
  String get commonMeal => 'Öğün';

  @override
  String get commonExcellentChoice => 'Mükemmel seçim!';

  @override
  String get proverbMensSana => 'Sağlam kafa sağlam vücutta bulunur';

  @override
  String get proverbNullaDies => 'İlerlemesiz gün olmasın';

  @override
  String get proverbGuttaCavat =>
      'Damla damla göl olur, süreklilik yoğunluğu yener';

  @override
  String get proverbFestinaLente =>
      'Yavaş yavaş acele et, sonuçlar zamanla gelir';

  @override
  String get proverbFaberEst => 'Herkes kendi kaderinin mimarıdır';

  @override
  String get proverbPerAspera => 'Zorlukların içinden yıldızlara';

  @override
  String get proverbInMedio => 'Erdem dengede durur';

  @override
  String get proverbOmulSfinteste => 'Alışkanlıklarınıza siz değer katarsınız';

  @override
  String get proverbGrijaDeAzi => 'Bugünkü özen yarının zararını önler';

  @override
  String get proverbCineSeScola => 'Erken kalkan yol alır';

  @override
  String get proverbPicaturaMica => 'Küçük damla büyük taşı deler';

  @override
  String get cameraAddFood => 'Yiyecek ekle';

  @override
  String get cameraAddFoodDesc => 'Ekleme yöntemini seçin';

  @override
  String get cameraScanFood => 'Yiyecek tara';

  @override
  String get cameraScanFoodDesc => 'Fotoğraf çekin veya galeriden seçin';

  @override
  String get cameraScanBarcode => 'Barkod';

  @override
  String get cameraScanBarcodeDesc => 'Ürün barkodunu tarayın';

  @override
  String get cameraScanLabel => 'Besin etiketi';

  @override
  String get cameraScanLabelDesc => 'Etiketin fotoğrafını çekin';

  @override
  String get cameraManualEntry => 'Manuel giriş';

  @override
  String get cameraManualEntryDesc => 'Besin değerlerini girin';

  @override
  String get cameraScanFridge => 'Buzdolabını tara';

  @override
  String get cameraScanFridgeDesc => 'Malzemelerden tarifler keşfedin';

  @override
  String get manualEntryTitle => 'Manuel olarak ekle';

  @override
  String get manualEntryFoodName => 'Yiyecek adı';

  @override
  String get manualEntryFoodNameHint => 'ör. Tavuk göğsü';

  @override
  String get manualEntryEstimate => 'Yapay zeka ile tahmin et';

  @override
  String get manualEntryEstimating => 'Değerler tahmin ediliyor...';

  @override
  String get manualEntryEstimated =>
      'Değerler yapay zeka tarafından tahmin edildi';

  @override
  String get manualEntryOrManual => 'veya manuel olarak doldurun';

  @override
  String get manualEntryCalories => 'Kalori (kcal)';

  @override
  String get manualEntryProtein => 'Protein (g)';

  @override
  String get manualEntryCarbs => 'Karbonhidrat (g)';

  @override
  String get manualEntryFat => 'Yağ (g)';

  @override
  String get manualEntryQuantity => 'Miktar';

  @override
  String get manualEntryQuantityHint => 'ör. 200g, 1 adet';

  @override
  String get manualEntryAdd => 'Günlüğe ekle';

  @override
  String get manualEntrySuccess => 'Yiyecek başarıyla eklendi!';

  @override
  String get manualEntryRequiredField => 'Zorunlu alan';

  @override
  String get manualEntryInvalidNumber => 'Geçerli bir sayı girin';

  @override
  String get manualEntryNegativeError => 'Negatif olamaz';

  @override
  String get manualEntryHighCalorieWarning => 'Öğün başına 2000 kcal üzeri';

  @override
  String get wellnessScoreStreak => 'Seri';

  @override
  String get wellnessScoreExercises => 'Egzersizler';

  @override
  String get wellnessScoreNutrition => 'Beslenme';

  @override
  String get wellnessScoreConsistency => 'Tutarlılık';

  @override
  String wellnessExercisePoints(int points) {
    return '+$points puan';
  }

  @override
  String get wellnessProfileError => 'Profil yüklenirken hata oluştu.';

  @override
  String get barcodeTitle => 'Barkod tara';

  @override
  String get barcodePointCamera => 'Kamerayı barkoda doğrultun';

  @override
  String get barcodeProductNotFound => 'Ürün bulunamadı';

  @override
  String get barcodeProductNotFoundDesc => 'Bu ürün veritabanında bulunmuyor';

  @override
  String get barcodeTryAgain => 'Tekrar dene';

  @override
  String get barcodeAddToJournal => 'Günlüğe ekle';

  @override
  String get barcodeNutritionPer100g => '100g başına besin değeri';

  @override
  String get barcodeServingSize => 'Porsiyon büyüklüğü';

  @override
  String get barcodeNoNutrition => 'Besin bilgisi mevcut değil';

  @override
  String get barcodeProductAdded => 'Ürün başarıyla eklendi!';

  @override
  String get barcodeServings => 'Porsiyon';

  @override
  String get labelScanTitle => 'Etiket tara';

  @override
  String get labelScanDesc => 'Besin etiketinin fotoğrafını çekin';

  @override
  String get labelAnalyzing => 'Besin etiketi okunuyor...';

  @override
  String get fridgeScanTitle => 'Buzdolabını tara';

  @override
  String get fridgeScanDesc => 'Buzdolabınızın içeriğini fotoğraflayın';

  @override
  String get fridgeAnalyzing => 'Buzdolabı içeriği analiz ediliyor...';

  @override
  String get fridgeIdentifying => 'Malzemeler tanımlanıyor...';

  @override
  String get fridgeFindingRecipes => 'Uygun tarifler aranıyor...';

  @override
  String get fridgeIngredientsFound => 'Bulunan malzemeler';

  @override
  String get fridgeSuggestedRecipes => 'Önerilen tarifler';

  @override
  String get fridgeNoRecipesFound => 'Uygun tarif bulunamadı';

  @override
  String get fridgeCookThis => 'Bunu pişir';

  @override
  String fridgeServings(int count) {
    return '$count porsiyon';
  }

  @override
  String fridgeMinutes(int count) {
    return '$count dk';
  }

  @override
  String get languageSelectionTitle => 'Dil seçin';

  @override
  String get languageSelectionContinue => 'Devam';

  @override
  String get recipeCatBreakfast => 'Kahvaltı';

  @override
  String get recipeCatLunch => 'Öğle Yemeği';

  @override
  String get recipeCatDinner => 'Akşam Yemeği';

  @override
  String get recipeCatSnack => 'Atıştırmalık';

  @override
  String get recipeByAuthor => 'tarafından';

  @override
  String get recipeDetailError => 'Hata';

  @override
  String get recipeTitle_local_1 => 'Sebzeli Omlet';

  @override
  String get recipeCat_local_1 => 'Kahvaltı';

  @override
  String get recipeIng_local_1_0 => 'Yumurta';

  @override
  String get recipeIngQty_local_1_0 => '3 adet';

  @override
  String get recipeIng_local_1_1 => 'Kırmızı biber';

  @override
  String get recipeIngQty_local_1_1 => '½ adet';

  @override
  String get recipeIng_local_1_2 => 'Kiraz domates';

  @override
  String get recipeIngQty_local_1_2 => '5 adet';

  @override
  String get recipeIng_local_1_3 => 'Taze soğan';

  @override
  String get recipeIngQty_local_1_3 => '2 dal';

  @override
  String get recipeIng_local_1_4 => 'Beyaz peynir';

  @override
  String get recipeIngQty_local_1_4 => '30g';

  @override
  String get recipeIng_local_1_5 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_1_5 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_1_6 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_1_6 => 'tadına göre';

  @override
  String get recipeStep_local_1_0 =>
      'Yumurtaları bir kasede tuz ve karabiberle çırpın.';

  @override
  String get recipeStep_local_1_1 =>
      'Biberi ve kiraz domatesleri küçük küpler halinde, taze soğanı ince halkalar halinde doğrayın.';

  @override
  String get recipeStep_local_1_2 =>
      'Yapışmaz tavada zeytinyağını orta ateşte kızdırın.';

  @override
  String get recipeStep_local_1_3 =>
      'Çırpılmış yumurtaları dökün ve 1-2 dakika pişmeye bırakın.';

  @override
  String get recipeStep_local_1_4 =>
      'Sebzeleri ve ufalanmış beyaz peyniri ekleyin, omleti katlayın ve 2 dakika daha pişirin.';

  @override
  String get recipeTitle_local_2 => 'Izgara Tavuk Göğsü';

  @override
  String get recipeCat_local_2 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_2_0 => 'Tavuk göğsü';

  @override
  String get recipeIngQty_local_2_0 => '200g';

  @override
  String get recipeIng_local_2_1 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_2_1 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_2_2 => 'Sarımsak';

  @override
  String get recipeIngQty_local_2_2 => '2 diş';

  @override
  String get recipeIng_local_2_3 => 'Limon';

  @override
  String get recipeIngQty_local_2_3 => '½ adet';

  @override
  String get recipeIng_local_2_4 => 'Kuru kekik';

  @override
  String get recipeIngQty_local_2_4 => '1 çay kaşığı';

  @override
  String get recipeIng_local_2_5 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_2_5 => 'tadına göre';

  @override
  String get recipeIng_local_2_6 => 'Karışık yeşillik';

  @override
  String get recipeIngQty_local_2_6 => 'servis için';

  @override
  String get recipeStep_local_2_0 =>
      'Tavuk göğsünü zeytinyağı, ezilmiş sarımsak, limon suyu, kekik, tuz ve karabiberle 10 dakika marine edin.';

  @override
  String get recipeStep_local_2_1 =>
      'Izgarayı veya ızgara tavayı yüksek ateşte ısıtın.';

  @override
  String get recipeStep_local_2_2 =>
      'Tavuğu her iki tarafta 5-6 dakika altın rengi ızgara çizgileri oluşana kadar pişirin.';

  @override
  String get recipeStep_local_2_3 => 'Eti kesmeden önce 3 dakika dinlendirin.';

  @override
  String get recipeStep_local_2_4 =>
      'Karışık yeşillik üzerinde dilimlenmiş olarak bir dilim limonla servis yapın.';

  @override
  String get recipeTitle_local_3 => 'Overnight Oats';

  @override
  String get recipeCat_local_3 => 'Kahvaltı';

  @override
  String get recipeIng_local_3_0 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_3_0 => '60g';

  @override
  String get recipeIng_local_3_1 => 'Badem sütü';

  @override
  String get recipeIngQty_local_3_1 => '150ml';

  @override
  String get recipeIng_local_3_2 => 'Yunan yoğurdu';

  @override
  String get recipeIngQty_local_3_2 => '50g';

  @override
  String get recipeIng_local_3_3 => 'Chia tohumu';

  @override
  String get recipeIngQty_local_3_3 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_3_4 => 'Bal';

  @override
  String get recipeIngQty_local_3_4 => '1 çay kaşığı';

  @override
  String get recipeIng_local_3_5 => 'Karışık meyveler';

  @override
  String get recipeIngQty_local_3_5 => '50g';

  @override
  String get recipeIng_local_3_6 => 'Muz';

  @override
  String get recipeIngQty_local_3_6 => '½ adet';

  @override
  String get recipeStep_local_3_0 =>
      'Yulaf ezmesi, badem sütü, yoğurt ve chia tohumlarını bir kavanozda karıştırın.';

  @override
  String get recipeStep_local_3_1 => 'Balı ekleyip iyice karıştırın.';

  @override
  String get recipeStep_local_3_2 =>
      'Kapatıp gece boyunca buzdolabında bekletin (en az 6 saat).';

  @override
  String get recipeStep_local_3_3 =>
      'Sabah muz dilimleri ve karışık meyvelerle süsleyin.';

  @override
  String get recipeTitle_local_4 => 'Smoothie Bowl';

  @override
  String get recipeCat_local_4 => 'Kahvaltı';

  @override
  String get recipeIng_local_4_0 => 'Dondurulmuş muz';

  @override
  String get recipeIngQty_local_4_0 => '1 adet';

  @override
  String get recipeIng_local_4_1 => 'Dondurulmuş karışık meyveler';

  @override
  String get recipeIngQty_local_4_1 => '100g';

  @override
  String get recipeIng_local_4_2 => 'Hindistancevizi sütü';

  @override
  String get recipeIngQty_local_4_2 => '80ml';

  @override
  String get recipeIng_local_4_3 => 'Granola';

  @override
  String get recipeIngQty_local_4_3 => '30g';

  @override
  String get recipeIng_local_4_4 => 'Keten tohumu';

  @override
  String get recipeIngQty_local_4_4 => '1 çay kaşığı';

  @override
  String get recipeIng_local_4_5 => 'Kivi';

  @override
  String get recipeIngQty_local_4_5 => '½ adet';

  @override
  String get recipeStep_local_4_0 =>
      'Dondurulmuş muzu, meyveleri ve hindistancevizi sütünü koyu ve kremamsı olana kadar blenderdan geçirin.';

  @override
  String get recipeStep_local_4_1 => 'Karışımı kaseye dökün.';

  @override
  String get recipeStep_local_4_2 =>
      'Granola, kivi dilimleri ve keten tohumuyla süsleyin.';

  @override
  String get recipeTitle_local_5 => 'Avokado Toast';

  @override
  String get recipeCat_local_5 => 'Kahvaltı';

  @override
  String get recipeIng_local_5_0 => 'Tam buğday ekmeği';

  @override
  String get recipeIngQty_local_5_0 => '2 dilim';

  @override
  String get recipeIng_local_5_1 => 'Olgun avokado';

  @override
  String get recipeIngQty_local_5_1 => '1 adet';

  @override
  String get recipeIng_local_5_2 => 'Limon';

  @override
  String get recipeIngQty_local_5_2 => 'birkaç damla';

  @override
  String get recipeIng_local_5_3 => 'Kiraz domates';

  @override
  String get recipeIngQty_local_5_3 => '4 adet';

  @override
  String get recipeIng_local_5_4 => 'Pul biber';

  @override
  String get recipeIngQty_local_5_4 => 'isteğe bağlı';

  @override
  String get recipeIng_local_5_5 => 'Deniz tuzu';

  @override
  String get recipeIngQty_local_5_5 => 'bir tutam';

  @override
  String get recipeStep_local_5_0 =>
      'Tam buğday ekmeği dilimlerini çıtır olana kadar kızartın.';

  @override
  String get recipeStep_local_5_1 =>
      'Avokadoyu soyup çatalla ezin, limon suyu ve tuz ekleyin.';

  @override
  String get recipeStep_local_5_2 => 'Avokado püresi kızarmış ekmeklere sürün.';

  @override
  String get recipeStep_local_5_3 =>
      'Yarıya kesilmiş kiraz domates ve pul biberle süsleyin.';

  @override
  String get recipeTitle_local_6 => 'Yunan Salatası';

  @override
  String get recipeCat_local_6 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_6_0 => 'Salatalık';

  @override
  String get recipeIngQty_local_6_0 => '1 adet';

  @override
  String get recipeIng_local_6_1 => 'Domates';

  @override
  String get recipeIngQty_local_6_1 => '2 adet';

  @override
  String get recipeIng_local_6_2 => 'Yeşil biber';

  @override
  String get recipeIngQty_local_6_2 => '1 adet';

  @override
  String get recipeIng_local_6_3 => 'Kırmızı soğan';

  @override
  String get recipeIngQty_local_6_3 => '½ adet';

  @override
  String get recipeIng_local_6_4 => 'Kalamata zeytin';

  @override
  String get recipeIngQty_local_6_4 => '50g';

  @override
  String get recipeIng_local_6_5 => 'Beyaz peynir';

  @override
  String get recipeIngQty_local_6_5 => '80g';

  @override
  String get recipeIng_local_6_6 => 'Sızma zeytinyağı';

  @override
  String get recipeIngQty_local_6_6 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_6_7 => 'Kuru kekik';

  @override
  String get recipeIngQty_local_6_7 => '½ çay kaşığı';

  @override
  String get recipeStep_local_6_0 =>
      'Salatalık, domates ve biberi büyük parçalar halinde kesin.';

  @override
  String get recipeStep_local_6_1 =>
      'Kırmızı soğanı ince yarım ay dilimler halinde kesin.';

  @override
  String get recipeStep_local_6_2 =>
      'Sebzeleri büyük bir kasede birleştirin, zeytinleri ekleyin.';

  @override
  String get recipeStep_local_6_3 =>
      'Beyaz peyniri üzerine koyun (bütün veya ufalanmış).';

  @override
  String get recipeStep_local_6_4 => 'Zeytinyağıyla gezdirip kekik serpin.';

  @override
  String get recipeTitle_local_7 => 'Ton Balıklı Makarna';

  @override
  String get recipeCat_local_7 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_7_0 => 'Tam buğday penne';

  @override
  String get recipeIngQty_local_7_0 => '100g';

  @override
  String get recipeIng_local_7_1 => 'Konserve ton balığı';

  @override
  String get recipeIngQty_local_7_1 => '1 kutu';

  @override
  String get recipeIng_local_7_2 => 'Kiraz domates';

  @override
  String get recipeIngQty_local_7_2 => '8 adet';

  @override
  String get recipeIng_local_7_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_7_3 => '2 diş';

  @override
  String get recipeIng_local_7_4 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_7_4 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_7_5 => 'Taze fesleğen';

  @override
  String get recipeIngQty_local_7_5 => 'birkaç yaprak';

  @override
  String get recipeIng_local_7_6 => 'Parmesan';

  @override
  String get recipeIngQty_local_7_6 => '15g';

  @override
  String get recipeStep_local_7_0 =>
      'Makarnayı paket üzerindeki talimata göre haşlayın.';

  @override
  String get recipeStep_local_7_1 => 'Süzün ve 50 ml haşlama suyunu ayırın.';

  @override
  String get recipeStep_local_7_2 =>
      'Büyük bir tavada sarımsağı zeytinyağında 30 saniye soteleyin.';

  @override
  String get recipeStep_local_7_3 =>
      'Yarıya kesilmiş kiraz domatesleri ekleyip 3-4 dakika pişirin.';

  @override
  String get recipeStep_local_7_4 =>
      'Süzülmüş ton balığını ve haşlanmış makarnayı ekleyin, biraz haşlama suyu ilave edin.';

  @override
  String get recipeTitle_local_8 => 'Kremalı Domates Çorbası';

  @override
  String get recipeCat_local_8 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_8_0 => 'Konserve kavrulmuş domates';

  @override
  String get recipeIngQty_local_8_0 => '400g';

  @override
  String get recipeIng_local_8_1 => 'Soğan';

  @override
  String get recipeIngQty_local_8_1 => '1 adet';

  @override
  String get recipeIng_local_8_2 => 'Sarımsak';

  @override
  String get recipeIngQty_local_8_2 => '3 diş';

  @override
  String get recipeIng_local_8_3 => 'Sebze suyu';

  @override
  String get recipeIngQty_local_8_3 => '200ml';

  @override
  String get recipeIng_local_8_4 => 'Krema';

  @override
  String get recipeIngQty_local_8_4 => '50ml';

  @override
  String get recipeIng_local_8_5 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_8_5 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_8_6 => 'Kuru fesleğen';

  @override
  String get recipeIngQty_local_8_6 => '1 çay kaşığı';

  @override
  String get recipeIng_local_8_7 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_8_7 => 'tadına göre';

  @override
  String get recipeStep_local_8_0 =>
      'Doğranmış soğan ve sarımsağı zeytinyağında 3-4 dakika kavurun.';

  @override
  String get recipeStep_local_8_1 =>
      'Konserve domatesleri, sebze suyunu ve fesleğeni ekleyin.';

  @override
  String get recipeStep_local_8_2 => '15 dakika kaynatın.';

  @override
  String get recipeStep_local_8_3 =>
      'El blenderiyle pürüzsüz olana kadar çekin.';

  @override
  String get recipeStep_local_8_4 =>
      'Kremayı ekleyip karıştırın, tuz ve karabiberle tatlandırın.';

  @override
  String get recipeTitle_local_9 => 'Izgara Somon';

  @override
  String get recipeCat_local_9 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_9_0 => 'Somon fileto';

  @override
  String get recipeIngQty_local_9_0 => '180g';

  @override
  String get recipeIng_local_9_1 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_9_1 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_9_2 => 'Limon';

  @override
  String get recipeIngQty_local_9_2 => '1 adet';

  @override
  String get recipeIng_local_9_3 => 'Taze dereotu';

  @override
  String get recipeIngQty_local_9_3 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_9_4 => 'Kuşkonmaz';

  @override
  String get recipeIngQty_local_9_4 => '100g';

  @override
  String get recipeIng_local_9_5 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_9_5 => 'tadına göre';

  @override
  String get recipeStep_local_9_0 =>
      'Somon filetosunu tuz, karabiber ve limon suyuyla tatlandırın.';

  @override
  String get recipeStep_local_9_1 => 'Izgarayı yüksek ateşte ısıtın.';

  @override
  String get recipeStep_local_9_2 => 'Somonu zeytinyağıyla fırçalayın.';

  @override
  String get recipeStep_local_9_3 =>
      'Somunu derisi altta olacak şekilde 4 dakika ızgara yapın, çevirip 3 dakika daha pişirin.';

  @override
  String get recipeStep_local_9_4 =>
      'Bu arada yağlanmış kuşkonmazı 3-4 dakika ızgara yapın.';

  @override
  String get recipeTitle_local_10 => 'Sezar Salatası';

  @override
  String get recipeCat_local_10 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_10_0 => 'Marul';

  @override
  String get recipeIngQty_local_10_0 => '1 büyük';

  @override
  String get recipeIng_local_10_1 => 'Izgara tavuk göğsü';

  @override
  String get recipeIngQty_local_10_1 => '120g';

  @override
  String get recipeIng_local_10_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_10_2 => '30g';

  @override
  String get recipeIng_local_10_3 => 'Kruton';

  @override
  String get recipeIngQty_local_10_3 => '30g';

  @override
  String get recipeIng_local_10_4 => 'Sezar sosu';

  @override
  String get recipeIngQty_local_10_4 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_10_5 => 'Limon';

  @override
  String get recipeIngQty_local_10_5 => 'birkaç damla';

  @override
  String get recipeStep_local_10_0 =>
      'Marul yapraklarını yıkayıp büyük parçalar halinde koparın.';

  @override
  String get recipeStep_local_10_1 =>
      'Pişmiş tavuk göğsünü ince şeritler halinde kesin.';

  @override
  String get recipeStep_local_10_2 => 'Marulu Sezar sosuyla karıştırın.';

  @override
  String get recipeStep_local_10_3 =>
      'Üzerine tavuk, kruton ve rendelenmiş parmesan koyun.';

  @override
  String get recipeStep_local_10_4 =>
      'Birkaç damla limon sıkıp hemen servis yapın.';

  @override
  String get recipeTitle_local_11 => 'Peynirli Polenta';

  @override
  String get recipeCat_local_11 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_11_0 => 'Mısır unu';

  @override
  String get recipeIngQty_local_11_0 => '100g';

  @override
  String get recipeIng_local_11_1 => 'Su';

  @override
  String get recipeIngQty_local_11_1 => '400ml';

  @override
  String get recipeIng_local_11_2 => 'Telemea peyniri';

  @override
  String get recipeIngQty_local_11_2 => '80g';

  @override
  String get recipeIng_local_11_3 => 'Ekşi krema';

  @override
  String get recipeIngQty_local_11_3 => '50g';

  @override
  String get recipeIng_local_11_4 => 'Tereyağı';

  @override
  String get recipeIngQty_local_11_4 => '15g';

  @override
  String get recipeIng_local_11_5 => 'Tuz';

  @override
  String get recipeIngQty_local_11_5 => '½ çay kaşığı';

  @override
  String get recipeStep_local_11_0 => 'Tuzlu suyu bir tencerede kaynatın.';

  @override
  String get recipeStep_local_11_1 =>
      'Kaynadığında mısır ununu sürekli karıştırarak yavaş yavaş ekleyin.';

  @override
  String get recipeStep_local_11_2 =>
      'Kısık ateşte ara sıra karıştırarak 20 dakika pişirin.';

  @override
  String get recipeStep_local_11_3 =>
      'Sıcak polentayı ufalanmış telemea peyniri, ekşi krema ve bir parça tereyağıyla servis yapın.';

  @override
  String get recipeTitle_local_12 => 'Buddha Bowl';

  @override
  String get recipeCat_local_12 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_12_0 => 'Esmer pirinç';

  @override
  String get recipeIngQty_local_12_0 => '80g (kuru)';

  @override
  String get recipeIng_local_12_1 => 'Konserve nohut';

  @override
  String get recipeIngQty_local_12_1 => '100g';

  @override
  String get recipeIng_local_12_2 => 'Avokado';

  @override
  String get recipeIngQty_local_12_2 => '½ adet';

  @override
  String get recipeIng_local_12_3 => 'Edamame';

  @override
  String get recipeIngQty_local_12_3 => '50g';

  @override
  String get recipeIng_local_12_4 => 'Havuç';

  @override
  String get recipeIngQty_local_12_4 => '1 adet';

  @override
  String get recipeIng_local_12_5 => 'Kırmızı lahana';

  @override
  String get recipeIngQty_local_12_5 => '50g';

  @override
  String get recipeIng_local_12_6 => 'Tahin sosu';

  @override
  String get recipeIngQty_local_12_6 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_12_7 => 'Susam';

  @override
  String get recipeIngQty_local_12_7 => '1 çay kaşığı';

  @override
  String get recipeStep_local_12_0 =>
      'Esmer pirinci paket üzerindeki talimata göre pişirin.';

  @override
  String get recipeStep_local_12_1 =>
      'Havucu rendeleyip kırmızı lahanayı ince şeritler halinde kesin.';

  @override
  String get recipeStep_local_12_2 => 'Avokadoyu dilimleyin.';

  @override
  String get recipeStep_local_12_3 =>
      'Nohutları tavada bir tutam kırmızı biber ve tuzla 3 dakika ısıtın.';

  @override
  String get recipeStep_local_12_4 =>
      'Her şeyi kaseye yerleştirin: pirinç, nohut, avokado, edamame, havuç, lahana.';

  @override
  String get recipeTitle_local_13 => 'Proteinli Pankek';

  @override
  String get recipeCat_local_13 => 'Kahvaltı';

  @override
  String get recipeIng_local_13_0 => 'Olgun muz';

  @override
  String get recipeIngQty_local_13_0 => '1 adet';

  @override
  String get recipeIng_local_13_1 => 'Yumurta';

  @override
  String get recipeIngQty_local_13_1 => '2 adet';

  @override
  String get recipeIng_local_13_2 => 'Vanilya whey protein';

  @override
  String get recipeIngQty_local_13_2 => '30g';

  @override
  String get recipeIng_local_13_3 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_13_3 => '30g';

  @override
  String get recipeIng_local_13_4 => 'Kabartma tozu';

  @override
  String get recipeIngQty_local_13_4 => 'bir tutam';

  @override
  String get recipeIng_local_13_5 => 'Karışık meyveler';

  @override
  String get recipeIngQty_local_13_5 => 'süslemek için';

  @override
  String get recipeIng_local_13_6 => 'Akçaağaç şurubu';

  @override
  String get recipeIngQty_local_13_6 => '1 çay kaşığı';

  @override
  String get recipeStep_local_13_0 =>
      'Muz, yumurta, protein tozu, yulaf ve kabartma tozunu pürüzsüz bir hamur olana kadar blenderdan geçirin.';

  @override
  String get recipeStep_local_13_1 =>
      'Yapışmaz tavayı orta-kısık ateşte ısıtın.';

  @override
  String get recipeStep_local_13_2 =>
      'Her pankek için yaklaşık 2 yemek kaşığı hamur dökün.';

  @override
  String get recipeStep_local_13_3 =>
      'Bir tarafta 2 dakika pişirin (kabarcıklar oluşana kadar), çevirip 1 dakika pişirin.';

  @override
  String get recipeStep_local_13_4 =>
      'Karışık meyveler ve bir miktar akçaağaç şurubuyla üst üste dizilmiş servis yapın.';

  @override
  String get recipeTitle_local_14 => 'Tavuklu Wrap';

  @override
  String get recipeCat_local_14 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_14_0 => 'Tam buğday tortilla';

  @override
  String get recipeIngQty_local_14_0 => '1 büyük';

  @override
  String get recipeIng_local_14_1 => 'Pişmiş tavuk göğsü';

  @override
  String get recipeIngQty_local_14_1 => '120g';

  @override
  String get recipeIng_local_14_2 => 'Buzlu marul';

  @override
  String get recipeIngQty_local_14_2 => '2 yaprak';

  @override
  String get recipeIng_local_14_3 => 'Domates';

  @override
  String get recipeIngQty_local_14_3 => '½ adet';

  @override
  String get recipeIng_local_14_4 => 'Yunan yoğurdu';

  @override
  String get recipeIngQty_local_14_4 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_14_5 => 'Dijon hardalı';

  @override
  String get recipeIngQty_local_14_5 => '1 çay kaşığı';

  @override
  String get recipeIng_local_14_6 => 'Tatlı mısır';

  @override
  String get recipeIngQty_local_14_6 => '30g';

  @override
  String get recipeStep_local_14_0 =>
      'Yoğurdu hardalla karıştırarak sos hazırlayın.';

  @override
  String get recipeStep_local_14_1 => 'Sosu tortillaya sürün.';

  @override
  String get recipeStep_local_14_2 =>
      'Koparılmış marul, dilimlenmiş tavuk, domates dilimleri ve mısırı ekleyin.';

  @override
  String get recipeStep_local_14_3 =>
      'Tortillayı sıkıca sarın, önce kenarları katlayarak.';

  @override
  String get recipeStep_local_14_4 => 'Çapraz olarak ikiye kesip servis yapın.';

  @override
  String get recipeTitle_local_15 => 'Kinoa Kasesi';

  @override
  String get recipeCat_local_15 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_15_0 => 'Kinoa';

  @override
  String get recipeIngQty_local_15_0 => '80g (kuru)';

  @override
  String get recipeIng_local_15_1 => 'Tatlı patates';

  @override
  String get recipeIngQty_local_15_1 => '1 orta boy';

  @override
  String get recipeIng_local_15_2 => 'Taze ıspanak';

  @override
  String get recipeIngQty_local_15_2 => '50g';

  @override
  String get recipeIng_local_15_3 => 'Konserve nohut';

  @override
  String get recipeIngQty_local_15_3 => '80g';

  @override
  String get recipeIng_local_15_4 => 'Kurutulmuş domates';

  @override
  String get recipeIngQty_local_15_4 => '30g';

  @override
  String get recipeIng_local_15_5 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_15_5 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_15_6 => 'Limon';

  @override
  String get recipeIngQty_local_15_6 => '½ adet';

  @override
  String get recipeIng_local_15_7 => 'Kabak çekirdeği';

  @override
  String get recipeIngQty_local_15_7 => '1 yemek kaşığı';

  @override
  String get recipeStep_local_15_0 =>
      'Kinoayı talimata göre pişirin (genellikle çift su ile 15 dakika).';

  @override
  String get recipeStep_local_15_1 =>
      'Tatlı patatesi küpler halinde kesip biraz yağla 200°C\'de 15 dakika fırınlayın.';

  @override
  String get recipeStep_local_15_2 =>
      'Nohutları tavada bir tutam kırmızı biberle ısıtın.';

  @override
  String get recipeStep_local_15_3 =>
      'Kaseye yerleştirin: kinoa, tatlı patates, ıspanak, nohut, kurutulmuş domates.';

  @override
  String get recipeStep_local_15_4 =>
      'Zeytinyağı ve limon suyu gezdirip kabak çekirdeği serpin.';

  @override
  String get profileBmi => 'VKİ';

  @override
  String get profileBmiSubtitle => 'Vücut Kitle İndeksi';

  @override
  String get profileBmiUnderweight => 'Zayıf';

  @override
  String get profileBmiNormal => 'Normal';

  @override
  String get profileBmiOverweight => 'Fazla kilolu';

  @override
  String get profileBmiObese => 'Obez';

  @override
  String get homeLongevityScore => 'Uzun Ömür Puanı';

  @override
  String homeBiologicalAge(int age) {
    return 'Vücudunuz $age yaşında';
  }

  @override
  String get homeLongevityMotivationHigh => 'Mükemmel! Böyle devam edin!';

  @override
  String get homeLongevityMotivationMedium => 'İyi ilerleme, devam edin!';

  @override
  String get homeLongevityMotivationLow => 'Her adım önemli!';

  @override
  String homeLongevityYearsAdded(int years) {
    return 'Hayatınıza $years yıl ekliyorsunuz';
  }

  @override
  String homeStreakDays(int count) {
    return '$count gün';
  }

  @override
  String get profileBadge200Meals => '200 öğün';

  @override
  String get profileBadge365Days => '365 gün';

  @override
  String get profileBadgeHealthyBmi => 'Sağlıklı VKİ';

  @override
  String get wellnessAiGuidance => 'Kişiselleştirilmiş rehberlik';

  @override
  String get aiGuidanceLowCalories =>
      'Bugün yeterince yemediniz. Vücudunuzu beslemeyi unutmayın!';

  @override
  String get aiGuidanceHighCalories =>
      'Biraz hedefi aştınız. Yarın yeni bir gün!';

  @override
  String get aiGuidanceGoodCalories =>
      'Mükemmel! Bugün kalori hedefinize uygun gidiyorsunuz.';

  @override
  String aiGuidanceStreak(int count) {
    return '$count gün üst üste! Alışkanlıklarınız uzun ömür inşa ediyor.';
  }

  @override
  String get aiGuidanceExerciseDone =>
      'Tüm egzersizler tamamlandı! Uzun ömür puanınız yükseliyor.';

  @override
  String get aiGuidanceExerciseReminder =>
      'Bugün yapmanız gereken egzersizler var. Her hareket önemli!';

  @override
  String get aiGuidanceHydration =>
      'Suyu unutmayın! Hidrasyon enerjinin anahtarıdır.';

  @override
  String get aiGuidanceWalk =>
      'Yemekten sonra 15 dakikalık yürüyüş kan şekerini %30 düşürür.';

  @override
  String get authEmailLabel => 'E-posta';

  @override
  String get authPasswordLabel => 'Şifre';

  @override
  String get languageSelectionSubtitle =>
      'Bunu daha sonra ayarlardan değiştirebilirsiniz';

  @override
  String get offlineBanner => 'İnternet bağlantısı yok';

  @override
  String get onboardingDietaryTitle => 'Beslenme tercihleri?';

  @override
  String get onboardingDietarySubtitle =>
      'Tarifler ve önerileri sizin için özelleştireceğiz';

  @override
  String get onboardingDietaryNone => 'Kısıtlama yok';

  @override
  String get onboardingDietaryVegetarian => 'Vejetaryen';

  @override
  String get onboardingDietaryVegan => 'Vegan';

  @override
  String get onboardingDietaryPescatarian => 'Peskataryen';

  @override
  String get onboardingDietaryKeto => 'Keto';

  @override
  String get onboardingDietaryPaleo => 'Paleo';

  @override
  String get onboardingWaterTitle => 'Günlük su hedefi';

  @override
  String get onboardingWaterSubtitle => 'Günde kaç bardak su?';

  @override
  String onboardingWaterGlasses(int count) {
    return '$count bardak';
  }

  @override
  String get onboardingMealsTitle => 'Günlük öğün sayısı';

  @override
  String get onboardingMealsSubtitle => 'Genelde günde kaç öğün yersiniz?';

  @override
  String onboardingMealsCount(int count) {
    return '$count öğün';
  }

  @override
  String get onboardingNotifTitle => 'Yolda kalın';

  @override
  String get onboardingNotifSubtitle =>
      'Öğünler, su ve egzersizler için nazik hatırlatmalar alın';

  @override
  String get onboardingNotifEnable => 'Bildirimleri etkinleştir';

  @override
  String get onboardingNotifSkip => 'Belki daha sonra';

  @override
  String get recipeTitle_local_16 => 'Lahana Sarması';

  @override
  String get recipeCat_local_16 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_16_0 => 'Ekşi lahana yaprakları';

  @override
  String get recipeIngQty_local_16_0 => '8 adet';

  @override
  String get recipeIng_local_16_1 => 'Karışık kıyma';

  @override
  String get recipeIngQty_local_16_1 => '400 g';

  @override
  String get recipeIng_local_16_2 => 'Pirinç';

  @override
  String get recipeIngQty_local_16_2 => '80 g';

  @override
  String get recipeIng_local_16_3 => 'Soğan';

  @override
  String get recipeIngQty_local_16_3 => '1 adet';

  @override
  String get recipeIng_local_16_4 => 'Salça';

  @override
  String get recipeIngQty_local_16_4 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_16_5 => 'Ekşi krema';

  @override
  String get recipeIngQty_local_16_5 => '100 g';

  @override
  String get recipeIng_local_16_6 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_16_6 => 'tadına göre';

  @override
  String get recipeStep_local_16_0 =>
      'Kıymayı pişmiş pirinç, ince doğranmış soğan, tuz ve karabiberle karıştırarak içi hazırlayın.';

  @override
  String get recipeStep_local_16_1 =>
      'Her lahana yaprağına bir kaşık iç koyun ve uçlarını içe katlayarak sıkıca sarın.';

  @override
  String get recipeStep_local_16_2 =>
      'Sarmaları ağır bir tencereye dizin, katlar arasına suyla karıştırılmış salça ekleyin.';

  @override
  String get recipeStep_local_16_3 =>
      'Kapağını kapatıp kısık ateşte 2 saat pişirin, ara sıra su seviyesini kontrol edin.';

  @override
  String get recipeStep_local_16_4 =>
      'Üzerine ekşi krema koyarak sıcak servis yapın.';

  @override
  String get recipeTitle_local_17 => 'İşkembe Çorbası';

  @override
  String get recipeCat_local_17 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_17_0 => 'Dana işkembe';

  @override
  String get recipeIngQty_local_17_0 => '500 g';

  @override
  String get recipeIng_local_17_1 => 'Soğan';

  @override
  String get recipeIngQty_local_17_1 => '1 adet';

  @override
  String get recipeIng_local_17_2 => 'Havuç';

  @override
  String get recipeIngQty_local_17_2 => '1 adet';

  @override
  String get recipeIng_local_17_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_17_3 => '4 diş';

  @override
  String get recipeIng_local_17_4 => 'Ekşi krema';

  @override
  String get recipeIngQty_local_17_4 => '200 g';

  @override
  String get recipeIng_local_17_5 => 'Yumurta sarıları';

  @override
  String get recipeIngQty_local_17_5 => '2 adet';

  @override
  String get recipeIng_local_17_6 => 'Sirke';

  @override
  String get recipeIngQty_local_17_6 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_17_7 => 'Acı biber';

  @override
  String get recipeIngQty_local_17_7 => 'tadına göre';

  @override
  String get recipeStep_local_17_0 =>
      'Temizlenmiş işkembeyi tuzlu suda 2-3 saat yumuşayana kadar haşlayın.';

  @override
  String get recipeStep_local_17_1 =>
      'Pişmiş işkembeyi ince şeritler halinde kesin.';

  @override
  String get recipeStep_local_17_2 =>
      'Doğranmış soğanı ve rendelenmiş havucu soteleyin, işkembe suyuna ekleyin.';

  @override
  String get recipeStep_local_17_3 =>
      '15 dakika kaynatın, ardından işkembe şeritlerini ekleyin.';

  @override
  String get recipeStep_local_17_4 =>
      'Yumurta sarılarını ekşi krema ve sirkeyle karıştırın, sıcak suyundan ekleyerek ılıştırın, sonra çorbaya karıştırın.';

  @override
  String get recipeStep_local_17_5 =>
      'Acı biber ve ekstra sirkeyle sıcak servis yapın.';

  @override
  String get recipeTitle_local_18 => 'Biber Dolması';

  @override
  String get recipeCat_local_18 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_18_0 => 'Dolmalık biber';

  @override
  String get recipeIngQty_local_18_0 => '4 adet';

  @override
  String get recipeIng_local_18_1 => 'Domuz ve dana kıyma karışımı';

  @override
  String get recipeIngQty_local_18_1 => '300 g';

  @override
  String get recipeIng_local_18_2 => 'Pirinç';

  @override
  String get recipeIngQty_local_18_2 => '60 g';

  @override
  String get recipeIng_local_18_3 => 'Soğan';

  @override
  String get recipeIngQty_local_18_3 => '1 adet';

  @override
  String get recipeIng_local_18_4 => 'Konserve domates';

  @override
  String get recipeIngQty_local_18_4 => '400 g';

  @override
  String get recipeIng_local_18_5 => 'Ekşi krema';

  @override
  String get recipeIngQty_local_18_5 => '100 g';

  @override
  String get recipeIng_local_18_6 => 'Taze maydanoz';

  @override
  String get recipeIngQty_local_18_6 => 'bir avuç';

  @override
  String get recipeStep_local_18_0 =>
      'Biberlerin içini oyun, çekirdekleri ve zarları çıkarın.';

  @override
  String get recipeStep_local_18_1 =>
      'Kıymayı pişmiş pirinç, doğranmış soğan, kıyılmış maydanoz, tuz ve karabiberle karıştırın.';

  @override
  String get recipeStep_local_18_2 =>
      'Her biberi içle doldurun ve tencereye dik olarak yerleştirin.';

  @override
  String get recipeStep_local_18_3 =>
      'Konserve domatesleri biberlerin üzerine dökün, yarısına kadar su ekleyin ve 45 dakika pişirin.';

  @override
  String get recipeStep_local_18_4 =>
      'Üzerine ekşi krema koyarak servis yapın.';

  @override
  String get recipeTitle_local_19 => 'Enerji Topları';

  @override
  String get recipeCat_local_19 => 'Atıştırmalık';

  @override
  String get recipeIng_local_19_0 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_19_0 => '100 g';

  @override
  String get recipeIng_local_19_1 => 'Fıstık ezmesi';

  @override
  String get recipeIngQty_local_19_1 => '60 g';

  @override
  String get recipeIng_local_19_2 => 'Bal';

  @override
  String get recipeIngQty_local_19_2 => '30 g';

  @override
  String get recipeIng_local_19_3 => 'Bitter çikolata parçaları';

  @override
  String get recipeIngQty_local_19_3 => '30 g';

  @override
  String get recipeIng_local_19_4 => 'Chia tohumu';

  @override
  String get recipeIngQty_local_19_4 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_19_5 => 'Hindistancevizi rendesi';

  @override
  String get recipeIngQty_local_19_5 => 'yuvarlamak için';

  @override
  String get recipeStep_local_19_0 =>
      'Yulaf, fıstık ezmesi, bal, çikolata parçaları ve chia tohumunu bir kasede karıştırın.';

  @override
  String get recipeStep_local_19_1 =>
      'Karışımı 15 dakika buzdolabında sertleşene kadar bekletin.';

  @override
  String get recipeStep_local_19_2 =>
      'Islak ellerle lokma boyutunda toplar yuvarlayın.';

  @override
  String get recipeStep_local_19_3 =>
      'Her topu hindistancevizi rendesinde gezdirin ve en az 30 dakika buzdolabında bekletin.';

  @override
  String get recipeTitle_local_20 => 'Teriyaki Somon Kasesi';

  @override
  String get recipeCat_local_20 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_20_0 => 'Somon fileto';

  @override
  String get recipeIngQty_local_20_0 => '200 g';

  @override
  String get recipeIng_local_20_1 => 'Soya sosu';

  @override
  String get recipeIngQty_local_20_1 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_20_2 => 'Bal';

  @override
  String get recipeIngQty_local_20_2 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_20_3 => 'Susam yağı';

  @override
  String get recipeIngQty_local_20_3 => '1 çay kaşığı';

  @override
  String get recipeIng_local_20_4 => 'Buharda brokoli';

  @override
  String get recipeIngQty_local_20_4 => '100 g';

  @override
  String get recipeIng_local_20_5 => 'Yasemin pirinci';

  @override
  String get recipeIngQty_local_20_5 => '100 g kuru';

  @override
  String get recipeIng_local_20_6 => 'Susam';

  @override
  String get recipeIngQty_local_20_6 => '1 çay kaşığı';

  @override
  String get recipeStep_local_20_0 =>
      'Teriyaki sosu için soya sosunu, balı ve susam yağını karıştırın.';

  @override
  String get recipeStep_local_20_1 =>
      'Somonu sosun yarısında 10 dakika marine edin.';

  @override
  String get recipeStep_local_20_2 =>
      'Pirinci paket talimatına göre pişirin, brokoliyi buharda pişirin.';

  @override
  String get recipeStep_local_20_3 =>
      'Somonu tavada her iki tarafta 3-4 dakika pişirin, kalan sosla fırçalayın.';

  @override
  String get recipeStep_local_20_4 =>
      'Pirinç ve brokoli ile kaseye yerleştirip susam serpin.';

  @override
  String get recipeTitle_local_21 => 'Gazpaço';

  @override
  String get recipeCat_local_21 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_21_0 => 'Olgun domates';

  @override
  String get recipeIngQty_local_21_0 => '500 g';

  @override
  String get recipeIng_local_21_1 => 'Salatalık';

  @override
  String get recipeIngQty_local_21_1 => '1 adet';

  @override
  String get recipeIng_local_21_2 => 'Kırmızı biber';

  @override
  String get recipeIngQty_local_21_2 => '1 adet';

  @override
  String get recipeIng_local_21_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_21_3 => '1 diş';

  @override
  String get recipeIng_local_21_4 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_21_4 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_21_5 => 'Şeri sirkesi';

  @override
  String get recipeIngQty_local_21_5 => '1 yemek kaşığı';

  @override
  String get recipeStep_local_21_0 =>
      'Domatesleri, salatalığı ve biberi kabaca doğrayın.';

  @override
  String get recipeStep_local_21_1 =>
      'Tüm sebzeleri sarımsak, zeytinyağı ve sirkeyle pürüzsüz olana kadar blenderdan geçirin.';

  @override
  String get recipeStep_local_21_2 =>
      'Tuz ve karabiberle tatlandırıp en az 1 saat buzdolabında soğutun.';

  @override
  String get recipeStep_local_21_3 =>
      'Üzerine zeytinyağı gezdirip doğranmış salatalıkla soğuk servis yapın.';

  @override
  String get recipeTitle_local_22 => 'Hindi Sote';

  @override
  String get recipeCat_local_22 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_22_0 => 'Hindi göğsü';

  @override
  String get recipeIngQty_local_22_0 => '250 g';

  @override
  String get recipeIng_local_22_1 => 'Karışık biber';

  @override
  String get recipeIngQty_local_22_1 => '200 g';

  @override
  String get recipeIng_local_22_2 => 'Brokoli çiçekleri';

  @override
  String get recipeIngQty_local_22_2 => '100 g';

  @override
  String get recipeIng_local_22_3 => 'Soya sosu';

  @override
  String get recipeIngQty_local_22_3 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_22_4 => 'Zencefil';

  @override
  String get recipeIngQty_local_22_4 => '1 çay kaşığı rendelenmiş';

  @override
  String get recipeIng_local_22_5 => 'Sarımsak';

  @override
  String get recipeIngQty_local_22_5 => '2 diş';

  @override
  String get recipeIng_local_22_6 => 'Esmer pirinç';

  @override
  String get recipeIngQty_local_22_6 => '100 g kuru';

  @override
  String get recipeStep_local_22_0 =>
      'Esmer pirinci paket talimatına göre pişirin.';

  @override
  String get recipeStep_local_22_1 =>
      'Hindiyi şeritler halinde kesin, kızgın woklta 3-4 dakika soteleyin.';

  @override
  String get recipeStep_local_22_2 =>
      'Dilimlenmiş biberleri, brokoliyi, kıyılmış sarımsağı ve rendelenmiş zencefili ekleyip 4 dakika pişirin.';

  @override
  String get recipeStep_local_22_3 =>
      'Soya sosunu döküp eşit şekilde karıştırın.';

  @override
  String get recipeStep_local_22_4 => 'Esmer pirinç üzerinde servis yapın.';

  @override
  String get recipeTitle_local_23 => 'Yumurta Akı Omleti';

  @override
  String get recipeCat_local_23 => 'Kahvaltı';

  @override
  String get recipeIng_local_23_0 => 'Yumurta akı';

  @override
  String get recipeIngQty_local_23_0 => '5 adet';

  @override
  String get recipeIng_local_23_1 => 'Taze ıspanak';

  @override
  String get recipeIngQty_local_23_1 => '30 g';

  @override
  String get recipeIng_local_23_2 => 'Mantar';

  @override
  String get recipeIngQty_local_23_2 => '50 g';

  @override
  String get recipeIng_local_23_3 => 'Az yağlı peynir';

  @override
  String get recipeIngQty_local_23_3 => '20 g';

  @override
  String get recipeIng_local_23_4 => 'Kiraz domates';

  @override
  String get recipeIngQty_local_23_4 => '4 adet';

  @override
  String get recipeIng_local_23_5 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_23_5 => 'tadına göre';

  @override
  String get recipeStep_local_23_0 =>
      'Yumurta aklarını tuz ve karabiberle hafifçe köpürene kadar çırpın.';

  @override
  String get recipeStep_local_23_1 =>
      'Dilimlenmiş mantarları ve ıspanağı yapışmaz tavada 2 dakika soteleyin.';

  @override
  String get recipeStep_local_23_2 =>
      'Yumurta aklarını dökün ve orta-kısık ateşte neredeyse pişene kadar pişirin.';

  @override
  String get recipeStep_local_23_3 =>
      'Yarıya kesilmiş domatesleri ve peyniri ekleyin, katlayıp hemen servis yapın.';

  @override
  String get recipeTitle_local_24 => 'Otlu Kuzu Pirzola';

  @override
  String get recipeCat_local_24 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_24_0 => 'Kuzu pirzola';

  @override
  String get recipeIngQty_local_24_0 => '4 adet';

  @override
  String get recipeIng_local_24_1 => 'Taze biberiye';

  @override
  String get recipeIngQty_local_24_1 => '2 dal';

  @override
  String get recipeIng_local_24_2 => 'Taze kekik';

  @override
  String get recipeIngQty_local_24_2 => '2 dal';

  @override
  String get recipeIng_local_24_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_24_3 => '3 diş';

  @override
  String get recipeIng_local_24_4 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_24_4 => '2 yemek kaşığı';

  @override
  String get recipeIng_local_24_5 => 'Limon';

  @override
  String get recipeIngQty_local_24_5 => '1 adet';

  @override
  String get recipeIng_local_24_6 => 'Tatlı patates';

  @override
  String get recipeIngQty_local_24_6 => '1 orta boy';

  @override
  String get recipeIng_local_24_7 => 'Tuz ve karabiber';

  @override
  String get recipeIngQty_local_24_7 => 'tadına göre';

  @override
  String get recipeStep_local_24_0 =>
      'Kuzu pirzolayı zeytinyağı, kıyılmış sarımsak, doğranmış biberiye ve kekik, tuz ve karabiberle ovun.';

  @override
  String get recipeStep_local_24_1 => 'Oda sıcaklığında 20 dakika marine edin.';

  @override
  String get recipeStep_local_24_2 =>
      'Bu arada tatlı patatesi küpler halinde kesin ve 200°C\'de 20 dakika fırınlayın.';

  @override
  String get recipeStep_local_24_3 =>
      'Döküm demir tavayı yüksek ateşte ısıtın. Pirzolayı az pişmiş için her tarafta 3 dakika pişirin.';

  @override
  String get recipeStep_local_24_4 => 'Eti 5 dakika dinlendirin.';

  @override
  String get recipeStep_local_24_5 =>
      'Fırınlanmış tatlı patates ve bir sıkım limonla tabağa alın.';

  @override
  String get recipeTitle_local_25 => 'Muzlu Yulaf Smoothie';

  @override
  String get recipeCat_local_25 => 'Kahvaltı';

  @override
  String get recipeIng_local_25_0 => 'Olgun muz';

  @override
  String get recipeIngQty_local_25_0 => '1 adet';

  @override
  String get recipeIng_local_25_1 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_25_1 => '30 g';

  @override
  String get recipeIng_local_25_2 => 'Süt';

  @override
  String get recipeIngQty_local_25_2 => '200 ml';

  @override
  String get recipeIng_local_25_3 => 'Tarçın';

  @override
  String get recipeIngQty_local_25_3 => '½ çay kaşığı';

  @override
  String get recipeIng_local_25_4 => 'Bal';

  @override
  String get recipeIngQty_local_25_4 => '1 çay kaşığı';

  @override
  String get recipeIng_local_25_5 => 'Buz küpleri';

  @override
  String get recipeIngQty_local_25_5 => '4 adet';

  @override
  String get recipeStep_local_25_0 =>
      'Muzu, yulafı, sütü, tarçını ve balı blendere ekleyin.';

  @override
  String get recipeStep_local_25_1 =>
      'Buz küplerini ekleyip 45 saniye yüksek hızda pürüzsüz olana kadar karıştırın.';

  @override
  String get recipeStep_local_25_2 => 'Uzun bir bardağa dökün.';

  @override
  String get recipeStep_local_25_3 =>
      'Üzerine bir tutam tarçın serpip hemen servis yapın.';

  @override
  String get recipeTitle_local_26 => 'Musaka (Rumen Musakası)';

  @override
  String get recipeCat_local_26 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_26_0 => 'Patates';

  @override
  String get recipeIngQty_local_26_0 => '500 g';

  @override
  String get recipeIng_local_26_1 => 'Dana kıyma';

  @override
  String get recipeIngQty_local_26_1 => '300 g';

  @override
  String get recipeIng_local_26_2 => 'Soğan';

  @override
  String get recipeIngQty_local_26_2 => '1 adet';

  @override
  String get recipeIng_local_26_3 => 'Yumurta';

  @override
  String get recipeIngQty_local_26_3 => '3 adet';

  @override
  String get recipeIng_local_26_4 => 'Ekşi krema';

  @override
  String get recipeIngQty_local_26_4 => '200 g';

  @override
  String get recipeIng_local_26_5 => 'Konserve domates';

  @override
  String get recipeIngQty_local_26_5 => '200 g';

  @override
  String get recipeIng_local_26_6 => 'Tereyağı';

  @override
  String get recipeIngQty_local_26_6 => '20 g';

  @override
  String get recipeIng_local_26_7 => 'Taze dereotu';

  @override
  String get recipeIngQty_local_26_7 => 'bir avuç';

  @override
  String get recipeStep_local_26_0 =>
      'Patatesleri soyup ince dilimleyin, 5 dakika ön haşlama yapın.';

  @override
  String get recipeStep_local_26_1 =>
      'Kıymayı doğranmış soğanla kavurun, konserve domates ekleyin, baharatları koyup 10 dakika pişirin.';

  @override
  String get recipeStep_local_26_2 =>
      'Fırın kabını tereyağıyla yağlayın, patates ve kıyma sosunu sırayla dizin.';

  @override
  String get recipeStep_local_26_3 =>
      'Yumurtaları ekşi kremayla çırpın, en üst katın üzerine dökün.';

  @override
  String get recipeStep_local_26_4 =>
      '180°C\'de üzeri altın rengine dönene kadar 35-40 dakika fırınlayın.';

  @override
  String get recipeStep_local_26_5 =>
      '5 dakika dinlendirin, taze dereotu ile süsleyip servis yapın.';

  @override
  String get recipeTitle_local_27 => 'Yunan Yoğurt Kasesi';

  @override
  String get recipeCat_local_27 => 'Kahvaltı';

  @override
  String get recipeIng_local_27_0 => 'Yunan yoğurdu';

  @override
  String get recipeIngQty_local_27_0 => '200 g';

  @override
  String get recipeIng_local_27_1 => 'Bal';

  @override
  String get recipeIngQty_local_27_1 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_27_2 => 'Ceviz';

  @override
  String get recipeIngQty_local_27_2 => '20 g';

  @override
  String get recipeIng_local_27_3 => 'Taze meyveler';

  @override
  String get recipeIngQty_local_27_3 => '50 g';

  @override
  String get recipeIng_local_27_4 => 'Granola';

  @override
  String get recipeIngQty_local_27_4 => '20 g';

  @override
  String get recipeStep_local_27_0 => 'Yoğurdu bir kaseye koyun.';

  @override
  String get recipeStep_local_27_1 =>
      'Üzerine granola, ceviz ve taze meyveleri yerleştirin.';

  @override
  String get recipeStep_local_27_2 => 'Bal gezdirip hemen servis yapın.';

  @override
  String get recipeTitle_local_28 => 'Tavuk Tikka Kasesi';

  @override
  String get recipeCat_local_28 => 'Öğle Yemeği';

  @override
  String get recipeIng_local_28_0 => 'Tavuk but';

  @override
  String get recipeIngQty_local_28_0 => '200 g';

  @override
  String get recipeIng_local_28_1 => 'Yunan yoğurdu marinesi';

  @override
  String get recipeIngQty_local_28_1 => '50 g';

  @override
  String get recipeIng_local_28_2 => 'Tikka baharat karışımı';

  @override
  String get recipeIngQty_local_28_2 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_28_3 => 'Basmati pirinci';

  @override
  String get recipeIngQty_local_28_3 => '100 g kuru';

  @override
  String get recipeIng_local_28_4 => 'Salatalık';

  @override
  String get recipeIngQty_local_28_4 => '½ adet';

  @override
  String get recipeIng_local_28_5 => 'Kırmızı soğan';

  @override
  String get recipeIngQty_local_28_5 => '¼ adet';

  @override
  String get recipeIng_local_28_6 => 'Taze kişniş';

  @override
  String get recipeIngQty_local_28_6 => 'bir avuç';

  @override
  String get recipeStep_local_28_0 =>
      'Küp doğranmış tavuğu yoğurt ve tikka baharatlarında en az 30 dakika marine edin.';

  @override
  String get recipeStep_local_28_1 =>
      'Basmati pirincini paket talimatına göre pişirin.';

  @override
  String get recipeStep_local_28_2 =>
      'Marine edilmiş tavuğu ızgarada veya tavada 6-8 dakika kızarana kadar pişirin.';

  @override
  String get recipeStep_local_28_3 =>
      'Salatalık ve kırmızı soğanı küp küp doğrayarak hızlı bir salata hazırlayın.';

  @override
  String get recipeStep_local_28_4 =>
      'Kaseyi pirinç, tavuk, salata ve taze kişnişle düzenleyin.';

  @override
  String get recipeTitle_local_29 => 'Caprese Tost';

  @override
  String get recipeCat_local_29 => 'Kahvaltı';

  @override
  String get recipeIng_local_29_0 => 'Ekşi maya ekmeği';

  @override
  String get recipeIngQty_local_29_0 => '2 dilim';

  @override
  String get recipeIng_local_29_1 => 'Taze mozzarella';

  @override
  String get recipeIngQty_local_29_1 => '100 g';

  @override
  String get recipeIng_local_29_2 => 'Olgun domates';

  @override
  String get recipeIngQty_local_29_2 => '1 büyük';

  @override
  String get recipeIng_local_29_3 => 'Taze fesleğen';

  @override
  String get recipeIngQty_local_29_3 => '4 yaprak';

  @override
  String get recipeIng_local_29_4 => 'Balsamik sos';

  @override
  String get recipeIngQty_local_29_4 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_29_5 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_29_5 => '1 çay kaşığı';

  @override
  String get recipeStep_local_29_0 =>
      'Ekşi maya ekmeğini altın rengi ve çıtır olana kadar kızartın.';

  @override
  String get recipeStep_local_29_1 =>
      'Mozzarella ve domatesi eşit dilimler halinde kesin.';

  @override
  String get recipeStep_local_29_2 =>
      'Tostun üzerine domates ve mozzarella dizin, fesleğen yaprakları koyun.';

  @override
  String get recipeStep_local_29_3 =>
      'Balsamik sos ve zeytinyağı gezdirin, tuzla tatlandırın.';

  @override
  String get recipeTitle_local_30 => 'Tochitura (Rumen Domuz Güveç)';

  @override
  String get recipeCat_local_30 => 'Akşam Yemeği';

  @override
  String get recipeIng_local_30_0 => 'Domuz omuz';

  @override
  String get recipeIngQty_local_30_0 => '400 g';

  @override
  String get recipeIng_local_30_1 => 'Füme sosis';

  @override
  String get recipeIngQty_local_30_1 => '100 g';

  @override
  String get recipeIng_local_30_2 => 'Domates sosu';

  @override
  String get recipeIngQty_local_30_2 => '200 g';

  @override
  String get recipeIng_local_30_3 => 'Kırmızı biber';

  @override
  String get recipeIngQty_local_30_3 => '1 adet';

  @override
  String get recipeIng_local_30_4 => 'Sarımsak';

  @override
  String get recipeIngQty_local_30_4 => '4 diş';

  @override
  String get recipeIng_local_30_5 => 'Kırmızı toz biber';

  @override
  String get recipeIngQty_local_30_5 => '1 yemek kaşığı';

  @override
  String get recipeIng_local_30_6 => 'Yumurta';

  @override
  String get recipeIngQty_local_30_6 => '2 adet';

  @override
  String get recipeIng_local_30_7 => 'Polenta';

  @override
  String get recipeIngQty_local_30_7 => 'servis için';

  @override
  String get recipeStep_local_30_0 =>
      'Domuzu küpler halinde kesip ağır bir tencerede yüksek ateşte kızartın.';

  @override
  String get recipeStep_local_30_1 =>
      'Dilimlenmiş sosisi, doğranmış biberi ve kıyılmış sarımsağı ekleyip 5 dakika pişirin.';

  @override
  String get recipeStep_local_30_2 =>
      'Domates sosu ve kırmızı toz biberi karıştırın, üzerini örtecek kadar su ekleyip 30 dakika pişirin.';

  @override
  String get recipeStep_local_30_3 =>
      'Son 5 dakikada ayrı bir tavada yumurtaları sahanda pişirin.';

  @override
  String get recipeStep_local_30_4 =>
      'Güveci polenta üzerinde sahanda yumurtayla servis yapın.';

  @override
  String get recipeTitle_local_31 => 'Meyveli Smoothie Bowl';

  @override
  String get recipeCat_local_31 => 'Kahvaltı';

  @override
  String get recipeIng_local_31_0 => 'Dondurulmuş karışık meyve';

  @override
  String get recipeIngQty_local_31_0 => '150 g';

  @override
  String get recipeIng_local_31_1 => 'Dondurulmuş muz';

  @override
  String get recipeIngQty_local_31_1 => '1 adet';

  @override
  String get recipeIng_local_31_2 => 'Badem sütü';

  @override
  String get recipeIngQty_local_31_2 => '100 ml';

  @override
  String get recipeIng_local_31_3 => 'Granola';

  @override
  String get recipeIngQty_local_31_3 => '30 g';

  @override
  String get recipeIng_local_31_4 => 'Chia tohumu';

  @override
  String get recipeIngQty_local_31_4 => '1 çay k.';

  @override
  String get recipeIng_local_31_5 => 'Bal';

  @override
  String get recipeIngQty_local_31_5 => '1 çay k.';

  @override
  String get recipeStep_local_31_0 =>
      'Dondurulmuş meyveleri, muzu ve badem sütünü koyu kıvamda blendırdan geçirin.';

  @override
  String get recipeStep_local_31_1 => 'Geniş bir kaseye aktarın.';

  @override
  String get recipeStep_local_31_2 =>
      'Granola, chia tohumu ve bal ile süsleyin.';

  @override
  String get recipeStep_local_31_3 => 'Hemen servis yapın.';

  @override
  String get recipeTitle_local_32 => 'Balkabağı Çorbası';

  @override
  String get recipeCat_local_32 => 'Öğle';

  @override
  String get recipeIng_local_32_0 => 'Balkabağı';

  @override
  String get recipeIngQty_local_32_0 => '500 g';

  @override
  String get recipeIng_local_32_1 => 'Soğan';

  @override
  String get recipeIngQty_local_32_1 => '1 adet';

  @override
  String get recipeIng_local_32_2 => 'Sarımsak';

  @override
  String get recipeIngQty_local_32_2 => '2 diş';

  @override
  String get recipeIng_local_32_3 => 'Sebze suyu';

  @override
  String get recipeIngQty_local_32_3 => '300 ml';

  @override
  String get recipeIng_local_32_4 => 'Krema';

  @override
  String get recipeIngQty_local_32_4 => '50 ml';

  @override
  String get recipeIng_local_32_5 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_32_5 => '1 yemek k.';

  @override
  String get recipeIng_local_32_6 => 'Tuz ve biber';

  @override
  String get recipeIngQty_local_32_6 => 'tadına göre';

  @override
  String get recipeStep_local_32_0 =>
      'Balkabağını soyup doğrayın. Soğan ve sarımsağı ince kıyın.';

  @override
  String get recipeStep_local_32_1 =>
      'Soğan ve sarımsağı zeytinyağında 3 dk kavurun.';

  @override
  String get recipeStep_local_32_2 =>
      'Balkabağı ve suyu ekleyin, 20 dk pişirin.';

  @override
  String get recipeStep_local_32_3 =>
      'Blendırdan geçirin, krema ve baharat ekleyin.';

  @override
  String get recipeStep_local_32_4 =>
      'Kavrulmuş çekirdekle sıcak servis yapın.';

  @override
  String get recipeTitle_local_33 => 'Kinoa ve Avokado Bowl';

  @override
  String get recipeCat_local_33 => 'Öğle';

  @override
  String get recipeIng_local_33_0 => 'Kinoa';

  @override
  String get recipeIngQty_local_33_0 => '80 g (kuru)';

  @override
  String get recipeIng_local_33_1 => 'Avokado';

  @override
  String get recipeIngQty_local_33_1 => '1 adet';

  @override
  String get recipeIng_local_33_2 => 'Kiraz domates';

  @override
  String get recipeIngQty_local_33_2 => '8 adet';

  @override
  String get recipeIng_local_33_3 => 'Konserve mısır';

  @override
  String get recipeIngQty_local_33_3 => '50 g';

  @override
  String get recipeIng_local_33_4 => 'Konserve siyah fasulye';

  @override
  String get recipeIngQty_local_33_4 => '80 g';

  @override
  String get recipeIng_local_33_5 => 'Limon';

  @override
  String get recipeIngQty_local_33_5 => '½ adet';

  @override
  String get recipeIng_local_33_6 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_33_6 => '1 yemek k.';

  @override
  String get recipeStep_local_33_0 => 'Kinoayı tarife göre pişirip soğutun.';

  @override
  String get recipeStep_local_33_1 =>
      'Avokadoyu dilimleyin, domatesleri ikiye bölün.';

  @override
  String get recipeStep_local_33_2 =>
      'Kaseye yerleştirin: kinoa, avokado, domates, mısır ve fasulye.';

  @override
  String get recipeStep_local_33_3 =>
      'Limon suyu ve zeytinyağı ile tatlandırın.';

  @override
  String get recipeTitle_local_34 => 'Muzlu Protein Pankek';

  @override
  String get recipeCat_local_34 => 'Kahvaltı';

  @override
  String get recipeIng_local_34_0 => 'Olgun muz';

  @override
  String get recipeIngQty_local_34_0 => '1 büyük';

  @override
  String get recipeIng_local_34_1 => 'Yumurta';

  @override
  String get recipeIngQty_local_34_1 => '2 adet';

  @override
  String get recipeIng_local_34_2 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_34_2 => '40 g';

  @override
  String get recipeIng_local_34_3 => 'Whey protein';

  @override
  String get recipeIngQty_local_34_3 => '1 ölçü (30 g)';

  @override
  String get recipeIng_local_34_4 => 'Tarçın';

  @override
  String get recipeIngQty_local_34_4 => '½ çay k.';

  @override
  String get recipeIng_local_34_5 => 'Hindistan cevizi yağı';

  @override
  String get recipeIngQty_local_34_5 => 'tava için';

  @override
  String get recipeStep_local_34_0 =>
      'Muzu ezin, yumurta, yulaf, protein ve tarçınla karıştırın.';

  @override
  String get recipeStep_local_34_1 =>
      'Yapışmaz tavayı hindistan cevizi yağıyla ısıtın.';

  @override
  String get recipeStep_local_34_2 =>
      '2-3 kaşık hamur dökün, her tarafı 2 dk pişirin.';

  @override
  String get recipeStep_local_34_3 => 'Taze meyve ve bal ile servis yapın.';

  @override
  String get recipeTitle_local_35 => 'Humuslu Sebze Wrap';

  @override
  String get recipeCat_local_35 => 'Öğle';

  @override
  String get recipeIng_local_35_0 => 'Tam buğday tortilla';

  @override
  String get recipeIngQty_local_35_0 => '1 büyük';

  @override
  String get recipeIng_local_35_1 => 'Humus';

  @override
  String get recipeIngQty_local_35_1 => '3 yemek k.';

  @override
  String get recipeIng_local_35_2 => 'Salatalık';

  @override
  String get recipeIngQty_local_35_2 => '½ adet';

  @override
  String get recipeIng_local_35_3 => 'Havuç';

  @override
  String get recipeIngQty_local_35_3 => '1 adet';

  @override
  String get recipeIng_local_35_4 => 'Marul';

  @override
  String get recipeIngQty_local_35_4 => 'birkaç yaprak';

  @override
  String get recipeIng_local_35_5 => 'Kurutulmuş domates';

  @override
  String get recipeIngQty_local_35_5 => '3 adet';

  @override
  String get recipeStep_local_35_0 => 'Humusu tortillaya yayın.';

  @override
  String get recipeStep_local_35_1 =>
      'Havucu rendeleyin, salatalığı şerit kesin.';

  @override
  String get recipeStep_local_35_2 => 'Sebze ve marulu tortillaya yerleştirin.';

  @override
  String get recipeStep_local_35_3 =>
      'Sıkıca sarın, çapraz kesin ve servis yapın.';

  @override
  String get recipeTitle_local_36 => 'Tavuklu Sezar Salata';

  @override
  String get recipeCat_local_36 => 'Öğle';

  @override
  String get recipeIng_local_36_0 => 'Tavuk göğsü';

  @override
  String get recipeIngQty_local_36_0 => '150 g';

  @override
  String get recipeIng_local_36_1 => 'Marul';

  @override
  String get recipeIngQty_local_36_1 => '1 baş';

  @override
  String get recipeIng_local_36_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_36_2 => '20 g';

  @override
  String get recipeIng_local_36_3 => 'Tam buğday kruton';

  @override
  String get recipeIngQty_local_36_3 => '30 g';

  @override
  String get recipeIng_local_36_4 => 'Yunan yoğurdu';

  @override
  String get recipeIngQty_local_36_4 => '2 yemek k.';

  @override
  String get recipeIng_local_36_5 => 'Limon';

  @override
  String get recipeIngQty_local_36_5 => '½ adet';

  @override
  String get recipeIng_local_36_6 => 'Sarımsak';

  @override
  String get recipeIngQty_local_36_6 => '1 diş';

  @override
  String get recipeStep_local_36_0 => 'Baharatlı tavuğu ızgarada 5 dk pişirin.';

  @override
  String get recipeStep_local_36_1 =>
      'Sos: yoğurt, limon suyu, sarımsak ve parmesan karıştırın.';

  @override
  String get recipeStep_local_36_2 => 'Marulu parçalayın.';

  @override
  String get recipeStep_local_36_3 =>
      'Tavuğu şerit kesin, krutonlarla ekleyin.';

  @override
  String get recipeStep_local_36_4 => 'Sosu gezdirin ve servis yapın.';

  @override
  String get recipeTitle_local_37 => 'Avokadolu Yumurta Tost';

  @override
  String get recipeCat_local_37 => 'Kahvaltı';

  @override
  String get recipeIng_local_37_0 => 'Tohumlu ekmek';

  @override
  String get recipeIngQty_local_37_0 => '2 dilim';

  @override
  String get recipeIng_local_37_1 => 'Olgun avokado';

  @override
  String get recipeIngQty_local_37_1 => '1 adet';

  @override
  String get recipeIng_local_37_2 => 'Yumurta';

  @override
  String get recipeIngQty_local_37_2 => '2 adet';

  @override
  String get recipeIng_local_37_3 => 'Pul biber';

  @override
  String get recipeIngQty_local_37_3 => 'bir tutam';

  @override
  String get recipeIng_local_37_4 => 'Tuz ve biber';

  @override
  String get recipeIngQty_local_37_4 => 'tadına göre';

  @override
  String get recipeStep_local_37_0 =>
      'Ekmeği kızartın, yumurtaları hazırlayın.';

  @override
  String get recipeStep_local_37_1 =>
      'Avokadoyu tostun üzerine ezin, baharatlayın.';

  @override
  String get recipeStep_local_37_2 =>
      'Yumurtaları üzerine koyun, pul biber serpin.';

  @override
  String get recipeTitle_local_38 => 'Kırmızı Mercimek Körisi';

  @override
  String get recipeCat_local_38 => 'Akşam';

  @override
  String get recipeIng_local_38_0 => 'Kırmızı mercimek';

  @override
  String get recipeIngQty_local_38_0 => '200 g';

  @override
  String get recipeIng_local_38_1 => 'Hindistan cevizi sütü';

  @override
  String get recipeIngQty_local_38_1 => '200 ml';

  @override
  String get recipeIng_local_38_2 => 'Soğan';

  @override
  String get recipeIngQty_local_38_2 => '1 adet';

  @override
  String get recipeIng_local_38_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_38_3 => '3 diş';

  @override
  String get recipeIng_local_38_4 => 'Köri ezmesi';

  @override
  String get recipeIngQty_local_38_4 => '2 yemek k.';

  @override
  String get recipeIng_local_38_5 => 'Taze ıspanak';

  @override
  String get recipeIngQty_local_38_5 => '100 g';

  @override
  String get recipeIng_local_38_6 => 'Basmati pilavı';

  @override
  String get recipeIngQty_local_38_6 => 'servis için';

  @override
  String get recipeStep_local_38_0 => 'Soğan ve sarımsağı 3 dk kavurun.';

  @override
  String get recipeStep_local_38_1 => 'Köri ezmesini ekleyip 1 dk karıştırın.';

  @override
  String get recipeStep_local_38_2 =>
      'Mercimek, hindistan cevizi sütü ve 200 ml su ekleyin. 20 dk pişirin.';

  @override
  String get recipeStep_local_38_3 => 'Ispanak ekleyin, tuz ayarlayın.';

  @override
  String get recipeStep_local_38_4 =>
      'Basmati pilavı üzerine limonla servis yapın.';

  @override
  String get recipeTitle_local_39 => 'Somonlu Poke Bowl';

  @override
  String get recipeCat_local_39 => 'Akşam';

  @override
  String get recipeIng_local_39_0 => 'Taze somon (sashimi)';

  @override
  String get recipeIngQty_local_39_0 => '150 g';

  @override
  String get recipeIng_local_39_1 => 'Suşi pirinci';

  @override
  String get recipeIngQty_local_39_1 => '100 g (kuru)';

  @override
  String get recipeIng_local_39_2 => 'Avokado';

  @override
  String get recipeIngQty_local_39_2 => '½ adet';

  @override
  String get recipeIng_local_39_3 => 'Edamame';

  @override
  String get recipeIngQty_local_39_3 => '50 g';

  @override
  String get recipeIng_local_39_4 => 'Salatalık';

  @override
  String get recipeIngQty_local_39_4 => '½ adet';

  @override
  String get recipeIng_local_39_5 => 'Soya sosu';

  @override
  String get recipeIngQty_local_39_5 => '2 yemek k.';

  @override
  String get recipeIng_local_39_6 => 'Susam';

  @override
  String get recipeIngQty_local_39_6 => '1 çay k.';

  @override
  String get recipeStep_local_39_0 =>
      'Suşi pirincini pişirip soğutun. Pirinç sirkesiyle tatlandırın.';

  @override
  String get recipeStep_local_39_1 =>
      'Somonu 2 cm küpler halinde kesin, 5 dk soya sosunda bekletin.';

  @override
  String get recipeStep_local_39_2 => 'Avokado ve salatalığı ince dilimleyin.';

  @override
  String get recipeStep_local_39_3 =>
      'Kaseye yerleştirin: pirinç, somon, avokado, salatalık, edamame.';

  @override
  String get recipeStep_local_39_4 => 'Susam serpin ve soya sosu gezdirin.';

  @override
  String get recipeTitle_local_40 => 'Mangolu Chia Puding';

  @override
  String get recipeCat_local_40 => 'Atıştırmalık';

  @override
  String get recipeIng_local_40_0 => 'Chia tohumu';

  @override
  String get recipeIngQty_local_40_0 => '3 yemek k.';

  @override
  String get recipeIng_local_40_1 => 'Hindistan cevizi sütü';

  @override
  String get recipeIngQty_local_40_1 => '200 ml';

  @override
  String get recipeIng_local_40_2 => 'Olgun mango';

  @override
  String get recipeIngQty_local_40_2 => '½ adet';

  @override
  String get recipeIng_local_40_3 => 'Bal';

  @override
  String get recipeIngQty_local_40_3 => '1 çay k.';

  @override
  String get recipeIng_local_40_4 => 'Vanilya';

  @override
  String get recipeIngQty_local_40_4 => '½ çay k. özüt';

  @override
  String get recipeStep_local_40_0 =>
      'Chia tohumunu hindistan cevizi sütü, bal ve vanilya ile karıştırın.';

  @override
  String get recipeStep_local_40_1 =>
      'Kapatıp en az 4 saat buzdolabında bekletin.';

  @override
  String get recipeStep_local_40_2 =>
      'Mangoyu küp kesin ve servis öncesi süsleyin.';

  @override
  String get recipeTitle_local_41 => 'Tam Buğday Makarna ve Fesleğen Pesto';

  @override
  String get recipeCat_local_41 => 'Akşam';

  @override
  String get recipeIng_local_41_0 => 'Tam buğday makarna';

  @override
  String get recipeIngQty_local_41_0 => '160 g';

  @override
  String get recipeIng_local_41_1 => 'Taze fesleğen';

  @override
  String get recipeIngQty_local_41_1 => '30 g';

  @override
  String get recipeIng_local_41_2 => 'Parmesan';

  @override
  String get recipeIngQty_local_41_2 => '30 g';

  @override
  String get recipeIng_local_41_3 => 'Çam fıstığı';

  @override
  String get recipeIngQty_local_41_3 => '20 g';

  @override
  String get recipeIng_local_41_4 => 'Sızma zeytinyağı';

  @override
  String get recipeIngQty_local_41_4 => '3 yemek k.';

  @override
  String get recipeIng_local_41_5 => 'Sarımsak';

  @override
  String get recipeIngQty_local_41_5 => '1 diş';

  @override
  String get recipeStep_local_41_0 => 'Makarnayı al dente pişirin.';

  @override
  String get recipeStep_local_41_1 =>
      'Pesto: fesleğen, çam fıstığı, parmesan, sarımsak ve yağı blendırdan geçirin.';

  @override
  String get recipeStep_local_41_2 =>
      'Makarnayı süzün, 2-3 kaşık suyu saklayın.';

  @override
  String get recipeStep_local_41_3 =>
      'Makarnayı pesto ve suyla kremalı kıvama getirin.';

  @override
  String get recipeTitle_local_42 => 'Domates Baziliko Bruschetta';

  @override
  String get recipeCat_local_42 => 'Atıştırmalık';

  @override
  String get recipeIng_local_42_0 => 'Rustik baget';

  @override
  String get recipeIngQty_local_42_0 => '½ adet';

  @override
  String get recipeIng_local_42_1 => 'Olgun domates';

  @override
  String get recipeIngQty_local_42_1 => '3 büyük';

  @override
  String get recipeIng_local_42_2 => 'Taze fesleğen';

  @override
  String get recipeIngQty_local_42_2 => 'birkaç yaprak';

  @override
  String get recipeIng_local_42_3 => 'Sarımsak';

  @override
  String get recipeIngQty_local_42_3 => '1 diş';

  @override
  String get recipeIng_local_42_4 => 'Sızma zeytinyağı';

  @override
  String get recipeIngQty_local_42_4 => '2 yemek k.';

  @override
  String get recipeIng_local_42_5 => 'Deniz tuzu';

  @override
  String get recipeIngQty_local_42_5 => 'bir tutam';

  @override
  String get recipeStep_local_42_0 => 'Bageti 2 cm dilimleyin ve kızartın.';

  @override
  String get recipeStep_local_42_1 =>
      'Domatesleri küp kesin, fesleğen, yağ ve tuzla karıştırın.';

  @override
  String get recipeStep_local_42_2 => 'Her dilimi sarımsakla ovun.';

  @override
  String get recipeStep_local_42_3 =>
      'Domates karışımını üzerine koyup servis yapın.';

  @override
  String get recipeTitle_local_43 => 'Sağlıklı Chili con Carne';

  @override
  String get recipeCat_local_43 => 'Akşam';

  @override
  String get recipeIng_local_43_0 => 'Yağsız kıyma';

  @override
  String get recipeIngQty_local_43_0 => '300 g';

  @override
  String get recipeIng_local_43_1 => 'Konserve kırmızı fasulye';

  @override
  String get recipeIngQty_local_43_1 => '200 g';

  @override
  String get recipeIng_local_43_2 => 'Domates püresi';

  @override
  String get recipeIngQty_local_43_2 => '400 g';

  @override
  String get recipeIng_local_43_3 => 'Soğan';

  @override
  String get recipeIngQty_local_43_3 => '1 adet';

  @override
  String get recipeIng_local_43_4 => 'Kırmızı biber';

  @override
  String get recipeIngQty_local_43_4 => '1 adet';

  @override
  String get recipeIng_local_43_5 => 'Sarımsak';

  @override
  String get recipeIngQty_local_43_5 => '3 diş';

  @override
  String get recipeIng_local_43_6 => 'Kimyon';

  @override
  String get recipeIngQty_local_43_6 => '1 çay k.';

  @override
  String get recipeIng_local_43_7 => 'Tütsülenmiş kırmızı biber';

  @override
  String get recipeIngQty_local_43_7 => '1 çay k.';

  @override
  String get recipeStep_local_43_0 =>
      'Kıymayı yüksek ateşte kavurun, yağını süzün.';

  @override
  String get recipeStep_local_43_1 =>
      'Soğan, biber ve sarımsağı 3-4 dk kavurun.';

  @override
  String get recipeStep_local_43_2 =>
      'Eti geri ekleyin, domates, kimyon ve biber ekleyin.';

  @override
  String get recipeStep_local_43_3 =>
      'Fasulye ve 100 ml su ekleyin, 25 dk kısık ateşte pişirin.';

  @override
  String get recipeStep_local_43_4 => 'Yoğurt veya avokado ile servis yapın.';

  @override
  String get recipeTitle_local_44 => 'Elmalı Tarçınlı Yulaf';

  @override
  String get recipeCat_local_44 => 'Kahvaltı';

  @override
  String get recipeIng_local_44_0 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_44_0 => '60 g';

  @override
  String get recipeIng_local_44_1 => 'Badem sütü';

  @override
  String get recipeIngQty_local_44_1 => '150 ml';

  @override
  String get recipeIng_local_44_2 => 'Elma';

  @override
  String get recipeIngQty_local_44_2 => '1 adet';

  @override
  String get recipeIng_local_44_3 => 'Yunan yoğurdu';

  @override
  String get recipeIngQty_local_44_3 => '50 g';

  @override
  String get recipeIng_local_44_4 => 'Tarçın';

  @override
  String get recipeIngQty_local_44_4 => '½ çay k.';

  @override
  String get recipeIng_local_44_5 => 'Bal';

  @override
  String get recipeIngQty_local_44_5 => '1 çay k.';

  @override
  String get recipeStep_local_44_0 =>
      'Yulaf, badem sütü, yoğurt, tarçın ve balı bir kavanozda karıştırın.';

  @override
  String get recipeStep_local_44_1 =>
      'Kapatıp gece boyunca buzdolabında bekletin (min. 6 saat).';

  @override
  String get recipeStep_local_44_2 =>
      'Sabah elmayı rendeleyin ve tarçın serpin.';

  @override
  String get recipeTitle_local_45 => 'Izgara Tavuk Göğsü ve Sebzeler';

  @override
  String get recipeCat_local_45 => 'Akşam';

  @override
  String get recipeIng_local_45_0 => 'Tavuk göğsü';

  @override
  String get recipeIngQty_local_45_0 => '250 g';

  @override
  String get recipeIng_local_45_1 => 'Kabak';

  @override
  String get recipeIngQty_local_45_1 => '1 adet';

  @override
  String get recipeIng_local_45_2 => 'Biber';

  @override
  String get recipeIngQty_local_45_2 => '1 adet';

  @override
  String get recipeIng_local_45_3 => 'Mantar';

  @override
  String get recipeIngQty_local_45_3 => '100 g';

  @override
  String get recipeIng_local_45_4 => 'Zeytinyağı';

  @override
  String get recipeIngQty_local_45_4 => '2 yemek k.';

  @override
  String get recipeIng_local_45_5 => 'Taze biberiye';

  @override
  String get recipeIngQty_local_45_5 => '1 dal';

  @override
  String get recipeIng_local_45_6 => 'Tuz ve biber';

  @override
  String get recipeIngQty_local_45_6 => 'tadına göre';

  @override
  String get recipeStep_local_45_0 =>
      'Tavuğu yağ, biberiye, tuz ve biberle 10 dk marine edin.';

  @override
  String get recipeStep_local_45_1 => 'Sebzeleri ızgara için doğrayın.';

  @override
  String get recipeStep_local_45_2 => 'Tavuğu 6 dk her tarafını pişirin.';

  @override
  String get recipeStep_local_45_3 =>
      'Sebzeleri yağlı olarak 4-5 dk ızgara yapın.';

  @override
  String get recipeStep_local_45_4 =>
      'Dilimlenmiş tavuğu ızgara sebzelerle servis yapın.';

  @override
  String get recipeTitle_local_46 => 'Sağlıklı Huevos Rancheros';

  @override
  String get recipeCat_local_46 => 'Kahvaltı';

  @override
  String get recipeIng_local_46_0 => 'Yumurta';

  @override
  String get recipeIngQty_local_46_0 => '3 adet';

  @override
  String get recipeIng_local_46_1 => 'Mısır tortilla';

  @override
  String get recipeIngQty_local_46_1 => '2 adet';

  @override
  String get recipeIng_local_46_2 => 'Domates püresi';

  @override
  String get recipeIngQty_local_46_2 => '200 g';

  @override
  String get recipeIng_local_46_3 => 'Konserve siyah fasulye';

  @override
  String get recipeIngQty_local_46_3 => '100 g';

  @override
  String get recipeIng_local_46_4 => 'Avokado';

  @override
  String get recipeIngQty_local_46_4 => '½ adet';

  @override
  String get recipeIng_local_46_5 => 'Taze kişniş';

  @override
  String get recipeIngQty_local_46_5 => 'birkaç yaprak';

  @override
  String get recipeIng_local_46_6 => 'Kimyon';

  @override
  String get recipeIngQty_local_46_6 => '½ çay k.';

  @override
  String get recipeStep_local_46_0 =>
      'Domates püresini kimyon ve fasulye ile ısıtın.';

  @override
  String get recipeStep_local_46_1 => '3 çukur açıp birer yumurta kırın.';

  @override
  String get recipeStep_local_46_2 => 'Kapatıp 5-7 dk pişirin.';

  @override
  String get recipeStep_local_46_3 => 'Tortillaları kuru tavada ısıtın.';

  @override
  String get recipeStep_local_46_4 =>
      'Yumurtaları sosla tortilla üzerinde avokado ve kişnişle servis yapın.';

  @override
  String get recipeTitle_local_47 => 'Ton Balıklı Fasulye Salatası';

  @override
  String get recipeCat_local_47 => 'Öğle';

  @override
  String get recipeIng_local_47_0 => 'Su içinde ton balığı (konserve)';

  @override
  String get recipeIngQty_local_47_0 => '1 kutu (160 g)';

  @override
  String get recipeIng_local_47_1 => 'Konserve beyaz fasulye';

  @override
  String get recipeIngQty_local_47_1 => '150 g';

  @override
  String get recipeIng_local_47_2 => 'Mor soğan';

  @override
  String get recipeIngQty_local_47_2 => '½ adet';

  @override
  String get recipeIng_local_47_3 => 'Domates';

  @override
  String get recipeIngQty_local_47_3 => '2 adet';

  @override
  String get recipeIng_local_47_4 => 'Taze maydanoz';

  @override
  String get recipeIngQty_local_47_4 => '2 yemek k. doğranmış';

  @override
  String get recipeIng_local_47_5 => 'Zeytinyağı ve limon';

  @override
  String get recipeIngQty_local_47_5 => '1 yemek k. her birinden';

  @override
  String get recipeStep_local_47_0 => 'Ton balığı ve fasulyeyi süzün.';

  @override
  String get recipeStep_local_47_1 =>
      'Soğanı ince halka, domatesleri küp kesin.';

  @override
  String get recipeStep_local_47_2 =>
      'Her şeyi birleştirin, maydanoz, yağ ve limon ekleyin.';

  @override
  String get recipeStep_local_47_3 =>
      'Nazikçe karıştırın, baharatlayın ve servis yapın.';

  @override
  String get recipeTitle_local_48 => 'Fırında Falafel ve Tahin Sosu';

  @override
  String get recipeCat_local_48 => 'Akşam';

  @override
  String get recipeIng_local_48_0 => 'Konserve nohut';

  @override
  String get recipeIngQty_local_48_0 => '400 g (süzülmüş)';

  @override
  String get recipeIng_local_48_1 => 'Soğan';

  @override
  String get recipeIngQty_local_48_1 => '½ adet';

  @override
  String get recipeIng_local_48_2 => 'Sarımsak';

  @override
  String get recipeIngQty_local_48_2 => '2 diş';

  @override
  String get recipeIng_local_48_3 => 'Taze maydanoz';

  @override
  String get recipeIngQty_local_48_3 => '20 g';

  @override
  String get recipeIng_local_48_4 => 'Kimyon';

  @override
  String get recipeIngQty_local_48_4 => '1 çay k.';

  @override
  String get recipeIng_local_48_5 => 'Nohut unu';

  @override
  String get recipeIngQty_local_48_5 => '2 yemek k.';

  @override
  String get recipeIng_local_48_6 => 'Tahin';

  @override
  String get recipeIngQty_local_48_6 => '2 yemek k.';

  @override
  String get recipeStep_local_48_0 =>
      'Fırını 200°C\'ye ısıtın. Nohut, soğan, sarımsak, maydanoz ve kimyonu blendırdan geçirin.';

  @override
  String get recipeStep_local_48_1 =>
      'Kaba hamur kıvamına getirin, un ekleyin.';

  @override
  String get recipeStep_local_48_2 =>
      'Ceviz büyüklüğünde toplar yapıp tepsiye dizin.';

  @override
  String get recipeStep_local_48_3 => '25 dk pişirin, yarısında çevirin.';

  @override
  String get recipeStep_local_48_4 =>
      'Tahin sosunu su ve limonla hazırlayıp falafel ile servis yapın.';

  @override
  String get recipeTitle_local_49 => 'Ev Yapımı Granola';

  @override
  String get recipeCat_local_49 => 'Atıştırmalık';

  @override
  String get recipeIng_local_49_0 => 'Yulaf ezmesi';

  @override
  String get recipeIngQty_local_49_0 => '200 g';

  @override
  String get recipeIng_local_49_1 => 'Bal';

  @override
  String get recipeIngQty_local_49_1 => '3 yemek k.';

  @override
  String get recipeIng_local_49_2 => 'Hindistan cevizi yağı';

  @override
  String get recipeIngQty_local_49_2 => '2 yemek k.';

  @override
  String get recipeIng_local_49_3 => 'Badem';

  @override
  String get recipeIngQty_local_49_3 => '50 g';

  @override
  String get recipeIng_local_49_4 => 'Ayçekirdeği';

  @override
  String get recipeIngQty_local_49_4 => '30 g';

  @override
  String get recipeIng_local_49_5 => 'Kuru üzüm';

  @override
  String get recipeIngQty_local_49_5 => '40 g';

  @override
  String get recipeStep_local_49_0 =>
      'Fırını 160°C\'ye ısıtın. Yulafı badem ve çekirdeklerle karıştırın.';

  @override
  String get recipeStep_local_49_1 =>
      'Bal ile hindistan cevizi yağını ısıtıp karışıma dökün.';

  @override
  String get recipeStep_local_49_2 =>
      'Tepsiye yayıp 20 dk pişirin, yarısında karıştırın.';

  @override
  String get recipeStep_local_49_3 =>
      'Soğutun, kuru üzüm ekleyin ve hava geçirmez kapta saklayın.';

  @override
  String get recipeTitle_local_50 => 'Mantarlı Risotto';

  @override
  String get recipeCat_local_50 => 'Akşam';

  @override
  String get recipeIng_local_50_0 => 'Arborio pirinci';

  @override
  String get recipeIngQty_local_50_0 => '200 g';

  @override
  String get recipeIng_local_50_1 => 'Mantar';

  @override
  String get recipeIngQty_local_50_1 => '200 g';

  @override
  String get recipeIng_local_50_2 => 'Soğan';

  @override
  String get recipeIngQty_local_50_2 => '1 adet';

  @override
  String get recipeIng_local_50_3 => 'Kuru beyaz şarap';

  @override
  String get recipeIngQty_local_50_3 => '100 ml';

  @override
  String get recipeIng_local_50_4 => 'Sebze suyu';

  @override
  String get recipeIngQty_local_50_4 => '600 ml (ılık)';

  @override
  String get recipeIng_local_50_5 => 'Parmesan';

  @override
  String get recipeIngQty_local_50_5 => '40 g';

  @override
  String get recipeIng_local_50_6 => 'Tereyağı';

  @override
  String get recipeIngQty_local_50_6 => '20 g';

  @override
  String get recipeStep_local_50_0 =>
      'Soğanı tereyağında 3 dk kavurun. Mantarları ekleyip 5 dk pişirin.';

  @override
  String get recipeStep_local_50_1 =>
      'Pirinci ekleyip 2 dk karıştırarak kavurun.';

  @override
  String get recipeStep_local_50_2 =>
      'Beyaz şarabı ekleyip emilene kadar karıştırın.';

  @override
  String get recipeStep_local_50_3 =>
      'Sıcak suyu kepçe kepçe ekleyin, 18-20 dk karıştırarak pişirin.';

  @override
  String get recipeStep_local_50_4 =>
      'Ateşten alın, parmesan ekleyip hemen servis yapın.';

  @override
  String get socialFollowers => 'Takipçiler';

  @override
  String get socialFollowing => 'Takip edilenler';

  @override
  String get socialStreak => 'Seri';

  @override
  String get socialFollow => 'Takip et';

  @override
  String get socialUnfollow => 'Takibi bırak';

  @override
  String get socialUserRecipes => 'Kullanıcının tarifleri';

  @override
  String get socialCommunity => 'Topluluk';

  @override
  String get socialMyRecipes => 'Tariflerim';

  @override
  String get socialSearchUsers => 'Kişi bul';

  @override
  String get socialSearchHint => 'İsme göre ara...';

  @override
  String get socialNoUsers => 'Kullanıcı bulunamadı';

  @override
  String get socialFollowersList => 'Takipçiler';

  @override
  String get socialFollowingList => 'Takip edilenler';

  @override
  String get socialNoFollowers => 'Henüz takipçi yok';

  @override
  String get socialNoFollowing => 'Kimse takip edilmiyor';

  @override
  String get socialPublicRecipe => 'Herkese açık tarif';

  @override
  String get socialPublicRecipeDesc => 'Topluluğa görünür';

  @override
  String get socialCommunityRecipes => 'Topluluk tarifleri';

  @override
  String get socialNoCommunityRecipes => 'Henüz topluluk tarifi yok';

  @override
  String get socialComingSoon => 'Topluluk tarifleri yakinda';

  @override
  String get socialComingSoonDesc =>
      'Calora Ai toplulugundan tarifleri paylasin ve kesfedin';

  @override
  String socialProfileFollowers(int count) {
    return '$count takipçi';
  }

  @override
  String socialProfileFollowing(int count) {
    return '$count takip edilen';
  }

  @override
  String get notifSettingsTitle => 'Bildirim ayarları';

  @override
  String get notifMealReminders => 'Öğün hatırlatıcıları';

  @override
  String get notifMealRemindersDesc => 'Öğün saatlerinizde bildirim alın';

  @override
  String get notifWaterReminders => 'Su hatırlatıcıları';

  @override
  String get notifWaterRemindersDesc => 'Her 2 saatte bir su içme hatırlatması';

  @override
  String get notifDailySummary => 'Günlük özet';

  @override
  String get notifDailySummaryDesc => 'Akşam 8:00\'de özet alın';

  @override
  String get notifBreakfastTime => 'Kahvaltı zamanı';

  @override
  String get notifLunchTime => 'Öğle yemeği zamanı';

  @override
  String get notifDinnerTime => 'Akşam yemeği zamanı';

  @override
  String get notifSnackTime => 'Atıştırmalık zamanı';

  @override
  String get notifMealReminderTitle => 'Yemek zamanı!';

  @override
  String get notifMealReminderBody => 'Öğününüzü kaydetmeyi unutmayın.';

  @override
  String get notifWaterReminderTitle => 'Su için!';

  @override
  String get notifWaterReminderBody => 'Bir bardak su sizi formda tutar.';

  @override
  String get notifDailySummaryTitle => 'Günlük özetiniz';

  @override
  String get notifDailySummaryBody =>
      'Bugünkü ilerlemenizi Calora Ai\'da kontrol edin!';

  @override
  String get achievementUnlockedTitle => 'Başarım kilidi açıldı!';

  @override
  String get achievementFirstMeal => 'İlk öğün kaydedildi';

  @override
  String get achievementStreak7 => '7 gün serisi';

  @override
  String get achievementStreak30 => '30 gün serisi';

  @override
  String get achievementMeals100 => '100 öğün kaydedildi';

  @override
  String get achievementFirstRecipe => 'İlk tarif oluşturuldu';

  @override
  String get achievementFirstFollow => 'İlk arkadaş takip edildi';

  @override
  String get achievementWellnessComplete => 'Sağlık tamamlandı';

  @override
  String get achievementWeightGoal => 'Kilo hedefine ulaşıldı';

  @override
  String get reportsTitle => 'Raporlar';

  @override
  String get reportsWeekly => 'Haftalık';

  @override
  String get reportsMonthly => 'Aylık';

  @override
  String get reportsAverageCalories => 'Ort. kalori';

  @override
  String get reportsTotalMeals => 'Kaydedilen öğünler';

  @override
  String get reportsDaysLogged => 'Kaydedilen günler';

  @override
  String get reportsBestDay => 'En iyi gün';

  @override
  String get reportsCaloriesPerDay => 'Kalori / gün';

  @override
  String get reportsMacroBreakdown => 'Makro besinler';

  @override
  String get reportsVsPreviousWeek => 'önceki haftaya göre';

  @override
  String get reportsVsPreviousMonth => 'önceki aya göre';

  @override
  String get reportsNoData => 'Yeterli veri yok';

  @override
  String get reportsViewReports => 'Raporları görüntüle';

  @override
  String get reportsInsights => 'Analizler';

  @override
  String get insightWeekendMore => 'Hafta sonları daha fazla yiyorsunuz';

  @override
  String get insightProteinLow => 'Protein alımı hedefin altında';

  @override
  String get insightGreatConsistency => 'Harika tutarlılık!';

  @override
  String get insightCaloriesOnTarget => 'Kaloriler hedefte -- devam edin!';

  @override
  String get insightCaloriesOver => 'Günlük kalori hedefi biraz aşıldı';

  @override
  String get insightFatHigh => 'Yağ alımı hedefin üstünde';

  @override
  String get insightImprovingTrend => 'Önceki döneme göre iyileşme eğilimi';

  @override
  String get insightLowLogging => 'Öğünleri daha düzenli kaydetmeye çalışın';

  @override
  String get wellnessStreakExplanation =>
      'Üst üste öğün kaydettiğin gün sayısı';

  @override
  String get wellnessStreakTip => 'Serini sürdürmek için her gün öğün kaydet';

  @override
  String get wellnessExerciseExplanation =>
      'Bugün tamamlanan sağlık egzersizleri';

  @override
  String get wellnessExerciseTip =>
      'Maksimum puan için tüm günlük egzersizleri tamamla';

  @override
  String get wellnessNutritionExplanation =>
      'Kalori hedefinize ne kadar yakınsınız';

  @override
  String get wellnessNutritionTip =>
      'Günlük hedefinizin %90-110\'u arasında kalın';

  @override
  String get wellnessConsistencyExplanation => 'Uzun vadeli takip tutarlılığı';

  @override
  String get wellnessConsistencyTip =>
      'Serin ne kadar uzunsa, bu değer o kadar yükselir';

  @override
  String get wellnessWhatIsLongevity => 'Uzun Ömür Puanı nedir?';

  @override
  String get wellnessTapToLearnMore => 'Daha fazla bilgi için dokun';

  @override
  String get wellnessInfoWellnessTitle => 'Sağlık Taahhüdü';

  @override
  String get wellnessInfoWellnessDesc =>
      'Uzun Ömür Puanınız, öğünleri ne kadar tutarlı takip ettiğinizi, egzersizleri tamamladığınızı ve beslenme hedeflerinize ulaştığınızı yansıtır. Günlük sağlık notunuzdur.';

  @override
  String get wellnessInfoBioAgeTitle => 'Biyolojik yaş';

  @override
  String get wellnessInfoBioAgeDesc =>
      'Puanınıza göre, gerçek yaşınızdan daha genç bir biyolojik yaş tahmin ediyoruz. Daha yüksek puan = daha fazla çıkarılan yıl.';

  @override
  String get wellnessInfoBreakdownTitle => 'Kategori dağılımı';

  @override
  String get wellnessInfoBreakdownDesc =>
      'Beslenme (25p) + Hidrasyon (15p) + Hareket (25p) + Toparlanma (15p) + Tutarlılık (20p) = 100 puan. 7 günlük ortalama.';

  @override
  String wellnessYearsYounger(int years) {
    return '-$years yıl';
  }

  @override
  String get wellnessScoreHydration => 'Hidrasyon';

  @override
  String get wellnessScoreMovement => 'Hareket';

  @override
  String get wellnessScoreRecovery => 'Toparlanma';

  @override
  String get wellnessHydrationExplanation =>
      'Günlük su tüketimi hedefinize karşı';

  @override
  String get wellnessHydrationTip => 'Günde en az 8 bardak su için';

  @override
  String get wellnessMovementExplanation =>
      'Apple Health adımları + tamamlanan egzersizler';

  @override
  String get wellnessMovementExplanationNoHK => 'Bugün tamamlanan egzersizler';

  @override
  String get wellnessMovementTip =>
      '8.000 adımı hedefleyin ve tüm egzersizleri tamamlayın';

  @override
  String get wellnessRecoveryExplanation =>
      'Apple Watch\'tan istirahat kalp atışı + HRV';

  @override
  String get wellnessRecoveryTip =>
      'İyi uyku ve stres yönetimi toparlanmayı iyileştirir';

  @override
  String get wellnessConnectAppleHealth => 'Apple Health\'e Bağlan';

  @override
  String get wellnessConnectAppleHealthDesc =>
      'Daha doğru bir puan için adım, kalp atışı ve HRV verilerini alın';

  @override
  String get wellnessBuildingScore => 'Puanınız oluşturuluyor';

  @override
  String wellnessBuildingScoreDesc(int days) {
    return '7 günden $days gün kaydedildi. Puanınızı açmak için kayıt yapmaya devam edin!';
  }

  @override
  String get dayMon => 'P';

  @override
  String get dayTue => 'S';

  @override
  String get dayWed => 'Ç';

  @override
  String get dayThu => 'P';

  @override
  String get dayFri => 'C';

  @override
  String get daySat => 'C';

  @override
  String get daySun => 'P';

  @override
  String get proverbEdimusUtVivamus =>
      'Yaşamak için yeriz, yemek için yaşamayız';

  @override
  String get proverbValetudobonum => 'Sağlık en büyük nimettir';

  @override
  String get proverbNaturaNonFacit =>
      'Doğa sıçrama yapmaz, ilerleme kademeli olur';

  @override
  String get proverbViresAcquirit => 'İlerledikçe güç kazanır';

  @override
  String get proverbAnimaSana => 'Sağlıklı bedende sağlıklı ruh';

  @override
  String get proverbQuiBeneBibit => 'İyi içen iyi uyur';

  @override
  String get proverbMediceCura => 'Doktor, kendini iyileştir';

  @override
  String get proverbNonEstVivere =>
      'Yaşamak hayat değil, sağlıklı olmak hayattır';

  @override
  String get proverbSanusPerAquam => 'Su ile sağlık';

  @override
  String get proverbSimiliaSimilibus => 'Benzer benzeri iyileştirir';

  @override
  String get proverbVitaBrevis => 'Hayat kısa, sanat uzun';

  @override
  String get proverbMensAgitat => 'Zihin maddeyi harekete geçirir';

  @override
  String get proverbLaborOmniaVincit => 'Emek her şeyi yener';

  @override
  String get proverbCitiusAltiusFortius =>
      'Daha hızlı, daha yükseğe, daha güçlü';

  @override
  String get proverbCibusEstMedicina => 'Yiyeceğin ilacın olsun';

  @override
  String get proverbVincitQuiPatitur => 'Dayanan kazanır';

  @override
  String get proverbTempusFugit => 'Zaman uçar, bugün hareket et';

  @override
  String get proverbCarpeDiem => 'Günü yakala';

  @override
  String get profileChangeName => 'Adını değiştir';

  @override
  String get profileYourName => 'Adın';

  @override
  String get profileGoalLabel => 'Hedef';

  @override
  String get profileGoalQuestion => 'Hedefin ne?';

  @override
  String get profilePlanRecalculate =>
      'Planın otomatik olarak yeniden hesaplanacak';

  @override
  String get profileAlreadyThere => 'Zaten oradasın!';

  @override
  String get profileEstimateMonth => '~1 ay';

  @override
  String profileEstimateMonths(int count) {
    return '~$count ay';
  }

  @override
  String profileCurrentWeight(String weight) {
    return 'Mevcut kilon: $weight kg';
  }

  @override
  String get profileTargetWeight => 'Hedef kilo (kg)';

  @override
  String profileEstimateLabel(String estimate) {
    return 'Tahmin: $estimate';
  }

  @override
  String get profileNewPlan => 'Yeni planın';

  @override
  String get profileKcalPerDay => 'kcal / gün';

  @override
  String get profileTips => 'İpuçları';

  @override
  String get profileConfirmGoal => 'Hedefi onayla';

  @override
  String get goalDescSlabesc =>
      '~500 kcal/gün kalori açığı. Kas kütlesini korumak için yüksek proteine odaklanın.';

  @override
  String get goalDescMentin =>
      'TDEE seviyesinde kalori. Stabilite için dengeli makrolar.';

  @override
  String get goalDescMasa =>
      '~300 kcal/gün kalori fazlası. Yüksek protein + güç antrenmanı.';

  @override
  String get goalDescRemodelare =>
      'Yüksek proteinle TDEE seviyesinde kalori. Yağı kasla değiştirin.';

  @override
  String get goalDescLongevitate =>
      'Hafif kalori açığı (~200 kcal). Anti-enflamatuar, besin açısından zengin diyet.';

  @override
  String get goalDescPerformanta =>
      '~400 kcal/gün kalori fazlası. Enerji ve toparlanma için yüksek karbonhidrat.';

  @override
  String get goalTipSlabesc1 => 'Küçük, sık öğünler';

  @override
  String get goalTipSlabesc2 => 'Her öğünde protein';

  @override
  String get goalTipSlabesc3 => 'Günde 2-3L su';

  @override
  String get goalTipMentin1 => 'Günlük tutarlılık';

  @override
  String get goalTipMentin2 => 'Beslenmede çeşitlilik';

  @override
  String get goalTipMentin3 => 'Orta düzey spor';

  @override
  String get goalTipMasa1 => 'Antrenman sonrası: protein + karbonhidrat';

  @override
  String get goalTipMasa2 => 'Toparlanma için 7-8 saat uyku';

  @override
  String get goalTipMasa3 => 'İlerleyici antrenman';

  @override
  String get goalTipRemodelare1 => 'Haftada 4x güç antrenmanı';

  @override
  String get goalTipRemodelare2 => 'Kilo başına 2g protein';

  @override
  String get goalTipRemodelare3 => 'Sabır — 3-6 ay sürer';

  @override
  String get goalTipLongevitate1 => 'Her gün renkli sebzeler';

  @override
  String get goalTipLongevitate2 => 'Haftada 2x yağlı balık';

  @override
  String get goalTipLongevitate3 => 'Günde 30 dk yürüyüş';

  @override
  String get goalTipPerformanta1 => 'Antrenman öncesi karbonhidrat';

  @override
  String get goalTipPerformanta2 => 'Aktif toparlanma';

  @override
  String get goalTipPerformanta3 => 'Beslenme periodizasyonu';

  @override
  String get authPasswordNeedsUppercase =>
      'Şifre en az bir büyük harf içermelidir';

  @override
  String get authPasswordNeedsNumber => 'Şifre en az bir rakam içermelidir';

  @override
  String get authPasswordNeedsSpecial =>
      'Şifre en az bir özel karakter içermelidir';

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
  String get wellnessScoreSleep => 'Uyku';

  @override
  String get wellnessSleepExplanation => 'Dün gece uyku süresi ve kalitesi';

  @override
  String get wellnessSleepTip =>
      'Optimum toparlanma için 7-9 saat uyumayı hedefleyin';

  @override
  String get sleepTrackingTitle => 'Uyku';

  @override
  String sleepHoursLogged(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sleepNoDataYet => 'Henüz uyku verisi yok';

  @override
  String get sleepLogManually => 'Uyku kaydet';

  @override
  String get sleepFromAppleWatch => 'Apple Watch\'tan';

  @override
  String get sleepDebtTitle => 'Uyku borcu';

  @override
  String sleepDebtHours(String hours) {
    return '${hours}s bekleyen';
  }

  @override
  String get sleepNoDebt => 'Tebrikler! Uyku borcunuz yok';

  @override
  String sleepRecoveryEstimate(int nights) {
    return '~$nights gecede toparlanma';
  }

  @override
  String sleepAverage7Days(String hours) {
    return '7 günlük ortalama: ${hours}s';
  }

  @override
  String get sleepOptimalRange => 'Optimum aralık: 7-9 saat';

  @override
  String get sleepDialogTitle => 'Dün gece kaç saat uyudunuz?';

  @override
  String get sleepDialogSubtitle =>
      'Endişelenmeyin, bu ilerlemeye doğru bir adım!';

  @override
  String get sleepDialogSave => 'Kaydet';

  @override
  String get sleepDialogCancel => 'İptal';

  @override
  String sleepDialogHours(String hours) {
    return '$hours saat';
  }

  @override
  String get sleepQualityGreat => 'Mükemmel uyku!';

  @override
  String get sleepQualityGood => 'İyi uyumuşsunuz!';

  @override
  String get sleepQualityFair => 'Daha iyi olabilir';

  @override
  String get sleepQualityPoor => 'Daha fazla uykuya ihtiyacınız var';

  @override
  String get sleepTipBedtime => 'Her gün aynı saatte yatın';

  @override
  String get sleepTipNoPhone => 'Uyumadan 30 dk önce telefon yok';

  @override
  String get sleepTipTemperature => 'Oda sıcaklığı: 18-20°C';

  @override
  String get sleepSaved => 'Uyku başarıyla kaydedildi!';

  @override
  String get privacySleepData =>
      'Apple Health\'e bağlanırsanız, toparlanma puanı ve uyku borcunu hesaplamak için uyku verilerini de okuruz.';

  @override
  String get paywallTitle => 'Tüm potansiyelini aç';

  @override
  String get paywallSubtitle => 'Tüm premium özelliklere eriş';

  @override
  String get levelBeginner => 'Başlangıç';

  @override
  String get levelWarrior => 'Savaşçı';

  @override
  String get levelChampion => 'Şampiyon';

  @override
  String get levelLegend => 'Efsane';

  @override
  String levelUp(String level) {
    return '$level seviyesine ulaştınız!';
  }

  @override
  String get dailyMissions => 'Günlük görevler';

  @override
  String missionScanMeals(int count) {
    return '$count öğün tarayın';
  }

  @override
  String missionDrinkWater(int count) {
    return '$count bardak su için';
  }

  @override
  String get missionStayUnder => 'Kalori limitinizin altında kalın';

  @override
  String xpLabel(int count) {
    return '$count XP';
  }

  @override
  String get onboardingGoalLose => 'Kilo vermek istiyorum';

  @override
  String get onboardingGoalMuscle => 'Kas yapmak istiyorum';

  @override
  String get onboardingGoalMaintain => 'Kilomu korumak istiyorum';

  @override
  String get onboardingAboutTitle => 'Hakkınızda birkaç bilgi';

  @override
  String get onboardingPlanReady => 'Planınız hazır!';

  @override
  String get onboardingStartNow => 'Şimdi başla';

  @override
  String get scanLimitReached => 'Ücretsiz tarama limitine ulaşıldı';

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
    return '$count tarama kaldı';
  }

  @override
  String get scansUnlimited => 'Sınırsız tarama';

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
  String get gymWorkouts => 'Antrenmanlar';

  @override
  String get gymNewWorkout => 'Yeni Antrenman';

  @override
  String get gymFromTemplate => 'Şablondan';

  @override
  String get gymDiscoverPrograms => 'Programları Keşfet';

  @override
  String get gymWorkoutHistory => 'Antrenman Geçmişi';

  @override
  String gymWorkoutCount(Object count) {
    return '$count antrenman';
  }

  @override
  String gymVolume(Object volume) {
    return '$volume kg';
  }

  @override
  String gymStreakDays(Object days) {
    return '$days gün seri';
  }

  @override
  String get gymFinish => 'Bitir';

  @override
  String get gymDiscard => 'Vazgeç';

  @override
  String get gymDiscardTitle => 'Antrenman silinsin mi?';

  @override
  String get gymDiscardMessage => 'Bu antrenmandaki tüm ilerleme kaybolacak.';

  @override
  String get gymContinue => 'Devam Et';

  @override
  String get gymWorkoutSummary => 'Antrenman Özeti';

  @override
  String get gymDuration => 'Süre';

  @override
  String get gymTotalVolume => 'Toplam hacim';

  @override
  String get gymCompletedSets => 'Tamamlanan setler';

  @override
  String get gymRecords => 'Rekorlar';

  @override
  String get gymSave => 'Kaydet';

  @override
  String get gymContinueWorkout => 'Antrenmanı sürdür';

  @override
  String get gymAddExercise => 'Egzersiz Ekle';

  @override
  String get gymAddExercises => 'Başlamak için egzersiz ekle';

  @override
  String get gymAddSet => 'Set ekle';

  @override
  String get gymAddNote => 'Not ekle';

  @override
  String get gymDeleteExercise => 'Egzersizi sil';

  @override
  String get gymTapToComplete => 'Tamamlamak için dokun';

  @override
  String gymPrevious(Object reps, Object weight) {
    return 'Önceki: ${weight}kg × $reps';
  }

  @override
  String get gymCompleteSet => 'Seti Tamamla';

  @override
  String get gymWeight => 'AĞIRLIK (KG)';

  @override
  String get gymReps => 'TEKRARLAR';

  @override
  String get gymSets => 'SETLER';

  @override
  String get gymWorkoutName => 'Antrenman adı';

  @override
  String gymPersonalRecords(Object count) {
    return '$count kişisel rekor kırıldı!';
  }

  @override
  String get gymRestTimer => 'Dinlenme';

  @override
  String get gymSkip => 'Atla';

  @override
  String get gymSet => 'SET';

  @override
  String get gymKg => 'KG';

  @override
  String get gymRep => 'TKR';

  @override
  String get pickerTitle => 'Egzersiz Seç';

  @override
  String get pickerReset => 'Sıfırla';

  @override
  String get pickerSearch => 'Egzersiz ara...';

  @override
  String get pickerAdd => 'Ekle';

  @override
  String pickerSelected(Object count) {
    return '$count egzersiz seçildi';
  }

  @override
  String get pickerAll => 'Tümü';

  @override
  String get pickerChest => 'Göğüs';

  @override
  String get pickerBack => 'Sırt';

  @override
  String get pickerShoulders => 'Omuzlar';

  @override
  String get pickerBiceps => 'Biseps';

  @override
  String get pickerTriceps => 'Triseps';

  @override
  String get pickerLegs => 'Bacaklar';

  @override
  String get pickerCore => 'Karın';

  @override
  String get pickerCardio => 'Kardiyo';

  @override
  String get pickerFullBody => 'Tüm vücut';

  @override
  String get pickerNoResults => 'Egzersiz bulunamadı';

  @override
  String get pickerTryAnother =>
      'Farklı bir arama terimi dene veya yeni bir tane oluştur';

  @override
  String get pickerCreateExercise => 'Egzersiz Oluştur';

  @override
  String get pickerExerciseName => 'Egzersiz adı';

  @override
  String get pickerMuscleGroup => 'Kas grubu';

  @override
  String get pickerEquipment => 'Ekipman';

  @override
  String get pickerCreate => 'Oluştur';

  @override
  String get pickerBarbell => 'Halter';

  @override
  String get pickerDumbbell => 'Dambıl';

  @override
  String get pickerMachine => 'Makine';

  @override
  String get pickerCable => 'Kablo';

  @override
  String get pickerBodyweight => 'Vücut ağırlığı';

  @override
  String get pickerKettlebell => 'Kettlebell';

  @override
  String get pickerBand => 'Direnç bandı';

  @override
  String get leaderboardTitle => 'Sıralama';

  @override
  String get leaderboardLongevity => 'Uzun ömür';

  @override
  String get leaderboardStreak => 'Seri';

  @override
  String get leaderboardExercises => 'Egzersizler';

  @override
  String get leaderboardFriends => 'Arkadaşlar';

  @override
  String get leaderboardGlobal => 'Global';

  @override
  String get leaderboardGroups => 'Gruplar';

  @override
  String get leaderboardPts => 'puan';

  @override
  String get leaderboardDays => 'gün';

  @override
  String get leaderboardMin => 'dk';

  @override
  String get leaderboardEmpty => 'Yarışmak için arkadaşlarını davet et!';

  @override
  String get leaderboardEmptySubtitle =>
      'Sıralamada yükselmek için arkadaşlarına\ndavetiyeler ve meydan okumalar gönder.';

  @override
  String get leaderboardInviteFriends => 'Arkadaşları Davet Et';

  @override
  String get leaderboardError => 'Sıralama yüklenirken hata oluştu';

  @override
  String get groupsTitle => 'Gruplar';

  @override
  String get groupsCode => 'Kod';

  @override
  String get groupsCreateTitle => 'Yeni Grup Oluştur';

  @override
  String get groupsCreateSubtitle =>
      'Arkadaşlarını davet et ve birlikte yarışın.';

  @override
  String get groupsName => 'Grup adı';

  @override
  String get groupsNameHint => 'ör. Fitness Takımı';

  @override
  String get groupsDescription => 'Açıklama (isteğe bağlı)';

  @override
  String get groupsDescriptionHint => 'ör. Haftalık meydan okumalar';

  @override
  String get groupsCreate => 'Oluştur';

  @override
  String get groupsJoinTitle => 'Gruba Katıl';

  @override
  String get groupsJoinSubtitle => 'Bir arkadaşından aldığın davet kodunu gir.';

  @override
  String get groupsInviteCode => 'Davet kodu';

  @override
  String get groupsInviteCodeHint => 'ör. ABC12345';

  @override
  String get groupsJoin => 'Katıl';

  @override
  String get groupsError => 'Gruplar yüklenirken hata oluştu';

  @override
  String groupsMembers(Object count) {
    return '$count üye';
  }

  @override
  String get groupsLeaveTitle => 'Gruptan Ayrıl';

  @override
  String groupsLeaveMessage(Object name) {
    return '\"$name\" grubundan ayrılmak istediğine emin misin?\nDavet koduyla istediğin zaman geri dönebilirsin.';
  }

  @override
  String get groupsCancel => 'İptal';

  @override
  String get groupsLeave => 'Ayrıl';

  @override
  String get groupsDetails => 'Grup Detayları';

  @override
  String get groupsCopied => 'Kod kopyalandı!';

  @override
  String get groupsNoMembers => 'Üye yok';

  @override
  String get groupsInviteMembers => 'Davet koduyla arkadaşlarını davet et.';

  @override
  String get groupsNoResults => 'Henüz sonuç yok';

  @override
  String get groupsLeaderboardWillAppear => 'Grup sıralaması burada görünecek.';

  @override
  String get groupsCreator => 'Oluşturan';

  @override
  String get groupsAdmin => 'Yönetici';

  @override
  String get challengeTitle => 'Meydan Okuma';

  @override
  String get challengeSteps => 'Adımlar';

  @override
  String get challengeCalories => 'Kalori';

  @override
  String get challengeExercises => 'Egzersizler';

  @override
  String get challengeWater => 'Su';

  @override
  String get challengeLeaderboard => 'Meydan Okuma Sıralaması';

  @override
  String challengeParticipants(Object count) {
    return '$count katılımcı';
  }

  @override
  String get challengeError => 'Yüklenirken hata oluştu';

  @override
  String get challengeNotFound => 'Meydan okuma bulunamadı';

  @override
  String get challengeNoParticipants => 'Henüz katılımcı yok';

  @override
  String get challengeCompleted => 'Tamamlandı';

  @override
  String get challengeLastDay => 'Son gün';

  @override
  String get challengeOneDay => '1 gün kaldı';

  @override
  String challengeDaysLeft(Object days) {
    return '$days gün kaldı';
  }

  @override
  String get challengeNewChallenge => 'Yeni Meydan Okuma';

  @override
  String get challengeNoActive => 'Aktif meydan okuma yok';

  @override
  String get challengeCreateMotivation =>
      'Ekibi motive etmek için bir meydan okuma oluştur.';

  @override
  String get challengeYourProgress => 'İlerlemeniz';

  @override
  String get calorieRemaining => 'kalan';

  @override
  String calorieOf(Object target) {
    return '$target kcal üzerinden';
  }

  @override
  String get paywallTerms => 'Koşullar';

  @override
  String get paywallPrivacy => 'Gizlilik';

  @override
  String get exerciseCompleted => 'Egzersiz tamamlandı!';

  @override
  String get homeLeaderboardTitle => 'Sıralama ve Meydan Okumalar';

  @override
  String get homeLeaderboardSubtitle => 'Arkadaşlarınla yarış';

  @override
  String get challengeDefault => 'Meydan Okuma';

  @override
  String get challengeFinished => 'Bitti';

  @override
  String get challengeLoadError => 'Meydan okuma yüklenirken hata';

  @override
  String get challengeParticipantsError => 'Katılımcılar yüklenirken hata';

  @override
  String challengePercentComplete(Object percent) {
    return '$percent% tamamlandı';
  }

  @override
  String get challengeStreak => 'Seri';

  @override
  String get challengeWorkouts => 'Antrenmanlar';

  @override
  String get groupDetailAdmin => 'Yönetici';

  @override
  String get groupDetailCancel => 'İptal';

  @override
  String get groupDetailChallenges => 'Meydan Okumalar';

  @override
  String get groupDetailChallengesError => 'Meydan okumalar yüklenirken hata';

  @override
  String get groupDetailCodeCopied => 'Kod kopyalandı!';

  @override
  String get groupDetailCompleted => 'Tamamlandı';

  @override
  String get groupDetailCreateChallengeHint =>
      'Ekibi motive etmek için bir meydan okuma oluştur.';

  @override
  String get groupDetailCreator => 'Oluşturan';

  @override
  String get groupDetailInvite => 'Davet Et';

  @override
  String get groupDetailInviteHint => 'Davet koduyla arkadaşlarını davet et.';

  @override
  String groupDetailJoinedDate(Object date) {
    return '$date tarihinden beri';
  }

  @override
  String get groupDetailLeaderboard => 'Sıralama';

  @override
  String get groupDetailLeaderboardEmpty => 'Grup sıralaması burada görünecek.';

  @override
  String get groupDetailLeave => 'Ayrıl';

  @override
  String groupDetailLeaveMessage(Object name) {
    return '\"$name\" grubundan ayrılmak istediğine emin misin?\nDavet koduyla istediğin zaman tekrar katılabilirsin.';
  }

  @override
  String get groupDetailLeaveTitle => 'Gruptan Ayrıl';

  @override
  String groupDetailMemberCount(Object count) {
    return '$count üye';
  }

  @override
  String get groupDetailMembers => 'Üyeler';

  @override
  String get groupDetailMembersError => 'Üyeler yüklenirken hata';

  @override
  String get groupDetailNewChallenge => 'Yeni Meydan Okuma';

  @override
  String get groupDetailNoChallenges => 'Aktif meydan okuma yok';

  @override
  String get groupDetailNoMembers => 'Üye yok';

  @override
  String get groupDetailNoResults => 'Henüz sonuç yok';

  @override
  String get groupDetailTitle => 'Grup Detayları';

  @override
  String get groupsCodeHint => 'örn. ABC12345';

  @override
  String get groupsCodeLabel => 'Davet kodu';

  @override
  String get groupsCreateGroup => 'Oluştur';

  @override
  String get groupsCreateNew => 'Yeni Grup';

  @override
  String get groupsDescriptionLabel => 'Açıklama (isteğe bağlı)';

  @override
  String get groupsEmptySubtitle => 'Bir grup oluştur veya bir kodla katıl.';

  @override
  String get groupsEmptyTitle => 'Henüz grup yok';

  @override
  String get groupsHaveCode => 'Kodun var mı?';

  @override
  String groupsMemberCount(Object count) {
    return '$count üye';
  }

  @override
  String get groupsNameLabel => 'Grup adı';

  @override
  String get groupsNewGroup => 'Yeni Grup';

  @override
  String get gymActiveProgram => 'Aktif Program';

  @override
  String get gymActiveWorkout => 'Aktif Antrenman';

  @override
  String get gymChooseTemplate => 'Şablon Seç';

  @override
  String gymDaysAgo(Object days) {
    return '${days}g önce';
  }

  @override
  String get gymEmptySubtitle =>
      'İlerlemeyi takip etmek için ilk antrenmanını başlat.';

  @override
  String get gymEmptyTitle => 'Henüz antrenman yok';

  @override
  String get gymMyTemplates => 'Şablonlarım';

  @override
  String get gymNameWorkout => 'Antrenmanına isim ver';

  @override
  String get gymNoTemplates => 'Kayıtlı şablon yok';

  @override
  String get gymStartNow => 'Şimdi Başla';

  @override
  String get gymStartWorkout => 'Antrenmanı Başlat';

  @override
  String get gymToday => 'bugün';

  @override
  String gymWeeksAgo(Object weeks) {
    return '${weeks}h önce';
  }

  @override
  String get gymYesterday => 'dün';

  @override
  String get leaderboardInviteSubtitle =>
      'Sıralamada yükselmek için\narkadaşlarına davetler ve meydan okumalar gönder.';

  @override
  String get leaderboardInviteTitle => 'Yarışmak için arkadaşlarını davet et!';

  @override
  String get paywallAppStoreRating => 'App Store\'da 4,8';

  @override
  String get quoteText_mens_sana => 'Sağlam kafa sağlam vücutta bulunur';

  @override
  String get quoteSub_mens_sana => 'İyi bir yaşamın temeli';

  @override
  String get quoteText_carpe_diem => 'Günü yakala, yarına güvenme';

  @override
  String get quoteSub_carpe_diem => 'Bugünü en iyi şekilde değerlendir';

  @override
  String get quoteText_per_aspera => 'Zorluklardan yıldızlara';

  @override
  String get quoteSub_per_aspera => 'Zorluklar seni güçlendirir';

  @override
  String get quoteText_veni_vidi_vici => 'Geldim, gördüm, yendim';

  @override
  String get quoteSub_veni_vidi_vici => 'Zafer kararlı olanlarındır';

  @override
  String get quoteText_cibus_est_medicina => 'Gıdanı ilacın yap';

  @override
  String get quoteSub_cibus_est_medicina => 'İlaca ihtiyacın kalmaz';

  @override
  String get quoteText_obstacles => 'Yoldaki engel yolun kendisi olur';

  @override
  String get quoteSub_obstacles => 'Eylemi engelleyen şey eylemi ilerletir';

  @override
  String get quoteText_suffer_discipline =>
      'Acını seç: disiplin mi yoksa pişmanlık mı';

  @override
  String get quoteSub_suffer_discipline =>
      'Disiplin gram çeker, pişmanlık ton çeker';

  @override
  String get quoteText_socrates_shame => 'Yaşlanmak ne büyük ayıp';

  @override
  String get quoteSub_socrates_shame =>
      'Bedeninin neler başarabileceğini görmeden';

  @override
  String get quoteText_seneca_body => 'Zamanımız kısa değil';

  @override
  String get quoteSub_seneca_body => 'Çoğunu boşa harcıyoruz';

  @override
  String get quoteText_aristotle_habit => 'Biz tekrar tekrar yaptıklarımızız';

  @override
  String get quoteSub_aristotle_habit =>
      'Mükemmellik bir eylem değil, bir alışkanlıktır';

  @override
  String get quoteText_ali_impossible => 'İmkânsız sadece bir görüştür';

  @override
  String get quoteSub_ali_impossible => 'Seni büyüten bir meydan okumadır';

  @override
  String get quoteText_schwarzenegger =>
      'Son tekrar büyümenin gerçekleştiği yerdir';

  @override
  String get quoteSub_schwarzenegger => 'En zor tekrarlar en önemli olanlardır';

  @override
  String get quoteText_jordan_fail =>
      'Kariyerimde 9.000\'den fazla kez başarısız oldum';

  @override
  String get quoteSub_jordan_fail => 'Bu yüzden başardım';

  @override
  String get quoteText_nike => 'Bedenin neredeyse her şeyi yapabilir';

  @override
  String get quoteSub_nike => 'İkna etmen gereken zihnin';

  @override
  String get quoteText_bruce_lee => '10.000 tekme çalışan adamdan korkmam';

  @override
  String get quoteSub_bruce_lee =>
      'Bir tekmeyi 10.000 kez çalışan adamdan korkarım';

  @override
  String get quoteText_gutta_cavat => 'Damlaya damlaya göl olur';

  @override
  String get quoteSub_gutta_cavat => 'Güçle değil, sabırla';

  @override
  String get quoteText_labor_omnia_vincit => 'Çalışmak her şeyi yener';

  @override
  String get quoteSub_labor_omnia_vincit => 'Sürekli çaba her engeli aşar';

  @override
  String get quoteText_consistency => 'Ne kadar yavaş gittiğin önemli değil';

  @override
  String get quoteSub_consistency => 'Durmadığın sürece';

  @override
  String get quoteText_mandela => 'Her şey imkânsız görünür';

  @override
  String get quoteSub_mandela => 'Yapılana kadar';

  @override
  String get quoteText_churchill =>
      'Başarı nihai değildir, başarısızlık ölümcül değildir';

  @override
  String get quoteSub_churchill => 'Önemli olan devam etme cesaretidir';

  @override
  String get quoteText_da_vinci => 'Sadelik en üst düzey inceliktir';

  @override
  String get quoteSub_da_vinci => 'Sade ye, iyi yaşa';

  @override
  String get quoteText_gandhi_health => 'Sağlık gerçek zenginliktir';

  @override
  String get quoteSub_gandhi_health => 'Altın ve gümüş parçaları değil';

  @override
  String get quoteText_water_life => 'Su tüm doğanın itici gücüdür';

  @override
  String get quoteSub_water_life => 'Her bardak seni dengeye yaklaştırır';

  @override
  String get quoteText_sleep_power => 'Uyku en iyi ilaçtır';

  @override
  String get quoteSub_sleep_power => 'Dinlenmiş bir beden güçlü bir bedendir';

  @override
  String get quoteText_beginning => 'Başlamak, her şeyin yarısıdır';

  @override
  String get quoteSub_beginning => 'En zor adım ilkidir — onu zaten attın';

  @override
  String get workoutTitle => 'Antrenman';

  @override
  String get workoutSelectProgram => 'Program seç';

  @override
  String get workoutContinueWhereLeft => 'Kaldığın yerden devam et';

  @override
  String get workoutExercisesIncluded => 'Dahil edilen egzersizler';

  @override
  String get workoutStartWorkout => 'Antrenmana başla';

  @override
  String get workoutCustomize => 'Özelleştir';

  @override
  String workoutEstimatedMin(int min) {
    return '~$min dk tahmini';
  }

  @override
  String workoutExerciseCount(int count) {
    return '$count egzersiz';
  }

  @override
  String get workoutPause => 'Dinlenme';

  @override
  String get workoutSkipRest => 'Dinlenmeyi atla';

  @override
  String get workoutFinishBtn => 'Bitir';

  @override
  String get workoutCompleteTitle => 'Antrenman tamamlandı!';

  @override
  String get workoutExercises => 'Egzersizler';

  @override
  String get workoutSets => 'Setler';

  @override
  String get workoutVolume => 'Hacim';

  @override
  String get workoutCalories => 'Kalori';

  @override
  String get workoutSave => 'Antrenmanı kaydet';

  @override
  String get workoutReview => 'İncele';

  @override
  String get workoutAddSet => 'Set ekle';

  @override
  String get workoutSetLabel => 'SET';

  @override
  String get workoutKgLabel => 'KG';

  @override
  String get workoutRepLabel => 'TEK';

  @override
  String get workoutDurationLabel => 'SÜRE';

  @override
  String get workoutMinLabel => 'DK';

  @override
  String get workoutUnfinishedTitle => 'Tamamlanmamış setler';

  @override
  String workoutUnfinishedMessage(int count) {
    return '$count setin kaldı. Yine de bitir?';
  }

  @override
  String get workoutCancel => 'İptal';

  @override
  String get workoutDiscardTitle => 'Antrenmanı sil?';

  @override
  String get workoutDiscardMessage => 'Tüm ilerleme kaybolacak.';

  @override
  String get workoutContinue => 'Devam et';

  @override
  String get workoutDiscard => 'Sil';

  @override
  String get workoutChooseFirst => 'İlk antrenmanını seç';

  @override
  String workoutMinutes(int min) {
    return '$min dakika';
  }

  @override
  String get workoutChest => 'Göğüs';

  @override
  String get workoutBack => 'Sırt';

  @override
  String get workoutLegs => 'Bacaklar';

  @override
  String get workoutShoulders => 'Omuzlar';

  @override
  String get workoutArms => 'Kollar';

  @override
  String get workoutFullBody => 'Tüm vücut';

  @override
  String get workoutCardio => 'Kardiyo';

  @override
  String get workoutCustom => 'Özel';

  @override
  String get workoutHome => 'Home';

  @override
  String get workoutCreateYour => 'Kendinkini oluştur';

  @override
  String workoutWorkoutName(String name) {
    return '$name Antrenmanı';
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
  String get sourcesTitle => 'Bilimsel Kaynaklar';

  @override
  String get sourcesCategoryCalories => 'Kalori ve Metabolizma';

  @override
  String get sourcesCategoryMacros => 'Makro Besinler';

  @override
  String get sourcesCategoryBmi => 'Vücut Kitle İndeksi';

  @override
  String get sourcesCategoryLongevity => 'Uzun Ömür Skoru';

  @override
  String get sourcesCaloriesDesc =>
      'Bazal Metabolizma Hızı\'nı (BMR) hesaplamak için standart denklem; Calora Ai günlük kalori ihtiyacınızı tahmin etmek için bu denklemi kullanır.';

  @override
  String get sourcesMacrosDesc =>
      'Institute of Medicine tarafından belirlenen AMDR aralıkları, protein, karbonhidrat ve yağ hedeflerini hesaplamak için kullanılır.';

  @override
  String get sourcesBmiDesc =>
      'DSÖ tarafından zayıf, normal, fazla kilolu ve obezite kategorileri için kullanılan BMI sınıflandırması.';

  @override
  String get sourcesLongevityTitle => 'Uyarı — Tahmini Gösterge';

  @override
  String get sourcesLongevityDesc =>
      'Calora Ai\'de gösterilen uzun ömür skoru; BMI, fiziksel aktivite ve beslenme hedeflerine dayalı tahmini bir göstergedir. Tıbbi bir tanı niteliği taşımaz ve bir doktora danışmanın yerini tutmaz.';

  @override
  String get planCitationsHeading => 'Bilimsel temel';

  @override
  String get planCitationCalories =>
      '• Kalori: Mifflin-St Jeor denklemi (PMID 2305711)';

  @override
  String get planCitationMacros => '• Makro besinler: AMDR aralıkları (NIH)';

  @override
  String get planCitationBmi => '• BMI: DSÖ sınıflandırması';

  @override
  String get planCitationLongevityDisclaimer =>
      'Uzun ömür skoru tahmini bir göstergedir, tıbbi tanı değildir. Kişiselleştirilmiş tavsiye için bir doktora danışın.';

  @override
  String get planCitationViewAll => 'Tüm kaynakları görüntüle →';

  @override
  String get restorePurchasesTitle => 'Satın Almaları Geri Yükle';

  @override
  String get restoreSuccess => 'Satın almalar başarıyla geri yüklendi!';

  @override
  String get restoreNoneFound => 'Önceki satın alma bulunamadı.';
}
