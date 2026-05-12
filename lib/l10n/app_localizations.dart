import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ro'),
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// No description provided for @appTagline.
  ///
  /// In ro, this message translates to:
  /// **'Mănâncă bine. Trăiești mult.'**
  String get appTagline;

  /// No description provided for @navHome.
  ///
  /// In ro, this message translates to:
  /// **'Acasă'**
  String get navHome;

  /// No description provided for @navRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețete'**
  String get navRecipes;

  /// No description provided for @navWellness.
  ///
  /// In ro, this message translates to:
  /// **'Wellness'**
  String get navWellness;

  /// No description provided for @navProfile.
  ///
  /// In ro, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @authTagline.
  ///
  /// In ro, this message translates to:
  /// **'Mănâncă bine. Trăiești mult.'**
  String get authTagline;

  /// No description provided for @authEmailHint.
  ///
  /// In ro, this message translates to:
  /// **'Introdu adresa de email'**
  String get authEmailHint;

  /// No description provided for @authEmailInvalid.
  ///
  /// In ro, this message translates to:
  /// **'Adresă de email invalidă'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordHint.
  ///
  /// In ro, this message translates to:
  /// **'Introdu parola'**
  String get authPasswordHint;

  /// No description provided for @authPasswordMinLength.
  ///
  /// In ro, this message translates to:
  /// **'Parola trebuie să aibă cel puțin 8 caractere'**
  String get authPasswordMinLength;

  /// No description provided for @authSignIn.
  ///
  /// In ro, this message translates to:
  /// **'Intră în cont'**
  String get authSignIn;

  /// No description provided for @authSignUp.
  ///
  /// In ro, this message translates to:
  /// **'Creează cont'**
  String get authSignUp;

  /// No description provided for @authNoAccount.
  ///
  /// In ro, this message translates to:
  /// **'Nu ai cont? Creează unul'**
  String get authNoAccount;

  /// No description provided for @authHasAccount.
  ///
  /// In ro, this message translates to:
  /// **'Ai deja cont? Intră'**
  String get authHasAccount;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mănâncă bine. Trăiești mult.'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingStartJourney.
  ///
  /// In ro, this message translates to:
  /// **'Începe călătoria'**
  String get onboardingStartJourney;

  /// No description provided for @onboardingTellUsAboutYou.
  ///
  /// In ro, this message translates to:
  /// **'Spune-ne despre tine'**
  String get onboardingTellUsAboutYou;

  /// No description provided for @onboardingPersonalizeDesc.
  ///
  /// In ro, this message translates to:
  /// **'Avem nevoie de câteva detalii pentru a personaliza planul tău.'**
  String get onboardingPersonalizeDesc;

  /// No description provided for @onboardingFirstName.
  ///
  /// In ro, this message translates to:
  /// **'Prenume'**
  String get onboardingFirstName;

  /// No description provided for @onboardingFirstNameHint.
  ///
  /// In ro, this message translates to:
  /// **'Cum te cheamă?'**
  String get onboardingFirstNameHint;

  /// No description provided for @onboardingSex.
  ///
  /// In ro, this message translates to:
  /// **'Sex'**
  String get onboardingSex;

  /// No description provided for @onboardingSexMale.
  ///
  /// In ro, this message translates to:
  /// **'Masculin'**
  String get onboardingSexMale;

  /// No description provided for @onboardingSexFemale.
  ///
  /// In ro, this message translates to:
  /// **'Feminin'**
  String get onboardingSexFemale;

  /// No description provided for @onboardingAge.
  ///
  /// In ro, this message translates to:
  /// **'Vârstă'**
  String get onboardingAge;

  /// No description provided for @onboardingWeightKg.
  ///
  /// In ro, this message translates to:
  /// **'Greutate (kg)'**
  String get onboardingWeightKg;

  /// No description provided for @onboardingHeightCm.
  ///
  /// In ro, this message translates to:
  /// **'Înălțime (cm)'**
  String get onboardingHeightCm;

  /// No description provided for @onboardingContinue.
  ///
  /// In ro, this message translates to:
  /// **'Continuă'**
  String get onboardingContinue;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In ro, this message translates to:
  /// **'Care e obiectivul tău?'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingActivityTitle.
  ///
  /// In ro, this message translates to:
  /// **'Cât de activ ești?'**
  String get onboardingActivityTitle;

  /// No description provided for @onboardingDailyPlan.
  ///
  /// In ro, this message translates to:
  /// **'Planul tău zilnic'**
  String get onboardingDailyPlan;

  /// No description provided for @onboardingKcalPerDay.
  ///
  /// In ro, this message translates to:
  /// **'kcal / zi'**
  String get onboardingKcalPerDay;

  /// No description provided for @onboardingProtein.
  ///
  /// In ro, this message translates to:
  /// **'Proteine'**
  String get onboardingProtein;

  /// No description provided for @onboardingCarbs.
  ///
  /// In ro, this message translates to:
  /// **'Carbohidrați'**
  String get onboardingCarbs;

  /// No description provided for @onboardingFat.
  ///
  /// In ro, this message translates to:
  /// **'Grăsimi'**
  String get onboardingFat;

  /// No description provided for @onboardingLetsStart.
  ///
  /// In ro, this message translates to:
  /// **'Hai să începem!'**
  String get onboardingLetsStart;

  /// No description provided for @goalLoseWeight.
  ///
  /// In ro, this message translates to:
  /// **'Slăbesc'**
  String get goalLoseWeight;

  /// No description provided for @goalMaintain.
  ///
  /// In ro, this message translates to:
  /// **'Mă mențin'**
  String get goalMaintain;

  /// No description provided for @goalMuscle.
  ///
  /// In ro, this message translates to:
  /// **'Masă musculară'**
  String get goalMuscle;

  /// No description provided for @goalRemodel.
  ///
  /// In ro, this message translates to:
  /// **'Remodelare corporală'**
  String get goalRemodel;

  /// No description provided for @goalLongevity.
  ///
  /// In ro, this message translates to:
  /// **'Longevitate'**
  String get goalLongevity;

  /// No description provided for @goalPerformance.
  ///
  /// In ro, this message translates to:
  /// **'Performanță'**
  String get goalPerformance;

  /// No description provided for @activitySedentary.
  ///
  /// In ro, this message translates to:
  /// **'Sedentar'**
  String get activitySedentary;

  /// No description provided for @activitySedentaryDesc.
  ///
  /// In ro, this message translates to:
  /// **'Birou, mașină, canapea. Recunosc.'**
  String get activitySedentaryDesc;

  /// No description provided for @activityLightlyActive.
  ///
  /// In ro, this message translates to:
  /// **'Ușor activ'**
  String get activityLightlyActive;

  /// No description provided for @activityLightlyActiveDesc.
  ///
  /// In ro, this message translates to:
  /// **'Plimbări scurte, mișcare ușoară zilnic.'**
  String get activityLightlyActiveDesc;

  /// No description provided for @activityModeratelyActive.
  ///
  /// In ro, this message translates to:
  /// **'Moderat activ'**
  String get activityModeratelyActive;

  /// No description provided for @activityModeratelyActiveDesc.
  ///
  /// In ro, this message translates to:
  /// **'Sport de 3-5 ori pe săptămână.'**
  String get activityModeratelyActiveDesc;

  /// No description provided for @activityVeryActive.
  ///
  /// In ro, this message translates to:
  /// **'Foarte activ'**
  String get activityVeryActive;

  /// No description provided for @activityVeryActiveDesc.
  ///
  /// In ro, this message translates to:
  /// **'Antrenamente intense aproape zilnic.'**
  String get activityVeryActiveDesc;

  /// No description provided for @activityAthlete.
  ///
  /// In ro, this message translates to:
  /// **'Atlet'**
  String get activityAthlete;

  /// No description provided for @activityAthleteDesc.
  ///
  /// In ro, this message translates to:
  /// **'Antrenamente de performanță zilnice.'**
  String get activityAthleteDesc;

  /// No description provided for @greetingMorning.
  ///
  /// In ro, this message translates to:
  /// **'Bună dimineața'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In ro, this message translates to:
  /// **'Bună ziua'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In ro, this message translates to:
  /// **'Bună seara'**
  String get greetingEvening;

  /// No description provided for @mealTypeBreakfast.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get mealTypeBreakfast;

  /// No description provided for @mealTypeLunch.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get mealTypeLunch;

  /// No description provided for @mealTypeDinner.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get mealTypeDinner;

  /// No description provided for @mealTypeSnack.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get mealTypeSnack;

  /// No description provided for @homeCaloriesConsumed.
  ///
  /// In ro, this message translates to:
  /// **'kcal consumate'**
  String get homeCaloriesConsumed;

  /// No description provided for @homeRemainingCalories.
  ///
  /// In ro, this message translates to:
  /// **'{count} rămase'**
  String homeRemainingCalories(int count);

  /// No description provided for @homeTodaysMeals.
  ///
  /// In ro, this message translates to:
  /// **'Mesele de azi'**
  String get homeTodaysMeals;

  /// No description provided for @homeAdd.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă'**
  String get homeAdd;

  /// No description provided for @homePhotographFirstMeal.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază prima masă'**
  String get homePhotographFirstMeal;

  /// No description provided for @homeScanFood.
  ///
  /// In ro, this message translates to:
  /// **'Scanează mâncarea'**
  String get homeScanFood;

  /// No description provided for @homeDeleteMealTitle.
  ///
  /// In ro, this message translates to:
  /// **'Șterge masa?'**
  String get homeDeleteMealTitle;

  /// No description provided for @homeDeleteMealConfirm.
  ///
  /// In ro, this message translates to:
  /// **'Această acțiune nu poate fi anulată.'**
  String get homeDeleteMealConfirm;

  /// No description provided for @homeLoadingMealsError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea meselor.'**
  String get homeLoadingMealsError;

  /// No description provided for @waterTitle.
  ///
  /// In ro, this message translates to:
  /// **'Apă'**
  String get waterTitle;

  /// No description provided for @waterGlasses.
  ///
  /// In ro, this message translates to:
  /// **'{current}/{target} pahare'**
  String waterGlasses(int current, int target);

  /// No description provided for @macroProtein.
  ///
  /// In ro, this message translates to:
  /// **'Proteine'**
  String get macroProtein;

  /// No description provided for @macroCarbs.
  ///
  /// In ro, this message translates to:
  /// **'Carbohidrați'**
  String get macroCarbs;

  /// No description provided for @macroFat.
  ///
  /// In ro, this message translates to:
  /// **'Grăsimi'**
  String get macroFat;

  /// No description provided for @cameraAddMeal.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă o masă'**
  String get cameraAddMeal;

  /// No description provided for @cameraPhotoOrGallery.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază sau alege o poză cu mâncarea ta'**
  String get cameraPhotoOrGallery;

  /// No description provided for @cameraPhotograph.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază'**
  String get cameraPhotograph;

  /// No description provided for @cameraOpenCamera.
  ///
  /// In ro, this message translates to:
  /// **'Deschide camera'**
  String get cameraOpenCamera;

  /// No description provided for @cameraChooseGallery.
  ///
  /// In ro, this message translates to:
  /// **'Alege din galerie'**
  String get cameraChooseGallery;

  /// No description provided for @cameraSelectExisting.
  ///
  /// In ro, this message translates to:
  /// **'Selectează o poză existentă'**
  String get cameraSelectExisting;

  /// No description provided for @cameraAnalyzing.
  ///
  /// In ro, this message translates to:
  /// **'Calora Ai analizează...'**
  String get cameraAnalyzing;

  /// No description provided for @cameraIdentifying.
  ///
  /// In ro, this message translates to:
  /// **'Identificăm alimentele...'**
  String get cameraIdentifying;

  /// No description provided for @cameraCalculating.
  ///
  /// In ro, this message translates to:
  /// **'Calculăm nutrienții...'**
  String get cameraCalculating;

  /// No description provided for @cameraAnalysisError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la analiză:'**
  String get cameraAnalysisError;

  /// No description provided for @analysisKilocalories.
  ///
  /// In ro, this message translates to:
  /// **'kilocalorii'**
  String get analysisKilocalories;

  /// No description provided for @analysisProtein.
  ///
  /// In ro, this message translates to:
  /// **'Proteine'**
  String get analysisProtein;

  /// No description provided for @analysisCarbs.
  ///
  /// In ro, this message translates to:
  /// **'Carbohidrați'**
  String get analysisCarbs;

  /// No description provided for @analysisFat.
  ///
  /// In ro, this message translates to:
  /// **'Grăsimi'**
  String get analysisFat;

  /// No description provided for @analysisTipTitle.
  ///
  /// In ro, this message translates to:
  /// **'Sfat Calora Ai'**
  String get analysisTipTitle;

  /// No description provided for @analysisMealType.
  ///
  /// In ro, this message translates to:
  /// **'Tipul mesei'**
  String get analysisMealType;

  /// No description provided for @analysisAddToJournal.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă la jurnal'**
  String get analysisAddToJournal;

  /// No description provided for @analysisMealAdded.
  ///
  /// In ro, this message translates to:
  /// **'Masă adăugată cu succes!'**
  String get analysisMealAdded;

  /// No description provided for @analysisModify.
  ///
  /// In ro, this message translates to:
  /// **'Modifică'**
  String get analysisModify;

  /// No description provided for @analysisRetakePhoto.
  ///
  /// In ro, this message translates to:
  /// **'Refă poza'**
  String get analysisRetakePhoto;

  /// No description provided for @analysisUserNotAuth.
  ///
  /// In ro, this message translates to:
  /// **'Utilizator neautentificat'**
  String get analysisUserNotAuth;

  /// No description provided for @recipesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Rețete'**
  String get recipesTitle;

  /// No description provided for @recipesSearchPlaceholder.
  ///
  /// In ro, this message translates to:
  /// **'Caută rețete...'**
  String get recipesSearchPlaceholder;

  /// No description provided for @recipesCategoryAll.
  ///
  /// In ro, this message translates to:
  /// **'Toate'**
  String get recipesCategoryAll;

  /// No description provided for @recipesCategoryBreakfast.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipesCategoryBreakfast;

  /// No description provided for @recipesCategoryLunch.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipesCategoryLunch;

  /// No description provided for @recipesCategoryDinner.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipesCategoryDinner;

  /// No description provided for @recipesCategorySnack.
  ///
  /// In ro, this message translates to:
  /// **'Snack'**
  String get recipesCategorySnack;

  /// No description provided for @recipesCategoryQuick.
  ///
  /// In ro, this message translates to:
  /// **'Rapid'**
  String get recipesCategoryQuick;

  /// No description provided for @recipesCategoryVegetarian.
  ///
  /// In ro, this message translates to:
  /// **'Vegetarian'**
  String get recipesCategoryVegetarian;

  /// No description provided for @recipesCategoryFavorite.
  ///
  /// In ro, this message translates to:
  /// **'Apreciate'**
  String get recipesCategoryFavorite;

  /// No description provided for @recipesNoResults.
  ///
  /// In ro, this message translates to:
  /// **'Nicio rețetă găsită'**
  String get recipesNoResults;

  /// No description provided for @recipeNutritionPerServing.
  ///
  /// In ro, this message translates to:
  /// **'Nutriție per porție'**
  String get recipeNutritionPerServing;

  /// No description provided for @recipeIngredients.
  ///
  /// In ro, this message translates to:
  /// **'Ingrediente'**
  String get recipeIngredients;

  /// No description provided for @recipePreparationSteps.
  ///
  /// In ro, this message translates to:
  /// **'Pași de preparare'**
  String get recipePreparationSteps;

  /// No description provided for @recipeServing.
  ///
  /// In ro, this message translates to:
  /// **'porție'**
  String get recipeServing;

  /// No description provided for @recipeServings.
  ///
  /// In ro, this message translates to:
  /// **'porții'**
  String get recipeServings;

  /// No description provided for @recipeAddToJournalToday.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă la jurnal azi'**
  String get recipeAddToJournalToday;

  /// No description provided for @recipeAddedToJournal.
  ///
  /// In ro, this message translates to:
  /// **'Adăugat în jurnalul de azi!'**
  String get recipeAddedToJournal;

  /// No description provided for @recipeMustBeAuth.
  ///
  /// In ro, this message translates to:
  /// **'Trebuie să fii autentificat'**
  String get recipeMustBeAuth;

  /// No description provided for @recipeAddedFromCollection.
  ///
  /// In ro, this message translates to:
  /// **'Rețetă adăugată din colecția Calora Ai.'**
  String get recipeAddedFromCollection;

  /// No description provided for @addRecipeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă rețetă'**
  String get addRecipeTitle;

  /// No description provided for @addRecipeQuote.
  ///
  /// In ro, this message translates to:
  /// **'Nu ne-am născut doar pentru noi'**
  String get addRecipeQuote;

  /// No description provided for @addRecipeRecipeName.
  ///
  /// In ro, this message translates to:
  /// **'Titlu'**
  String get addRecipeRecipeName;

  /// No description provided for @addRecipeRecipeNameHint.
  ///
  /// In ro, this message translates to:
  /// **'Numele rețetei'**
  String get addRecipeRecipeNameHint;

  /// No description provided for @addRecipePhoto.
  ///
  /// In ro, this message translates to:
  /// **'Poză'**
  String get addRecipePhoto;

  /// No description provided for @addRecipeChoosePhoto.
  ///
  /// In ro, this message translates to:
  /// **'Alege o poză'**
  String get addRecipeChoosePhoto;

  /// No description provided for @addRecipeChangePhoto.
  ///
  /// In ro, this message translates to:
  /// **'Schimbă poza'**
  String get addRecipeChangePhoto;

  /// No description provided for @addRecipeIngredients.
  ///
  /// In ro, this message translates to:
  /// **'Ingrediente'**
  String get addRecipeIngredients;

  /// No description provided for @addRecipeIngredient.
  ///
  /// In ro, this message translates to:
  /// **'Ingredient'**
  String get addRecipeIngredient;

  /// No description provided for @addRecipeQuantity.
  ///
  /// In ro, this message translates to:
  /// **'Cantitate'**
  String get addRecipeQuantity;

  /// No description provided for @addRecipeAddIngredient.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă ingredient'**
  String get addRecipeAddIngredient;

  /// No description provided for @addRecipeSteps.
  ///
  /// In ro, this message translates to:
  /// **'Pași de preparare'**
  String get addRecipeSteps;

  /// No description provided for @addRecipeDescribeStep.
  ///
  /// In ro, this message translates to:
  /// **'Descrie pasul...'**
  String get addRecipeDescribeStep;

  /// No description provided for @addRecipeAddStep.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă pas'**
  String get addRecipeAddStep;

  /// No description provided for @addRecipeNextStep.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă pasul următor'**
  String get addRecipeNextStep;

  /// No description provided for @addRecipePrepTime.
  ///
  /// In ro, this message translates to:
  /// **'Timp preparare (min)'**
  String get addRecipePrepTime;

  /// No description provided for @addRecipeServingsCount.
  ///
  /// In ro, this message translates to:
  /// **'Porții'**
  String get addRecipeServingsCount;

  /// No description provided for @addRecipeCaloriesPerServing.
  ///
  /// In ro, this message translates to:
  /// **'Calorii per porție'**
  String get addRecipeCaloriesPerServing;

  /// No description provided for @addRecipeMacrosPerServing.
  ///
  /// In ro, this message translates to:
  /// **'Macronutrienți per porție'**
  String get addRecipeMacrosPerServing;

  /// No description provided for @addRecipeProteinG.
  ///
  /// In ro, this message translates to:
  /// **'Proteine (g)'**
  String get addRecipeProteinG;

  /// No description provided for @addRecipeCarbsG.
  ///
  /// In ro, this message translates to:
  /// **'Carbohidrați (g)'**
  String get addRecipeCarbsG;

  /// No description provided for @addRecipeFatG.
  ///
  /// In ro, this message translates to:
  /// **'Grăsimi (g)'**
  String get addRecipeFatG;

  /// No description provided for @addRecipeCategory.
  ///
  /// In ro, this message translates to:
  /// **'Categorie'**
  String get addRecipeCategory;

  /// No description provided for @addRecipeSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează rețeta'**
  String get addRecipeSave;

  /// No description provided for @addRecipeSuccess.
  ///
  /// In ro, this message translates to:
  /// **'Rețetă adăugată cu succes!'**
  String get addRecipeSuccess;

  /// No description provided for @addRecipeError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la salvarea rețetei. Încearcă din nou.'**
  String get addRecipeError;

  /// No description provided for @addRecipeAtLeastOneIngredient.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă cel puțin un ingredient.'**
  String get addRecipeAtLeastOneIngredient;

  /// No description provided for @addRecipeAtLeastOneStep.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă cel puțin un pas de preparare.'**
  String get addRecipeAtLeastOneStep;

  /// No description provided for @addRecipeEnterTitle.
  ///
  /// In ro, this message translates to:
  /// **'Introdu un titlu'**
  String get addRecipeEnterTitle;

  /// No description provided for @addRecipeRequired.
  ///
  /// In ro, this message translates to:
  /// **'Necesar'**
  String get addRecipeRequired;

  /// No description provided for @wellnessExercisesForYou.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții pentru tine'**
  String get wellnessExercisesForYou;

  /// No description provided for @wellnessLongevityTips.
  ///
  /// In ro, this message translates to:
  /// **'Sfaturi pentru o viață lungă'**
  String get wellnessLongevityTips;

  /// No description provided for @wellnessLongevityScore.
  ///
  /// In ro, this message translates to:
  /// **'Scorul tău de longevitate'**
  String get wellnessLongevityScore;

  /// No description provided for @wellnessLongevityScoreDesc.
  ///
  /// In ro, this message translates to:
  /// **'Calculat din streak, aderență calorică și exerciții'**
  String get wellnessLongevityScoreDesc;

  /// No description provided for @wellnessConsecutiveDays.
  ///
  /// In ro, this message translates to:
  /// **'{count} zile consecutive'**
  String wellnessConsecutiveDays(int count);

  /// No description provided for @wellnessBodyRemodeling.
  ///
  /// In ro, this message translates to:
  /// **'Remodelare corporală'**
  String get wellnessBodyRemodeling;

  /// No description provided for @wellnessRecommendedExercises.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții recomandate'**
  String get wellnessRecommendedExercises;

  /// No description provided for @wellnessRomeNotBuilt.
  ///
  /// In ro, this message translates to:
  /// **'Roma nu a fost construită într-o zi'**
  String get wellnessRomeNotBuilt;

  /// No description provided for @exerciseStretchingName.
  ///
  /// In ro, this message translates to:
  /// **'Stretching dimineață'**
  String get exerciseStretchingName;

  /// No description provided for @exerciseStretchingDesc.
  ///
  /// In ro, this message translates to:
  /// **'10 minute de stretching pentru flexibilitate și energie.'**
  String get exerciseStretchingDesc;

  /// No description provided for @exerciseSquatsName.
  ///
  /// In ro, this message translates to:
  /// **'Genuflexiuni'**
  String get exerciseSquatsName;

  /// No description provided for @exerciseSquatsDesc.
  ///
  /// In ro, this message translates to:
  /// **'3 seturi × 15 repetări. Baza unui corp puternic.'**
  String get exerciseSquatsDesc;

  /// No description provided for @exerciseGluteBridgeName.
  ///
  /// In ro, this message translates to:
  /// **'Glute Bridge'**
  String get exerciseGluteBridgeName;

  /// No description provided for @exerciseGluteBridgeDesc.
  ///
  /// In ro, this message translates to:
  /// **'3 seturi × 20 repetări. Excelent pentru remodelare.'**
  String get exerciseGluteBridgeDesc;

  /// No description provided for @exercisePlankName.
  ///
  /// In ro, this message translates to:
  /// **'Plank'**
  String get exercisePlankName;

  /// No description provided for @exercisePlankDesc.
  ///
  /// In ro, this message translates to:
  /// **'3 × 45 secunde. Core puternic = postură elegantă.'**
  String get exercisePlankDesc;

  /// No description provided for @exercisePostMealWalkName.
  ///
  /// In ro, this message translates to:
  /// **'Mers după masă'**
  String get exercisePostMealWalkName;

  /// No description provided for @exercisePostMealWalkDesc.
  ///
  /// In ro, this message translates to:
  /// **'15 minute mers ușor. Reduce glicemia cu 30%.'**
  String get exercisePostMealWalkDesc;

  /// No description provided for @exerciseBreathingName.
  ///
  /// In ro, this message translates to:
  /// **'Respirație 4-7-8'**
  String get exerciseBreathingName;

  /// No description provided for @exerciseBreathingDesc.
  ///
  /// In ro, this message translates to:
  /// **'Inspiră 4s, ține 7s, expiră 8s. Reduce stresul.'**
  String get exerciseBreathingDesc;

  /// No description provided for @tipHydrationTitle.
  ///
  /// In ro, this message translates to:
  /// **'Hidratare matinală'**
  String get tipHydrationTitle;

  /// No description provided for @tipHydrationDesc.
  ///
  /// In ro, this message translates to:
  /// **'Un pahar de apă dimineața activează metabolismul.'**
  String get tipHydrationDesc;

  /// No description provided for @tipHarvardPlateTitle.
  ///
  /// In ro, this message translates to:
  /// **'Placa Harvard'**
  String get tipHarvardPlateTitle;

  /// No description provided for @tipHarvardPlateDesc.
  ///
  /// In ro, this message translates to:
  /// **'½ legume, ¼ proteine, ¼ cereale integrale.'**
  String get tipHarvardPlateDesc;

  /// No description provided for @tipPostMealWalkTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mers după masă'**
  String get tipPostMealWalkTitle;

  /// No description provided for @tipPostMealWalkDesc.
  ///
  /// In ro, this message translates to:
  /// **'15 minute de mers reduc glicemia cu 30%.'**
  String get tipPostMealWalkDesc;

  /// No description provided for @tipSleepTitle.
  ///
  /// In ro, this message translates to:
  /// **'Somn 7-8h'**
  String get tipSleepTitle;

  /// No description provided for @tipSleepDesc.
  ///
  /// In ro, this message translates to:
  /// **'Somnul de calitate e fundația sănătății.'**
  String get tipSleepDesc;

  /// No description provided for @tipOmega3Title.
  ///
  /// In ro, this message translates to:
  /// **'Omega-3'**
  String get tipOmega3Title;

  /// No description provided for @tipOmega3Desc.
  ///
  /// In ro, this message translates to:
  /// **'Pește gras de 2-3 ori pe săptămână.'**
  String get tipOmega3Desc;

  /// No description provided for @tipStressTitle.
  ///
  /// In ro, this message translates to:
  /// **'Stres și cortizol'**
  String get tipStressTitle;

  /// No description provided for @tipStressDesc.
  ///
  /// In ro, this message translates to:
  /// **'Meditația reduce cortizolul și inflamația.'**
  String get tipStressDesc;

  /// No description provided for @tipEatRainbowTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mănâncă curcubeul'**
  String get tipEatRainbowTitle;

  /// No description provided for @tipEatRainbowDesc.
  ///
  /// In ro, this message translates to:
  /// **'Cu cât mai colorate farfuriile, cu atât mai sănătos.'**
  String get tipEatRainbowDesc;

  /// No description provided for @tipMuscleTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mușchi = longevitate'**
  String get tipMuscleTitle;

  /// No description provided for @tipMuscleDesc.
  ///
  /// In ro, this message translates to:
  /// **'Masa musculară e cel mai bun predictor de longevitate.'**
  String get tipMuscleDesc;

  /// No description provided for @tipSocialTitle.
  ///
  /// In ro, this message translates to:
  /// **'Conexiuni sociale'**
  String get tipSocialTitle;

  /// No description provided for @tipSocialDesc.
  ///
  /// In ro, this message translates to:
  /// **'Relațiile sociale sănătoase cresc speranța de viață.'**
  String get tipSocialDesc;

  /// No description provided for @tipHydrationStudy.
  ///
  /// In ro, this message translates to:
  /// **'Hidratarea adecvată este esențială pentru metabolism, reglarea temperaturii corporale și funcția organelor. Chiar și deshidratarea ușoară poate afecta performanța cognitivă și fizică.'**
  String get tipHydrationStudy;

  /// No description provided for @tipHarvardPlateStudy.
  ///
  /// In ro, this message translates to:
  /// **'O dietă bogată în legume (jumătate din farfurie), cereale integrale și proteine slabe reduce riscul de boli cronice cu până la 25% comparativ cu dietele occidentale tipice.'**
  String get tipHarvardPlateStudy;

  /// No description provided for @tipPostMealWalkStudy.
  ///
  /// In ro, this message translates to:
  /// **'Doar 2-5 minute de mers ușor după mese reduc semnificativ vârfurile de glucoză din sânge. Efectul este cel mai pronunțat după cină și la persoanele cu rezistență la insulină.'**
  String get tipPostMealWalkStudy;

  /// No description provided for @tipSleepStudy.
  ///
  /// In ro, this message translates to:
  /// **'Meta-analiză pe 1,3 milioane de participanți: somnul de 7-8 ore pe noapte este asociat cu cel mai scăzut risc de mortalitate. Atât somnul scurt (<6h) cât și cel lung (>9h) sunt legate de un risc mai mare.'**
  String get tipSleepStudy;

  /// No description provided for @tipOmega3Study.
  ///
  /// In ro, this message translates to:
  /// **'Consumul regulat de acizi grași omega-3 din pește (2-3 porții/săptămână) reduce mortalitatea cardiovasculară cu 8% și evenimentele de boală coronariană cu 15%.'**
  String get tipOmega3Study;

  /// No description provided for @tipStressStudy.
  ///
  /// In ro, this message translates to:
  /// **'Revizuire sistematică care arată că meditația mindfulness reduce semnificativ nivelurile de cortizol, cu efecte comparabile cu unele intervenții farmacologice pentru stres.'**
  String get tipStressStudy;

  /// No description provided for @tipEatRainbowStudy.
  ///
  /// In ro, this message translates to:
  /// **'Consumul a 5 porții de fructe și legume diverse zilnic a fost asociat cu o mortalitate generală cu 13% mai mică. O varietate mai mare de culori corelează cu un aport mai larg de fitonutrienți.'**
  String get tipEatRainbowStudy;

  /// No description provided for @tipMuscleStudy.
  ///
  /// In ro, this message translates to:
  /// **'Forța de prindere este un predictor mai puternic al mortalității decât tensiunea arterială sistolică. Menținerea masei musculare prin antrenament de rezistență este unul dintre cei mai puternici predictori ai longevității.'**
  String get tipMuscleStudy;

  /// No description provided for @tipSocialStudy.
  ///
  /// In ro, this message translates to:
  /// **'Meta-analiză pe 308.849 de participanți: relațiile sociale puternice cresc șansele de supraviețuire cu 50%, comparabil ca magnitudine cu renunțarea la fumat.'**
  String get tipSocialStudy;

  /// No description provided for @wellnessTapToReadStudy.
  ///
  /// In ro, this message translates to:
  /// **'Apasă pentru a citi studiul'**
  String get wellnessTapToReadStudy;

  /// No description provided for @wellnessStudyBy.
  ///
  /// In ro, this message translates to:
  /// **'Studiu de {authors}, {journal} ({year})'**
  String wellnessStudyBy(String authors, String journal, String year);

  /// No description provided for @wellnessReadFullStudy.
  ///
  /// In ro, this message translates to:
  /// **'Citește studiul complet'**
  String get wellnessReadFullStudy;

  /// No description provided for @profileActiveDays.
  ///
  /// In ro, this message translates to:
  /// **'Zile active'**
  String get profileActiveDays;

  /// No description provided for @profileMealsLogged.
  ///
  /// In ro, this message translates to:
  /// **'Mese loggate'**
  String get profileMealsLogged;

  /// No description provided for @profileAverageCalories.
  ///
  /// In ro, this message translates to:
  /// **'Media calorii'**
  String get profileAverageCalories;

  /// No description provided for @profileAchievements.
  ///
  /// In ro, this message translates to:
  /// **'Realizări'**
  String get profileAchievements;

  /// No description provided for @profileBadgeFirstStep.
  ///
  /// In ro, this message translates to:
  /// **'Primul pas'**
  String get profileBadgeFirstStep;

  /// No description provided for @profileBadge7Days.
  ///
  /// In ro, this message translates to:
  /// **'7 zile consecutive'**
  String get profileBadge7Days;

  /// No description provided for @profileBadge30Days.
  ///
  /// In ro, this message translates to:
  /// **'30 de zile'**
  String get profileBadge30Days;

  /// No description provided for @profileBadge50Meals.
  ///
  /// In ro, this message translates to:
  /// **'50 de mese loggate'**
  String get profileBadge50Meals;

  /// No description provided for @profileBadgeFirstRecipe.
  ///
  /// In ro, this message translates to:
  /// **'Prima rețetă'**
  String get profileBadgeFirstRecipe;

  /// No description provided for @profileBadge100Days.
  ///
  /// In ro, this message translates to:
  /// **'100 de zile'**
  String get profileBadge100Days;

  /// No description provided for @profileYourWeight.
  ///
  /// In ro, this message translates to:
  /// **'Greutatea ta'**
  String get profileYourWeight;

  /// No description provided for @profileNoRecordYet.
  ///
  /// In ro, this message translates to:
  /// **'Nicio înregistrare încă'**
  String get profileNoRecordYet;

  /// No description provided for @profileAddWeight.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă greutate'**
  String get profileAddWeight;

  /// No description provided for @profileWeightKgPlaceholder.
  ///
  /// In ro, this message translates to:
  /// **'kg'**
  String get profileWeightKgPlaceholder;

  /// No description provided for @profileSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează'**
  String get profileSave;

  /// No description provided for @profileWeeklyCalories.
  ///
  /// In ro, this message translates to:
  /// **'Caloriile săptămânale'**
  String get profileWeeklyCalories;

  /// No description provided for @profileSettings.
  ///
  /// In ro, this message translates to:
  /// **'Setări'**
  String get profileSettings;

  /// No description provided for @profileDarkMode.
  ///
  /// In ro, this message translates to:
  /// **'Mod întunecat'**
  String get profileDarkMode;

  /// No description provided for @profileDarkModeAutomatic.
  ///
  /// In ro, this message translates to:
  /// **'Se schimbă automat cu sistemul'**
  String get profileDarkModeAutomatic;

  /// No description provided for @profileNotifications.
  ///
  /// In ro, this message translates to:
  /// **'Notificări'**
  String get profileNotifications;

  /// No description provided for @profileUnits.
  ///
  /// In ro, this message translates to:
  /// **'Unități'**
  String get profileUnits;

  /// No description provided for @profileMetric.
  ///
  /// In ro, this message translates to:
  /// **'Metric'**
  String get profileMetric;

  /// No description provided for @profileSignOut.
  ///
  /// In ro, this message translates to:
  /// **'Deconectare'**
  String get profileSignOut;

  /// No description provided for @profileLanguage.
  ///
  /// In ro, this message translates to:
  /// **'Limbă'**
  String get profileLanguage;

  /// No description provided for @commonCancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In ro, this message translates to:
  /// **'Șterge'**
  String get commonDelete;

  /// No description provided for @commonError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare'**
  String get commonError;

  /// No description provided for @commonSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează'**
  String get commonSave;

  /// No description provided for @commonMeal.
  ///
  /// In ro, this message translates to:
  /// **'Masă'**
  String get commonMeal;

  /// No description provided for @commonExcellentChoice.
  ///
  /// In ro, this message translates to:
  /// **'Alegere excelentă!'**
  String get commonExcellentChoice;

  /// No description provided for @proverbMensSana.
  ///
  /// In ro, this message translates to:
  /// **'Minte sănătoasă în corp sănătos'**
  String get proverbMensSana;

  /// No description provided for @proverbNullaDies.
  ///
  /// In ro, this message translates to:
  /// **'Nicio zi fără progres'**
  String get proverbNullaDies;

  /// No description provided for @proverbGuttaCavat.
  ///
  /// In ro, this message translates to:
  /// **'Picătura găurește piatra, consecvența bate intensitatea'**
  String get proverbGuttaCavat;

  /// No description provided for @proverbFestinaLente.
  ///
  /// In ro, this message translates to:
  /// **'Grăbește-te încet, rezultatele vin treptat'**
  String get proverbFestinaLente;

  /// No description provided for @proverbFaberEst.
  ///
  /// In ro, this message translates to:
  /// **'Fiecare e arhitectul propriei sorți'**
  String get proverbFaberEst;

  /// No description provided for @proverbPerAspera.
  ///
  /// In ro, this message translates to:
  /// **'Prin greutăți spre stele'**
  String get proverbPerAspera;

  /// No description provided for @proverbInMedio.
  ///
  /// In ro, this message translates to:
  /// **'Virtutea stă în echilibru'**
  String get proverbInMedio;

  /// No description provided for @proverbOmulSfinteste.
  ///
  /// In ro, this message translates to:
  /// **'Tu dai valoare obiceiurilor tale'**
  String get proverbOmulSfinteste;

  /// No description provided for @proverbGrijaDeAzi.
  ///
  /// In ro, this message translates to:
  /// **'Grija de azi scutește de paguba de mâine'**
  String get proverbGrijaDeAzi;

  /// No description provided for @proverbCineSeScola.
  ///
  /// In ro, this message translates to:
  /// **'Cine se scoală de dimineață departe ajunge'**
  String get proverbCineSeScola;

  /// No description provided for @proverbPicaturaMica.
  ///
  /// In ro, this message translates to:
  /// **'Picătura mică găurește piatra cea mare'**
  String get proverbPicaturaMica;

  /// No description provided for @cameraAddFood.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă alimente'**
  String get cameraAddFood;

  /// No description provided for @cameraAddFoodDesc.
  ///
  /// In ro, this message translates to:
  /// **'Alege cum vrei să adaugi'**
  String get cameraAddFoodDesc;

  /// No description provided for @cameraScanFood.
  ///
  /// In ro, this message translates to:
  /// **'Scanează mâncarea'**
  String get cameraScanFood;

  /// No description provided for @cameraScanFoodDesc.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază sau alege din galerie'**
  String get cameraScanFoodDesc;

  /// No description provided for @cameraScanBarcode.
  ///
  /// In ro, this message translates to:
  /// **'Cod de bare'**
  String get cameraScanBarcode;

  /// No description provided for @cameraScanBarcodeDesc.
  ///
  /// In ro, this message translates to:
  /// **'Scanează codul de bare al produsului'**
  String get cameraScanBarcodeDesc;

  /// No description provided for @cameraScanLabel.
  ///
  /// In ro, this message translates to:
  /// **'Etichetă nutrițională'**
  String get cameraScanLabel;

  /// No description provided for @cameraScanLabelDesc.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază eticheta produsului'**
  String get cameraScanLabelDesc;

  /// No description provided for @cameraManualEntry.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă manual'**
  String get cameraManualEntry;

  /// No description provided for @cameraManualEntryDesc.
  ///
  /// In ro, this message translates to:
  /// **'Introdu valorile nutriționale'**
  String get cameraManualEntryDesc;

  /// No description provided for @cameraScanFridge.
  ///
  /// In ro, this message translates to:
  /// **'Scanează frigiderul'**
  String get cameraScanFridge;

  /// No description provided for @cameraScanFridgeDesc.
  ///
  /// In ro, this message translates to:
  /// **'Descoperă rețete din ingrediente'**
  String get cameraScanFridgeDesc;

  /// No description provided for @manualEntryTitle.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă manual'**
  String get manualEntryTitle;

  /// No description provided for @manualEntryFoodName.
  ///
  /// In ro, this message translates to:
  /// **'Ce ai mâncat?'**
  String get manualEntryFoodName;

  /// No description provided for @manualEntryFoodNameHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Shaorma mare, Salată Caesar'**
  String get manualEntryFoodNameHint;

  /// No description provided for @manualEntryEstimate.
  ///
  /// In ro, this message translates to:
  /// **'Estimează cu AI'**
  String get manualEntryEstimate;

  /// No description provided for @manualEntryEstimating.
  ///
  /// In ro, this message translates to:
  /// **'Estimăm valorile...'**
  String get manualEntryEstimating;

  /// No description provided for @manualEntryEstimated.
  ///
  /// In ro, this message translates to:
  /// **'Valorile au fost estimate de AI'**
  String get manualEntryEstimated;

  /// No description provided for @manualEntryOrManual.
  ///
  /// In ro, this message translates to:
  /// **'sau completează manual'**
  String get manualEntryOrManual;

  /// No description provided for @manualEntryCalories.
  ///
  /// In ro, this message translates to:
  /// **'Calorii (kcal)'**
  String get manualEntryCalories;

  /// No description provided for @manualEntryProtein.
  ///
  /// In ro, this message translates to:
  /// **'Proteine (g)'**
  String get manualEntryProtein;

  /// No description provided for @manualEntryCarbs.
  ///
  /// In ro, this message translates to:
  /// **'Carbohidrați (g)'**
  String get manualEntryCarbs;

  /// No description provided for @manualEntryFat.
  ///
  /// In ro, this message translates to:
  /// **'Grăsimi (g)'**
  String get manualEntryFat;

  /// No description provided for @manualEntryQuantity.
  ///
  /// In ro, this message translates to:
  /// **'Cantitate'**
  String get manualEntryQuantity;

  /// No description provided for @manualEntryQuantityHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. 200g, 1 bucată'**
  String get manualEntryQuantityHint;

  /// No description provided for @manualEntryAdd.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă la jurnal'**
  String get manualEntryAdd;

  /// No description provided for @manualEntrySuccess.
  ///
  /// In ro, this message translates to:
  /// **'Aliment adăugat cu succes!'**
  String get manualEntrySuccess;

  /// No description provided for @manualEntryRequiredField.
  ///
  /// In ro, this message translates to:
  /// **'Câmp obligatoriu'**
  String get manualEntryRequiredField;

  /// No description provided for @manualEntryInvalidNumber.
  ///
  /// In ro, this message translates to:
  /// **'Introdu un număr valid'**
  String get manualEntryInvalidNumber;

  /// No description provided for @manualEntryNegativeError.
  ///
  /// In ro, this message translates to:
  /// **'Nu poate fi negativ'**
  String get manualEntryNegativeError;

  /// No description provided for @manualEntryHighCalorieWarning.
  ///
  /// In ro, this message translates to:
  /// **'Peste 2000 kcal per masă'**
  String get manualEntryHighCalorieWarning;

  /// No description provided for @wellnessScoreStreak.
  ///
  /// In ro, this message translates to:
  /// **'Streak'**
  String get wellnessScoreStreak;

  /// No description provided for @wellnessScoreExercises.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții'**
  String get wellnessScoreExercises;

  /// No description provided for @wellnessScoreNutrition.
  ///
  /// In ro, this message translates to:
  /// **'Nutriție'**
  String get wellnessScoreNutrition;

  /// No description provided for @wellnessScoreConsistency.
  ///
  /// In ro, this message translates to:
  /// **'Constanță'**
  String get wellnessScoreConsistency;

  /// No description provided for @wellnessExercisePoints.
  ///
  /// In ro, this message translates to:
  /// **'+{points} puncte'**
  String wellnessExercisePoints(int points);

  /// No description provided for @wellnessProfileError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea profilului.'**
  String get wellnessProfileError;

  /// No description provided for @barcodeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Scanează codul de bare'**
  String get barcodeTitle;

  /// No description provided for @barcodePointCamera.
  ///
  /// In ro, this message translates to:
  /// **'Îndreaptă camera spre codul de bare'**
  String get barcodePointCamera;

  /// No description provided for @barcodeProductNotFound.
  ///
  /// In ro, this message translates to:
  /// **'Produs negăsit'**
  String get barcodeProductNotFound;

  /// No description provided for @barcodeProductNotFoundDesc.
  ///
  /// In ro, this message translates to:
  /// **'Acest produs nu se află în baza de date'**
  String get barcodeProductNotFoundDesc;

  /// No description provided for @barcodeTryAgain.
  ///
  /// In ro, this message translates to:
  /// **'Încearcă din nou'**
  String get barcodeTryAgain;

  /// No description provided for @barcodeAddToJournal.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă la jurnal'**
  String get barcodeAddToJournal;

  /// No description provided for @barcodeNutritionPer100g.
  ///
  /// In ro, this message translates to:
  /// **'Nutriție per 100g'**
  String get barcodeNutritionPer100g;

  /// No description provided for @barcodeServingSize.
  ///
  /// In ro, this message translates to:
  /// **'Porție'**
  String get barcodeServingSize;

  /// No description provided for @barcodeNoNutrition.
  ///
  /// In ro, this message translates to:
  /// **'Informații nutriționale indisponibile'**
  String get barcodeNoNutrition;

  /// No description provided for @barcodeProductAdded.
  ///
  /// In ro, this message translates to:
  /// **'Produs adăugat cu succes!'**
  String get barcodeProductAdded;

  /// No description provided for @barcodeServings.
  ///
  /// In ro, this message translates to:
  /// **'Porții'**
  String get barcodeServings;

  /// No description provided for @labelScanTitle.
  ///
  /// In ro, this message translates to:
  /// **'Scanează eticheta'**
  String get labelScanTitle;

  /// No description provided for @labelScanDesc.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază eticheta nutrițională'**
  String get labelScanDesc;

  /// No description provided for @labelAnalyzing.
  ///
  /// In ro, this message translates to:
  /// **'Citim eticheta nutrițională...'**
  String get labelAnalyzing;

  /// No description provided for @fridgeScanTitle.
  ///
  /// In ro, this message translates to:
  /// **'Scanează frigiderul'**
  String get fridgeScanTitle;

  /// No description provided for @fridgeScanDesc.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază conținutul frigiderului'**
  String get fridgeScanDesc;

  /// No description provided for @fridgeAnalyzing.
  ///
  /// In ro, this message translates to:
  /// **'Analizăm conținutul frigiderului...'**
  String get fridgeAnalyzing;

  /// No description provided for @fridgeIdentifying.
  ///
  /// In ro, this message translates to:
  /// **'Identificăm ingredientele...'**
  String get fridgeIdentifying;

  /// No description provided for @fridgeFindingRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Căutăm rețete potrivite...'**
  String get fridgeFindingRecipes;

  /// No description provided for @fridgeIngredientsFound.
  ///
  /// In ro, this message translates to:
  /// **'Ingrediente găsite'**
  String get fridgeIngredientsFound;

  /// No description provided for @fridgeSuggestedRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețete sugerate'**
  String get fridgeSuggestedRecipes;

  /// No description provided for @fridgeNoRecipesFound.
  ///
  /// In ro, this message translates to:
  /// **'Nicio rețetă potrivită găsită'**
  String get fridgeNoRecipesFound;

  /// No description provided for @fridgeCookThis.
  ///
  /// In ro, this message translates to:
  /// **'Gătește asta'**
  String get fridgeCookThis;

  /// No description provided for @fridgeServings.
  ///
  /// In ro, this message translates to:
  /// **'{count} porții'**
  String fridgeServings(int count);

  /// No description provided for @fridgeMinutes.
  ///
  /// In ro, this message translates to:
  /// **'{count} min'**
  String fridgeMinutes(int count);

  /// No description provided for @languageSelectionTitle.
  ///
  /// In ro, this message translates to:
  /// **'Alege limba'**
  String get languageSelectionTitle;

  /// No description provided for @languageSelectionContinue.
  ///
  /// In ro, this message translates to:
  /// **'Continuă'**
  String get languageSelectionContinue;

  /// No description provided for @recipeCatBreakfast.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCatBreakfast;

  /// No description provided for @recipeCatLunch.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCatLunch;

  /// No description provided for @recipeCatDinner.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCatDinner;

  /// No description provided for @recipeCatSnack.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get recipeCatSnack;

  /// No description provided for @recipeByAuthor.
  ///
  /// In ro, this message translates to:
  /// **'de'**
  String get recipeByAuthor;

  /// No description provided for @recipeDetailError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare'**
  String get recipeDetailError;

  /// No description provided for @recipeTitle_local_1.
  ///
  /// In ro, this message translates to:
  /// **'Omletă cu Legume'**
  String get recipeTitle_local_1;

  /// No description provided for @recipeCat_local_1.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_1;

  /// No description provided for @recipeIng_local_1_0.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_1_0;

  /// No description provided for @recipeIngQty_local_1_0.
  ///
  /// In ro, this message translates to:
  /// **'3 buc'**
  String get recipeIngQty_local_1_0;

  /// No description provided for @recipeIng_local_1_1.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras roșu'**
  String get recipeIng_local_1_1;

  /// No description provided for @recipeIngQty_local_1_1.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_1_1;

  /// No description provided for @recipeIng_local_1_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii cherry'**
  String get recipeIng_local_1_2;

  /// No description provided for @recipeIngQty_local_1_2.
  ///
  /// In ro, this message translates to:
  /// **'5 buc'**
  String get recipeIngQty_local_1_2;

  /// No description provided for @recipeIng_local_1_3.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă verde'**
  String get recipeIng_local_1_3;

  /// No description provided for @recipeIngQty_local_1_3.
  ///
  /// In ro, this message translates to:
  /// **'2 fire'**
  String get recipeIngQty_local_1_3;

  /// No description provided for @recipeIng_local_1_4.
  ///
  /// In ro, this message translates to:
  /// **'Brânză feta'**
  String get recipeIng_local_1_4;

  /// No description provided for @recipeIngQty_local_1_4.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_1_4;

  /// No description provided for @recipeIng_local_1_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_1_5;

  /// No description provided for @recipeIngQty_local_1_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_1_5;

  /// No description provided for @recipeIng_local_1_6.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_1_6;

  /// No description provided for @recipeIngQty_local_1_6.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_1_6;

  /// No description provided for @recipeStep_local_1_0.
  ///
  /// In ro, this message translates to:
  /// **'Bate ouăle într-un bol cu un praf de sare și piper.'**
  String get recipeStep_local_1_0;

  /// No description provided for @recipeStep_local_1_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie ardeiul și roșiile cherry în cubulețe mici, ceapa verde felii subțiri.'**
  String get recipeStep_local_1_1;

  /// No description provided for @recipeStep_local_1_2.
  ///
  /// In ro, this message translates to:
  /// **'Încinge uleiul într-o tigaie antiadezivă la foc mediu.'**
  String get recipeStep_local_1_2;

  /// No description provided for @recipeStep_local_1_3.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă ouăle bătute și lasă-le să se prindă ușor 1-2 minute.'**
  String get recipeStep_local_1_3;

  /// No description provided for @recipeStep_local_1_4.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă legumele și brânza feta sfărâmată, pliază omleta și gătește încă 2 minute.'**
  String get recipeStep_local_1_4;

  /// No description provided for @recipeTitle_local_2.
  ///
  /// In ro, this message translates to:
  /// **'Piept de Pui la Grătar'**
  String get recipeTitle_local_2;

  /// No description provided for @recipeCat_local_2.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_2;

  /// No description provided for @recipeIng_local_2_0.
  ///
  /// In ro, this message translates to:
  /// **'Piept de pui'**
  String get recipeIng_local_2_0;

  /// No description provided for @recipeIngQty_local_2_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_2_0;

  /// No description provided for @recipeIng_local_2_1.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_2_1;

  /// No description provided for @recipeIngQty_local_2_1.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_2_1;

  /// No description provided for @recipeIng_local_2_2.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_2_2;

  /// No description provided for @recipeIngQty_local_2_2.
  ///
  /// In ro, this message translates to:
  /// **'2 căței'**
  String get recipeIngQty_local_2_2;

  /// No description provided for @recipeIng_local_2_3.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_2_3;

  /// No description provided for @recipeIngQty_local_2_3.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_2_3;

  /// No description provided for @recipeIng_local_2_4.
  ///
  /// In ro, this message translates to:
  /// **'Oregano uscat'**
  String get recipeIng_local_2_4;

  /// No description provided for @recipeIngQty_local_2_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_2_4;

  /// No description provided for @recipeIng_local_2_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_2_5;

  /// No description provided for @recipeIngQty_local_2_5.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_2_5;

  /// No description provided for @recipeIng_local_2_6.
  ///
  /// In ro, this message translates to:
  /// **'Salată verde'**
  String get recipeIng_local_2_6;

  /// No description provided for @recipeIngQty_local_2_6.
  ///
  /// In ro, this message translates to:
  /// **'pentru servire'**
  String get recipeIngQty_local_2_6;

  /// No description provided for @recipeStep_local_2_0.
  ///
  /// In ro, this message translates to:
  /// **'Marinează pieptul de pui cu ulei, usturoi presat, zeamă de lămâie, oregano, sare și piper timp de 10 minute.'**
  String get recipeStep_local_2_0;

  /// No description provided for @recipeStep_local_2_1.
  ///
  /// In ro, this message translates to:
  /// **'Preîncălzește grătarul sau tigaia grill la foc mare.'**
  String get recipeStep_local_2_1;

  /// No description provided for @recipeStep_local_2_2.
  ///
  /// In ro, this message translates to:
  /// **'Gătește puiul 5-6 minute pe fiecare parte până se formează urme de grătar aurii.'**
  String get recipeStep_local_2_2;

  /// No description provided for @recipeStep_local_2_3.
  ///
  /// In ro, this message translates to:
  /// **'Lasă carnea să se odihnească 3 minute înainte de tăiere.'**
  String get recipeStep_local_2_3;

  /// No description provided for @recipeStep_local_2_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește feliat pe un pat de salată verde cu o felie de lămâie.'**
  String get recipeStep_local_2_4;

  /// No description provided for @recipeTitle_local_3.
  ///
  /// In ro, this message translates to:
  /// **'Overnight Oats'**
  String get recipeTitle_local_3;

  /// No description provided for @recipeCat_local_3.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_3;

  /// No description provided for @recipeIng_local_3_0.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_3_0;

  /// No description provided for @recipeIngQty_local_3_0.
  ///
  /// In ro, this message translates to:
  /// **'60 g'**
  String get recipeIngQty_local_3_0;

  /// No description provided for @recipeIng_local_3_1.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de migdale'**
  String get recipeIng_local_3_1;

  /// No description provided for @recipeIngQty_local_3_1.
  ///
  /// In ro, this message translates to:
  /// **'150 ml'**
  String get recipeIngQty_local_3_1;

  /// No description provided for @recipeIng_local_3_2.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc'**
  String get recipeIng_local_3_2;

  /// No description provided for @recipeIngQty_local_3_2.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_3_2;

  /// No description provided for @recipeIng_local_3_3.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de chia'**
  String get recipeIng_local_3_3;

  /// No description provided for @recipeIngQty_local_3_3.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_3_3;

  /// No description provided for @recipeIng_local_3_4.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_3_4;

  /// No description provided for @recipeIngQty_local_3_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_3_4;

  /// No description provided for @recipeIng_local_3_5.
  ///
  /// In ro, this message translates to:
  /// **'Fructe de pădure'**
  String get recipeIng_local_3_5;

  /// No description provided for @recipeIngQty_local_3_5.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_3_5;

  /// No description provided for @recipeIng_local_3_6.
  ///
  /// In ro, this message translates to:
  /// **'Banană'**
  String get recipeIng_local_3_6;

  /// No description provided for @recipeIngQty_local_3_6.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_3_6;

  /// No description provided for @recipeStep_local_3_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă fulgi de ovăz, laptele de migdale, iaurtul și semințele de chia într-un borcan.'**
  String get recipeStep_local_3_0;

  /// No description provided for @recipeStep_local_3_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă mierea și amestecă bine.'**
  String get recipeStep_local_3_1;

  /// No description provided for @recipeStep_local_3_2.
  ///
  /// In ro, this message translates to:
  /// **'Acoperă și pune la frigider peste noapte (minim 6 ore).'**
  String get recipeStep_local_3_2;

  /// No description provided for @recipeStep_local_3_3.
  ///
  /// In ro, this message translates to:
  /// **'Dimineața, adaugă felii de banană și fructe de pădure deasupra.'**
  String get recipeStep_local_3_3;

  /// No description provided for @recipeTitle_local_4.
  ///
  /// In ro, this message translates to:
  /// **'Smoothie Bowl'**
  String get recipeTitle_local_4;

  /// No description provided for @recipeCat_local_4.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_4;

  /// No description provided for @recipeIng_local_4_0.
  ///
  /// In ro, this message translates to:
  /// **'Banană congelată'**
  String get recipeIng_local_4_0;

  /// No description provided for @recipeIngQty_local_4_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_4_0;

  /// No description provided for @recipeIng_local_4_1.
  ///
  /// In ro, this message translates to:
  /// **'Fructe de pădure congelate'**
  String get recipeIng_local_4_1;

  /// No description provided for @recipeIngQty_local_4_1.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_4_1;

  /// No description provided for @recipeIng_local_4_2.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de cocos'**
  String get recipeIng_local_4_2;

  /// No description provided for @recipeIngQty_local_4_2.
  ///
  /// In ro, this message translates to:
  /// **'80 ml'**
  String get recipeIngQty_local_4_2;

  /// No description provided for @recipeIng_local_4_3.
  ///
  /// In ro, this message translates to:
  /// **'Granola'**
  String get recipeIng_local_4_3;

  /// No description provided for @recipeIngQty_local_4_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_4_3;

  /// No description provided for @recipeIng_local_4_4.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de in'**
  String get recipeIng_local_4_4;

  /// No description provided for @recipeIngQty_local_4_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_4_4;

  /// No description provided for @recipeIng_local_4_5.
  ///
  /// In ro, this message translates to:
  /// **'Kiwi'**
  String get recipeIng_local_4_5;

  /// No description provided for @recipeIngQty_local_4_5.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_4_5;

  /// No description provided for @recipeStep_local_4_0.
  ///
  /// In ro, this message translates to:
  /// **'Blendează banana congelată, fructele de pădure și laptele de cocos până obții o cremă densă.'**
  String get recipeStep_local_4_0;

  /// No description provided for @recipeStep_local_4_1.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă crema în bol.'**
  String get recipeStep_local_4_1;

  /// No description provided for @recipeStep_local_4_2.
  ///
  /// In ro, this message translates to:
  /// **'Decorează cu granola, felii de kiwi și semințe de in.'**
  String get recipeStep_local_4_2;

  /// No description provided for @recipeTitle_local_5.
  ///
  /// In ro, this message translates to:
  /// **'Avocado Toast'**
  String get recipeTitle_local_5;

  /// No description provided for @recipeCat_local_5.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_5;

  /// No description provided for @recipeIng_local_5_0.
  ///
  /// In ro, this message translates to:
  /// **'Pâine integrală'**
  String get recipeIng_local_5_0;

  /// No description provided for @recipeIngQty_local_5_0.
  ///
  /// In ro, this message translates to:
  /// **'2 felii'**
  String get recipeIngQty_local_5_0;

  /// No description provided for @recipeIng_local_5_1.
  ///
  /// In ro, this message translates to:
  /// **'Avocado copt'**
  String get recipeIng_local_5_1;

  /// No description provided for @recipeIngQty_local_5_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_5_1;

  /// No description provided for @recipeIng_local_5_2.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_5_2;

  /// No description provided for @recipeIngQty_local_5_2.
  ///
  /// In ro, this message translates to:
  /// **'câteva picături'**
  String get recipeIngQty_local_5_2;

  /// No description provided for @recipeIng_local_5_3.
  ///
  /// In ro, this message translates to:
  /// **'Roșii cherry'**
  String get recipeIng_local_5_3;

  /// No description provided for @recipeIngQty_local_5_3.
  ///
  /// In ro, this message translates to:
  /// **'4 buc'**
  String get recipeIngQty_local_5_3;

  /// No description provided for @recipeIng_local_5_4.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de chili'**
  String get recipeIng_local_5_4;

  /// No description provided for @recipeIngQty_local_5_4.
  ///
  /// In ro, this message translates to:
  /// **'opțional'**
  String get recipeIngQty_local_5_4;

  /// No description provided for @recipeIng_local_5_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare de mare'**
  String get recipeIng_local_5_5;

  /// No description provided for @recipeIngQty_local_5_5.
  ///
  /// In ro, this message translates to:
  /// **'un praf'**
  String get recipeIngQty_local_5_5;

  /// No description provided for @recipeStep_local_5_0.
  ///
  /// In ro, this message translates to:
  /// **'Prăjește feliile de pâine integrală până sunt crocante.'**
  String get recipeStep_local_5_0;

  /// No description provided for @recipeStep_local_5_1.
  ///
  /// In ro, this message translates to:
  /// **'Curăță avocado și zdrobește-l cu o furculiță, adaugă zeamă de lămâie și sare.'**
  String get recipeStep_local_5_1;

  /// No description provided for @recipeStep_local_5_2.
  ///
  /// In ro, this message translates to:
  /// **'Întinde crema de avocado pe pâinea prăjită.'**
  String get recipeStep_local_5_2;

  /// No description provided for @recipeStep_local_5_3.
  ///
  /// In ro, this message translates to:
  /// **'Decorează cu roșii cherry tăiate în jumătăți și fulgi de chili.'**
  String get recipeStep_local_5_3;

  /// No description provided for @recipeTitle_local_6.
  ///
  /// In ro, this message translates to:
  /// **'Salată Grecească'**
  String get recipeTitle_local_6;

  /// No description provided for @recipeCat_local_6.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_6;

  /// No description provided for @recipeIng_local_6_0.
  ///
  /// In ro, this message translates to:
  /// **'Castraveți'**
  String get recipeIng_local_6_0;

  /// No description provided for @recipeIngQty_local_6_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_6_0;

  /// No description provided for @recipeIng_local_6_1.
  ///
  /// In ro, this message translates to:
  /// **'Roșii'**
  String get recipeIng_local_6_1;

  /// No description provided for @recipeIngQty_local_6_1.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_6_1;

  /// No description provided for @recipeIng_local_6_2.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras verde'**
  String get recipeIng_local_6_2;

  /// No description provided for @recipeIngQty_local_6_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_6_2;

  /// No description provided for @recipeIng_local_6_3.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă roșie'**
  String get recipeIng_local_6_3;

  /// No description provided for @recipeIngQty_local_6_3.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_6_3;

  /// No description provided for @recipeIng_local_6_4.
  ///
  /// In ro, this message translates to:
  /// **'Măsline Kalamata'**
  String get recipeIng_local_6_4;

  /// No description provided for @recipeIngQty_local_6_4.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_6_4;

  /// No description provided for @recipeIng_local_6_5.
  ///
  /// In ro, this message translates to:
  /// **'Brânză feta'**
  String get recipeIng_local_6_5;

  /// No description provided for @recipeIngQty_local_6_5.
  ///
  /// In ro, this message translates to:
  /// **'80 g'**
  String get recipeIngQty_local_6_5;

  /// No description provided for @recipeIng_local_6_6.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline extravirgin'**
  String get recipeIng_local_6_6;

  /// No description provided for @recipeIngQty_local_6_6.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_6_6;

  /// No description provided for @recipeIng_local_6_7.
  ///
  /// In ro, this message translates to:
  /// **'Oregano uscat'**
  String get recipeIng_local_6_7;

  /// No description provided for @recipeIngQty_local_6_7.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_6_7;

  /// No description provided for @recipeStep_local_6_0.
  ///
  /// In ro, this message translates to:
  /// **'Taie castraveții, roșiile și ardeiul în cuburi mari.'**
  String get recipeStep_local_6_0;

  /// No description provided for @recipeStep_local_6_1.
  ///
  /// In ro, this message translates to:
  /// **'Feliază ceapa roșie în semicercuri subțiri.'**
  String get recipeStep_local_6_1;

  /// No description provided for @recipeStep_local_6_2.
  ///
  /// In ro, this message translates to:
  /// **'Combină legumele într-un bol mare, adaugă măslinele.'**
  String get recipeStep_local_6_2;

  /// No description provided for @recipeStep_local_6_3.
  ///
  /// In ro, this message translates to:
  /// **'Pune brânza feta deasupra (bucată întreagă sau sfărâmată).'**
  String get recipeStep_local_6_3;

  /// No description provided for @recipeStep_local_6_4.
  ///
  /// In ro, this message translates to:
  /// **'Stropește cu ulei de măsline și presară oregano.'**
  String get recipeStep_local_6_4;

  /// No description provided for @recipeTitle_local_7.
  ///
  /// In ro, this message translates to:
  /// **'Paste cu Ton'**
  String get recipeTitle_local_7;

  /// No description provided for @recipeCat_local_7.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_7;

  /// No description provided for @recipeIng_local_7_0.
  ///
  /// In ro, this message translates to:
  /// **'Penne integrale'**
  String get recipeIng_local_7_0;

  /// No description provided for @recipeIngQty_local_7_0.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_7_0;

  /// No description provided for @recipeIng_local_7_1.
  ///
  /// In ro, this message translates to:
  /// **'Ton în apă (conservă)'**
  String get recipeIng_local_7_1;

  /// No description provided for @recipeIngQty_local_7_1.
  ///
  /// In ro, this message translates to:
  /// **'1 cutie'**
  String get recipeIngQty_local_7_1;

  /// No description provided for @recipeIng_local_7_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii cherry'**
  String get recipeIng_local_7_2;

  /// No description provided for @recipeIngQty_local_7_2.
  ///
  /// In ro, this message translates to:
  /// **'8 buc'**
  String get recipeIngQty_local_7_2;

  /// No description provided for @recipeIng_local_7_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_7_3;

  /// No description provided for @recipeIngQty_local_7_3.
  ///
  /// In ro, this message translates to:
  /// **'2 căței'**
  String get recipeIngQty_local_7_3;

  /// No description provided for @recipeIng_local_7_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_7_4;

  /// No description provided for @recipeIngQty_local_7_4.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_7_4;

  /// No description provided for @recipeIng_local_7_5.
  ///
  /// In ro, this message translates to:
  /// **'Busuioc proaspăt'**
  String get recipeIng_local_7_5;

  /// No description provided for @recipeIngQty_local_7_5.
  ///
  /// In ro, this message translates to:
  /// **'câteva frunze'**
  String get recipeIngQty_local_7_5;

  /// No description provided for @recipeIng_local_7_6.
  ///
  /// In ro, this message translates to:
  /// **'Parmezan'**
  String get recipeIng_local_7_6;

  /// No description provided for @recipeIngQty_local_7_6.
  ///
  /// In ro, this message translates to:
  /// **'15 g'**
  String get recipeIngQty_local_7_6;

  /// No description provided for @recipeStep_local_7_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe pastele conform instrucțiunilor de pe pachet. Scurge și păstrează 50 ml din apa de fierbere.'**
  String get recipeStep_local_7_0;

  /// No description provided for @recipeStep_local_7_1.
  ///
  /// In ro, this message translates to:
  /// **'Într-o tigaie mare, călește usturoiul în ulei de măsline 30 secunde.'**
  String get recipeStep_local_7_1;

  /// No description provided for @recipeStep_local_7_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă roșiile cherry tăiate în jumătăți și gătește 3-4 minute.'**
  String get recipeStep_local_7_2;

  /// No description provided for @recipeStep_local_7_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă tonul scurs și pastele fierte, plus puțin din apa de fierbere.'**
  String get recipeStep_local_7_3;

  /// No description provided for @recipeStep_local_7_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește cu parmezan ras și busuioc proaspăt deasupra.'**
  String get recipeStep_local_7_4;

  /// No description provided for @recipeTitle_local_8.
  ///
  /// In ro, this message translates to:
  /// **'Supă Cremă de Roșii'**
  String get recipeTitle_local_8;

  /// No description provided for @recipeCat_local_8.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_8;

  /// No description provided for @recipeIng_local_8_0.
  ///
  /// In ro, this message translates to:
  /// **'Roșii coapte conservă'**
  String get recipeIng_local_8_0;

  /// No description provided for @recipeIngQty_local_8_0.
  ///
  /// In ro, this message translates to:
  /// **'400 g'**
  String get recipeIngQty_local_8_0;

  /// No description provided for @recipeIng_local_8_1.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_8_1;

  /// No description provided for @recipeIngQty_local_8_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_8_1;

  /// No description provided for @recipeIng_local_8_2.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_8_2;

  /// No description provided for @recipeIngQty_local_8_2.
  ///
  /// In ro, this message translates to:
  /// **'3 căței'**
  String get recipeIngQty_local_8_2;

  /// No description provided for @recipeIng_local_8_3.
  ///
  /// In ro, this message translates to:
  /// **'Bulion de legume'**
  String get recipeIng_local_8_3;

  /// No description provided for @recipeIngQty_local_8_3.
  ///
  /// In ro, this message translates to:
  /// **'200 ml'**
  String get recipeIngQty_local_8_3;

  /// No description provided for @recipeIng_local_8_4.
  ///
  /// In ro, this message translates to:
  /// **'Smântână de gătit'**
  String get recipeIng_local_8_4;

  /// No description provided for @recipeIngQty_local_8_4.
  ///
  /// In ro, this message translates to:
  /// **'50 ml'**
  String get recipeIngQty_local_8_4;

  /// No description provided for @recipeIng_local_8_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_8_5;

  /// No description provided for @recipeIngQty_local_8_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_8_5;

  /// No description provided for @recipeIng_local_8_6.
  ///
  /// In ro, this message translates to:
  /// **'Busuioc uscat'**
  String get recipeIng_local_8_6;

  /// No description provided for @recipeIngQty_local_8_6.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_8_6;

  /// No description provided for @recipeIng_local_8_7.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_8_7;

  /// No description provided for @recipeIngQty_local_8_7.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_8_7;

  /// No description provided for @recipeStep_local_8_0.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa tăiată mărunt și usturoiul în ulei de măsline 3-4 minute.'**
  String get recipeStep_local_8_0;

  /// No description provided for @recipeStep_local_8_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă roșiile conservă, bulionul și busuiocul. Lasă la fiert 15 minute.'**
  String get recipeStep_local_8_1;

  /// No description provided for @recipeStep_local_8_2.
  ///
  /// In ro, this message translates to:
  /// **'Blendează totul cu un blender vertical până obții o cremă netedă.'**
  String get recipeStep_local_8_2;

  /// No description provided for @recipeStep_local_8_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă smântâna, amestecă și potrivește de sare și piper.'**
  String get recipeStep_local_8_3;

  /// No description provided for @recipeStep_local_8_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește fierbinte cu o spirală de smântână și crutoane.'**
  String get recipeStep_local_8_4;

  /// No description provided for @recipeTitle_local_9.
  ///
  /// In ro, this message translates to:
  /// **'Somon la Grătar'**
  String get recipeTitle_local_9;

  /// No description provided for @recipeCat_local_9.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_9;

  /// No description provided for @recipeIng_local_9_0.
  ///
  /// In ro, this message translates to:
  /// **'File de somon'**
  String get recipeIng_local_9_0;

  /// No description provided for @recipeIngQty_local_9_0.
  ///
  /// In ro, this message translates to:
  /// **'180 g'**
  String get recipeIngQty_local_9_0;

  /// No description provided for @recipeIng_local_9_1.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_9_1;

  /// No description provided for @recipeIngQty_local_9_1.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_9_1;

  /// No description provided for @recipeIng_local_9_2.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_9_2;

  /// No description provided for @recipeIngQty_local_9_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_9_2;

  /// No description provided for @recipeIng_local_9_3.
  ///
  /// In ro, this message translates to:
  /// **'Mărar proaspăt'**
  String get recipeIng_local_9_3;

  /// No description provided for @recipeIngQty_local_9_3.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_9_3;

  /// No description provided for @recipeIng_local_9_4.
  ///
  /// In ro, this message translates to:
  /// **'Sparanghel'**
  String get recipeIng_local_9_4;

  /// No description provided for @recipeIngQty_local_9_4.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_9_4;

  /// No description provided for @recipeIng_local_9_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_9_5;

  /// No description provided for @recipeIngQty_local_9_5.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_9_5;

  /// No description provided for @recipeStep_local_9_0.
  ///
  /// In ro, this message translates to:
  /// **'Asezonează fileul de somon cu sare, piper și zeamă de lămâie.'**
  String get recipeStep_local_9_0;

  /// No description provided for @recipeStep_local_9_1.
  ///
  /// In ro, this message translates to:
  /// **'Preîncălzește grătarul la foc mare. Unge somonul cu ulei de măsline.'**
  String get recipeStep_local_9_1;

  /// No description provided for @recipeStep_local_9_2.
  ///
  /// In ro, this message translates to:
  /// **'Gătește somonul cu pielea în jos 4 minute, apoi întoarce și gătește încă 3 minute.'**
  String get recipeStep_local_9_2;

  /// No description provided for @recipeStep_local_9_3.
  ///
  /// In ro, this message translates to:
  /// **'În paralel, grătarește sparanghelul uns cu ulei 3-4 minute.'**
  String get recipeStep_local_9_3;

  /// No description provided for @recipeStep_local_9_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește somonul peste sparanghel cu mărar proaspăt și o felie de lămâie.'**
  String get recipeStep_local_9_4;

  /// No description provided for @recipeTitle_local_10.
  ///
  /// In ro, this message translates to:
  /// **'Salată César'**
  String get recipeTitle_local_10;

  /// No description provided for @recipeCat_local_10.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_10;

  /// No description provided for @recipeIng_local_10_0.
  ///
  /// In ro, this message translates to:
  /// **'Salată romană'**
  String get recipeIng_local_10_0;

  /// No description provided for @recipeIngQty_local_10_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mare'**
  String get recipeIngQty_local_10_0;

  /// No description provided for @recipeIng_local_10_1.
  ///
  /// In ro, this message translates to:
  /// **'Piept de pui la grătar'**
  String get recipeIng_local_10_1;

  /// No description provided for @recipeIngQty_local_10_1.
  ///
  /// In ro, this message translates to:
  /// **'120 g'**
  String get recipeIngQty_local_10_1;

  /// No description provided for @recipeIng_local_10_2.
  ///
  /// In ro, this message translates to:
  /// **'Parmezan'**
  String get recipeIng_local_10_2;

  /// No description provided for @recipeIngQty_local_10_2.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_10_2;

  /// No description provided for @recipeIng_local_10_3.
  ///
  /// In ro, this message translates to:
  /// **'Crutoane'**
  String get recipeIng_local_10_3;

  /// No description provided for @recipeIngQty_local_10_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_10_3;

  /// No description provided for @recipeIng_local_10_4.
  ///
  /// In ro, this message translates to:
  /// **'Sos César'**
  String get recipeIng_local_10_4;

  /// No description provided for @recipeIngQty_local_10_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_10_4;

  /// No description provided for @recipeIng_local_10_5.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_10_5;

  /// No description provided for @recipeIngQty_local_10_5.
  ///
  /// In ro, this message translates to:
  /// **'câteva picături'**
  String get recipeIngQty_local_10_5;

  /// No description provided for @recipeStep_local_10_0.
  ///
  /// In ro, this message translates to:
  /// **'Spală și rupe frunzele de salată romană în bucăți mari.'**
  String get recipeStep_local_10_0;

  /// No description provided for @recipeStep_local_10_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie pieptul de pui gătit în fâșii subțiri.'**
  String get recipeStep_local_10_1;

  /// No description provided for @recipeStep_local_10_2.
  ///
  /// In ro, this message translates to:
  /// **'Combină salata cu sosul César și amestecă ușor.'**
  String get recipeStep_local_10_2;

  /// No description provided for @recipeStep_local_10_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă puiul, crutoanele și parmezanul ras deasupra.'**
  String get recipeStep_local_10_3;

  /// No description provided for @recipeStep_local_10_4.
  ///
  /// In ro, this message translates to:
  /// **'Stropește cu câteva picături de lămâie și servește imediat.'**
  String get recipeStep_local_10_4;

  /// No description provided for @recipeTitle_local_11.
  ///
  /// In ro, this message translates to:
  /// **'Mămăligă cu Brânză'**
  String get recipeTitle_local_11;

  /// No description provided for @recipeCat_local_11.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_11;

  /// No description provided for @recipeIng_local_11_0.
  ///
  /// In ro, this message translates to:
  /// **'Mălai'**
  String get recipeIng_local_11_0;

  /// No description provided for @recipeIngQty_local_11_0.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_11_0;

  /// No description provided for @recipeIng_local_11_1.
  ///
  /// In ro, this message translates to:
  /// **'Apă'**
  String get recipeIng_local_11_1;

  /// No description provided for @recipeIngQty_local_11_1.
  ///
  /// In ro, this message translates to:
  /// **'400 ml'**
  String get recipeIngQty_local_11_1;

  /// No description provided for @recipeIng_local_11_2.
  ///
  /// In ro, this message translates to:
  /// **'Brânză telemea'**
  String get recipeIng_local_11_2;

  /// No description provided for @recipeIngQty_local_11_2.
  ///
  /// In ro, this message translates to:
  /// **'80 g'**
  String get recipeIngQty_local_11_2;

  /// No description provided for @recipeIng_local_11_3.
  ///
  /// In ro, this message translates to:
  /// **'Smântână'**
  String get recipeIng_local_11_3;

  /// No description provided for @recipeIngQty_local_11_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_11_3;

  /// No description provided for @recipeIng_local_11_4.
  ///
  /// In ro, this message translates to:
  /// **'Unt'**
  String get recipeIng_local_11_4;

  /// No description provided for @recipeIngQty_local_11_4.
  ///
  /// In ro, this message translates to:
  /// **'15 g'**
  String get recipeIngQty_local_11_4;

  /// No description provided for @recipeIng_local_11_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare'**
  String get recipeIng_local_11_5;

  /// No description provided for @recipeIngQty_local_11_5.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_11_5;

  /// No description provided for @recipeStep_local_11_0.
  ///
  /// In ro, this message translates to:
  /// **'Pune apa cu sare la fiert într-o oală.'**
  String get recipeStep_local_11_0;

  /// No description provided for @recipeStep_local_11_1.
  ///
  /// In ro, this message translates to:
  /// **'Când fierbe, adaugă mălaiul în ploaie, amestecând continuu.'**
  String get recipeStep_local_11_1;

  /// No description provided for @recipeStep_local_11_2.
  ///
  /// In ro, this message translates to:
  /// **'Gătește la foc mic 20 minute, amestecând din când în când.'**
  String get recipeStep_local_11_2;

  /// No description provided for @recipeStep_local_11_3.
  ///
  /// In ro, this message translates to:
  /// **'Servește mămăliga fierbinte cu brânză telemea sfărâmată, smântână și un cub de unt deasupra.'**
  String get recipeStep_local_11_3;

  /// No description provided for @recipeTitle_local_12.
  ///
  /// In ro, this message translates to:
  /// **'Buddha Bowl'**
  String get recipeTitle_local_12;

  /// No description provided for @recipeCat_local_12.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_12;

  /// No description provided for @recipeIng_local_12_0.
  ///
  /// In ro, this message translates to:
  /// **'Orez brun'**
  String get recipeIng_local_12_0;

  /// No description provided for @recipeIngQty_local_12_0.
  ///
  /// In ro, this message translates to:
  /// **'80 g (uscat)'**
  String get recipeIngQty_local_12_0;

  /// No description provided for @recipeIng_local_12_1.
  ///
  /// In ro, this message translates to:
  /// **'Năut conservă'**
  String get recipeIng_local_12_1;

  /// No description provided for @recipeIngQty_local_12_1.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_12_1;

  /// No description provided for @recipeIng_local_12_2.
  ///
  /// In ro, this message translates to:
  /// **'Avocado'**
  String get recipeIng_local_12_2;

  /// No description provided for @recipeIngQty_local_12_2.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_12_2;

  /// No description provided for @recipeIng_local_12_3.
  ///
  /// In ro, this message translates to:
  /// **'Edamame'**
  String get recipeIng_local_12_3;

  /// No description provided for @recipeIngQty_local_12_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_12_3;

  /// No description provided for @recipeIng_local_12_4.
  ///
  /// In ro, this message translates to:
  /// **'Morcov'**
  String get recipeIng_local_12_4;

  /// No description provided for @recipeIngQty_local_12_4.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_12_4;

  /// No description provided for @recipeIng_local_12_5.
  ///
  /// In ro, this message translates to:
  /// **'Varză roșie'**
  String get recipeIng_local_12_5;

  /// No description provided for @recipeIngQty_local_12_5.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_12_5;

  /// No description provided for @recipeIng_local_12_6.
  ///
  /// In ro, this message translates to:
  /// **'Sos tahini'**
  String get recipeIng_local_12_6;

  /// No description provided for @recipeIngQty_local_12_6.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_12_6;

  /// No description provided for @recipeIng_local_12_7.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de susan'**
  String get recipeIng_local_12_7;

  /// No description provided for @recipeIngQty_local_12_7.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_12_7;

  /// No description provided for @recipeStep_local_12_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe orezul brun conform instrucțiunilor de pe pachet.'**
  String get recipeStep_local_12_0;

  /// No description provided for @recipeStep_local_12_1.
  ///
  /// In ro, this message translates to:
  /// **'Rade morcovul și taie varza roșie julienne. Feliază avocado.'**
  String get recipeStep_local_12_1;

  /// No description provided for @recipeStep_local_12_2.
  ///
  /// In ro, this message translates to:
  /// **'Încălzește năutul cu un praf de boia și sare la tigaie 3 minute.'**
  String get recipeStep_local_12_2;

  /// No description provided for @recipeStep_local_12_3.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează totul în bol: orez, năut, avocado, edamame, morcov, varză.'**
  String get recipeStep_local_12_3;

  /// No description provided for @recipeStep_local_12_4.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă sosul tahini deasupra și presară semințe de susan.'**
  String get recipeStep_local_12_4;

  /// No description provided for @recipeTitle_local_13.
  ///
  /// In ro, this message translates to:
  /// **'Pancakes Proteice'**
  String get recipeTitle_local_13;

  /// No description provided for @recipeCat_local_13.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_13;

  /// No description provided for @recipeIng_local_13_0.
  ///
  /// In ro, this message translates to:
  /// **'Banană coaptă'**
  String get recipeIng_local_13_0;

  /// No description provided for @recipeIngQty_local_13_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_13_0;

  /// No description provided for @recipeIng_local_13_1.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_13_1;

  /// No description provided for @recipeIngQty_local_13_1.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_13_1;

  /// No description provided for @recipeIng_local_13_2.
  ///
  /// In ro, this message translates to:
  /// **'Proteină whey vanilie'**
  String get recipeIng_local_13_2;

  /// No description provided for @recipeIngQty_local_13_2.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_13_2;

  /// No description provided for @recipeIng_local_13_3.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_13_3;

  /// No description provided for @recipeIngQty_local_13_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_13_3;

  /// No description provided for @recipeIng_local_13_4.
  ///
  /// In ro, this message translates to:
  /// **'Bicarbonat de sodiu'**
  String get recipeIng_local_13_4;

  /// No description provided for @recipeIngQty_local_13_4.
  ///
  /// In ro, this message translates to:
  /// **'un vârf'**
  String get recipeIngQty_local_13_4;

  /// No description provided for @recipeIng_local_13_5.
  ///
  /// In ro, this message translates to:
  /// **'Fructe de pădure'**
  String get recipeIng_local_13_5;

  /// No description provided for @recipeIngQty_local_13_5.
  ///
  /// In ro, this message translates to:
  /// **'pentru topping'**
  String get recipeIngQty_local_13_5;

  /// No description provided for @recipeIng_local_13_6.
  ///
  /// In ro, this message translates to:
  /// **'Sirop de arțar'**
  String get recipeIng_local_13_6;

  /// No description provided for @recipeIngQty_local_13_6.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_13_6;

  /// No description provided for @recipeStep_local_13_0.
  ///
  /// In ro, this message translates to:
  /// **'Blendează banana, ouăle, proteina, ovăzul și bicarbonatul până obții un aluat omogen.'**
  String get recipeStep_local_13_0;

  /// No description provided for @recipeStep_local_13_1.
  ///
  /// In ro, this message translates to:
  /// **'Încinge o tigaie antiadezivă la foc mediu-mic.'**
  String get recipeStep_local_13_1;

  /// No description provided for @recipeStep_local_13_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă câte 2 linguri de aluat pentru fiecare pancake.'**
  String get recipeStep_local_13_2;

  /// No description provided for @recipeStep_local_13_3.
  ///
  /// In ro, this message translates to:
  /// **'Gătește 2 minute pe o parte (până apar bule), apoi întoarce 1 minut.'**
  String get recipeStep_local_13_3;

  /// No description provided for @recipeStep_local_13_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește stivuiți cu fructe de pădure și un fir de sirop de arțar.'**
  String get recipeStep_local_13_4;

  /// No description provided for @recipeTitle_local_14.
  ///
  /// In ro, this message translates to:
  /// **'Wrap cu Pui'**
  String get recipeTitle_local_14;

  /// No description provided for @recipeCat_local_14.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_14;

  /// No description provided for @recipeIng_local_14_0.
  ///
  /// In ro, this message translates to:
  /// **'Tortilla integrală'**
  String get recipeIng_local_14_0;

  /// No description provided for @recipeIngQty_local_14_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mare'**
  String get recipeIngQty_local_14_0;

  /// No description provided for @recipeIng_local_14_1.
  ///
  /// In ro, this message translates to:
  /// **'Piept de pui gătit'**
  String get recipeIng_local_14_1;

  /// No description provided for @recipeIngQty_local_14_1.
  ///
  /// In ro, this message translates to:
  /// **'120 g'**
  String get recipeIngQty_local_14_1;

  /// No description provided for @recipeIng_local_14_2.
  ///
  /// In ro, this message translates to:
  /// **'Salată iceberg'**
  String get recipeIng_local_14_2;

  /// No description provided for @recipeIngQty_local_14_2.
  ///
  /// In ro, this message translates to:
  /// **'2 frunze'**
  String get recipeIngQty_local_14_2;

  /// No description provided for @recipeIng_local_14_3.
  ///
  /// In ro, this message translates to:
  /// **'Roșii'**
  String get recipeIng_local_14_3;

  /// No description provided for @recipeIngQty_local_14_3.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_14_3;

  /// No description provided for @recipeIng_local_14_4.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc'**
  String get recipeIng_local_14_4;

  /// No description provided for @recipeIngQty_local_14_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_14_4;

  /// No description provided for @recipeIng_local_14_5.
  ///
  /// In ro, this message translates to:
  /// **'Muștar Dijon'**
  String get recipeIng_local_14_5;

  /// No description provided for @recipeIngQty_local_14_5.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_14_5;

  /// No description provided for @recipeIng_local_14_6.
  ///
  /// In ro, this message translates to:
  /// **'Porumb boabe'**
  String get recipeIng_local_14_6;

  /// No description provided for @recipeIngQty_local_14_6.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_14_6;

  /// No description provided for @recipeStep_local_14_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă iaurtul cu muștarul pentru dressing.'**
  String get recipeStep_local_14_0;

  /// No description provided for @recipeStep_local_14_1.
  ///
  /// In ro, this message translates to:
  /// **'Întinde dressingul pe tortilla.'**
  String get recipeStep_local_14_1;

  /// No description provided for @recipeStep_local_14_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă salata ruptă, puiul tăiat fâșii, roșiile feliate și porumbul.'**
  String get recipeStep_local_14_2;

  /// No description provided for @recipeStep_local_14_3.
  ///
  /// In ro, this message translates to:
  /// **'Rulează strâns tortilla, pliind mai întâi capetele.'**
  String get recipeStep_local_14_3;

  /// No description provided for @recipeStep_local_14_4.
  ///
  /// In ro, this message translates to:
  /// **'Taie diagonal în jumătate și servește.'**
  String get recipeStep_local_14_4;

  /// No description provided for @recipeTitle_local_15.
  ///
  /// In ro, this message translates to:
  /// **'Bol cu Quinoa'**
  String get recipeTitle_local_15;

  /// No description provided for @recipeCat_local_15.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_15;

  /// No description provided for @recipeIng_local_15_0.
  ///
  /// In ro, this message translates to:
  /// **'Quinoa'**
  String get recipeIng_local_15_0;

  /// No description provided for @recipeIngQty_local_15_0.
  ///
  /// In ro, this message translates to:
  /// **'80 g (uscată)'**
  String get recipeIngQty_local_15_0;

  /// No description provided for @recipeIng_local_15_1.
  ///
  /// In ro, this message translates to:
  /// **'Cartof dulce'**
  String get recipeIng_local_15_1;

  /// No description provided for @recipeIngQty_local_15_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mediu'**
  String get recipeIngQty_local_15_1;

  /// No description provided for @recipeIng_local_15_2.
  ///
  /// In ro, this message translates to:
  /// **'Spanac proaspăt'**
  String get recipeIng_local_15_2;

  /// No description provided for @recipeIngQty_local_15_2.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_15_2;

  /// No description provided for @recipeIng_local_15_3.
  ///
  /// In ro, this message translates to:
  /// **'Năut conservă'**
  String get recipeIng_local_15_3;

  /// No description provided for @recipeIngQty_local_15_3.
  ///
  /// In ro, this message translates to:
  /// **'80 g'**
  String get recipeIngQty_local_15_3;

  /// No description provided for @recipeIng_local_15_4.
  ///
  /// In ro, this message translates to:
  /// **'Roșii uscate'**
  String get recipeIng_local_15_4;

  /// No description provided for @recipeIngQty_local_15_4.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_15_4;

  /// No description provided for @recipeIng_local_15_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_15_5;

  /// No description provided for @recipeIngQty_local_15_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_15_5;

  /// No description provided for @recipeIng_local_15_6.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_15_6;

  /// No description provided for @recipeIngQty_local_15_6.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_15_6;

  /// No description provided for @recipeIng_local_15_7.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de dovleac'**
  String get recipeIng_local_15_7;

  /// No description provided for @recipeIngQty_local_15_7.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_15_7;

  /// No description provided for @recipeStep_local_15_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe quinoa conform instrucțiunilor (de obicei 15 minute în apă dublu).'**
  String get recipeStep_local_15_0;

  /// No description provided for @recipeStep_local_15_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie cartoful dulce cuburi și coace-l la 200°C timp de 15 minute cu puțin ulei.'**
  String get recipeStep_local_15_1;

  /// No description provided for @recipeStep_local_15_2.
  ///
  /// In ro, this message translates to:
  /// **'Încălzește năutul la tigaie cu un praf de boia.'**
  String get recipeStep_local_15_2;

  /// No description provided for @recipeStep_local_15_3.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează în bol: quinoa, cartof dulce, spanac, năut, roșii uscate.'**
  String get recipeStep_local_15_3;

  /// No description provided for @recipeStep_local_15_4.
  ///
  /// In ro, this message translates to:
  /// **'Stropește cu ulei de măsline și zeamă de lămâie, presară semințe de dovleac.'**
  String get recipeStep_local_15_4;

  /// No description provided for @profileBmi.
  ///
  /// In ro, this message translates to:
  /// **'IMC'**
  String get profileBmi;

  /// No description provided for @profileBmiSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Indicele de Masă Corporală'**
  String get profileBmiSubtitle;

  /// No description provided for @profileBmiUnderweight.
  ///
  /// In ro, this message translates to:
  /// **'Subponderal'**
  String get profileBmiUnderweight;

  /// No description provided for @profileBmiNormal.
  ///
  /// In ro, this message translates to:
  /// **'Normal'**
  String get profileBmiNormal;

  /// No description provided for @profileBmiOverweight.
  ///
  /// In ro, this message translates to:
  /// **'Supraponderal'**
  String get profileBmiOverweight;

  /// No description provided for @profileBmiObese.
  ///
  /// In ro, this message translates to:
  /// **'Obez'**
  String get profileBmiObese;

  /// No description provided for @homeLongevityScore.
  ///
  /// In ro, this message translates to:
  /// **'Scorul de Longevitate'**
  String get homeLongevityScore;

  /// No description provided for @homeBiologicalAge.
  ///
  /// In ro, this message translates to:
  /// **'Corpul tău are {age} ani'**
  String homeBiologicalAge(int age);

  /// No description provided for @homeLongevityMotivationHigh.
  ///
  /// In ro, this message translates to:
  /// **'Excelent! Continuă așa!'**
  String get homeLongevityMotivationHigh;

  /// No description provided for @homeLongevityMotivationMedium.
  ///
  /// In ro, this message translates to:
  /// **'Progres bun, continuă!'**
  String get homeLongevityMotivationMedium;

  /// No description provided for @homeLongevityMotivationLow.
  ///
  /// In ro, this message translates to:
  /// **'Fiecare pas contează!'**
  String get homeLongevityMotivationLow;

  /// No description provided for @homeLongevityYearsAdded.
  ///
  /// In ro, this message translates to:
  /// **'Îți adaugi {years} ani la viață'**
  String homeLongevityYearsAdded(int years);

  /// No description provided for @homeStreakDays.
  ///
  /// In ro, this message translates to:
  /// **'{count} zile'**
  String homeStreakDays(int count);

  /// No description provided for @profileBadge200Meals.
  ///
  /// In ro, this message translates to:
  /// **'200 de mese'**
  String get profileBadge200Meals;

  /// No description provided for @profileBadge365Days.
  ///
  /// In ro, this message translates to:
  /// **'365 de zile'**
  String get profileBadge365Days;

  /// No description provided for @profileBadgeHealthyBmi.
  ///
  /// In ro, this message translates to:
  /// **'IMC sănătos'**
  String get profileBadgeHealthyBmi;

  /// No description provided for @wellnessAiGuidance.
  ///
  /// In ro, this message translates to:
  /// **'Ghid personalizat'**
  String get wellnessAiGuidance;

  /// No description provided for @aiGuidanceLowCalories.
  ///
  /// In ro, this message translates to:
  /// **'Nu ai mâncat suficient azi. Nu uita să-ți alimentezi corpul!'**
  String get aiGuidanceLowCalories;

  /// No description provided for @aiGuidanceHighCalories.
  ///
  /// In ro, this message translates to:
  /// **'Ai depășit puțin targetul. Mâine e o zi nouă!'**
  String get aiGuidanceHighCalories;

  /// No description provided for @aiGuidanceGoodCalories.
  ///
  /// In ro, this message translates to:
  /// **'Excelent! Ești pe drumul cel bun cu caloriile azi.'**
  String get aiGuidanceGoodCalories;

  /// No description provided for @aiGuidanceStreak.
  ///
  /// In ro, this message translates to:
  /// **'{count} zile consecutive! Obiceiurile tale construiesc longevitate.'**
  String aiGuidanceStreak(int count);

  /// No description provided for @aiGuidanceExerciseDone.
  ///
  /// In ro, this message translates to:
  /// **'Toate exercițiile completate! Scorul tău de longevitate crește.'**
  String get aiGuidanceExerciseDone;

  /// No description provided for @aiGuidanceExerciseReminder.
  ///
  /// In ro, this message translates to:
  /// **'Mai ai exerciții de făcut azi. Fiecare mișcare contează!'**
  String get aiGuidanceExerciseReminder;

  /// No description provided for @aiGuidanceHydration.
  ///
  /// In ro, this message translates to:
  /// **'Nu uita de apă! Hidratarea este cheia energiei.'**
  String get aiGuidanceHydration;

  /// No description provided for @aiGuidanceWalk.
  ///
  /// In ro, this message translates to:
  /// **'O plimbare de 15 min după masă reduce glicemia cu 30%.'**
  String get aiGuidanceWalk;

  /// No description provided for @authEmailLabel.
  ///
  /// In ro, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authPasswordLabel.
  ///
  /// In ro, this message translates to:
  /// **'Parolă'**
  String get authPasswordLabel;

  /// No description provided for @languageSelectionSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Poți schimba mai târziu din setări'**
  String get languageSelectionSubtitle;

  /// No description provided for @offlineBanner.
  ///
  /// In ro, this message translates to:
  /// **'Fără conexiune la internet'**
  String get offlineBanner;

  /// No description provided for @onboardingDietaryTitle.
  ///
  /// In ro, this message translates to:
  /// **'Preferințe alimentare?'**
  String get onboardingDietaryTitle;

  /// No description provided for @onboardingDietarySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Vom personaliza rețetele și sfaturile pentru tine'**
  String get onboardingDietarySubtitle;

  /// No description provided for @onboardingDietaryNone.
  ///
  /// In ro, this message translates to:
  /// **'Fără restricții'**
  String get onboardingDietaryNone;

  /// No description provided for @onboardingDietaryVegetarian.
  ///
  /// In ro, this message translates to:
  /// **'Vegetarian'**
  String get onboardingDietaryVegetarian;

  /// No description provided for @onboardingDietaryVegan.
  ///
  /// In ro, this message translates to:
  /// **'Vegan'**
  String get onboardingDietaryVegan;

  /// No description provided for @onboardingDietaryPescatarian.
  ///
  /// In ro, this message translates to:
  /// **'Pescatarian'**
  String get onboardingDietaryPescatarian;

  /// No description provided for @onboardingDietaryKeto.
  ///
  /// In ro, this message translates to:
  /// **'Keto'**
  String get onboardingDietaryKeto;

  /// No description provided for @onboardingDietaryPaleo.
  ///
  /// In ro, this message translates to:
  /// **'Paleo'**
  String get onboardingDietaryPaleo;

  /// No description provided for @onboardingWaterTitle.
  ///
  /// In ro, this message translates to:
  /// **'Obiectiv zilnic de apă'**
  String get onboardingWaterTitle;

  /// No description provided for @onboardingWaterSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Câte pahare de apă pe zi?'**
  String get onboardingWaterSubtitle;

  /// No description provided for @onboardingWaterGlasses.
  ///
  /// In ro, this message translates to:
  /// **'{count} pahare'**
  String onboardingWaterGlasses(int count);

  /// No description provided for @onboardingMealsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mese pe zi'**
  String get onboardingMealsTitle;

  /// No description provided for @onboardingMealsSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Câte mese mănânci de obicei?'**
  String get onboardingMealsSubtitle;

  /// No description provided for @onboardingMealsCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} mese'**
  String onboardingMealsCount(int count);

  /// No description provided for @onboardingNotifTitle.
  ///
  /// In ro, this message translates to:
  /// **'Rămâi pe drumul cel bun'**
  String get onboardingNotifTitle;

  /// No description provided for @onboardingNotifSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Primește remindere blânde pentru mese, apă și exerciții'**
  String get onboardingNotifSubtitle;

  /// No description provided for @onboardingNotifEnable.
  ///
  /// In ro, this message translates to:
  /// **'Activează notificările'**
  String get onboardingNotifEnable;

  /// No description provided for @onboardingNotifSkip.
  ///
  /// In ro, this message translates to:
  /// **'Poate mai târziu'**
  String get onboardingNotifSkip;

  /// No description provided for @recipeTitle_local_16.
  ///
  /// In ro, this message translates to:
  /// **'Sarmale'**
  String get recipeTitle_local_16;

  /// No description provided for @recipeCat_local_16.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_16;

  /// No description provided for @recipeIng_local_16_0.
  ///
  /// In ro, this message translates to:
  /// **'Varză murată'**
  String get recipeIng_local_16_0;

  /// No description provided for @recipeIngQty_local_16_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_16_0;

  /// No description provided for @recipeIng_local_16_1.
  ///
  /// In ro, this message translates to:
  /// **'Carne tocată amestec'**
  String get recipeIng_local_16_1;

  /// No description provided for @recipeIngQty_local_16_1.
  ///
  /// In ro, this message translates to:
  /// **'400 g'**
  String get recipeIngQty_local_16_1;

  /// No description provided for @recipeIng_local_16_2.
  ///
  /// In ro, this message translates to:
  /// **'Orez'**
  String get recipeIng_local_16_2;

  /// No description provided for @recipeIngQty_local_16_2.
  ///
  /// In ro, this message translates to:
  /// **'80 g'**
  String get recipeIngQty_local_16_2;

  /// No description provided for @recipeIng_local_16_3.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_16_3;

  /// No description provided for @recipeIngQty_local_16_3.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_16_3;

  /// No description provided for @recipeIng_local_16_4.
  ///
  /// In ro, this message translates to:
  /// **'Bulion de roșii'**
  String get recipeIng_local_16_4;

  /// No description provided for @recipeIngQty_local_16_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_16_4;

  /// No description provided for @recipeIng_local_16_5.
  ///
  /// In ro, this message translates to:
  /// **'Cimbru uscat'**
  String get recipeIng_local_16_5;

  /// No description provided for @recipeIngQty_local_16_5.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_16_5;

  /// No description provided for @recipeIng_local_16_6.
  ///
  /// In ro, this message translates to:
  /// **'Smântână'**
  String get recipeIng_local_16_6;

  /// No description provided for @recipeIngQty_local_16_6.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_16_6;

  /// No description provided for @recipeStep_local_16_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă carnea tocată cu orezul fiert parțial, ceapa tocată, cimbru, sare și piper.'**
  String get recipeStep_local_16_0;

  /// No description provided for @recipeStep_local_16_1.
  ///
  /// In ro, this message translates to:
  /// **'Desparte frunzele de varză murată și pune câte o lingură de compoziție în fiecare.'**
  String get recipeStep_local_16_1;

  /// No description provided for @recipeStep_local_16_2.
  ///
  /// In ro, this message translates to:
  /// **'Rulează fiecare frunză și aranjează sarmalele în straturi într-o oală, adăugând bulion amestecat cu apă.'**
  String get recipeStep_local_16_2;

  /// No description provided for @recipeStep_local_16_3.
  ///
  /// In ro, this message translates to:
  /// **'Acoperă și gătește la foc mic 2 ore, verificând nivelul lichidului periodic.'**
  String get recipeStep_local_16_3;

  /// No description provided for @recipeStep_local_16_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește fierbinți cu smântână deasupra.'**
  String get recipeStep_local_16_4;

  /// No description provided for @recipeTitle_local_17.
  ///
  /// In ro, this message translates to:
  /// **'Ciorbă de Burtă'**
  String get recipeTitle_local_17;

  /// No description provided for @recipeCat_local_17.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_17;

  /// No description provided for @recipeIng_local_17_0.
  ///
  /// In ro, this message translates to:
  /// **'Burtă de vită'**
  String get recipeIng_local_17_0;

  /// No description provided for @recipeIngQty_local_17_0.
  ///
  /// In ro, this message translates to:
  /// **'500 g'**
  String get recipeIngQty_local_17_0;

  /// No description provided for @recipeIng_local_17_1.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_17_1;

  /// No description provided for @recipeIngQty_local_17_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_17_1;

  /// No description provided for @recipeIng_local_17_2.
  ///
  /// In ro, this message translates to:
  /// **'Morcov'**
  String get recipeIng_local_17_2;

  /// No description provided for @recipeIngQty_local_17_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_17_2;

  /// No description provided for @recipeIng_local_17_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_17_3;

  /// No description provided for @recipeIngQty_local_17_3.
  ///
  /// In ro, this message translates to:
  /// **'4 căței'**
  String get recipeIngQty_local_17_3;

  /// No description provided for @recipeIng_local_17_4.
  ///
  /// In ro, this message translates to:
  /// **'Smântână'**
  String get recipeIng_local_17_4;

  /// No description provided for @recipeIngQty_local_17_4.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_17_4;

  /// No description provided for @recipeIng_local_17_5.
  ///
  /// In ro, this message translates to:
  /// **'Gălbenușuri de ou'**
  String get recipeIng_local_17_5;

  /// No description provided for @recipeIngQty_local_17_5.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_17_5;

  /// No description provided for @recipeIng_local_17_6.
  ///
  /// In ro, this message translates to:
  /// **'Oțet'**
  String get recipeIng_local_17_6;

  /// No description provided for @recipeIngQty_local_17_6.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_17_6;

  /// No description provided for @recipeIng_local_17_7.
  ///
  /// In ro, this message translates to:
  /// **'Ardei iute'**
  String get recipeIng_local_17_7;

  /// No description provided for @recipeIngQty_local_17_7.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_17_7;

  /// No description provided for @recipeStep_local_17_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe burta curățată în apă cu sare 2-3 ore până se înmoaie.'**
  String get recipeStep_local_17_0;

  /// No description provided for @recipeStep_local_17_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie burta fiartă în fâșii subțiri.'**
  String get recipeStep_local_17_1;

  /// No description provided for @recipeStep_local_17_2.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa tăiată și morcovul ras, adaugă-le în zeama de burtă.'**
  String get recipeStep_local_17_2;

  /// No description provided for @recipeStep_local_17_3.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe 15 minute, apoi adaugă fâșiile de burtă.'**
  String get recipeStep_local_17_3;

  /// No description provided for @recipeStep_local_17_4.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă gălbenușurile cu smântâna și oțetul, temperează cu zeamă fierbinte, apoi toarnă în ciorbă.'**
  String get recipeStep_local_17_4;

  /// No description provided for @recipeStep_local_17_5.
  ///
  /// In ro, this message translates to:
  /// **'Servește fierbinte cu ardei iute și oțet suplimentar.'**
  String get recipeStep_local_17_5;

  /// No description provided for @recipeTitle_local_18.
  ///
  /// In ro, this message translates to:
  /// **'Ardei Umpluți'**
  String get recipeTitle_local_18;

  /// No description provided for @recipeCat_local_18.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_18;

  /// No description provided for @recipeIng_local_18_0.
  ///
  /// In ro, this message translates to:
  /// **'Ardei grași'**
  String get recipeIng_local_18_0;

  /// No description provided for @recipeIngQty_local_18_0.
  ///
  /// In ro, this message translates to:
  /// **'4 buc'**
  String get recipeIngQty_local_18_0;

  /// No description provided for @recipeIng_local_18_1.
  ///
  /// In ro, this message translates to:
  /// **'Carne tocată porc și vită'**
  String get recipeIng_local_18_1;

  /// No description provided for @recipeIngQty_local_18_1.
  ///
  /// In ro, this message translates to:
  /// **'300 g'**
  String get recipeIngQty_local_18_1;

  /// No description provided for @recipeIng_local_18_2.
  ///
  /// In ro, this message translates to:
  /// **'Orez'**
  String get recipeIng_local_18_2;

  /// No description provided for @recipeIngQty_local_18_2.
  ///
  /// In ro, this message translates to:
  /// **'60 g'**
  String get recipeIngQty_local_18_2;

  /// No description provided for @recipeIng_local_18_3.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_18_3;

  /// No description provided for @recipeIngQty_local_18_3.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_18_3;

  /// No description provided for @recipeIng_local_18_4.
  ///
  /// In ro, this message translates to:
  /// **'Roșii conservă'**
  String get recipeIng_local_18_4;

  /// No description provided for @recipeIngQty_local_18_4.
  ///
  /// In ro, this message translates to:
  /// **'400 g'**
  String get recipeIngQty_local_18_4;

  /// No description provided for @recipeIng_local_18_5.
  ///
  /// In ro, this message translates to:
  /// **'Smântână'**
  String get recipeIng_local_18_5;

  /// No description provided for @recipeIngQty_local_18_5.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_18_5;

  /// No description provided for @recipeIng_local_18_6.
  ///
  /// In ro, this message translates to:
  /// **'Pătrunjel proaspăt'**
  String get recipeIng_local_18_6;

  /// No description provided for @recipeIngQty_local_18_6.
  ///
  /// In ro, this message translates to:
  /// **'un mănunchi'**
  String get recipeIngQty_local_18_6;

  /// No description provided for @recipeStep_local_18_0.
  ///
  /// In ro, this message translates to:
  /// **'Golește ardeii de semințe și membrane.'**
  String get recipeStep_local_18_0;

  /// No description provided for @recipeStep_local_18_1.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă carnea tocată cu orezul fiert, ceapa tăiată, pătrunjelul tocat, sare și piper.'**
  String get recipeStep_local_18_1;

  /// No description provided for @recipeStep_local_18_2.
  ///
  /// In ro, this message translates to:
  /// **'Umple fiecare ardei cu compoziția și aranjează-i în picioare într-o oală.'**
  String get recipeStep_local_18_2;

  /// No description provided for @recipeStep_local_18_3.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă roșiile conservă peste ardei, adaugă apă la jumătate și fierbe la foc mic 45 minute.'**
  String get recipeStep_local_18_3;

  /// No description provided for @recipeStep_local_18_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește cu smântână deasupra.'**
  String get recipeStep_local_18_4;

  /// No description provided for @recipeTitle_local_19.
  ///
  /// In ro, this message translates to:
  /// **'Energy Balls'**
  String get recipeTitle_local_19;

  /// No description provided for @recipeCat_local_19.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get recipeCat_local_19;

  /// No description provided for @recipeIng_local_19_0.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_19_0;

  /// No description provided for @recipeIngQty_local_19_0.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_19_0;

  /// No description provided for @recipeIng_local_19_1.
  ///
  /// In ro, this message translates to:
  /// **'Unt de arahide'**
  String get recipeIng_local_19_1;

  /// No description provided for @recipeIngQty_local_19_1.
  ///
  /// In ro, this message translates to:
  /// **'60 g'**
  String get recipeIngQty_local_19_1;

  /// No description provided for @recipeIng_local_19_2.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_19_2;

  /// No description provided for @recipeIngQty_local_19_2.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_19_2;

  /// No description provided for @recipeIng_local_19_3.
  ///
  /// In ro, this message translates to:
  /// **'Ciocolată neagră chipsuri'**
  String get recipeIng_local_19_3;

  /// No description provided for @recipeIngQty_local_19_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_19_3;

  /// No description provided for @recipeIng_local_19_4.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de chia'**
  String get recipeIng_local_19_4;

  /// No description provided for @recipeIngQty_local_19_4.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_19_4;

  /// No description provided for @recipeIng_local_19_5.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de cocos'**
  String get recipeIng_local_19_5;

  /// No description provided for @recipeIngQty_local_19_5.
  ///
  /// In ro, this message translates to:
  /// **'pentru tăvălit'**
  String get recipeIngQty_local_19_5;

  /// No description provided for @recipeStep_local_19_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă ovăzul, untul de arahide, mierea, ciocolata și semințele de chia într-un bol.'**
  String get recipeStep_local_19_0;

  /// No description provided for @recipeStep_local_19_1.
  ///
  /// In ro, this message translates to:
  /// **'Pune amestecul la frigider 15 minute până se întărește.'**
  String get recipeStep_local_19_1;

  /// No description provided for @recipeStep_local_19_2.
  ///
  /// In ro, this message translates to:
  /// **'Formează biluțe cu mâinile umede.'**
  String get recipeStep_local_19_2;

  /// No description provided for @recipeStep_local_19_3.
  ///
  /// In ro, this message translates to:
  /// **'Tăvălește fiecare bilă în fulgi de cocos și pune la frigider minim 30 minute.'**
  String get recipeStep_local_19_3;

  /// No description provided for @recipeTitle_local_20.
  ///
  /// In ro, this message translates to:
  /// **'Bol Somon Teriyaki'**
  String get recipeTitle_local_20;

  /// No description provided for @recipeCat_local_20.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_20;

  /// No description provided for @recipeIng_local_20_0.
  ///
  /// In ro, this message translates to:
  /// **'File de somon'**
  String get recipeIng_local_20_0;

  /// No description provided for @recipeIngQty_local_20_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_20_0;

  /// No description provided for @recipeIng_local_20_1.
  ///
  /// In ro, this message translates to:
  /// **'Sos de soia'**
  String get recipeIng_local_20_1;

  /// No description provided for @recipeIngQty_local_20_1.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_20_1;

  /// No description provided for @recipeIng_local_20_2.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_20_2;

  /// No description provided for @recipeIngQty_local_20_2.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_20_2;

  /// No description provided for @recipeIng_local_20_3.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de susan'**
  String get recipeIng_local_20_3;

  /// No description provided for @recipeIngQty_local_20_3.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_20_3;

  /// No description provided for @recipeIng_local_20_4.
  ///
  /// In ro, this message translates to:
  /// **'Broccoli la abur'**
  String get recipeIng_local_20_4;

  /// No description provided for @recipeIngQty_local_20_4.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_20_4;

  /// No description provided for @recipeIng_local_20_5.
  ///
  /// In ro, this message translates to:
  /// **'Orez jasmine'**
  String get recipeIng_local_20_5;

  /// No description provided for @recipeIngQty_local_20_5.
  ///
  /// In ro, this message translates to:
  /// **'100 g uscat'**
  String get recipeIngQty_local_20_5;

  /// No description provided for @recipeIng_local_20_6.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de susan'**
  String get recipeIng_local_20_6;

  /// No description provided for @recipeIngQty_local_20_6.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_20_6;

  /// No description provided for @recipeStep_local_20_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă sosul de soia, mierea și uleiul de susan pentru glazura teriyaki.'**
  String get recipeStep_local_20_0;

  /// No description provided for @recipeStep_local_20_1.
  ///
  /// In ro, this message translates to:
  /// **'Marinează somonul în jumătate din glazură 10 minute.'**
  String get recipeStep_local_20_1;

  /// No description provided for @recipeStep_local_20_2.
  ///
  /// In ro, this message translates to:
  /// **'Gătește orezul conform instrucțiunilor, aburește broccoli.'**
  String get recipeStep_local_20_2;

  /// No description provided for @recipeStep_local_20_3.
  ///
  /// In ro, this message translates to:
  /// **'Prăjește somonul la tigaie 3-4 minute pe fiecare parte, ungând cu restul glazurii.'**
  String get recipeStep_local_20_3;

  /// No description provided for @recipeStep_local_20_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește în bol cu orez și broccoli, presărat cu semințe de susan.'**
  String get recipeStep_local_20_4;

  /// No description provided for @recipeTitle_local_21.
  ///
  /// In ro, this message translates to:
  /// **'Gazpacho'**
  String get recipeTitle_local_21;

  /// No description provided for @recipeCat_local_21.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_21;

  /// No description provided for @recipeIng_local_21_0.
  ///
  /// In ro, this message translates to:
  /// **'Roșii coapte'**
  String get recipeIng_local_21_0;

  /// No description provided for @recipeIngQty_local_21_0.
  ///
  /// In ro, this message translates to:
  /// **'500 g'**
  String get recipeIngQty_local_21_0;

  /// No description provided for @recipeIng_local_21_1.
  ///
  /// In ro, this message translates to:
  /// **'Castravete'**
  String get recipeIng_local_21_1;

  /// No description provided for @recipeIngQty_local_21_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_21_1;

  /// No description provided for @recipeIng_local_21_2.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras roșu'**
  String get recipeIng_local_21_2;

  /// No description provided for @recipeIngQty_local_21_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_21_2;

  /// No description provided for @recipeIng_local_21_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_21_3;

  /// No description provided for @recipeIngQty_local_21_3.
  ///
  /// In ro, this message translates to:
  /// **'1 cățel'**
  String get recipeIngQty_local_21_3;

  /// No description provided for @recipeIng_local_21_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_21_4;

  /// No description provided for @recipeIngQty_local_21_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_21_4;

  /// No description provided for @recipeIng_local_21_5.
  ///
  /// In ro, this message translates to:
  /// **'Oțet de sherry'**
  String get recipeIng_local_21_5;

  /// No description provided for @recipeIngQty_local_21_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_21_5;

  /// No description provided for @recipeStep_local_21_0.
  ///
  /// In ro, this message translates to:
  /// **'Taie grosier roșiile, castravetele și ardeiul.'**
  String get recipeStep_local_21_0;

  /// No description provided for @recipeStep_local_21_1.
  ///
  /// In ro, this message translates to:
  /// **'Blendează toate legumele cu usturoiul, uleiul de măsline și oțetul până obții o cremă fină.'**
  String get recipeStep_local_21_1;

  /// No description provided for @recipeStep_local_21_2.
  ///
  /// In ro, this message translates to:
  /// **'Asezonează cu sare și piper, pune la frigider minim 1 oră.'**
  String get recipeStep_local_21_2;

  /// No description provided for @recipeStep_local_21_3.
  ///
  /// In ro, this message translates to:
  /// **'Servește rece cu un fir de ulei de măsline și cubulețe de castravete deasupra.'**
  String get recipeStep_local_21_3;

  /// No description provided for @recipeTitle_local_22.
  ///
  /// In ro, this message translates to:
  /// **'Stir-Fry cu Curcan'**
  String get recipeTitle_local_22;

  /// No description provided for @recipeCat_local_22.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_22;

  /// No description provided for @recipeIng_local_22_0.
  ///
  /// In ro, this message translates to:
  /// **'Piept de curcan'**
  String get recipeIng_local_22_0;

  /// No description provided for @recipeIngQty_local_22_0.
  ///
  /// In ro, this message translates to:
  /// **'250 g'**
  String get recipeIngQty_local_22_0;

  /// No description provided for @recipeIng_local_22_1.
  ///
  /// In ro, this message translates to:
  /// **'Ardei grași amestecați'**
  String get recipeIng_local_22_1;

  /// No description provided for @recipeIngQty_local_22_1.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_22_1;

  /// No description provided for @recipeIng_local_22_2.
  ///
  /// In ro, this message translates to:
  /// **'Broccoli'**
  String get recipeIng_local_22_2;

  /// No description provided for @recipeIngQty_local_22_2.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_22_2;

  /// No description provided for @recipeIng_local_22_3.
  ///
  /// In ro, this message translates to:
  /// **'Sos de soia'**
  String get recipeIng_local_22_3;

  /// No description provided for @recipeIngQty_local_22_3.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_22_3;

  /// No description provided for @recipeIng_local_22_4.
  ///
  /// In ro, this message translates to:
  /// **'Ghimbir'**
  String get recipeIng_local_22_4;

  /// No description provided for @recipeIngQty_local_22_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță ras'**
  String get recipeIngQty_local_22_4;

  /// No description provided for @recipeIng_local_22_5.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_22_5;

  /// No description provided for @recipeIngQty_local_22_5.
  ///
  /// In ro, this message translates to:
  /// **'2 căței'**
  String get recipeIngQty_local_22_5;

  /// No description provided for @recipeIng_local_22_6.
  ///
  /// In ro, this message translates to:
  /// **'Orez brun'**
  String get recipeIng_local_22_6;

  /// No description provided for @recipeIngQty_local_22_6.
  ///
  /// In ro, this message translates to:
  /// **'100 g uscat'**
  String get recipeIngQty_local_22_6;

  /// No description provided for @recipeStep_local_22_0.
  ///
  /// In ro, this message translates to:
  /// **'Gătește orezul brun conform instrucțiunilor.'**
  String get recipeStep_local_22_0;

  /// No description provided for @recipeStep_local_22_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie curcanul în fâșii, prăjește într-un wok fierbinte 3-4 minute.'**
  String get recipeStep_local_22_1;

  /// No description provided for @recipeStep_local_22_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă ardeii feliați, broccoli, usturoiul tocat și ghimbirul ras, gătește 4 minute.'**
  String get recipeStep_local_22_2;

  /// No description provided for @recipeStep_local_22_3.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă sosul de soia și amestecă bine.'**
  String get recipeStep_local_22_3;

  /// No description provided for @recipeStep_local_22_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește stir-fry-ul peste orezul brun.'**
  String get recipeStep_local_22_4;

  /// No description provided for @recipeTitle_local_23.
  ///
  /// In ro, this message translates to:
  /// **'Omletă din Albușuri'**
  String get recipeTitle_local_23;

  /// No description provided for @recipeCat_local_23.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_23;

  /// No description provided for @recipeIng_local_23_0.
  ///
  /// In ro, this message translates to:
  /// **'Albușuri de ou'**
  String get recipeIng_local_23_0;

  /// No description provided for @recipeIngQty_local_23_0.
  ///
  /// In ro, this message translates to:
  /// **'5 buc'**
  String get recipeIngQty_local_23_0;

  /// No description provided for @recipeIng_local_23_1.
  ///
  /// In ro, this message translates to:
  /// **'Spanac proaspăt'**
  String get recipeIng_local_23_1;

  /// No description provided for @recipeIngQty_local_23_1.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_23_1;

  /// No description provided for @recipeIng_local_23_2.
  ///
  /// In ro, this message translates to:
  /// **'Ciuperci'**
  String get recipeIng_local_23_2;

  /// No description provided for @recipeIngQty_local_23_2.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_23_2;

  /// No description provided for @recipeIng_local_23_3.
  ///
  /// In ro, this message translates to:
  /// **'Brânză light'**
  String get recipeIng_local_23_3;

  /// No description provided for @recipeIngQty_local_23_3.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_23_3;

  /// No description provided for @recipeIng_local_23_4.
  ///
  /// In ro, this message translates to:
  /// **'Roșii cherry'**
  String get recipeIng_local_23_4;

  /// No description provided for @recipeIngQty_local_23_4.
  ///
  /// In ro, this message translates to:
  /// **'4 buc'**
  String get recipeIngQty_local_23_4;

  /// No description provided for @recipeIng_local_23_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_23_5;

  /// No description provided for @recipeIngQty_local_23_5.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_23_5;

  /// No description provided for @recipeStep_local_23_0.
  ///
  /// In ro, this message translates to:
  /// **'Bate albușurile cu sare și piper până sunt ușor spumoase.'**
  String get recipeStep_local_23_0;

  /// No description provided for @recipeStep_local_23_1.
  ///
  /// In ro, this message translates to:
  /// **'Călește ciupercile feliate și spanacul într-o tigaie antiadezivă 2 minute.'**
  String get recipeStep_local_23_1;

  /// No description provided for @recipeStep_local_23_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă albușurile și gătește la foc mic până se prind aproape complet.'**
  String get recipeStep_local_23_2;

  /// No description provided for @recipeStep_local_23_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă roșiile tăiate și brânza, pliază și servește imediat.'**
  String get recipeStep_local_23_3;

  /// No description provided for @recipeTitle_local_24.
  ///
  /// In ro, this message translates to:
  /// **'Cotlete de Miel cu Ierburi'**
  String get recipeTitle_local_24;

  /// No description provided for @recipeCat_local_24.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_24;

  /// No description provided for @recipeIng_local_24_0.
  ///
  /// In ro, this message translates to:
  /// **'Cotlete de miel'**
  String get recipeIng_local_24_0;

  /// No description provided for @recipeIngQty_local_24_0.
  ///
  /// In ro, this message translates to:
  /// **'4 buc'**
  String get recipeIngQty_local_24_0;

  /// No description provided for @recipeIng_local_24_1.
  ///
  /// In ro, this message translates to:
  /// **'Rozmarin proaspăt'**
  String get recipeIng_local_24_1;

  /// No description provided for @recipeIngQty_local_24_1.
  ///
  /// In ro, this message translates to:
  /// **'2 crenguțe'**
  String get recipeIngQty_local_24_1;

  /// No description provided for @recipeIng_local_24_2.
  ///
  /// In ro, this message translates to:
  /// **'Cimbru proaspăt'**
  String get recipeIng_local_24_2;

  /// No description provided for @recipeIngQty_local_24_2.
  ///
  /// In ro, this message translates to:
  /// **'2 crenguțe'**
  String get recipeIngQty_local_24_2;

  /// No description provided for @recipeIng_local_24_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_24_3;

  /// No description provided for @recipeIngQty_local_24_3.
  ///
  /// In ro, this message translates to:
  /// **'3 căței'**
  String get recipeIngQty_local_24_3;

  /// No description provided for @recipeIng_local_24_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_24_4;

  /// No description provided for @recipeIngQty_local_24_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_24_4;

  /// No description provided for @recipeIng_local_24_5.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_24_5;

  /// No description provided for @recipeIngQty_local_24_5.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_24_5;

  /// No description provided for @recipeIng_local_24_6.
  ///
  /// In ro, this message translates to:
  /// **'Cartof dulce'**
  String get recipeIng_local_24_6;

  /// No description provided for @recipeIngQty_local_24_6.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mediu'**
  String get recipeIngQty_local_24_6;

  /// No description provided for @recipeIng_local_24_7.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_24_7;

  /// No description provided for @recipeIngQty_local_24_7.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_24_7;

  /// No description provided for @recipeStep_local_24_0.
  ///
  /// In ro, this message translates to:
  /// **'Freacă cotletele cu ulei de măsline, usturoi tocat, rozmarin și cimbru tocate, sare și piper.'**
  String get recipeStep_local_24_0;

  /// No description provided for @recipeStep_local_24_1.
  ///
  /// In ro, this message translates to:
  /// **'Lasă la marinat la temperatura camerei 20 minute.'**
  String get recipeStep_local_24_1;

  /// No description provided for @recipeStep_local_24_2.
  ///
  /// In ro, this message translates to:
  /// **'Între timp, taie cartoful dulce cuburi și coace la 200°C 20 minute.'**
  String get recipeStep_local_24_2;

  /// No description provided for @recipeStep_local_24_3.
  ///
  /// In ro, this message translates to:
  /// **'Încinge o tigaie din fontă la foc mare. Prăjește cotletele 3 minute pe parte pentru medium-rare.'**
  String get recipeStep_local_24_3;

  /// No description provided for @recipeStep_local_24_4.
  ///
  /// In ro, this message translates to:
  /// **'Lasă carnea să se odihnească 5 minute înainte de servire.'**
  String get recipeStep_local_24_4;

  /// No description provided for @recipeStep_local_24_5.
  ///
  /// In ro, this message translates to:
  /// **'Servește cu cartoful dulce copt și o stoarcere de lămâie.'**
  String get recipeStep_local_24_5;

  /// No description provided for @recipeTitle_local_25.
  ///
  /// In ro, this message translates to:
  /// **'Smoothie Banane cu Ovăz'**
  String get recipeTitle_local_25;

  /// No description provided for @recipeCat_local_25.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_25;

  /// No description provided for @recipeIng_local_25_0.
  ///
  /// In ro, this message translates to:
  /// **'Banană coaptă'**
  String get recipeIng_local_25_0;

  /// No description provided for @recipeIngQty_local_25_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_25_0;

  /// No description provided for @recipeIng_local_25_1.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_25_1;

  /// No description provided for @recipeIngQty_local_25_1.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_25_1;

  /// No description provided for @recipeIng_local_25_2.
  ///
  /// In ro, this message translates to:
  /// **'Lapte'**
  String get recipeIng_local_25_2;

  /// No description provided for @recipeIngQty_local_25_2.
  ///
  /// In ro, this message translates to:
  /// **'200 ml'**
  String get recipeIngQty_local_25_2;

  /// No description provided for @recipeIng_local_25_3.
  ///
  /// In ro, this message translates to:
  /// **'Scorțișoară'**
  String get recipeIng_local_25_3;

  /// No description provided for @recipeIngQty_local_25_3.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_25_3;

  /// No description provided for @recipeIng_local_25_4.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_25_4;

  /// No description provided for @recipeIngQty_local_25_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_25_4;

  /// No description provided for @recipeIng_local_25_5.
  ///
  /// In ro, this message translates to:
  /// **'Cuburi de gheață'**
  String get recipeIng_local_25_5;

  /// No description provided for @recipeIngQty_local_25_5.
  ///
  /// In ro, this message translates to:
  /// **'4 buc'**
  String get recipeIngQty_local_25_5;

  /// No description provided for @recipeStep_local_25_0.
  ///
  /// In ro, this message translates to:
  /// **'Pune banana, ovăzul, laptele, scorțișoara și mierea în blender.'**
  String get recipeStep_local_25_0;

  /// No description provided for @recipeStep_local_25_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă cuburile de gheață și blendează la viteză mare 45 secunde până e cremos.'**
  String get recipeStep_local_25_1;

  /// No description provided for @recipeStep_local_25_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă într-un pahar înalt.'**
  String get recipeStep_local_25_2;

  /// No description provided for @recipeStep_local_25_3.
  ///
  /// In ro, this message translates to:
  /// **'Presară un praf de scorțișoară deasupra și servește imediat.'**
  String get recipeStep_local_25_3;

  /// No description provided for @recipeTitle_local_26.
  ///
  /// In ro, this message translates to:
  /// **'Musaca'**
  String get recipeTitle_local_26;

  /// No description provided for @recipeCat_local_26.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_26;

  /// No description provided for @recipeIng_local_26_0.
  ///
  /// In ro, this message translates to:
  /// **'Cartofi'**
  String get recipeIng_local_26_0;

  /// No description provided for @recipeIngQty_local_26_0.
  ///
  /// In ro, this message translates to:
  /// **'500 g'**
  String get recipeIngQty_local_26_0;

  /// No description provided for @recipeIng_local_26_1.
  ///
  /// In ro, this message translates to:
  /// **'Carne tocată de vită'**
  String get recipeIng_local_26_1;

  /// No description provided for @recipeIngQty_local_26_1.
  ///
  /// In ro, this message translates to:
  /// **'300 g'**
  String get recipeIngQty_local_26_1;

  /// No description provided for @recipeIng_local_26_2.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_26_2;

  /// No description provided for @recipeIngQty_local_26_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_26_2;

  /// No description provided for @recipeIng_local_26_3.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_26_3;

  /// No description provided for @recipeIngQty_local_26_3.
  ///
  /// In ro, this message translates to:
  /// **'3 buc'**
  String get recipeIngQty_local_26_3;

  /// No description provided for @recipeIng_local_26_4.
  ///
  /// In ro, this message translates to:
  /// **'Smântână'**
  String get recipeIng_local_26_4;

  /// No description provided for @recipeIngQty_local_26_4.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_26_4;

  /// No description provided for @recipeIng_local_26_5.
  ///
  /// In ro, this message translates to:
  /// **'Roșii conservă'**
  String get recipeIng_local_26_5;

  /// No description provided for @recipeIngQty_local_26_5.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_26_5;

  /// No description provided for @recipeIng_local_26_6.
  ///
  /// In ro, this message translates to:
  /// **'Unt'**
  String get recipeIng_local_26_6;

  /// No description provided for @recipeIngQty_local_26_6.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_26_6;

  /// No description provided for @recipeIng_local_26_7.
  ///
  /// In ro, this message translates to:
  /// **'Mărar proaspăt'**
  String get recipeIng_local_26_7;

  /// No description provided for @recipeIngQty_local_26_7.
  ///
  /// In ro, this message translates to:
  /// **'un mănunchi'**
  String get recipeIngQty_local_26_7;

  /// No description provided for @recipeStep_local_26_0.
  ///
  /// In ro, this message translates to:
  /// **'Curăță și taie cartofii felii subțiri, fierbe-i parțial 5 minute.'**
  String get recipeStep_local_26_0;

  /// No description provided for @recipeStep_local_26_1.
  ///
  /// In ro, this message translates to:
  /// **'Rumenește carnea tocată cu ceapa tăiată, adaugă roșiile conservă, asezonează și fierbe 10 minute.'**
  String get recipeStep_local_26_1;

  /// No description provided for @recipeStep_local_26_2.
  ///
  /// In ro, this message translates to:
  /// **'Unge o tavă cu unt, aranjează alternativ straturi de cartofi și sos de carne.'**
  String get recipeStep_local_26_2;

  /// No description provided for @recipeStep_local_26_3.
  ///
  /// In ro, this message translates to:
  /// **'Bate ouăle cu smântâna și toarnă peste ultimul strat.'**
  String get recipeStep_local_26_3;

  /// No description provided for @recipeStep_local_26_4.
  ///
  /// In ro, this message translates to:
  /// **'Coace la 180°C 35-40 minute până se rumenește deasupra.'**
  String get recipeStep_local_26_4;

  /// No description provided for @recipeStep_local_26_5.
  ///
  /// In ro, this message translates to:
  /// **'Lasă să se răcească 5 minute, ornează cu mărar proaspăt și servește.'**
  String get recipeStep_local_26_5;

  /// No description provided for @recipeTitle_local_27.
  ///
  /// In ro, this message translates to:
  /// **'Bol de Iaurt Grecesc'**
  String get recipeTitle_local_27;

  /// No description provided for @recipeCat_local_27.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_27;

  /// No description provided for @recipeIng_local_27_0.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc'**
  String get recipeIng_local_27_0;

  /// No description provided for @recipeIngQty_local_27_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_27_0;

  /// No description provided for @recipeIng_local_27_1.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_27_1;

  /// No description provided for @recipeIngQty_local_27_1.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_27_1;

  /// No description provided for @recipeIng_local_27_2.
  ///
  /// In ro, this message translates to:
  /// **'Nuci'**
  String get recipeIng_local_27_2;

  /// No description provided for @recipeIngQty_local_27_2.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_27_2;

  /// No description provided for @recipeIng_local_27_3.
  ///
  /// In ro, this message translates to:
  /// **'Fructe de pădure proaspete'**
  String get recipeIng_local_27_3;

  /// No description provided for @recipeIngQty_local_27_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_27_3;

  /// No description provided for @recipeIng_local_27_4.
  ///
  /// In ro, this message translates to:
  /// **'Granola'**
  String get recipeIng_local_27_4;

  /// No description provided for @recipeIngQty_local_27_4.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_27_4;

  /// No description provided for @recipeStep_local_27_0.
  ///
  /// In ro, this message translates to:
  /// **'Pune iaurtul într-un bol.'**
  String get recipeStep_local_27_0;

  /// No description provided for @recipeStep_local_27_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă granola, nucile și fructele proaspete deasupra.'**
  String get recipeStep_local_27_1;

  /// No description provided for @recipeStep_local_27_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă un fir de miere și servește imediat.'**
  String get recipeStep_local_27_2;

  /// No description provided for @recipeTitle_local_28.
  ///
  /// In ro, this message translates to:
  /// **'Bol Chicken Tikka'**
  String get recipeTitle_local_28;

  /// No description provided for @recipeCat_local_28.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_28;

  /// No description provided for @recipeIng_local_28_0.
  ///
  /// In ro, this message translates to:
  /// **'Pulpă de pui'**
  String get recipeIng_local_28_0;

  /// No description provided for @recipeIngQty_local_28_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_28_0;

  /// No description provided for @recipeIng_local_28_1.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc pentru marinadă'**
  String get recipeIng_local_28_1;

  /// No description provided for @recipeIngQty_local_28_1.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_28_1;

  /// No description provided for @recipeIng_local_28_2.
  ///
  /// In ro, this message translates to:
  /// **'Condimente tikka'**
  String get recipeIng_local_28_2;

  /// No description provided for @recipeIngQty_local_28_2.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_28_2;

  /// No description provided for @recipeIng_local_28_3.
  ///
  /// In ro, this message translates to:
  /// **'Orez basmati'**
  String get recipeIng_local_28_3;

  /// No description provided for @recipeIngQty_local_28_3.
  ///
  /// In ro, this message translates to:
  /// **'100 g uscat'**
  String get recipeIngQty_local_28_3;

  /// No description provided for @recipeIng_local_28_4.
  ///
  /// In ro, this message translates to:
  /// **'Castravete'**
  String get recipeIng_local_28_4;

  /// No description provided for @recipeIngQty_local_28_4.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_28_4;

  /// No description provided for @recipeIng_local_28_5.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă roșie'**
  String get recipeIng_local_28_5;

  /// No description provided for @recipeIngQty_local_28_5.
  ///
  /// In ro, this message translates to:
  /// **'¼ buc'**
  String get recipeIngQty_local_28_5;

  /// No description provided for @recipeIng_local_28_6.
  ///
  /// In ro, this message translates to:
  /// **'Coriandru proaspăt'**
  String get recipeIng_local_28_6;

  /// No description provided for @recipeIngQty_local_28_6.
  ///
  /// In ro, this message translates to:
  /// **'un mănunchi'**
  String get recipeIngQty_local_28_6;

  /// No description provided for @recipeStep_local_28_0.
  ///
  /// In ro, this message translates to:
  /// **'Marinează puiul tăiat cuburi în iaurt și condimente tikka minim 30 minute.'**
  String get recipeStep_local_28_0;

  /// No description provided for @recipeStep_local_28_1.
  ///
  /// In ro, this message translates to:
  /// **'Gătește orezul basmati conform instrucțiunilor.'**
  String get recipeStep_local_28_1;

  /// No description provided for @recipeStep_local_28_2.
  ///
  /// In ro, this message translates to:
  /// **'Grătarește sau prăjește puiul marinat 6-8 minute până se rumenește.'**
  String get recipeStep_local_28_2;

  /// No description provided for @recipeStep_local_28_3.
  ///
  /// In ro, this message translates to:
  /// **'Taie castravetele și ceapa roșie cubulețe pentru o salată rapidă.'**
  String get recipeStep_local_28_3;

  /// No description provided for @recipeStep_local_28_4.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează în bol orezul, puiul, salata și coriandru proaspăt.'**
  String get recipeStep_local_28_4;

  /// No description provided for @recipeTitle_local_29.
  ///
  /// In ro, this message translates to:
  /// **'Toast Caprese'**
  String get recipeTitle_local_29;

  /// No description provided for @recipeCat_local_29.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_29;

  /// No description provided for @recipeIng_local_29_0.
  ///
  /// In ro, this message translates to:
  /// **'Pâine cu maia'**
  String get recipeIng_local_29_0;

  /// No description provided for @recipeIngQty_local_29_0.
  ///
  /// In ro, this message translates to:
  /// **'2 felii'**
  String get recipeIngQty_local_29_0;

  /// No description provided for @recipeIng_local_29_1.
  ///
  /// In ro, this message translates to:
  /// **'Mozzarella proaspătă'**
  String get recipeIng_local_29_1;

  /// No description provided for @recipeIngQty_local_29_1.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_29_1;

  /// No description provided for @recipeIng_local_29_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii coapte'**
  String get recipeIng_local_29_2;

  /// No description provided for @recipeIngQty_local_29_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mare'**
  String get recipeIngQty_local_29_2;

  /// No description provided for @recipeIng_local_29_3.
  ///
  /// In ro, this message translates to:
  /// **'Busuioc proaspăt'**
  String get recipeIng_local_29_3;

  /// No description provided for @recipeIngQty_local_29_3.
  ///
  /// In ro, this message translates to:
  /// **'4 frunze'**
  String get recipeIngQty_local_29_3;

  /// No description provided for @recipeIng_local_29_4.
  ///
  /// In ro, this message translates to:
  /// **'Glazură balsamică'**
  String get recipeIng_local_29_4;

  /// No description provided for @recipeIngQty_local_29_4.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_29_4;

  /// No description provided for @recipeIng_local_29_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_29_5;

  /// No description provided for @recipeIngQty_local_29_5.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_29_5;

  /// No description provided for @recipeStep_local_29_0.
  ///
  /// In ro, this message translates to:
  /// **'Prăjește pâinea cu maia până e aurie și crocantă.'**
  String get recipeStep_local_29_0;

  /// No description provided for @recipeStep_local_29_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie mozzarella și roșiile în felii uniforme.'**
  String get recipeStep_local_29_1;

  /// No description provided for @recipeStep_local_29_2.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează pe toast roșia și mozzarella, adaugă frunze de busuioc.'**
  String get recipeStep_local_29_2;

  /// No description provided for @recipeStep_local_29_3.
  ///
  /// In ro, this message translates to:
  /// **'Stropește cu glazură balsamică și ulei de măsline, asezonează cu sare.'**
  String get recipeStep_local_29_3;

  /// No description provided for @recipeTitle_local_30.
  ///
  /// In ro, this message translates to:
  /// **'Tocitură'**
  String get recipeTitle_local_30;

  /// No description provided for @recipeCat_local_30.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_30;

  /// No description provided for @recipeIng_local_30_0.
  ///
  /// In ro, this message translates to:
  /// **'Spată de porc'**
  String get recipeIng_local_30_0;

  /// No description provided for @recipeIngQty_local_30_0.
  ///
  /// In ro, this message translates to:
  /// **'400 g'**
  String get recipeIngQty_local_30_0;

  /// No description provided for @recipeIng_local_30_1.
  ///
  /// In ro, this message translates to:
  /// **'Cârnați afumați'**
  String get recipeIng_local_30_1;

  /// No description provided for @recipeIngQty_local_30_1.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_30_1;

  /// No description provided for @recipeIng_local_30_2.
  ///
  /// In ro, this message translates to:
  /// **'Sos de roșii'**
  String get recipeIng_local_30_2;

  /// No description provided for @recipeIngQty_local_30_2.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_30_2;

  /// No description provided for @recipeIng_local_30_3.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras roșu'**
  String get recipeIng_local_30_3;

  /// No description provided for @recipeIngQty_local_30_3.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_30_3;

  /// No description provided for @recipeIng_local_30_4.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_30_4;

  /// No description provided for @recipeIngQty_local_30_4.
  ///
  /// In ro, this message translates to:
  /// **'4 căței'**
  String get recipeIngQty_local_30_4;

  /// No description provided for @recipeIng_local_30_5.
  ///
  /// In ro, this message translates to:
  /// **'Boia de ardei'**
  String get recipeIng_local_30_5;

  /// No description provided for @recipeIngQty_local_30_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_30_5;

  /// No description provided for @recipeIng_local_30_6.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_30_6;

  /// No description provided for @recipeIngQty_local_30_6.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_30_6;

  /// No description provided for @recipeIng_local_30_7.
  ///
  /// In ro, this message translates to:
  /// **'Mămăligă'**
  String get recipeIng_local_30_7;

  /// No description provided for @recipeIngQty_local_30_7.
  ///
  /// In ro, this message translates to:
  /// **'pentru servire'**
  String get recipeIngQty_local_30_7;

  /// No description provided for @recipeStep_local_30_0.
  ///
  /// In ro, this message translates to:
  /// **'Taie porcul cuburi și rumenește-l într-o oală la foc mare.'**
  String get recipeStep_local_30_0;

  /// No description provided for @recipeStep_local_30_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă cârnații feliați, ardeiul tăiat cuburi și usturoiul tocat, gătește 5 minute.'**
  String get recipeStep_local_30_1;

  /// No description provided for @recipeStep_local_30_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă sosul de roșii și boia, completează cu apă și fierbe la foc mic 30 minute.'**
  String get recipeStep_local_30_2;

  /// No description provided for @recipeStep_local_30_3.
  ///
  /// In ro, this message translates to:
  /// **'În ultimele 5 minute, prăjește ouăle ochi într-o tigaie separată.'**
  String get recipeStep_local_30_3;

  /// No description provided for @recipeStep_local_30_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește tocătura peste mămăligă, cu ouăle ochi deasupra.'**
  String get recipeStep_local_30_4;

  /// No description provided for @recipeTitle_local_31.
  ///
  /// In ro, this message translates to:
  /// **'Smoothie Bowl cu Fructe de Pădure'**
  String get recipeTitle_local_31;

  /// No description provided for @recipeCat_local_31.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_31;

  /// No description provided for @recipeIng_local_31_0.
  ///
  /// In ro, this message translates to:
  /// **'Fructe de pădure congelate'**
  String get recipeIng_local_31_0;

  /// No description provided for @recipeIngQty_local_31_0.
  ///
  /// In ro, this message translates to:
  /// **'150 g'**
  String get recipeIngQty_local_31_0;

  /// No description provided for @recipeIng_local_31_1.
  ///
  /// In ro, this message translates to:
  /// **'Banană congelată'**
  String get recipeIng_local_31_1;

  /// No description provided for @recipeIngQty_local_31_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_31_1;

  /// No description provided for @recipeIng_local_31_2.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de migdale'**
  String get recipeIng_local_31_2;

  /// No description provided for @recipeIngQty_local_31_2.
  ///
  /// In ro, this message translates to:
  /// **'100 ml'**
  String get recipeIngQty_local_31_2;

  /// No description provided for @recipeIng_local_31_3.
  ///
  /// In ro, this message translates to:
  /// **'Granola'**
  String get recipeIng_local_31_3;

  /// No description provided for @recipeIngQty_local_31_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_31_3;

  /// No description provided for @recipeIng_local_31_4.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de chia'**
  String get recipeIng_local_31_4;

  /// No description provided for @recipeIngQty_local_31_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_31_4;

  /// No description provided for @recipeIng_local_31_5.
  ///
  /// In ro, this message translates to:
  /// **'Miere de albine'**
  String get recipeIng_local_31_5;

  /// No description provided for @recipeIngQty_local_31_5.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_31_5;

  /// No description provided for @recipeStep_local_31_0.
  ///
  /// In ro, this message translates to:
  /// **'Blendează fructele de pădure congelate, banana și laptele de migdale până obții o cremă densă.'**
  String get recipeStep_local_31_0;

  /// No description provided for @recipeStep_local_31_1.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă compoziția într-un bol larg.'**
  String get recipeStep_local_31_1;

  /// No description provided for @recipeStep_local_31_2.
  ///
  /// In ro, this message translates to:
  /// **'Decorează cu granola, semințe de chia și un fir de miere.'**
  String get recipeStep_local_31_2;

  /// No description provided for @recipeStep_local_31_3.
  ///
  /// In ro, this message translates to:
  /// **'Servește imediat pentru a păstra textura cremoasă.'**
  String get recipeStep_local_31_3;

  /// No description provided for @recipeTitle_local_32.
  ///
  /// In ro, this message translates to:
  /// **'Supă Cremă de Dovleac'**
  String get recipeTitle_local_32;

  /// No description provided for @recipeCat_local_32.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_32;

  /// No description provided for @recipeIng_local_32_0.
  ///
  /// In ro, this message translates to:
  /// **'Dovleac plăcintar'**
  String get recipeIng_local_32_0;

  /// No description provided for @recipeIngQty_local_32_0.
  ///
  /// In ro, this message translates to:
  /// **'500 g'**
  String get recipeIngQty_local_32_0;

  /// No description provided for @recipeIng_local_32_1.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_32_1;

  /// No description provided for @recipeIngQty_local_32_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_32_1;

  /// No description provided for @recipeIng_local_32_2.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_32_2;

  /// No description provided for @recipeIngQty_local_32_2.
  ///
  /// In ro, this message translates to:
  /// **'2 căței'**
  String get recipeIngQty_local_32_2;

  /// No description provided for @recipeIng_local_32_3.
  ///
  /// In ro, this message translates to:
  /// **'Bulion de legume'**
  String get recipeIng_local_32_3;

  /// No description provided for @recipeIngQty_local_32_3.
  ///
  /// In ro, this message translates to:
  /// **'300 ml'**
  String get recipeIngQty_local_32_3;

  /// No description provided for @recipeIng_local_32_4.
  ///
  /// In ro, this message translates to:
  /// **'Smântână de gătit'**
  String get recipeIng_local_32_4;

  /// No description provided for @recipeIngQty_local_32_4.
  ///
  /// In ro, this message translates to:
  /// **'50 ml'**
  String get recipeIngQty_local_32_4;

  /// No description provided for @recipeIng_local_32_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_32_5;

  /// No description provided for @recipeIngQty_local_32_5.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_32_5;

  /// No description provided for @recipeIng_local_32_6.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_32_6;

  /// No description provided for @recipeIngQty_local_32_6.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_32_6;

  /// No description provided for @recipeStep_local_32_0.
  ///
  /// In ro, this message translates to:
  /// **'Curăță dovleacul și taie-l în cuburi. Taie ceapa și usturoiul mărunt.'**
  String get recipeStep_local_32_0;

  /// No description provided for @recipeStep_local_32_1.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa și usturoiul în ulei de măsline 3 minute.'**
  String get recipeStep_local_32_1;

  /// No description provided for @recipeStep_local_32_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă dovleacul și bulionul, lasă să fiarbă 20 minute până se înmoaie.'**
  String get recipeStep_local_32_2;

  /// No description provided for @recipeStep_local_32_3.
  ///
  /// In ro, this message translates to:
  /// **'Blendează totul cu un blender vertical, adaugă smântâna și condimentele.'**
  String get recipeStep_local_32_3;

  /// No description provided for @recipeStep_local_32_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește fierbinte cu semințe de dovleac prăjite deasupra.'**
  String get recipeStep_local_32_4;

  /// No description provided for @recipeTitle_local_33.
  ///
  /// In ro, this message translates to:
  /// **'Bowl cu Quinoa și Avocado'**
  String get recipeTitle_local_33;

  /// No description provided for @recipeCat_local_33.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_33;

  /// No description provided for @recipeIng_local_33_0.
  ///
  /// In ro, this message translates to:
  /// **'Quinoa'**
  String get recipeIng_local_33_0;

  /// No description provided for @recipeIngQty_local_33_0.
  ///
  /// In ro, this message translates to:
  /// **'80 g (uscată)'**
  String get recipeIngQty_local_33_0;

  /// No description provided for @recipeIng_local_33_1.
  ///
  /// In ro, this message translates to:
  /// **'Avocado'**
  String get recipeIng_local_33_1;

  /// No description provided for @recipeIngQty_local_33_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_33_1;

  /// No description provided for @recipeIng_local_33_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii cherry'**
  String get recipeIng_local_33_2;

  /// No description provided for @recipeIngQty_local_33_2.
  ///
  /// In ro, this message translates to:
  /// **'8 buc'**
  String get recipeIngQty_local_33_2;

  /// No description provided for @recipeIng_local_33_3.
  ///
  /// In ro, this message translates to:
  /// **'Porumb conservă'**
  String get recipeIng_local_33_3;

  /// No description provided for @recipeIngQty_local_33_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_33_3;

  /// No description provided for @recipeIng_local_33_4.
  ///
  /// In ro, this message translates to:
  /// **'Fasole neagră conservă'**
  String get recipeIng_local_33_4;

  /// No description provided for @recipeIngQty_local_33_4.
  ///
  /// In ro, this message translates to:
  /// **'80 g'**
  String get recipeIngQty_local_33_4;

  /// No description provided for @recipeIng_local_33_5.
  ///
  /// In ro, this message translates to:
  /// **'Lime'**
  String get recipeIng_local_33_5;

  /// No description provided for @recipeIngQty_local_33_5.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_33_5;

  /// No description provided for @recipeIng_local_33_6.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_33_6;

  /// No description provided for @recipeIngQty_local_33_6.
  ///
  /// In ro, this message translates to:
  /// **'1 lingură'**
  String get recipeIngQty_local_33_6;

  /// No description provided for @recipeStep_local_33_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe quinoa conform instrucțiunilor de pe pachet și las-o să se răcească.'**
  String get recipeStep_local_33_0;

  /// No description provided for @recipeStep_local_33_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie avocado felii și roșiile cherry în jumătăți.'**
  String get recipeStep_local_33_1;

  /// No description provided for @recipeStep_local_33_2.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează în bol: quinoa, avocado, roșii, porumb și fasole neagră.'**
  String get recipeStep_local_33_2;

  /// No description provided for @recipeStep_local_33_3.
  ///
  /// In ro, this message translates to:
  /// **'Stropește cu zeamă de lime și ulei de măsline, condimentează după gust.'**
  String get recipeStep_local_33_3;

  /// No description provided for @recipeTitle_local_34.
  ///
  /// In ro, this message translates to:
  /// **'Clătite Proteice cu Banană'**
  String get recipeTitle_local_34;

  /// No description provided for @recipeCat_local_34.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_34;

  /// No description provided for @recipeIng_local_34_0.
  ///
  /// In ro, this message translates to:
  /// **'Banană coaptă'**
  String get recipeIng_local_34_0;

  /// No description provided for @recipeIngQty_local_34_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mare'**
  String get recipeIngQty_local_34_0;

  /// No description provided for @recipeIng_local_34_1.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_34_1;

  /// No description provided for @recipeIngQty_local_34_1.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_34_1;

  /// No description provided for @recipeIng_local_34_2.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_34_2;

  /// No description provided for @recipeIngQty_local_34_2.
  ///
  /// In ro, this message translates to:
  /// **'40 g'**
  String get recipeIngQty_local_34_2;

  /// No description provided for @recipeIng_local_34_3.
  ///
  /// In ro, this message translates to:
  /// **'Proteină whey'**
  String get recipeIng_local_34_3;

  /// No description provided for @recipeIngQty_local_34_3.
  ///
  /// In ro, this message translates to:
  /// **'1 măsură (30 g)'**
  String get recipeIngQty_local_34_3;

  /// No description provided for @recipeIng_local_34_4.
  ///
  /// In ro, this message translates to:
  /// **'Scorțișoară'**
  String get recipeIng_local_34_4;

  /// No description provided for @recipeIngQty_local_34_4.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_34_4;

  /// No description provided for @recipeIng_local_34_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de cocos'**
  String get recipeIng_local_34_5;

  /// No description provided for @recipeIngQty_local_34_5.
  ///
  /// In ro, this message translates to:
  /// **'pentru tigaie'**
  String get recipeIngQty_local_34_5;

  /// No description provided for @recipeStep_local_34_0.
  ///
  /// In ro, this message translates to:
  /// **'Zdrobește banana și amestecă-o cu ouăle, fulgii de ovăz, proteina și scorțișoara.'**
  String get recipeStep_local_34_0;

  /// No description provided for @recipeStep_local_34_1.
  ///
  /// In ro, this message translates to:
  /// **'Încinge o tigaie antiadezivă cu puțin ulei de cocos la foc mediu.'**
  String get recipeStep_local_34_1;

  /// No description provided for @recipeStep_local_34_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă câte 2-3 linguri de aluat și gătește 2 minute pe fiecare parte.'**
  String get recipeStep_local_34_2;

  /// No description provided for @recipeStep_local_34_3.
  ///
  /// In ro, this message translates to:
  /// **'Servește cu fructe proaspete și un fir de miere sau sirop de arțar.'**
  String get recipeStep_local_34_3;

  /// No description provided for @recipeTitle_local_35.
  ///
  /// In ro, this message translates to:
  /// **'Wrap cu Hummus și Legume'**
  String get recipeTitle_local_35;

  /// No description provided for @recipeCat_local_35.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_35;

  /// No description provided for @recipeIng_local_35_0.
  ///
  /// In ro, this message translates to:
  /// **'Tortilla integrală'**
  String get recipeIng_local_35_0;

  /// No description provided for @recipeIngQty_local_35_0.
  ///
  /// In ro, this message translates to:
  /// **'1 buc mare'**
  String get recipeIngQty_local_35_0;

  /// No description provided for @recipeIng_local_35_1.
  ///
  /// In ro, this message translates to:
  /// **'Hummus'**
  String get recipeIng_local_35_1;

  /// No description provided for @recipeIngQty_local_35_1.
  ///
  /// In ro, this message translates to:
  /// **'3 linguri'**
  String get recipeIngQty_local_35_1;

  /// No description provided for @recipeIng_local_35_2.
  ///
  /// In ro, this message translates to:
  /// **'Castravete'**
  String get recipeIng_local_35_2;

  /// No description provided for @recipeIngQty_local_35_2.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_35_2;

  /// No description provided for @recipeIng_local_35_3.
  ///
  /// In ro, this message translates to:
  /// **'Morcov'**
  String get recipeIng_local_35_3;

  /// No description provided for @recipeIngQty_local_35_3.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_35_3;

  /// No description provided for @recipeIng_local_35_4.
  ///
  /// In ro, this message translates to:
  /// **'Salată verde'**
  String get recipeIng_local_35_4;

  /// No description provided for @recipeIngQty_local_35_4.
  ///
  /// In ro, this message translates to:
  /// **'câteva frunze'**
  String get recipeIngQty_local_35_4;

  /// No description provided for @recipeIng_local_35_5.
  ///
  /// In ro, this message translates to:
  /// **'Roșii uscate'**
  String get recipeIng_local_35_5;

  /// No description provided for @recipeIngQty_local_35_5.
  ///
  /// In ro, this message translates to:
  /// **'3 buc'**
  String get recipeIngQty_local_35_5;

  /// No description provided for @recipeStep_local_35_0.
  ///
  /// In ro, this message translates to:
  /// **'Întinde hummusul uniform pe tortilla.'**
  String get recipeStep_local_35_0;

  /// No description provided for @recipeStep_local_35_1.
  ///
  /// In ro, this message translates to:
  /// **'Rade morcovul și taie castravetele julienne, toacă roșiile uscate.'**
  String get recipeStep_local_35_1;

  /// No description provided for @recipeStep_local_35_2.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează legumele și frunzele de salată pe tortilla.'**
  String get recipeStep_local_35_2;

  /// No description provided for @recipeStep_local_35_3.
  ///
  /// In ro, this message translates to:
  /// **'Rulează strâns, taie în jumătate pe diagonală și servește.'**
  String get recipeStep_local_35_3;

  /// No description provided for @recipeTitle_local_36.
  ///
  /// In ro, this message translates to:
  /// **'Salată Caesar cu Pui'**
  String get recipeTitle_local_36;

  /// No description provided for @recipeCat_local_36.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_36;

  /// No description provided for @recipeIng_local_36_0.
  ///
  /// In ro, this message translates to:
  /// **'Piept de pui'**
  String get recipeIng_local_36_0;

  /// No description provided for @recipeIngQty_local_36_0.
  ///
  /// In ro, this message translates to:
  /// **'150 g'**
  String get recipeIngQty_local_36_0;

  /// No description provided for @recipeIng_local_36_1.
  ///
  /// In ro, this message translates to:
  /// **'Salată romană'**
  String get recipeIng_local_36_1;

  /// No description provided for @recipeIngQty_local_36_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_36_1;

  /// No description provided for @recipeIng_local_36_2.
  ///
  /// In ro, this message translates to:
  /// **'Parmezan'**
  String get recipeIng_local_36_2;

  /// No description provided for @recipeIngQty_local_36_2.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_36_2;

  /// No description provided for @recipeIng_local_36_3.
  ///
  /// In ro, this message translates to:
  /// **'Crutoane integrale'**
  String get recipeIng_local_36_3;

  /// No description provided for @recipeIngQty_local_36_3.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_36_3;

  /// No description provided for @recipeIng_local_36_4.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc'**
  String get recipeIng_local_36_4;

  /// No description provided for @recipeIngQty_local_36_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_36_4;

  /// No description provided for @recipeIng_local_36_5.
  ///
  /// In ro, this message translates to:
  /// **'Lămâie'**
  String get recipeIng_local_36_5;

  /// No description provided for @recipeIngQty_local_36_5.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_36_5;

  /// No description provided for @recipeIng_local_36_6.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_36_6;

  /// No description provided for @recipeIngQty_local_36_6.
  ///
  /// In ro, this message translates to:
  /// **'1 cățel'**
  String get recipeIngQty_local_36_6;

  /// No description provided for @recipeStep_local_36_0.
  ///
  /// In ro, this message translates to:
  /// **'Grătarește pieptul de pui condimentat cu sare și piper, 5 minute pe fiecare parte.'**
  String get recipeStep_local_36_0;

  /// No description provided for @recipeStep_local_36_1.
  ///
  /// In ro, this message translates to:
  /// **'Prepară dressingul: amestecă iaurtul grecesc cu zeamă de lămâie, usturoi presat și parmezan ras.'**
  String get recipeStep_local_36_1;

  /// No description provided for @recipeStep_local_36_2.
  ///
  /// In ro, this message translates to:
  /// **'Rupe salata romană în bucăți și pune-o într-un bol mare.'**
  String get recipeStep_local_36_2;

  /// No description provided for @recipeStep_local_36_3.
  ///
  /// In ro, this message translates to:
  /// **'Taie puiul în fâșii, adaugă-l peste salată cu crutoanele.'**
  String get recipeStep_local_36_3;

  /// No description provided for @recipeStep_local_36_4.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă dressingul, amestecă ușor și servește imediat.'**
  String get recipeStep_local_36_4;

  /// No description provided for @recipeTitle_local_37.
  ///
  /// In ro, this message translates to:
  /// **'Tartine cu Avocado și Ou'**
  String get recipeTitle_local_37;

  /// No description provided for @recipeCat_local_37.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_37;

  /// No description provided for @recipeIng_local_37_0.
  ///
  /// In ro, this message translates to:
  /// **'Pâine cu semințe'**
  String get recipeIng_local_37_0;

  /// No description provided for @recipeIngQty_local_37_0.
  ///
  /// In ro, this message translates to:
  /// **'2 felii'**
  String get recipeIngQty_local_37_0;

  /// No description provided for @recipeIng_local_37_1.
  ///
  /// In ro, this message translates to:
  /// **'Avocado copt'**
  String get recipeIng_local_37_1;

  /// No description provided for @recipeIngQty_local_37_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_37_1;

  /// No description provided for @recipeIng_local_37_2.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_37_2;

  /// No description provided for @recipeIngQty_local_37_2.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_37_2;

  /// No description provided for @recipeIng_local_37_3.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de chili'**
  String get recipeIng_local_37_3;

  /// No description provided for @recipeIngQty_local_37_3.
  ///
  /// In ro, this message translates to:
  /// **'un praf'**
  String get recipeIngQty_local_37_3;

  /// No description provided for @recipeIng_local_37_4.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_37_4;

  /// No description provided for @recipeIngQty_local_37_4.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_37_4;

  /// No description provided for @recipeStep_local_37_0.
  ///
  /// In ro, this message translates to:
  /// **'Prăjește pâinea și pregătește ouăle poșate sau ochiuri.'**
  String get recipeStep_local_37_0;

  /// No description provided for @recipeStep_local_37_1.
  ///
  /// In ro, this message translates to:
  /// **'Zdrobește avocado pe pâinea prăjită, condimentează cu sare și piper.'**
  String get recipeStep_local_37_1;

  /// No description provided for @recipeStep_local_37_2.
  ///
  /// In ro, this message translates to:
  /// **'Pune ouăle deasupra, presară fulgi de chili și servește.'**
  String get recipeStep_local_37_2;

  /// No description provided for @recipeTitle_local_38.
  ///
  /// In ro, this message translates to:
  /// **'Curry de Linte Roșie'**
  String get recipeTitle_local_38;

  /// No description provided for @recipeCat_local_38.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_38;

  /// No description provided for @recipeIng_local_38_0.
  ///
  /// In ro, this message translates to:
  /// **'Linte roșie'**
  String get recipeIng_local_38_0;

  /// No description provided for @recipeIngQty_local_38_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_38_0;

  /// No description provided for @recipeIng_local_38_1.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de cocos'**
  String get recipeIng_local_38_1;

  /// No description provided for @recipeIngQty_local_38_1.
  ///
  /// In ro, this message translates to:
  /// **'200 ml'**
  String get recipeIngQty_local_38_1;

  /// No description provided for @recipeIng_local_38_2.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_38_2;

  /// No description provided for @recipeIngQty_local_38_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_38_2;

  /// No description provided for @recipeIng_local_38_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_38_3;

  /// No description provided for @recipeIngQty_local_38_3.
  ///
  /// In ro, this message translates to:
  /// **'3 căței'**
  String get recipeIngQty_local_38_3;

  /// No description provided for @recipeIng_local_38_4.
  ///
  /// In ro, this message translates to:
  /// **'Pastă de curry'**
  String get recipeIng_local_38_4;

  /// No description provided for @recipeIngQty_local_38_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_38_4;

  /// No description provided for @recipeIng_local_38_5.
  ///
  /// In ro, this message translates to:
  /// **'Spanac proaspăt'**
  String get recipeIng_local_38_5;

  /// No description provided for @recipeIngQty_local_38_5.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_38_5;

  /// No description provided for @recipeIng_local_38_6.
  ///
  /// In ro, this message translates to:
  /// **'Orez basmati'**
  String get recipeIng_local_38_6;

  /// No description provided for @recipeIngQty_local_38_6.
  ///
  /// In ro, this message translates to:
  /// **'pentru servire'**
  String get recipeIngQty_local_38_6;

  /// No description provided for @recipeStep_local_38_0.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa și usturoiul tăiate mărunt în puțin ulei 3 minute.'**
  String get recipeStep_local_38_0;

  /// No description provided for @recipeStep_local_38_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă pasta de curry și amestecă 1 minut.'**
  String get recipeStep_local_38_1;

  /// No description provided for @recipeStep_local_38_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă lintea spălată, laptele de cocos și 200 ml apă. Fierbe 20 minute.'**
  String get recipeStep_local_38_2;

  /// No description provided for @recipeStep_local_38_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă spanacul proaspăt, amestecă până se ofilește, potrivește de sare.'**
  String get recipeStep_local_38_3;

  /// No description provided for @recipeStep_local_38_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește peste orez basmati fiert cu o felie de lime.'**
  String get recipeStep_local_38_4;

  /// No description provided for @recipeTitle_local_39.
  ///
  /// In ro, this message translates to:
  /// **'Bowl Poke cu Somon'**
  String get recipeTitle_local_39;

  /// No description provided for @recipeCat_local_39.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_39;

  /// No description provided for @recipeIng_local_39_0.
  ///
  /// In ro, this message translates to:
  /// **'Somon proaspăt (sashimi)'**
  String get recipeIng_local_39_0;

  /// No description provided for @recipeIngQty_local_39_0.
  ///
  /// In ro, this message translates to:
  /// **'150 g'**
  String get recipeIngQty_local_39_0;

  /// No description provided for @recipeIng_local_39_1.
  ///
  /// In ro, this message translates to:
  /// **'Orez pentru sushi'**
  String get recipeIng_local_39_1;

  /// No description provided for @recipeIngQty_local_39_1.
  ///
  /// In ro, this message translates to:
  /// **'100 g (uscat)'**
  String get recipeIngQty_local_39_1;

  /// No description provided for @recipeIng_local_39_2.
  ///
  /// In ro, this message translates to:
  /// **'Avocado'**
  String get recipeIng_local_39_2;

  /// No description provided for @recipeIngQty_local_39_2.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_39_2;

  /// No description provided for @recipeIng_local_39_3.
  ///
  /// In ro, this message translates to:
  /// **'Edamame'**
  String get recipeIng_local_39_3;

  /// No description provided for @recipeIngQty_local_39_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_39_3;

  /// No description provided for @recipeIng_local_39_4.
  ///
  /// In ro, this message translates to:
  /// **'Castravete'**
  String get recipeIng_local_39_4;

  /// No description provided for @recipeIngQty_local_39_4.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_39_4;

  /// No description provided for @recipeIng_local_39_5.
  ///
  /// In ro, this message translates to:
  /// **'Sos de soia'**
  String get recipeIng_local_39_5;

  /// No description provided for @recipeIngQty_local_39_5.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_39_5;

  /// No description provided for @recipeIng_local_39_6.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de susan'**
  String get recipeIng_local_39_6;

  /// No description provided for @recipeIngQty_local_39_6.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_39_6;

  /// No description provided for @recipeStep_local_39_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe orezul pentru sushi și lasă-l să se răcească. Condimentează cu puțin oțet de orez.'**
  String get recipeStep_local_39_0;

  /// No description provided for @recipeStep_local_39_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie somonul proaspăt în cuburi de 2 cm și marinează-l 5 minute în sos de soia.'**
  String get recipeStep_local_39_1;

  /// No description provided for @recipeStep_local_39_2.
  ///
  /// In ro, this message translates to:
  /// **'Feliază avocado și castravetele subțire.'**
  String get recipeStep_local_39_2;

  /// No description provided for @recipeStep_local_39_3.
  ///
  /// In ro, this message translates to:
  /// **'Aranjează în bol: orez, somon marinat, avocado, castravete și edamame.'**
  String get recipeStep_local_39_3;

  /// No description provided for @recipeStep_local_39_4.
  ///
  /// In ro, this message translates to:
  /// **'Presară semințe de susan și stropește cu restul de sos de soia.'**
  String get recipeStep_local_39_4;

  /// No description provided for @recipeTitle_local_40.
  ///
  /// In ro, this message translates to:
  /// **'Budincă de Chia cu Mango'**
  String get recipeTitle_local_40;

  /// No description provided for @recipeCat_local_40.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get recipeCat_local_40;

  /// No description provided for @recipeIng_local_40_0.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de chia'**
  String get recipeIng_local_40_0;

  /// No description provided for @recipeIngQty_local_40_0.
  ///
  /// In ro, this message translates to:
  /// **'3 linguri'**
  String get recipeIngQty_local_40_0;

  /// No description provided for @recipeIng_local_40_1.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de cocos'**
  String get recipeIng_local_40_1;

  /// No description provided for @recipeIngQty_local_40_1.
  ///
  /// In ro, this message translates to:
  /// **'200 ml'**
  String get recipeIngQty_local_40_1;

  /// No description provided for @recipeIng_local_40_2.
  ///
  /// In ro, this message translates to:
  /// **'Mango copt'**
  String get recipeIng_local_40_2;

  /// No description provided for @recipeIngQty_local_40_2.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_40_2;

  /// No description provided for @recipeIng_local_40_3.
  ///
  /// In ro, this message translates to:
  /// **'Miere de albine'**
  String get recipeIng_local_40_3;

  /// No description provided for @recipeIngQty_local_40_3.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_40_3;

  /// No description provided for @recipeIng_local_40_4.
  ///
  /// In ro, this message translates to:
  /// **'Vanilie'**
  String get recipeIng_local_40_4;

  /// No description provided for @recipeIngQty_local_40_4.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță extract'**
  String get recipeIngQty_local_40_4;

  /// No description provided for @recipeStep_local_40_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă semințele de chia cu laptele de cocos, mierea și vanilia.'**
  String get recipeStep_local_40_0;

  /// No description provided for @recipeStep_local_40_1.
  ///
  /// In ro, this message translates to:
  /// **'Acoperă și pune la frigider minimum 4 ore sau peste noapte.'**
  String get recipeStep_local_40_1;

  /// No description provided for @recipeStep_local_40_2.
  ///
  /// In ro, this message translates to:
  /// **'Taie mango cubulețe și decorează budinca înainte de servire.'**
  String get recipeStep_local_40_2;

  /// No description provided for @recipeTitle_local_41.
  ///
  /// In ro, this message translates to:
  /// **'Paste Integrale cu Pesto de Busuioc'**
  String get recipeTitle_local_41;

  /// No description provided for @recipeCat_local_41.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_41;

  /// No description provided for @recipeIng_local_41_0.
  ///
  /// In ro, this message translates to:
  /// **'Paste integrale'**
  String get recipeIng_local_41_0;

  /// No description provided for @recipeIngQty_local_41_0.
  ///
  /// In ro, this message translates to:
  /// **'160 g'**
  String get recipeIngQty_local_41_0;

  /// No description provided for @recipeIng_local_41_1.
  ///
  /// In ro, this message translates to:
  /// **'Busuioc proaspăt'**
  String get recipeIng_local_41_1;

  /// No description provided for @recipeIngQty_local_41_1.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_41_1;

  /// No description provided for @recipeIng_local_41_2.
  ///
  /// In ro, this message translates to:
  /// **'Parmezan'**
  String get recipeIng_local_41_2;

  /// No description provided for @recipeIngQty_local_41_2.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_41_2;

  /// No description provided for @recipeIng_local_41_3.
  ///
  /// In ro, this message translates to:
  /// **'Nuci pin'**
  String get recipeIng_local_41_3;

  /// No description provided for @recipeIngQty_local_41_3.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_41_3;

  /// No description provided for @recipeIng_local_41_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline extravirgin'**
  String get recipeIng_local_41_4;

  /// No description provided for @recipeIngQty_local_41_4.
  ///
  /// In ro, this message translates to:
  /// **'3 linguri'**
  String get recipeIngQty_local_41_4;

  /// No description provided for @recipeIng_local_41_5.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_41_5;

  /// No description provided for @recipeIngQty_local_41_5.
  ///
  /// In ro, this message translates to:
  /// **'1 cățel'**
  String get recipeIngQty_local_41_5;

  /// No description provided for @recipeStep_local_41_0.
  ///
  /// In ro, this message translates to:
  /// **'Fierbe pastele al dente conform instrucțiunilor de pe pachet.'**
  String get recipeStep_local_41_0;

  /// No description provided for @recipeStep_local_41_1.
  ///
  /// In ro, this message translates to:
  /// **'Prepară pesto: blendează busuiocul, nucile pin, parmezanul, usturoiul și uleiul.'**
  String get recipeStep_local_41_1;

  /// No description provided for @recipeStep_local_41_2.
  ///
  /// In ro, this message translates to:
  /// **'Scurge pastele, păstrând 2-3 linguri din apa de fierbere.'**
  String get recipeStep_local_41_2;

  /// No description provided for @recipeStep_local_41_3.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă pastele cu pesto și apa de fierbere pentru o consistență cremoasă.'**
  String get recipeStep_local_41_3;

  /// No description provided for @recipeTitle_local_42.
  ///
  /// In ro, this message translates to:
  /// **'Bruschetă cu Roșii și Busuioc'**
  String get recipeTitle_local_42;

  /// No description provided for @recipeCat_local_42.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get recipeCat_local_42;

  /// No description provided for @recipeIng_local_42_0.
  ///
  /// In ro, this message translates to:
  /// **'Baghetă rustică'**
  String get recipeIng_local_42_0;

  /// No description provided for @recipeIngQty_local_42_0.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_42_0;

  /// No description provided for @recipeIng_local_42_1.
  ///
  /// In ro, this message translates to:
  /// **'Roșii coapte'**
  String get recipeIng_local_42_1;

  /// No description provided for @recipeIngQty_local_42_1.
  ///
  /// In ro, this message translates to:
  /// **'3 buc mari'**
  String get recipeIngQty_local_42_1;

  /// No description provided for @recipeIng_local_42_2.
  ///
  /// In ro, this message translates to:
  /// **'Busuioc proaspăt'**
  String get recipeIng_local_42_2;

  /// No description provided for @recipeIngQty_local_42_2.
  ///
  /// In ro, this message translates to:
  /// **'câteva frunze'**
  String get recipeIngQty_local_42_2;

  /// No description provided for @recipeIng_local_42_3.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_42_3;

  /// No description provided for @recipeIngQty_local_42_3.
  ///
  /// In ro, this message translates to:
  /// **'1 cățel'**
  String get recipeIngQty_local_42_3;

  /// No description provided for @recipeIng_local_42_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline extravirgin'**
  String get recipeIng_local_42_4;

  /// No description provided for @recipeIngQty_local_42_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_42_4;

  /// No description provided for @recipeIng_local_42_5.
  ///
  /// In ro, this message translates to:
  /// **'Sare de mare'**
  String get recipeIng_local_42_5;

  /// No description provided for @recipeIngQty_local_42_5.
  ///
  /// In ro, this message translates to:
  /// **'un praf'**
  String get recipeIngQty_local_42_5;

  /// No description provided for @recipeStep_local_42_0.
  ///
  /// In ro, this message translates to:
  /// **'Taie bagheta în felii de 2 cm și prăjește-le la cuptor sau pe grătar.'**
  String get recipeStep_local_42_0;

  /// No description provided for @recipeStep_local_42_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie roșiile cubulețe mici, amestecă cu busuioc tocat, ulei și sare.'**
  String get recipeStep_local_42_1;

  /// No description provided for @recipeStep_local_42_2.
  ///
  /// In ro, this message translates to:
  /// **'Freacă usturoiul pe fiecare felie de pâine prăjită.'**
  String get recipeStep_local_42_2;

  /// No description provided for @recipeStep_local_42_3.
  ///
  /// In ro, this message translates to:
  /// **'Pune amestecul de roșii deasupra și servește imediat.'**
  String get recipeStep_local_42_3;

  /// No description provided for @recipeTitle_local_43.
  ///
  /// In ro, this message translates to:
  /// **'Chili con Carne Sănătos'**
  String get recipeTitle_local_43;

  /// No description provided for @recipeCat_local_43.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_43;

  /// No description provided for @recipeIng_local_43_0.
  ///
  /// In ro, this message translates to:
  /// **'Carne tocată de vită (slabă)'**
  String get recipeIng_local_43_0;

  /// No description provided for @recipeIngQty_local_43_0.
  ///
  /// In ro, this message translates to:
  /// **'300 g'**
  String get recipeIngQty_local_43_0;

  /// No description provided for @recipeIng_local_43_1.
  ///
  /// In ro, this message translates to:
  /// **'Fasole roșie conservă'**
  String get recipeIng_local_43_1;

  /// No description provided for @recipeIngQty_local_43_1.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_43_1;

  /// No description provided for @recipeIng_local_43_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii pasate'**
  String get recipeIng_local_43_2;

  /// No description provided for @recipeIngQty_local_43_2.
  ///
  /// In ro, this message translates to:
  /// **'400 g'**
  String get recipeIngQty_local_43_2;

  /// No description provided for @recipeIng_local_43_3.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_43_3;

  /// No description provided for @recipeIngQty_local_43_3.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_43_3;

  /// No description provided for @recipeIng_local_43_4.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras roșu'**
  String get recipeIng_local_43_4;

  /// No description provided for @recipeIngQty_local_43_4.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_43_4;

  /// No description provided for @recipeIng_local_43_5.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_43_5;

  /// No description provided for @recipeIngQty_local_43_5.
  ///
  /// In ro, this message translates to:
  /// **'3 căței'**
  String get recipeIngQty_local_43_5;

  /// No description provided for @recipeIng_local_43_6.
  ///
  /// In ro, this message translates to:
  /// **'Chimion'**
  String get recipeIng_local_43_6;

  /// No description provided for @recipeIngQty_local_43_6.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_43_6;

  /// No description provided for @recipeIng_local_43_7.
  ///
  /// In ro, this message translates to:
  /// **'Boia afumată'**
  String get recipeIng_local_43_7;

  /// No description provided for @recipeIngQty_local_43_7.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_43_7;

  /// No description provided for @recipeStep_local_43_0.
  ///
  /// In ro, this message translates to:
  /// **'Rumenește carnea tocată într-o oală mare la foc mare, apoi scoate excesul de grăsime.'**
  String get recipeStep_local_43_0;

  /// No description provided for @recipeStep_local_43_1.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa, ardeiul și usturoiul 3-4 minute în aceeași oală.'**
  String get recipeStep_local_43_1;

  /// No description provided for @recipeStep_local_43_2.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă carnea înapoi, roșiile pasate, chimionul și boia. Amestecă bine.'**
  String get recipeStep_local_43_2;

  /// No description provided for @recipeStep_local_43_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă fasolea, completează cu 100 ml apă și lasă la fiert lent 25 minute.'**
  String get recipeStep_local_43_3;

  /// No description provided for @recipeStep_local_43_4.
  ///
  /// In ro, this message translates to:
  /// **'Potrivește de sare și servește cu iaurt grecesc sau avocado feliat.'**
  String get recipeStep_local_43_4;

  /// No description provided for @recipeTitle_local_44.
  ///
  /// In ro, this message translates to:
  /// **'Overnight Oats cu Mere și Scorțișoară'**
  String get recipeTitle_local_44;

  /// No description provided for @recipeCat_local_44.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_44;

  /// No description provided for @recipeIng_local_44_0.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_44_0;

  /// No description provided for @recipeIngQty_local_44_0.
  ///
  /// In ro, this message translates to:
  /// **'60 g'**
  String get recipeIngQty_local_44_0;

  /// No description provided for @recipeIng_local_44_1.
  ///
  /// In ro, this message translates to:
  /// **'Lapte de migdale'**
  String get recipeIng_local_44_1;

  /// No description provided for @recipeIngQty_local_44_1.
  ///
  /// In ro, this message translates to:
  /// **'150 ml'**
  String get recipeIngQty_local_44_1;

  /// No description provided for @recipeIng_local_44_2.
  ///
  /// In ro, this message translates to:
  /// **'Măr'**
  String get recipeIng_local_44_2;

  /// No description provided for @recipeIngQty_local_44_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_44_2;

  /// No description provided for @recipeIng_local_44_3.
  ///
  /// In ro, this message translates to:
  /// **'Iaurt grecesc'**
  String get recipeIng_local_44_3;

  /// No description provided for @recipeIngQty_local_44_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_44_3;

  /// No description provided for @recipeIng_local_44_4.
  ///
  /// In ro, this message translates to:
  /// **'Scorțișoară'**
  String get recipeIng_local_44_4;

  /// No description provided for @recipeIngQty_local_44_4.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_44_4;

  /// No description provided for @recipeIng_local_44_5.
  ///
  /// In ro, this message translates to:
  /// **'Miere'**
  String get recipeIng_local_44_5;

  /// No description provided for @recipeIngQty_local_44_5.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_44_5;

  /// No description provided for @recipeStep_local_44_0.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă fulgii de ovăz, laptele de migdale, iaurtul, scorțișoara și mierea într-un borcan.'**
  String get recipeStep_local_44_0;

  /// No description provided for @recipeStep_local_44_1.
  ///
  /// In ro, this message translates to:
  /// **'Acoperă și pune la frigider peste noapte (minim 6 ore).'**
  String get recipeStep_local_44_1;

  /// No description provided for @recipeStep_local_44_2.
  ///
  /// In ro, this message translates to:
  /// **'Dimineața, rade mărul deasupra sau taie-l cubulețe și presară scorțișoară extra.'**
  String get recipeStep_local_44_2;

  /// No description provided for @recipeTitle_local_45.
  ///
  /// In ro, this message translates to:
  /// **'Piept de Pui la Grătar cu Legume'**
  String get recipeTitle_local_45;

  /// No description provided for @recipeCat_local_45.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_45;

  /// No description provided for @recipeIng_local_45_0.
  ///
  /// In ro, this message translates to:
  /// **'Piept de pui'**
  String get recipeIng_local_45_0;

  /// No description provided for @recipeIngQty_local_45_0.
  ///
  /// In ro, this message translates to:
  /// **'250 g'**
  String get recipeIngQty_local_45_0;

  /// No description provided for @recipeIng_local_45_1.
  ///
  /// In ro, this message translates to:
  /// **'Dovlecel'**
  String get recipeIng_local_45_1;

  /// No description provided for @recipeIngQty_local_45_1.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_45_1;

  /// No description provided for @recipeIng_local_45_2.
  ///
  /// In ro, this message translates to:
  /// **'Ardei gras'**
  String get recipeIng_local_45_2;

  /// No description provided for @recipeIngQty_local_45_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_45_2;

  /// No description provided for @recipeIng_local_45_3.
  ///
  /// In ro, this message translates to:
  /// **'Ciuperci champignon'**
  String get recipeIng_local_45_3;

  /// No description provided for @recipeIngQty_local_45_3.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_45_3;

  /// No description provided for @recipeIng_local_45_4.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline'**
  String get recipeIng_local_45_4;

  /// No description provided for @recipeIngQty_local_45_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_45_4;

  /// No description provided for @recipeIng_local_45_5.
  ///
  /// In ro, this message translates to:
  /// **'Rozmarin proaspăt'**
  String get recipeIng_local_45_5;

  /// No description provided for @recipeIngQty_local_45_5.
  ///
  /// In ro, this message translates to:
  /// **'1 crenguță'**
  String get recipeIngQty_local_45_5;

  /// No description provided for @recipeIng_local_45_6.
  ///
  /// In ro, this message translates to:
  /// **'Sare și piper'**
  String get recipeIng_local_45_6;

  /// No description provided for @recipeIngQty_local_45_6.
  ///
  /// In ro, this message translates to:
  /// **'după gust'**
  String get recipeIngQty_local_45_6;

  /// No description provided for @recipeStep_local_45_0.
  ///
  /// In ro, this message translates to:
  /// **'Marinează pieptul de pui cu ulei, rozmarin, sare și piper 10 minute.'**
  String get recipeStep_local_45_0;

  /// No description provided for @recipeStep_local_45_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie legumele în bucăți potrivite pentru grătar.'**
  String get recipeStep_local_45_1;

  /// No description provided for @recipeStep_local_45_2.
  ///
  /// In ro, this message translates to:
  /// **'Grătarește puiul 6 minute pe fiecare parte la foc mediu-mare.'**
  String get recipeStep_local_45_2;

  /// No description provided for @recipeStep_local_45_3.
  ///
  /// In ro, this message translates to:
  /// **'Grătarește legumele unse cu ulei 4-5 minute, întorcând ocazional.'**
  String get recipeStep_local_45_3;

  /// No description provided for @recipeStep_local_45_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește puiul feliat alături de legumele la grătar.'**
  String get recipeStep_local_45_4;

  /// No description provided for @recipeTitle_local_46.
  ///
  /// In ro, this message translates to:
  /// **'Huevos Rancheros Sănătoși'**
  String get recipeTitle_local_46;

  /// No description provided for @recipeCat_local_46.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun'**
  String get recipeCat_local_46;

  /// No description provided for @recipeIng_local_46_0.
  ///
  /// In ro, this message translates to:
  /// **'Ouă'**
  String get recipeIng_local_46_0;

  /// No description provided for @recipeIngQty_local_46_0.
  ///
  /// In ro, this message translates to:
  /// **'3 buc'**
  String get recipeIngQty_local_46_0;

  /// No description provided for @recipeIng_local_46_1.
  ///
  /// In ro, this message translates to:
  /// **'Tortilla de porumb'**
  String get recipeIng_local_46_1;

  /// No description provided for @recipeIngQty_local_46_1.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_46_1;

  /// No description provided for @recipeIng_local_46_2.
  ///
  /// In ro, this message translates to:
  /// **'Roșii pasate'**
  String get recipeIng_local_46_2;

  /// No description provided for @recipeIngQty_local_46_2.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_46_2;

  /// No description provided for @recipeIng_local_46_3.
  ///
  /// In ro, this message translates to:
  /// **'Fasole neagră conservă'**
  String get recipeIng_local_46_3;

  /// No description provided for @recipeIngQty_local_46_3.
  ///
  /// In ro, this message translates to:
  /// **'100 g'**
  String get recipeIngQty_local_46_3;

  /// No description provided for @recipeIng_local_46_4.
  ///
  /// In ro, this message translates to:
  /// **'Avocado'**
  String get recipeIng_local_46_4;

  /// No description provided for @recipeIngQty_local_46_4.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_46_4;

  /// No description provided for @recipeIng_local_46_5.
  ///
  /// In ro, this message translates to:
  /// **'Coriandru proaspăt'**
  String get recipeIng_local_46_5;

  /// No description provided for @recipeIngQty_local_46_5.
  ///
  /// In ro, this message translates to:
  /// **'câteva frunze'**
  String get recipeIngQty_local_46_5;

  /// No description provided for @recipeIng_local_46_6.
  ///
  /// In ro, this message translates to:
  /// **'Chimion'**
  String get recipeIng_local_46_6;

  /// No description provided for @recipeIngQty_local_46_6.
  ///
  /// In ro, this message translates to:
  /// **'½ linguriță'**
  String get recipeIngQty_local_46_6;

  /// No description provided for @recipeStep_local_46_0.
  ///
  /// In ro, this message translates to:
  /// **'Încălzește roșiile pasate cu chimionul și fasolea într-o tigaie la foc mediu.'**
  String get recipeStep_local_46_0;

  /// No description provided for @recipeStep_local_46_1.
  ///
  /// In ro, this message translates to:
  /// **'Fă 3 adâncituri în sos și sparge câte un ou în fiecare.'**
  String get recipeStep_local_46_1;

  /// No description provided for @recipeStep_local_46_2.
  ///
  /// In ro, this message translates to:
  /// **'Acoperă și gătește 5-7 minute până se coagulează ouăle.'**
  String get recipeStep_local_46_2;

  /// No description provided for @recipeStep_local_46_3.
  ///
  /// In ro, this message translates to:
  /// **'Încălzește tortillele de porumb pe grătar sau în tigaie uscată.'**
  String get recipeStep_local_46_3;

  /// No description provided for @recipeStep_local_46_4.
  ///
  /// In ro, this message translates to:
  /// **'Servește ouăle cu sos peste tortille, cu avocado feliat și coriandru.'**
  String get recipeStep_local_46_4;

  /// No description provided for @recipeTitle_local_47.
  ///
  /// In ro, this message translates to:
  /// **'Salată de Ton cu Fasole'**
  String get recipeTitle_local_47;

  /// No description provided for @recipeCat_local_47.
  ///
  /// In ro, this message translates to:
  /// **'Prânz'**
  String get recipeCat_local_47;

  /// No description provided for @recipeIng_local_47_0.
  ///
  /// In ro, this message translates to:
  /// **'Ton în apă (conservă)'**
  String get recipeIng_local_47_0;

  /// No description provided for @recipeIngQty_local_47_0.
  ///
  /// In ro, this message translates to:
  /// **'1 cutie (160 g)'**
  String get recipeIngQty_local_47_0;

  /// No description provided for @recipeIng_local_47_1.
  ///
  /// In ro, this message translates to:
  /// **'Fasole albă conservă'**
  String get recipeIng_local_47_1;

  /// No description provided for @recipeIngQty_local_47_1.
  ///
  /// In ro, this message translates to:
  /// **'150 g'**
  String get recipeIngQty_local_47_1;

  /// No description provided for @recipeIng_local_47_2.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă roșie'**
  String get recipeIng_local_47_2;

  /// No description provided for @recipeIngQty_local_47_2.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_47_2;

  /// No description provided for @recipeIng_local_47_3.
  ///
  /// In ro, this message translates to:
  /// **'Roșii'**
  String get recipeIng_local_47_3;

  /// No description provided for @recipeIngQty_local_47_3.
  ///
  /// In ro, this message translates to:
  /// **'2 buc'**
  String get recipeIngQty_local_47_3;

  /// No description provided for @recipeIng_local_47_4.
  ///
  /// In ro, this message translates to:
  /// **'Pătrunjel proaspăt'**
  String get recipeIng_local_47_4;

  /// No description provided for @recipeIngQty_local_47_4.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri tocat'**
  String get recipeIngQty_local_47_4;

  /// No description provided for @recipeIng_local_47_5.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de măsline și lămâie'**
  String get recipeIng_local_47_5;

  /// No description provided for @recipeIngQty_local_47_5.
  ///
  /// In ro, this message translates to:
  /// **'câte 1 lingură'**
  String get recipeIngQty_local_47_5;

  /// No description provided for @recipeStep_local_47_0.
  ///
  /// In ro, this message translates to:
  /// **'Scurge tonul și fasolea, pune-le într-un bol mare.'**
  String get recipeStep_local_47_0;

  /// No description provided for @recipeStep_local_47_1.
  ///
  /// In ro, this message translates to:
  /// **'Taie ceapa roșie felii subțiri și roșiile cubulețe.'**
  String get recipeStep_local_47_1;

  /// No description provided for @recipeStep_local_47_2.
  ///
  /// In ro, this message translates to:
  /// **'Combină totul, adaugă pătrunjelul, uleiul și zeama de lămâie.'**
  String get recipeStep_local_47_2;

  /// No description provided for @recipeStep_local_47_3.
  ///
  /// In ro, this message translates to:
  /// **'Amestecă ușor, condimentează cu sare și piper și servește.'**
  String get recipeStep_local_47_3;

  /// No description provided for @recipeTitle_local_48.
  ///
  /// In ro, this message translates to:
  /// **'Falafel la Cuptor cu Sos Tahini'**
  String get recipeTitle_local_48;

  /// No description provided for @recipeCat_local_48.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_48;

  /// No description provided for @recipeIng_local_48_0.
  ///
  /// In ro, this message translates to:
  /// **'Năut conservă'**
  String get recipeIng_local_48_0;

  /// No description provided for @recipeIngQty_local_48_0.
  ///
  /// In ro, this message translates to:
  /// **'400 g (scurs)'**
  String get recipeIngQty_local_48_0;

  /// No description provided for @recipeIng_local_48_1.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_48_1;

  /// No description provided for @recipeIngQty_local_48_1.
  ///
  /// In ro, this message translates to:
  /// **'½ buc'**
  String get recipeIngQty_local_48_1;

  /// No description provided for @recipeIng_local_48_2.
  ///
  /// In ro, this message translates to:
  /// **'Usturoi'**
  String get recipeIng_local_48_2;

  /// No description provided for @recipeIngQty_local_48_2.
  ///
  /// In ro, this message translates to:
  /// **'2 căței'**
  String get recipeIngQty_local_48_2;

  /// No description provided for @recipeIng_local_48_3.
  ///
  /// In ro, this message translates to:
  /// **'Pătrunjel proaspăt'**
  String get recipeIng_local_48_3;

  /// No description provided for @recipeIngQty_local_48_3.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_48_3;

  /// No description provided for @recipeIng_local_48_4.
  ///
  /// In ro, this message translates to:
  /// **'Chimion'**
  String get recipeIng_local_48_4;

  /// No description provided for @recipeIngQty_local_48_4.
  ///
  /// In ro, this message translates to:
  /// **'1 linguriță'**
  String get recipeIngQty_local_48_4;

  /// No description provided for @recipeIng_local_48_5.
  ///
  /// In ro, this message translates to:
  /// **'Făină de năut'**
  String get recipeIng_local_48_5;

  /// No description provided for @recipeIngQty_local_48_5.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_48_5;

  /// No description provided for @recipeIng_local_48_6.
  ///
  /// In ro, this message translates to:
  /// **'Tahini'**
  String get recipeIng_local_48_6;

  /// No description provided for @recipeIngQty_local_48_6.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_48_6;

  /// No description provided for @recipeStep_local_48_0.
  ///
  /// In ro, this message translates to:
  /// **'Preîncălzește cuptorul la 200°C. Pune năutul, ceapa, usturoiul, pătrunjelul și chimionul în blender.'**
  String get recipeStep_local_48_0;

  /// No description provided for @recipeStep_local_48_1.
  ///
  /// In ro, this message translates to:
  /// **'Blendează până obții o pastă grunjoasă, adaugă făina de năut și amestecă.'**
  String get recipeStep_local_48_1;

  /// No description provided for @recipeStep_local_48_2.
  ///
  /// In ro, this message translates to:
  /// **'Formează bile de mărimea unei nuci și așază-le pe tavă cu hârtie de copt.'**
  String get recipeStep_local_48_2;

  /// No description provided for @recipeStep_local_48_3.
  ///
  /// In ro, this message translates to:
  /// **'Coace 25 minute, întorcând la jumătate, până sunt aurii.'**
  String get recipeStep_local_48_3;

  /// No description provided for @recipeStep_local_48_4.
  ///
  /// In ro, this message translates to:
  /// **'Prepară sosul tahini cu apă și lămâie, servește alături de falafel.'**
  String get recipeStep_local_48_4;

  /// No description provided for @recipeTitle_local_49.
  ///
  /// In ro, this message translates to:
  /// **'Granola Făcută în Casă'**
  String get recipeTitle_local_49;

  /// No description provided for @recipeCat_local_49.
  ///
  /// In ro, this message translates to:
  /// **'Gustare'**
  String get recipeCat_local_49;

  /// No description provided for @recipeIng_local_49_0.
  ///
  /// In ro, this message translates to:
  /// **'Fulgi de ovăz'**
  String get recipeIng_local_49_0;

  /// No description provided for @recipeIngQty_local_49_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_49_0;

  /// No description provided for @recipeIng_local_49_1.
  ///
  /// In ro, this message translates to:
  /// **'Miere de albine'**
  String get recipeIng_local_49_1;

  /// No description provided for @recipeIngQty_local_49_1.
  ///
  /// In ro, this message translates to:
  /// **'3 linguri'**
  String get recipeIngQty_local_49_1;

  /// No description provided for @recipeIng_local_49_2.
  ///
  /// In ro, this message translates to:
  /// **'Ulei de cocos'**
  String get recipeIng_local_49_2;

  /// No description provided for @recipeIngQty_local_49_2.
  ///
  /// In ro, this message translates to:
  /// **'2 linguri'**
  String get recipeIngQty_local_49_2;

  /// No description provided for @recipeIng_local_49_3.
  ///
  /// In ro, this message translates to:
  /// **'Migdale'**
  String get recipeIng_local_49_3;

  /// No description provided for @recipeIngQty_local_49_3.
  ///
  /// In ro, this message translates to:
  /// **'50 g'**
  String get recipeIngQty_local_49_3;

  /// No description provided for @recipeIng_local_49_4.
  ///
  /// In ro, this message translates to:
  /// **'Semințe de floarea soarelui'**
  String get recipeIng_local_49_4;

  /// No description provided for @recipeIngQty_local_49_4.
  ///
  /// In ro, this message translates to:
  /// **'30 g'**
  String get recipeIngQty_local_49_4;

  /// No description provided for @recipeIng_local_49_5.
  ///
  /// In ro, this message translates to:
  /// **'Stafide'**
  String get recipeIng_local_49_5;

  /// No description provided for @recipeIngQty_local_49_5.
  ///
  /// In ro, this message translates to:
  /// **'40 g'**
  String get recipeIngQty_local_49_5;

  /// No description provided for @recipeStep_local_49_0.
  ///
  /// In ro, this message translates to:
  /// **'Preîncălzește cuptorul la 160°C. Amestecă fulgii de ovăz cu migdalele tocate și semințele.'**
  String get recipeStep_local_49_0;

  /// No description provided for @recipeStep_local_49_1.
  ///
  /// In ro, this message translates to:
  /// **'Încălzește mierea cu uleiul de cocos și toarnă peste amestecul uscat.'**
  String get recipeStep_local_49_1;

  /// No description provided for @recipeStep_local_49_2.
  ///
  /// In ro, this message translates to:
  /// **'Întinde uniform pe o tavă de copt și coace 20 minute, amestecând la jumătate.'**
  String get recipeStep_local_49_2;

  /// No description provided for @recipeStep_local_49_3.
  ///
  /// In ro, this message translates to:
  /// **'Lasă să se răcească complet, adaugă stafidele și depozitează în borcan ermetic.'**
  String get recipeStep_local_49_3;

  /// No description provided for @recipeTitle_local_50.
  ///
  /// In ro, this message translates to:
  /// **'Risotto cu Ciuperci'**
  String get recipeTitle_local_50;

  /// No description provided for @recipeCat_local_50.
  ///
  /// In ro, this message translates to:
  /// **'Cină'**
  String get recipeCat_local_50;

  /// No description provided for @recipeIng_local_50_0.
  ///
  /// In ro, this message translates to:
  /// **'Orez arborio'**
  String get recipeIng_local_50_0;

  /// No description provided for @recipeIngQty_local_50_0.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_50_0;

  /// No description provided for @recipeIng_local_50_1.
  ///
  /// In ro, this message translates to:
  /// **'Ciuperci champignon'**
  String get recipeIng_local_50_1;

  /// No description provided for @recipeIngQty_local_50_1.
  ///
  /// In ro, this message translates to:
  /// **'200 g'**
  String get recipeIngQty_local_50_1;

  /// No description provided for @recipeIng_local_50_2.
  ///
  /// In ro, this message translates to:
  /// **'Ceapă'**
  String get recipeIng_local_50_2;

  /// No description provided for @recipeIngQty_local_50_2.
  ///
  /// In ro, this message translates to:
  /// **'1 buc'**
  String get recipeIngQty_local_50_2;

  /// No description provided for @recipeIng_local_50_3.
  ///
  /// In ro, this message translates to:
  /// **'Vin alb sec'**
  String get recipeIng_local_50_3;

  /// No description provided for @recipeIngQty_local_50_3.
  ///
  /// In ro, this message translates to:
  /// **'100 ml'**
  String get recipeIngQty_local_50_3;

  /// No description provided for @recipeIng_local_50_4.
  ///
  /// In ro, this message translates to:
  /// **'Bulion de legume'**
  String get recipeIng_local_50_4;

  /// No description provided for @recipeIngQty_local_50_4.
  ///
  /// In ro, this message translates to:
  /// **'600 ml (cald)'**
  String get recipeIngQty_local_50_4;

  /// No description provided for @recipeIng_local_50_5.
  ///
  /// In ro, this message translates to:
  /// **'Parmezan'**
  String get recipeIng_local_50_5;

  /// No description provided for @recipeIngQty_local_50_5.
  ///
  /// In ro, this message translates to:
  /// **'40 g'**
  String get recipeIngQty_local_50_5;

  /// No description provided for @recipeIng_local_50_6.
  ///
  /// In ro, this message translates to:
  /// **'Unt'**
  String get recipeIng_local_50_6;

  /// No description provided for @recipeIngQty_local_50_6.
  ///
  /// In ro, this message translates to:
  /// **'20 g'**
  String get recipeIngQty_local_50_6;

  /// No description provided for @recipeStep_local_50_0.
  ///
  /// In ro, this message translates to:
  /// **'Călește ceapa tăiată mărunt în unt 3 minute. Adaugă ciupercile feliate și gătește 5 minute.'**
  String get recipeStep_local_50_0;

  /// No description provided for @recipeStep_local_50_1.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă orezul arborio și prăjește 2 minute amestecând continuu.'**
  String get recipeStep_local_50_1;

  /// No description provided for @recipeStep_local_50_2.
  ///
  /// In ro, this message translates to:
  /// **'Toarnă vinul alb și amestecă până se absoarbe complet.'**
  String get recipeStep_local_50_2;

  /// No description provided for @recipeStep_local_50_3.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă bulionul cald câte un polonic, amestecând des, timp de 18-20 minute.'**
  String get recipeStep_local_50_3;

  /// No description provided for @recipeStep_local_50_4.
  ///
  /// In ro, this message translates to:
  /// **'Ia oala de pe foc, adaugă parmezanul ras, amestecă și servește imediat.'**
  String get recipeStep_local_50_4;

  /// No description provided for @socialFollowers.
  ///
  /// In ro, this message translates to:
  /// **'Urmăritori'**
  String get socialFollowers;

  /// No description provided for @socialFollowing.
  ///
  /// In ro, this message translates to:
  /// **'Urmărești'**
  String get socialFollowing;

  /// No description provided for @socialStreak.
  ///
  /// In ro, this message translates to:
  /// **'Serie'**
  String get socialStreak;

  /// No description provided for @socialFollow.
  ///
  /// In ro, this message translates to:
  /// **'Urmărește'**
  String get socialFollow;

  /// No description provided for @socialUnfollow.
  ///
  /// In ro, this message translates to:
  /// **'Nu mai urmări'**
  String get socialUnfollow;

  /// No description provided for @socialUserRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețetele utilizatorului'**
  String get socialUserRecipes;

  /// No description provided for @socialCommunity.
  ///
  /// In ro, this message translates to:
  /// **'Comunitate'**
  String get socialCommunity;

  /// No description provided for @socialMyRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețetele mele'**
  String get socialMyRecipes;

  /// No description provided for @socialSearchUsers.
  ///
  /// In ro, this message translates to:
  /// **'Caută utilizatori'**
  String get socialSearchUsers;

  /// No description provided for @socialSearchHint.
  ///
  /// In ro, this message translates to:
  /// **'Caută după nume...'**
  String get socialSearchHint;

  /// No description provided for @socialNoUsers.
  ///
  /// In ro, this message translates to:
  /// **'Niciun utilizator găsit'**
  String get socialNoUsers;

  /// No description provided for @socialFollowersList.
  ///
  /// In ro, this message translates to:
  /// **'Urmăritori'**
  String get socialFollowersList;

  /// No description provided for @socialFollowingList.
  ///
  /// In ro, this message translates to:
  /// **'Urmărești'**
  String get socialFollowingList;

  /// No description provided for @socialNoFollowers.
  ///
  /// In ro, this message translates to:
  /// **'Niciun urmăritor încă'**
  String get socialNoFollowers;

  /// No description provided for @socialNoFollowing.
  ///
  /// In ro, this message translates to:
  /// **'Nu urmărești pe nimeni'**
  String get socialNoFollowing;

  /// No description provided for @socialPublicRecipe.
  ///
  /// In ro, this message translates to:
  /// **'Rețetă publică'**
  String get socialPublicRecipe;

  /// No description provided for @socialPublicRecipeDesc.
  ///
  /// In ro, this message translates to:
  /// **'Vizibilă pentru comunitate'**
  String get socialPublicRecipeDesc;

  /// No description provided for @socialCommunityRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețete din comunitate'**
  String get socialCommunityRecipes;

  /// No description provided for @socialNoCommunityRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Nicio rețetă din comunitate încă'**
  String get socialNoCommunityRecipes;

  /// No description provided for @socialComingSoon.
  ///
  /// In ro, this message translates to:
  /// **'Rețete din comunitate - în curând'**
  String get socialComingSoon;

  /// No description provided for @socialComingSoonDesc.
  ///
  /// In ro, this message translates to:
  /// **'Împărtășește și descoperă rețete de la comunitatea Calora Ai'**
  String get socialComingSoonDesc;

  /// No description provided for @socialProfileFollowers.
  ///
  /// In ro, this message translates to:
  /// **'{count} urmăritori'**
  String socialProfileFollowers(int count);

  /// No description provided for @socialProfileFollowing.
  ///
  /// In ro, this message translates to:
  /// **'{count} urmăriți'**
  String socialProfileFollowing(int count);

  /// No description provided for @notifSettingsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Setări notificări'**
  String get notifSettingsTitle;

  /// No description provided for @notifMealReminders.
  ///
  /// In ro, this message translates to:
  /// **'Remindere mese'**
  String get notifMealReminders;

  /// No description provided for @notifMealRemindersDesc.
  ///
  /// In ro, this message translates to:
  /// **'Primește notificări la orele meselor tale'**
  String get notifMealRemindersDesc;

  /// No description provided for @notifWaterReminders.
  ///
  /// In ro, this message translates to:
  /// **'Remindere apă'**
  String get notifWaterReminders;

  /// No description provided for @notifWaterRemindersDesc.
  ///
  /// In ro, this message translates to:
  /// **'Un reminder la fiecare 2 ore să bei apă'**
  String get notifWaterRemindersDesc;

  /// No description provided for @notifDailySummary.
  ///
  /// In ro, this message translates to:
  /// **'Sumar zilnic'**
  String get notifDailySummary;

  /// No description provided for @notifDailySummaryDesc.
  ///
  /// In ro, this message translates to:
  /// **'Primește un sumar la ora 20:00'**
  String get notifDailySummaryDesc;

  /// No description provided for @notifBreakfastTime.
  ///
  /// In ro, this message translates to:
  /// **'Ora mic dejun'**
  String get notifBreakfastTime;

  /// No description provided for @notifLunchTime.
  ///
  /// In ro, this message translates to:
  /// **'Ora prânz'**
  String get notifLunchTime;

  /// No description provided for @notifDinnerTime.
  ///
  /// In ro, this message translates to:
  /// **'Ora cină'**
  String get notifDinnerTime;

  /// No description provided for @notifSnackTime.
  ///
  /// In ro, this message translates to:
  /// **'Ora gustare'**
  String get notifSnackTime;

  /// No description provided for @notifMealReminderTitle.
  ///
  /// In ro, this message translates to:
  /// **'E timpul pentru masă!'**
  String get notifMealReminderTitle;

  /// No description provided for @notifMealReminderBody.
  ///
  /// In ro, this message translates to:
  /// **'Nu uita să îți loghezi masa.'**
  String get notifMealReminderBody;

  /// No description provided for @notifWaterReminderTitle.
  ///
  /// In ro, this message translates to:
  /// **'Bea apă!'**
  String get notifWaterReminderTitle;

  /// No description provided for @notifWaterReminderBody.
  ///
  /// In ro, this message translates to:
  /// **'Un pahar de apă te ține în formă.'**
  String get notifWaterReminderBody;

  /// No description provided for @notifDailySummaryTitle.
  ///
  /// In ro, this message translates to:
  /// **'Sumarul tău de azi'**
  String get notifDailySummaryTitle;

  /// No description provided for @notifDailySummaryBody.
  ///
  /// In ro, this message translates to:
  /// **'Verifică progresul de azi în Calora Ai!'**
  String get notifDailySummaryBody;

  /// No description provided for @achievementUnlockedTitle.
  ///
  /// In ro, this message translates to:
  /// **'Realizare deblocată!'**
  String get achievementUnlockedTitle;

  /// No description provided for @achievementFirstMeal.
  ///
  /// In ro, this message translates to:
  /// **'Prima masă loggată'**
  String get achievementFirstMeal;

  /// No description provided for @achievementStreak7.
  ///
  /// In ro, this message translates to:
  /// **'7 zile consecutive'**
  String get achievementStreak7;

  /// No description provided for @achievementStreak30.
  ///
  /// In ro, this message translates to:
  /// **'30 zile consecutive'**
  String get achievementStreak30;

  /// No description provided for @achievementMeals100.
  ///
  /// In ro, this message translates to:
  /// **'100 de mese loggate'**
  String get achievementMeals100;

  /// No description provided for @achievementFirstRecipe.
  ///
  /// In ro, this message translates to:
  /// **'Prima rețetă creată'**
  String get achievementFirstRecipe;

  /// No description provided for @achievementFirstFollow.
  ///
  /// In ro, this message translates to:
  /// **'Primul prieten urmărit'**
  String get achievementFirstFollow;

  /// No description provided for @achievementWellnessComplete.
  ///
  /// In ro, this message translates to:
  /// **'Wellness complet'**
  String get achievementWellnessComplete;

  /// No description provided for @achievementWeightGoal.
  ///
  /// In ro, this message translates to:
  /// **'Obiectiv de greutate atins'**
  String get achievementWeightGoal;

  /// No description provided for @reportsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Rapoarte'**
  String get reportsTitle;

  /// No description provided for @reportsWeekly.
  ///
  /// In ro, this message translates to:
  /// **'Săptămânal'**
  String get reportsWeekly;

  /// No description provided for @reportsMonthly.
  ///
  /// In ro, this message translates to:
  /// **'Lunar'**
  String get reportsMonthly;

  /// No description provided for @reportsAverageCalories.
  ///
  /// In ro, this message translates to:
  /// **'Media caloriilor'**
  String get reportsAverageCalories;

  /// No description provided for @reportsTotalMeals.
  ///
  /// In ro, this message translates to:
  /// **'Mese loggate'**
  String get reportsTotalMeals;

  /// No description provided for @reportsDaysLogged.
  ///
  /// In ro, this message translates to:
  /// **'Zile loggate'**
  String get reportsDaysLogged;

  /// No description provided for @reportsBestDay.
  ///
  /// In ro, this message translates to:
  /// **'Cea mai bună zi'**
  String get reportsBestDay;

  /// No description provided for @reportsCaloriesPerDay.
  ///
  /// In ro, this message translates to:
  /// **'Calorii / zi'**
  String get reportsCaloriesPerDay;

  /// No description provided for @reportsMacroBreakdown.
  ///
  /// In ro, this message translates to:
  /// **'Macro-nutrienți'**
  String get reportsMacroBreakdown;

  /// No description provided for @reportsVsPreviousWeek.
  ///
  /// In ro, this message translates to:
  /// **'vs. săptămâna trecută'**
  String get reportsVsPreviousWeek;

  /// No description provided for @reportsVsPreviousMonth.
  ///
  /// In ro, this message translates to:
  /// **'vs. luna trecută'**
  String get reportsVsPreviousMonth;

  /// No description provided for @reportsNoData.
  ///
  /// In ro, this message translates to:
  /// **'Nu sunt date suficiente'**
  String get reportsNoData;

  /// No description provided for @reportsViewReports.
  ///
  /// In ro, this message translates to:
  /// **'Vezi rapoarte'**
  String get reportsViewReports;

  /// No description provided for @reportsInsights.
  ///
  /// In ro, this message translates to:
  /// **'Observații'**
  String get reportsInsights;

  /// No description provided for @insightWeekendMore.
  ///
  /// In ro, this message translates to:
  /// **'Mănânci mai mult în weekend'**
  String get insightWeekendMore;

  /// No description provided for @insightProteinLow.
  ///
  /// In ro, this message translates to:
  /// **'Aportul de proteine este sub țintă'**
  String get insightProteinLow;

  /// No description provided for @insightGreatConsistency.
  ///
  /// In ro, this message translates to:
  /// **'Consistență excelentă!'**
  String get insightGreatConsistency;

  /// No description provided for @insightCaloriesOnTarget.
  ///
  /// In ro, this message translates to:
  /// **'Calorii pe țintă -- continuă tot așa!'**
  String get insightCaloriesOnTarget;

  /// No description provided for @insightCaloriesOver.
  ///
  /// In ro, this message translates to:
  /// **'Depășești ușor ținta de calorii zilnice'**
  String get insightCaloriesOver;

  /// No description provided for @insightFatHigh.
  ///
  /// In ro, this message translates to:
  /// **'Consumul de grăsimi este peste țintă'**
  String get insightFatHigh;

  /// No description provided for @insightImprovingTrend.
  ///
  /// In ro, this message translates to:
  /// **'Tendință în ameliorare față de perioada anterioară'**
  String get insightImprovingTrend;

  /// No description provided for @insightLowLogging.
  ///
  /// In ro, this message translates to:
  /// **'Încearcă să loghezi mesele mai constant'**
  String get insightLowLogging;

  /// No description provided for @wellnessStreakExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Zile consecutive în care ai logat mese'**
  String get wellnessStreakExplanation;

  /// No description provided for @wellnessStreakTip.
  ///
  /// In ro, this message translates to:
  /// **'Loghează mese zilnic pentru a construi seria'**
  String get wellnessStreakTip;

  /// No description provided for @wellnessExerciseExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții de wellness completate azi'**
  String get wellnessExerciseExplanation;

  /// No description provided for @wellnessExerciseTip.
  ///
  /// In ro, this message translates to:
  /// **'Completează toate exercițiile zilnice pentru punctaj maxim'**
  String get wellnessExerciseTip;

  /// No description provided for @wellnessNutritionExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Cât de aproape ești de ținta de calorii'**
  String get wellnessNutritionExplanation;

  /// No description provided for @wellnessNutritionTip.
  ///
  /// In ro, this message translates to:
  /// **'Menține-te între 90-110% din ținta zilnică'**
  String get wellnessNutritionTip;

  /// No description provided for @wellnessConsistencyExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Consistența urmăririi pe termen lung'**
  String get wellnessConsistencyExplanation;

  /// No description provided for @wellnessConsistencyTip.
  ///
  /// In ro, this message translates to:
  /// **'Cu cât seria e mai lungă, cu atât crește scorul'**
  String get wellnessConsistencyTip;

  /// No description provided for @wellnessWhatIsLongevity.
  ///
  /// In ro, this message translates to:
  /// **'Ce este Scorul de Longevitate?'**
  String get wellnessWhatIsLongevity;

  /// No description provided for @wellnessTapToLearnMore.
  ///
  /// In ro, this message translates to:
  /// **'Apasă pentru a afla mai multe'**
  String get wellnessTapToLearnMore;

  /// No description provided for @wellnessInfoWellnessTitle.
  ///
  /// In ro, this message translates to:
  /// **'Angajament pentru wellness'**
  String get wellnessInfoWellnessTitle;

  /// No description provided for @wellnessInfoWellnessDesc.
  ///
  /// In ro, this message translates to:
  /// **'Scorul de Longevitate reflectă cât de constant urmărești mesele, completezi exerciții și te menții pe țintă cu nutriția. Este nota ta zilnică de wellness.'**
  String get wellnessInfoWellnessDesc;

  /// No description provided for @wellnessInfoBioAgeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Vârsta biologică'**
  String get wellnessInfoBioAgeTitle;

  /// No description provided for @wellnessInfoBioAgeDesc.
  ///
  /// In ro, this message translates to:
  /// **'Pe baza scorului tău, estimăm o vârstă biologică mai tânără decât vârsta reală. Scor mai mare = mai mulți ani scăzuți.'**
  String get wellnessInfoBioAgeDesc;

  /// No description provided for @wellnessInfoBreakdownTitle.
  ///
  /// In ro, this message translates to:
  /// **'Defalcarea categoriilor'**
  String get wellnessInfoBreakdownTitle;

  /// No description provided for @wellnessInfoBreakdownDesc.
  ///
  /// In ro, this message translates to:
  /// **'Nutriție (20p) + Hidratare (10p) + Mișcare (20p) + Somn (20p) + Recuperare (10p) + Consistență (20p) = 100 puncte. Media ultimelor 7 zile.'**
  String get wellnessInfoBreakdownDesc;

  /// No description provided for @wellnessYearsYounger.
  ///
  /// In ro, this message translates to:
  /// **'-{years} ani'**
  String wellnessYearsYounger(int years);

  /// No description provided for @wellnessScoreHydration.
  ///
  /// In ro, this message translates to:
  /// **'Hidratare'**
  String get wellnessScoreHydration;

  /// No description provided for @wellnessScoreMovement.
  ///
  /// In ro, this message translates to:
  /// **'Mișcare'**
  String get wellnessScoreMovement;

  /// No description provided for @wellnessScoreRecovery.
  ///
  /// In ro, this message translates to:
  /// **'Recuperare'**
  String get wellnessScoreRecovery;

  /// No description provided for @wellnessHydrationExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Consumul zilnic de apă vs targetul tău'**
  String get wellnessHydrationExplanation;

  /// No description provided for @wellnessHydrationTip.
  ///
  /// In ro, this message translates to:
  /// **'Bea minim 8 pahare de apă pe zi'**
  String get wellnessHydrationTip;

  /// No description provided for @wellnessMovementExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Pași din Apple Health + exerciții completate'**
  String get wellnessMovementExplanation;

  /// No description provided for @wellnessMovementExplanationNoHK.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții completate azi'**
  String get wellnessMovementExplanationNoHK;

  /// No description provided for @wellnessMovementTip.
  ///
  /// In ro, this message translates to:
  /// **'Țintește 8.000 de pași și completează toate exercițiile'**
  String get wellnessMovementTip;

  /// No description provided for @wellnessRecoveryExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Puls de odihnă + HRV de pe Apple Watch'**
  String get wellnessRecoveryExplanation;

  /// No description provided for @wellnessRecoveryTip.
  ///
  /// In ro, this message translates to:
  /// **'Somnul bun și gestionarea stresului îmbunătățesc recuperarea'**
  String get wellnessRecoveryTip;

  /// No description provided for @wellnessConnectAppleHealth.
  ///
  /// In ro, this message translates to:
  /// **'Conectează Apple Health'**
  String get wellnessConnectAppleHealth;

  /// No description provided for @wellnessConnectAppleHealthDesc.
  ///
  /// In ro, this message translates to:
  /// **'Obține pași, somn, ritm cardiac și HRV pentru un scor de longevitate mai precis'**
  String get wellnessConnectAppleHealthDesc;

  /// No description provided for @wellnessBuildingScore.
  ///
  /// In ro, this message translates to:
  /// **'Se construiește scorul tău'**
  String get wellnessBuildingScore;

  /// No description provided for @wellnessBuildingScoreDesc.
  ///
  /// In ro, this message translates to:
  /// **'{days} din 7 zile înregistrate. Continuă să loghezi pentru a debloca scorul de longevitate!'**
  String wellnessBuildingScoreDesc(int days);

  /// No description provided for @dayMon.
  ///
  /// In ro, this message translates to:
  /// **'L'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In ro, this message translates to:
  /// **'M'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In ro, this message translates to:
  /// **'M'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In ro, this message translates to:
  /// **'J'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In ro, this message translates to:
  /// **'V'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In ro, this message translates to:
  /// **'S'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In ro, this message translates to:
  /// **'D'**
  String get daySun;

  /// No description provided for @proverbEdimusUtVivamus.
  ///
  /// In ro, this message translates to:
  /// **'Mâncăm ca să trăim, nu trăim ca să mâncăm'**
  String get proverbEdimusUtVivamus;

  /// No description provided for @proverbValetudobonum.
  ///
  /// In ro, this message translates to:
  /// **'Sănătatea e cel mai mare bun'**
  String get proverbValetudobonum;

  /// No description provided for @proverbNaturaNonFacit.
  ///
  /// In ro, this message translates to:
  /// **'Natura nu face salturi, progresul e gradual'**
  String get proverbNaturaNonFacit;

  /// No description provided for @proverbViresAcquirit.
  ///
  /// In ro, this message translates to:
  /// **'Câștigă putere pe măsură ce înaintează'**
  String get proverbViresAcquirit;

  /// No description provided for @proverbAnimaSana.
  ///
  /// In ro, this message translates to:
  /// **'Un suflet sănătos într-un corp sănătos'**
  String get proverbAnimaSana;

  /// No description provided for @proverbQuiBeneBibit.
  ///
  /// In ro, this message translates to:
  /// **'Cine bea bine, doarme bine'**
  String get proverbQuiBeneBibit;

  /// No description provided for @proverbMediceCura.
  ///
  /// In ro, this message translates to:
  /// **'Doctore, vindecă-te pe tine însuți'**
  String get proverbMediceCura;

  /// No description provided for @proverbNonEstVivere.
  ///
  /// In ro, this message translates to:
  /// **'A trăi nu e viață, ci a fi sănătos'**
  String get proverbNonEstVivere;

  /// No description provided for @proverbSanusPerAquam.
  ///
  /// In ro, this message translates to:
  /// **'Sănătate prin apă'**
  String get proverbSanusPerAquam;

  /// No description provided for @proverbSimiliaSimilibus.
  ///
  /// In ro, this message translates to:
  /// **'Asemănătorul se vindecă prin asemănător'**
  String get proverbSimiliaSimilibus;

  /// No description provided for @proverbVitaBrevis.
  ///
  /// In ro, this message translates to:
  /// **'Viața e scurtă, arta e lungă'**
  String get proverbVitaBrevis;

  /// No description provided for @proverbMensAgitat.
  ///
  /// In ro, this message translates to:
  /// **'Mintea pune în mișcare materia'**
  String get proverbMensAgitat;

  /// No description provided for @proverbLaborOmniaVincit.
  ///
  /// In ro, this message translates to:
  /// **'Munca învinge totul'**
  String get proverbLaborOmniaVincit;

  /// No description provided for @proverbCitiusAltiusFortius.
  ///
  /// In ro, this message translates to:
  /// **'Mai rapid, mai sus, mai puternic'**
  String get proverbCitiusAltiusFortius;

  /// No description provided for @proverbCibusEstMedicina.
  ///
  /// In ro, this message translates to:
  /// **'Lasă mâncarea să-ți fie medicament'**
  String get proverbCibusEstMedicina;

  /// No description provided for @proverbVincitQuiPatitur.
  ///
  /// In ro, this message translates to:
  /// **'Învinge cel care rabdă'**
  String get proverbVincitQuiPatitur;

  /// No description provided for @proverbTempusFugit.
  ///
  /// In ro, this message translates to:
  /// **'Timpul zboară, fă mișcare azi'**
  String get proverbTempusFugit;

  /// No description provided for @proverbCarpeDiem.
  ///
  /// In ro, this message translates to:
  /// **'Profită de ziua de azi'**
  String get proverbCarpeDiem;

  /// No description provided for @profileChangeName.
  ///
  /// In ro, this message translates to:
  /// **'Schimbă numele'**
  String get profileChangeName;

  /// No description provided for @profileYourName.
  ///
  /// In ro, this message translates to:
  /// **'Numele tău'**
  String get profileYourName;

  /// No description provided for @profileGoalLabel.
  ///
  /// In ro, this message translates to:
  /// **'Obiectiv'**
  String get profileGoalLabel;

  /// No description provided for @profileGoalQuestion.
  ///
  /// In ro, this message translates to:
  /// **'Care e obiectivul tău?'**
  String get profileGoalQuestion;

  /// No description provided for @profilePlanRecalculate.
  ///
  /// In ro, this message translates to:
  /// **'Planul tău se va recalcula automat'**
  String get profilePlanRecalculate;

  /// No description provided for @profileAlreadyThere.
  ///
  /// In ro, this message translates to:
  /// **'Ești deja acolo!'**
  String get profileAlreadyThere;

  /// No description provided for @profileEstimateMonth.
  ///
  /// In ro, this message translates to:
  /// **'~1 lună'**
  String get profileEstimateMonth;

  /// No description provided for @profileEstimateMonths.
  ///
  /// In ro, this message translates to:
  /// **'~{count} luni'**
  String profileEstimateMonths(int count);

  /// No description provided for @profileCurrentWeight.
  ///
  /// In ro, this message translates to:
  /// **'Greutatea ta actuală: {weight} kg'**
  String profileCurrentWeight(String weight);

  /// No description provided for @profileTargetWeight.
  ///
  /// In ro, this message translates to:
  /// **'Greutatea dorită (kg)'**
  String get profileTargetWeight;

  /// No description provided for @profileEstimateLabel.
  ///
  /// In ro, this message translates to:
  /// **'Estimare: {estimate}'**
  String profileEstimateLabel(String estimate);

  /// No description provided for @profileNewPlan.
  ///
  /// In ro, this message translates to:
  /// **'Noul tău plan'**
  String get profileNewPlan;

  /// No description provided for @profileKcalPerDay.
  ///
  /// In ro, this message translates to:
  /// **'kcal / zi'**
  String get profileKcalPerDay;

  /// No description provided for @profileTips.
  ///
  /// In ro, this message translates to:
  /// **'Sfaturi'**
  String get profileTips;

  /// No description provided for @profileConfirmGoal.
  ///
  /// In ro, this message translates to:
  /// **'Confirmă obiectivul'**
  String get profileConfirmGoal;

  /// No description provided for @goalDescSlabesc.
  ///
  /// In ro, this message translates to:
  /// **'Deficit caloric de ~500 kcal/zi. Focus pe proteine mari pentru a păstra masa musculară.'**
  String get goalDescSlabesc;

  /// No description provided for @goalDescMentin.
  ///
  /// In ro, this message translates to:
  /// **'Calorii la nivel TDEE. Echilibru între macro-nutrienți pentru stabilitate.'**
  String get goalDescMentin;

  /// No description provided for @goalDescMasa.
  ///
  /// In ro, this message translates to:
  /// **'Surplus caloric de ~300 kcal/zi. Proteine ridicate + antrenament de forță.'**
  String get goalDescMasa;

  /// No description provided for @goalDescRemodelare.
  ///
  /// In ro, this message translates to:
  /// **'Calorii la nivel TDEE cu proteine mari. Înlocuiești grăsimea cu mușchi.'**
  String get goalDescRemodelare;

  /// No description provided for @goalDescLongevitate.
  ///
  /// In ro, this message translates to:
  /// **'Ușor deficit caloric (~200 kcal). Dietă anti-inflamatorie, bogată în nutrienți.'**
  String get goalDescLongevitate;

  /// No description provided for @goalDescPerformanta.
  ///
  /// In ro, this message translates to:
  /// **'Surplus caloric de ~400 kcal/zi. Carbohidrați mari pentru energie și recuperare.'**
  String get goalDescPerformanta;

  /// No description provided for @goalTipSlabesc1.
  ///
  /// In ro, this message translates to:
  /// **'Mese mici și dese'**
  String get goalTipSlabesc1;

  /// No description provided for @goalTipSlabesc2.
  ///
  /// In ro, this message translates to:
  /// **'Proteine la fiecare masă'**
  String get goalTipSlabesc2;

  /// No description provided for @goalTipSlabesc3.
  ///
  /// In ro, this message translates to:
  /// **'Hidratare 2-3L/zi'**
  String get goalTipSlabesc3;

  /// No description provided for @goalTipMentin1.
  ///
  /// In ro, this message translates to:
  /// **'Consistență zilnică'**
  String get goalTipMentin1;

  /// No description provided for @goalTipMentin2.
  ///
  /// In ro, this message translates to:
  /// **'Varietate în alimentație'**
  String get goalTipMentin2;

  /// No description provided for @goalTipMentin3.
  ///
  /// In ro, this message translates to:
  /// **'Sport moderat'**
  String get goalTipMentin3;

  /// No description provided for @goalTipMasa1.
  ///
  /// In ro, this message translates to:
  /// **'Post-workout: proteine + carbs'**
  String get goalTipMasa1;

  /// No description provided for @goalTipMasa2.
  ///
  /// In ro, this message translates to:
  /// **'Somn 7-8h pentru recuperare'**
  String get goalTipMasa2;

  /// No description provided for @goalTipMasa3.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament progresiv'**
  String get goalTipMasa3;

  /// No description provided for @goalTipRemodelare1.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament de forță 4x/săpt'**
  String get goalTipRemodelare1;

  /// No description provided for @goalTipRemodelare2.
  ///
  /// In ro, this message translates to:
  /// **'Proteine 2g/kg corp'**
  String get goalTipRemodelare2;

  /// No description provided for @goalTipRemodelare3.
  ///
  /// In ro, this message translates to:
  /// **'Răbdare — durează 3-6 luni'**
  String get goalTipRemodelare3;

  /// No description provided for @goalTipLongevitate1.
  ///
  /// In ro, this message translates to:
  /// **'Legume colorate zilnic'**
  String get goalTipLongevitate1;

  /// No description provided for @goalTipLongevitate2.
  ///
  /// In ro, this message translates to:
  /// **'Pește gras 2x/săpt'**
  String get goalTipLongevitate2;

  /// No description provided for @goalTipLongevitate3.
  ///
  /// In ro, this message translates to:
  /// **'Mers pe jos 30 min/zi'**
  String get goalTipLongevitate3;

  /// No description provided for @goalTipPerformanta1.
  ///
  /// In ro, this message translates to:
  /// **'Carbs înainte de antrenament'**
  String get goalTipPerformanta1;

  /// No description provided for @goalTipPerformanta2.
  ///
  /// In ro, this message translates to:
  /// **'Recuperare activă'**
  String get goalTipPerformanta2;

  /// No description provided for @goalTipPerformanta3.
  ///
  /// In ro, this message translates to:
  /// **'Periodizare nutrițională'**
  String get goalTipPerformanta3;

  /// No description provided for @authPasswordNeedsUppercase.
  ///
  /// In ro, this message translates to:
  /// **'Parola trebuie să conțină cel puțin o literă mare'**
  String get authPasswordNeedsUppercase;

  /// No description provided for @authPasswordNeedsNumber.
  ///
  /// In ro, this message translates to:
  /// **'Parola trebuie să conțină cel puțin o cifră'**
  String get authPasswordNeedsNumber;

  /// No description provided for @authPasswordNeedsSpecial.
  ///
  /// In ro, this message translates to:
  /// **'Parola trebuie să conțină cel puțin un caracter special'**
  String get authPasswordNeedsSpecial;

  /// No description provided for @authSignInWithApple.
  ///
  /// In ro, this message translates to:
  /// **'Continuă cu Apple'**
  String get authSignInWithApple;

  /// No description provided for @authSignInWithGoogle.
  ///
  /// In ro, this message translates to:
  /// **'Continuă cu Google'**
  String get authSignInWithGoogle;

  /// No description provided for @authOrDivider.
  ///
  /// In ro, this message translates to:
  /// **'sau'**
  String get authOrDivider;

  /// No description provided for @authLegalNotice.
  ///
  /// In ro, this message translates to:
  /// **'Prin autentificare, ești de acord cu Politica de Confidențialitate și Termenii de Utilizare.'**
  String get authLegalNotice;

  /// No description provided for @profilePrivacyPolicy.
  ///
  /// In ro, this message translates to:
  /// **'Politica de confidențialitate'**
  String get profilePrivacyPolicy;

  /// No description provided for @profileDeleteAccount.
  ///
  /// In ro, this message translates to:
  /// **'Șterge contul'**
  String get profileDeleteAccount;

  /// No description provided for @profileDeleteAccountTitle.
  ///
  /// In ro, this message translates to:
  /// **'Ștergi contul?'**
  String get profileDeleteAccountTitle;

  /// No description provided for @profileDeleteAccountConfirm.
  ///
  /// In ro, this message translates to:
  /// **'Această acțiune va șterge permanent contul tău și toate datele asociate. Nu poate fi anulată.'**
  String get profileDeleteAccountConfirm;

  /// No description provided for @profileDeleteAccountAction.
  ///
  /// In ro, this message translates to:
  /// **'Șterge'**
  String get profileDeleteAccountAction;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In ro, this message translates to:
  /// **'Politica de Confidențialitate'**
  String get privacyPolicyTitle;

  /// No description provided for @privacyLastUpdated.
  ///
  /// In ro, this message translates to:
  /// **'Ultima actualizare: Martie 2026'**
  String get privacyLastUpdated;

  /// No description provided for @privacySection1Title.
  ///
  /// In ro, this message translates to:
  /// **'1. Informații colectate'**
  String get privacySection1Title;

  /// No description provided for @privacySection1Body.
  ///
  /// In ro, this message translates to:
  /// **'Colectăm informațiile pe care le furnizezi: nume, email, vârstă, greutate, înălțime, sex, obiective alimentare și poze cu mese. De asemenea, colectăm date Apple Health (pași, ritm cardiac, HRV) dacă acorzi permisiunea. Pozele cu mese sunt analizate de AI pentru a estima conținutul nutrițional și nu sunt stocate permanent pe serverele noastre.'**
  String get privacySection1Body;

  /// No description provided for @privacySection2Title.
  ///
  /// In ro, this message translates to:
  /// **'2. Cum folosim informațiile'**
  String get privacySection2Title;

  /// No description provided for @privacySection2Body.
  ///
  /// In ro, this message translates to:
  /// **'Datele tale sunt folosite pentru: calculul obiectivelor personalizate de calorii și macronutrienți, urmărirea progresului nutrițional și wellness, calculul scorului de longevitate și oferirea de informații alimentare bazate pe AI. Nu vindem datele tale personale terților.'**
  String get privacySection2Body;

  /// No description provided for @privacySection3Title.
  ///
  /// In ro, this message translates to:
  /// **'3. Stocarea și securitatea datelor'**
  String get privacySection3Title;

  /// No description provided for @privacySection3Body.
  ///
  /// In ro, this message translates to:
  /// **'Datele sunt stocate securizat pe infrastructura cloud Supabase cu politici de securitate la nivel de rând. Toate transmisiile de date sunt criptate prin HTTPS/TLS. Fiecare utilizator poate accesa doar propriile date.'**
  String get privacySection3Body;

  /// No description provided for @privacySection4Title.
  ///
  /// In ro, this message translates to:
  /// **'4. Integrarea Apple Health'**
  String get privacySection4Title;

  /// No description provided for @privacySection4Body.
  ///
  /// In ro, this message translates to:
  /// **'Dacă conectezi Apple Health, citim pașii, somnul, ritmul cardiac de odihnă, HRV-ul și energia activă. Aceste date sunt folosite exclusiv pentru calculul scorurilor de longevitate, somn și mișcare. Nu împărtășim datele Apple Health cu terți.'**
  String get privacySection4Body;

  /// No description provided for @privacySection5Title.
  ///
  /// In ro, this message translates to:
  /// **'5. Drepturile tale'**
  String get privacySection5Title;

  /// No description provided for @privacySection5Body.
  ///
  /// In ro, this message translates to:
  /// **'Poți șterge contul și toate datele asociate oricând din setările aplicației. Poți revoca permisiunile Apple Health din Setările iOS. Poți exporta sau solicita o copie a datelor tale contactându-ne.'**
  String get privacySection5Body;

  /// No description provided for @privacySection6Title.
  ///
  /// In ro, this message translates to:
  /// **'6. Păstrarea datelor'**
  String get privacySection6Title;

  /// No description provided for @privacySection6Body.
  ///
  /// In ro, this message translates to:
  /// **'Datele tale sunt păstrate atâta timp cât contul este activ. Când ștergi contul, toate datele personale sunt eliminate permanent din sistemele noastre în 30 de zile.'**
  String get privacySection6Body;

  /// No description provided for @privacyContact.
  ///
  /// In ro, this message translates to:
  /// **'Întrebări? Contactează-ne la: support@caloraai.com'**
  String get privacyContact;

  /// No description provided for @wellnessScoreSleep.
  ///
  /// In ro, this message translates to:
  /// **'Somn'**
  String get wellnessScoreSleep;

  /// No description provided for @wellnessSleepExplanation.
  ///
  /// In ro, this message translates to:
  /// **'Durata și calitatea somnului din ultima noapte'**
  String get wellnessSleepExplanation;

  /// No description provided for @wellnessSleepTip.
  ///
  /// In ro, this message translates to:
  /// **'Țintește 7-9 ore de somn pentru recuperare optimă'**
  String get wellnessSleepTip;

  /// No description provided for @sleepTrackingTitle.
  ///
  /// In ro, this message translates to:
  /// **'Somn'**
  String get sleepTrackingTitle;

  /// No description provided for @sleepHoursLogged.
  ///
  /// In ro, this message translates to:
  /// **'{hours}h {minutes}m'**
  String sleepHoursLogged(int hours, int minutes);

  /// No description provided for @sleepNoDataYet.
  ///
  /// In ro, this message translates to:
  /// **'Nu avem date despre somnul tău'**
  String get sleepNoDataYet;

  /// No description provided for @sleepLogManually.
  ///
  /// In ro, this message translates to:
  /// **'Loghează somnul'**
  String get sleepLogManually;

  /// No description provided for @sleepFromAppleWatch.
  ///
  /// In ro, this message translates to:
  /// **'De pe Apple Watch'**
  String get sleepFromAppleWatch;

  /// No description provided for @sleepDebtTitle.
  ///
  /// In ro, this message translates to:
  /// **'Deficit de somn'**
  String get sleepDebtTitle;

  /// No description provided for @sleepDebtHours.
  ///
  /// In ro, this message translates to:
  /// **'{hours}h restante'**
  String sleepDebtHours(String hours);

  /// No description provided for @sleepNoDebt.
  ///
  /// In ro, this message translates to:
  /// **'Felicitări! Fără deficit de somn'**
  String get sleepNoDebt;

  /// No description provided for @sleepRecoveryEstimate.
  ///
  /// In ro, this message translates to:
  /// **'Recuperare în ~{nights} nopți'**
  String sleepRecoveryEstimate(int nights);

  /// No description provided for @sleepAverage7Days.
  ///
  /// In ro, this message translates to:
  /// **'Media pe 7 zile: {hours}h'**
  String sleepAverage7Days(String hours);

  /// No description provided for @sleepOptimalRange.
  ///
  /// In ro, this message translates to:
  /// **'Zona optimă: 7-9 ore'**
  String get sleepOptimalRange;

  /// No description provided for @sleepDialogTitle.
  ///
  /// In ro, this message translates to:
  /// **'Câte ore ai dormit azi-noapte?'**
  String get sleepDialogTitle;

  /// No description provided for @sleepDialogSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Nu-ți face griji, e un pas spre îmbunătățire!'**
  String get sleepDialogSubtitle;

  /// No description provided for @sleepDialogSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează'**
  String get sleepDialogSave;

  /// No description provided for @sleepDialogCancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get sleepDialogCancel;

  /// No description provided for @sleepDialogHours.
  ///
  /// In ro, this message translates to:
  /// **'{hours} ore'**
  String sleepDialogHours(String hours);

  /// No description provided for @sleepQualityGreat.
  ///
  /// In ro, this message translates to:
  /// **'Somn excelent!'**
  String get sleepQualityGreat;

  /// No description provided for @sleepQualityGood.
  ///
  /// In ro, this message translates to:
  /// **'Bine dormit!'**
  String get sleepQualityGood;

  /// No description provided for @sleepQualityFair.
  ///
  /// In ro, this message translates to:
  /// **'Poți mai bine'**
  String get sleepQualityFair;

  /// No description provided for @sleepQualityPoor.
  ///
  /// In ro, this message translates to:
  /// **'Ai nevoie de mai mult somn'**
  String get sleepQualityPoor;

  /// No description provided for @sleepTipBedtime.
  ///
  /// In ro, this message translates to:
  /// **'Culcă-te la aceeași oră zilnic'**
  String get sleepTipBedtime;

  /// No description provided for @sleepTipNoPhone.
  ///
  /// In ro, this message translates to:
  /// **'Fără telefon cu 30 min înainte de somn'**
  String get sleepTipNoPhone;

  /// No description provided for @sleepTipTemperature.
  ///
  /// In ro, this message translates to:
  /// **'Temperatura camerei: 18-20°C'**
  String get sleepTipTemperature;

  /// No description provided for @sleepSaved.
  ///
  /// In ro, this message translates to:
  /// **'Somn salvat cu succes!'**
  String get sleepSaved;

  /// No description provided for @privacySleepData.
  ///
  /// In ro, this message translates to:
  /// **'Dacă conectezi Apple Health, citim și datele despre somn pentru a calcula scorul de recuperare și deficitul de somn.'**
  String get privacySleepData;

  /// No description provided for @paywallTitle.
  ///
  /// In ro, this message translates to:
  /// **'Deblochează potențialul maxim'**
  String get paywallTitle;

  /// No description provided for @paywallSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Acces la toate funcțiile premium'**
  String get paywallSubtitle;

  /// No description provided for @levelBeginner.
  ///
  /// In ro, this message translates to:
  /// **'Începător'**
  String get levelBeginner;

  /// No description provided for @levelWarrior.
  ///
  /// In ro, this message translates to:
  /// **'Războinic'**
  String get levelWarrior;

  /// No description provided for @levelChampion.
  ///
  /// In ro, this message translates to:
  /// **'Campion'**
  String get levelChampion;

  /// No description provided for @levelLegend.
  ///
  /// In ro, this message translates to:
  /// **'Legendă'**
  String get levelLegend;

  /// No description provided for @levelUp.
  ///
  /// In ro, this message translates to:
  /// **'Ai avansat la nivel {level}!'**
  String levelUp(String level);

  /// No description provided for @dailyMissions.
  ///
  /// In ro, this message translates to:
  /// **'Misiunile zilei'**
  String get dailyMissions;

  /// No description provided for @missionScanMeals.
  ///
  /// In ro, this message translates to:
  /// **'Scanează {count} mese'**
  String missionScanMeals(int count);

  /// No description provided for @missionDrinkWater.
  ///
  /// In ro, this message translates to:
  /// **'Bea {count} pahare de apă'**
  String missionDrinkWater(int count);

  /// No description provided for @missionStayUnder.
  ///
  /// In ro, this message translates to:
  /// **'Rămâi sub limita de calorii'**
  String get missionStayUnder;

  /// No description provided for @xpLabel.
  ///
  /// In ro, this message translates to:
  /// **'{count} XP'**
  String xpLabel(int count);

  /// No description provided for @onboardingGoalLose.
  ///
  /// In ro, this message translates to:
  /// **'Vreau să slăbesc'**
  String get onboardingGoalLose;

  /// No description provided for @onboardingGoalMuscle.
  ///
  /// In ro, this message translates to:
  /// **'Vreau masă musculară'**
  String get onboardingGoalMuscle;

  /// No description provided for @onboardingGoalMaintain.
  ///
  /// In ro, this message translates to:
  /// **'Vreau să mă mențin'**
  String get onboardingGoalMaintain;

  /// No description provided for @onboardingAboutTitle.
  ///
  /// In ro, this message translates to:
  /// **'Câteva detalii despre tine'**
  String get onboardingAboutTitle;

  /// No description provided for @onboardingPlanReady.
  ///
  /// In ro, this message translates to:
  /// **'Planul tău e gata!'**
  String get onboardingPlanReady;

  /// No description provided for @onboardingStartNow.
  ///
  /// In ro, this message translates to:
  /// **'Începe acum'**
  String get onboardingStartNow;

  /// No description provided for @scanLimitReached.
  ///
  /// In ro, this message translates to:
  /// **'Ai atins limita de scanări gratuite'**
  String get scanLimitReached;

  /// No description provided for @scanLimitDialogTitle.
  ///
  /// In ro, this message translates to:
  /// **'Scanări gratuite epuizate'**
  String get scanLimitDialogTitle;

  /// No description provided for @scanLimitDialogBody.
  ///
  /// In ro, this message translates to:
  /// **'Ai folosit cele 2 scanări AI gratuite de azi. Revino mâine sau activează Calora Pro pentru scanări nelimitate.'**
  String get scanLimitDialogBody;

  /// No description provided for @scanLimitActivatePro.
  ///
  /// In ro, this message translates to:
  /// **'Activează Calora Pro'**
  String get scanLimitActivatePro;

  /// No description provided for @scanBadgeFree.
  ///
  /// In ro, this message translates to:
  /// **'{used}/{max} scanări azi'**
  String scanBadgeFree(int used, int max);

  /// No description provided for @scansRemaining.
  ///
  /// In ro, this message translates to:
  /// **'{count} scanări rămase'**
  String scansRemaining(int count);

  /// No description provided for @scansUnlimited.
  ///
  /// In ro, this message translates to:
  /// **'Scanări nelimitate'**
  String get scansUnlimited;

  /// No description provided for @onboardingGoalStepTitle.
  ///
  /// In ro, this message translates to:
  /// **'Alege obiectivul'**
  String get onboardingGoalStepTitle;

  /// No description provided for @onboardingGoalStepSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Ce vrei să atingi cu Calora?'**
  String get onboardingGoalStepSubtitle;

  /// No description provided for @onboardingGoalSlabireTitle.
  ///
  /// In ro, this message translates to:
  /// **'Slăbire'**
  String get onboardingGoalSlabireTitle;

  /// No description provided for @onboardingGoalSlabireDesc.
  ///
  /// In ro, this message translates to:
  /// **'Pierde în greutate sănătos, fără dietă drastică.'**
  String get onboardingGoalSlabireDesc;

  /// No description provided for @onboardingGoalMasaTitle.
  ///
  /// In ro, this message translates to:
  /// **'Masă musculară'**
  String get onboardingGoalMasaTitle;

  /// No description provided for @onboardingGoalMasaDesc.
  ///
  /// In ro, this message translates to:
  /// **'Crește masa musculară cu surplus controlat.'**
  String get onboardingGoalMasaDesc;

  /// No description provided for @onboardingGoalMentinTitle.
  ///
  /// In ro, this message translates to:
  /// **'Menținere'**
  String get onboardingGoalMentinTitle;

  /// No description provided for @onboardingGoalMentinDesc.
  ///
  /// In ro, this message translates to:
  /// **'Menține-ți greutatea și stilul de viață echilibrat.'**
  String get onboardingGoalMentinDesc;

  /// No description provided for @onboardingAboutYouTitle.
  ///
  /// In ro, this message translates to:
  /// **'Despre tine'**
  String get onboardingAboutYouTitle;

  /// No description provided for @onboardingActivityLevelLabel.
  ///
  /// In ro, this message translates to:
  /// **'Nivel de activitate'**
  String get onboardingActivityLevelLabel;

  /// No description provided for @onboardingAgeSuffix.
  ///
  /// In ro, this message translates to:
  /// **'ani'**
  String get onboardingAgeSuffix;

  /// No description provided for @onboardingPlanSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Iată ce am calculat pentru tine'**
  String get onboardingPlanSubtitle;

  /// No description provided for @onboardingDailyMacros.
  ///
  /// In ro, this message translates to:
  /// **'Macronutrienți zilnici'**
  String get onboardingDailyMacros;

  /// No description provided for @onboardingLongevityScore.
  ///
  /// In ro, this message translates to:
  /// **'Longevity Score'**
  String get onboardingLongevityScore;

  /// No description provided for @onboardingStartingPoint.
  ///
  /// In ro, this message translates to:
  /// **'Punct de start'**
  String get onboardingStartingPoint;

  /// No description provided for @onboardingMotivation.
  ///
  /// In ro, this message translates to:
  /// **'Fiecare zi contează. Hai să începem!'**
  String get onboardingMotivation;

  /// No description provided for @paywallFeatureScans.
  ///
  /// In ro, this message translates to:
  /// **'Scanări AI nelimitate'**
  String get paywallFeatureScans;

  /// No description provided for @paywallFeatureCoach.
  ///
  /// In ro, this message translates to:
  /// **'AI Coach personal'**
  String get paywallFeatureCoach;

  /// No description provided for @paywallFeatureWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Workout plans complete'**
  String get paywallFeatureWorkout;

  /// No description provided for @paywallFeatureRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețete premium'**
  String get paywallFeatureRecipes;

  /// No description provided for @paywallFeatureExport.
  ///
  /// In ro, this message translates to:
  /// **'Export date PDF'**
  String get paywallFeatureExport;

  /// No description provided for @paywallFeatureBadge.
  ///
  /// In ro, this message translates to:
  /// **'Badge Premium exclusiv'**
  String get paywallFeatureBadge;

  /// No description provided for @paywallMonthlyPrice.
  ///
  /// In ro, this message translates to:
  /// **'{price}/lună'**
  String paywallMonthlyPrice(String price);

  /// No description provided for @paywallMonthlyDisclaimer.
  ///
  /// In ro, this message translates to:
  /// **'Abonamentul se reînnoiește automat cu {price}/lună dacă nu dezactivezi auto-reînnoirea cu cel puțin 24 h înainte de expirare. Gestionează în Setări → ID Apple → Abonamente.'**
  String paywallMonthlyDisclaimer(String price);

  /// No description provided for @paywallStartFreeTrial.
  ///
  /// In ro, this message translates to:
  /// **'Începe 7 zile GRATUIT'**
  String get paywallStartFreeTrial;

  /// No description provided for @paywallRestorePurchase.
  ///
  /// In ro, this message translates to:
  /// **'Restaurează achiziția'**
  String get paywallRestorePurchase;

  /// No description provided for @paywallStoreSoon.
  ///
  /// In ro, this message translates to:
  /// **'Magazinul va fi disponibil în curând!'**
  String get paywallStoreSoon;

  /// No description provided for @paywallNoPurchaseFound.
  ///
  /// In ro, this message translates to:
  /// **'Nu am găsit nicio achiziție anterioară.'**
  String get paywallNoPurchaseFound;

  /// No description provided for @paywallRestoreError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la restaurarea achiziției.'**
  String get paywallRestoreError;

  /// No description provided for @streakLostTitle.
  ///
  /// In ro, this message translates to:
  /// **'Streak pierdut...'**
  String get streakLostTitle;

  /// No description provided for @streakLostSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Ai ținut {days} zile consecutive — asta e extraordinar!'**
  String streakLostSubtitle(int days);

  /// No description provided for @streakLostRecord.
  ///
  /// In ro, this message translates to:
  /// **'Recordul tău de {days} zile rămâne pentru totdeauna'**
  String streakLostRecord(int days);

  /// No description provided for @streakLostRestart.
  ///
  /// In ro, this message translates to:
  /// **'Reîncepe azi'**
  String get streakLostRestart;

  /// No description provided for @streakLostBuyFreeze.
  ///
  /// In ro, this message translates to:
  /// **'Cumpără Streak Freeze ({xp} XP)'**
  String streakLostBuyFreeze(int xp);

  /// No description provided for @streakLostMotivation.
  ///
  /// In ro, this message translates to:
  /// **'Chiar și campionii au zile proaste. Important e să revii.'**
  String get streakLostMotivation;

  /// No description provided for @streakProgress.
  ///
  /// In ro, this message translates to:
  /// **'Progres streak'**
  String get streakProgress;

  /// No description provided for @streakDaysLabel.
  ///
  /// In ro, this message translates to:
  /// **'{current} / {total} zile'**
  String streakDaysLabel(int current, int total);

  /// No description provided for @streakConsecutiveDays.
  ///
  /// In ro, this message translates to:
  /// **'zile consecutiv'**
  String get streakConsecutiveDays;

  /// No description provided for @emptyMealsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Cum a fost micul tău dejun?'**
  String get emptyMealsTitle;

  /// No description provided for @emptyMealsSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Scanează prima masă și descoperă nutrienții'**
  String get emptyMealsSubtitle;

  /// No description provided for @emptyMealsButton.
  ///
  /// In ro, this message translates to:
  /// **'Scanează acum'**
  String get emptyMealsButton;

  /// No description provided for @emptyMealsFooter.
  ///
  /// In ro, this message translates to:
  /// **'Durează sub 30 de secunde'**
  String get emptyMealsFooter;

  /// No description provided for @emptyFirstDayTitle.
  ///
  /// In ro, this message translates to:
  /// **'Bun venit, {name}!'**
  String emptyFirstDayTitle(String name);

  /// No description provided for @emptyFirstDaySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Ești la 1 pas de primul tău badge'**
  String get emptyFirstDaySubtitle;

  /// No description provided for @emptyFirstDayButton.
  ///
  /// In ro, this message translates to:
  /// **'Fă prima scanare'**
  String get emptyFirstDayButton;

  /// No description provided for @emptyNoRecipeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Nicio rețetă găsită'**
  String get emptyNoRecipeTitle;

  /// No description provided for @emptyNoRecipeSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Încearcă să schimbi filtrul sau caută altceva'**
  String get emptyNoRecipeSubtitle;

  /// No description provided for @emptyNoRecipeButton.
  ///
  /// In ro, this message translates to:
  /// **'Șterge filtrele'**
  String get emptyNoRecipeButton;

  /// No description provided for @emptyWellnessTitle.
  ///
  /// In ro, this message translates to:
  /// **'Longevity Score-ul tău se construiește...'**
  String get emptyWellnessTitle;

  /// No description provided for @emptyWellnessSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Loghează 7 zile consecutive pentru date complete'**
  String get emptyWellnessSubtitle;

  /// No description provided for @emptyWellnessFooter.
  ///
  /// In ro, this message translates to:
  /// **'Continuă să scanezi mesele zilnic'**
  String get emptyWellnessFooter;

  /// No description provided for @emptyNoFriendsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Fii primul din cercul tău!'**
  String get emptyNoFriendsTitle;

  /// No description provided for @emptyNoFriendsSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni pentru a te compara'**
  String get emptyNoFriendsSubtitle;

  /// No description provided for @emptyNoFriendsButton.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni'**
  String get emptyNoFriendsButton;

  /// No description provided for @emptyNoBadgesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Începe colecția de badge-uri!'**
  String get emptyNoBadgesTitle;

  /// No description provided for @emptyNoBadgesSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Loghează prima masă pentru primul badge'**
  String get emptyNoBadgesSubtitle;

  /// No description provided for @emptyNoBadgesButton.
  ///
  /// In ro, this message translates to:
  /// **'Fă prima scanare'**
  String get emptyNoBadgesButton;

  /// No description provided for @emptyNoWeightTitle.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă prima măsurătoare'**
  String get emptyNoWeightTitle;

  /// No description provided for @emptyNoWeightSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Urmărește progresul corpului tău în timp'**
  String get emptyNoWeightSubtitle;

  /// No description provided for @emptyNoWeightButton.
  ///
  /// In ro, this message translates to:
  /// **'+ Adaugă greutate'**
  String get emptyNoWeightButton;

  /// No description provided for @emptyNoWorkoutTitle.
  ///
  /// In ro, this message translates to:
  /// **'Primul antrenament te așteaptă'**
  String get emptyNoWorkoutTitle;

  /// No description provided for @emptyNoWorkoutSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Alege un plan bazat pe obiectivul tău'**
  String get emptyNoWorkoutSubtitle;

  /// No description provided for @emptyNoWorkoutButton.
  ///
  /// In ro, this message translates to:
  /// **'Alege Plan Workout'**
  String get emptyNoWorkoutButton;

  /// No description provided for @voiceLoggingTitle.
  ///
  /// In ro, this message translates to:
  /// **'Voice Logging'**
  String get voiceLoggingTitle;

  /// No description provided for @voiceDescribeFood.
  ///
  /// In ro, this message translates to:
  /// **'Descrie ce ai mâncat'**
  String get voiceDescribeFood;

  /// No description provided for @voicePressAndSpeak.
  ///
  /// In ro, this message translates to:
  /// **'Apasă și vorbește'**
  String get voicePressAndSpeak;

  /// No description provided for @voiceExample.
  ///
  /// In ro, this message translates to:
  /// **'Ex: \"Am mâncat o salată cu pui și un pahar de suc\"'**
  String get voiceExample;

  /// No description provided for @voiceListening.
  ///
  /// In ro, this message translates to:
  /// **'Te ascult...'**
  String get voiceListening;

  /// No description provided for @voiceStop.
  ///
  /// In ro, this message translates to:
  /// **'Oprește'**
  String get voiceStop;

  /// No description provided for @voiceAnalyzing.
  ///
  /// In ro, this message translates to:
  /// **'Analizez...'**
  String get voiceAnalyzing;

  /// No description provided for @voiceHealthScore.
  ///
  /// In ro, this message translates to:
  /// **'Scor sănătate: {score}/10'**
  String voiceHealthScore(int score);

  /// No description provided for @voiceAddCalories.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă {calories} kcal'**
  String voiceAddCalories(int calories);

  /// No description provided for @voiceRetry.
  ///
  /// In ro, this message translates to:
  /// **'Reîncearcă'**
  String get voiceRetry;

  /// No description provided for @voiceMealAdded.
  ///
  /// In ro, this message translates to:
  /// **'{name} adăugat — {calories} kcal'**
  String voiceMealAdded(String name, int calories);

  /// No description provided for @voiceSaveError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la salvare: {error}'**
  String voiceSaveError(String error);

  /// No description provided for @voiceNotUnderstood.
  ///
  /// In ro, this message translates to:
  /// **'Nu am înțeles — încearcă din nou sau scanează'**
  String get voiceNotUnderstood;

  /// No description provided for @voiceSpeechUnavailable.
  ///
  /// In ro, this message translates to:
  /// **'Speech recognition nu este disponibil pe acest dispozitiv'**
  String get voiceSpeechUnavailable;

  /// No description provided for @voiceAnalysisError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la analiză — verifică conexiunea'**
  String get voiceAnalysisError;

  /// No description provided for @aiCoachTitle.
  ///
  /// In ro, this message translates to:
  /// **'AI Coach'**
  String get aiCoachTitle;

  /// No description provided for @aiCoachEmptyTitle.
  ///
  /// In ro, this message translates to:
  /// **'Coach-ul tău personal'**
  String get aiCoachEmptyTitle;

  /// No description provided for @aiCoachEmptySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Întreabă orice despre nutriție\nși primește sfaturi personalizate'**
  String get aiCoachEmptySubtitle;

  /// No description provided for @aiCoachHint.
  ///
  /// In ro, this message translates to:
  /// **'Întreabă-l pe Coach...'**
  String get aiCoachHint;

  /// No description provided for @aiCoachSuggestion1.
  ///
  /// In ro, this message translates to:
  /// **'Ce să mănânc la cină?'**
  String get aiCoachSuggestion1;

  /// No description provided for @aiCoachSuggestion2.
  ///
  /// In ro, this message translates to:
  /// **'Cum pot mânca mai sănătos?'**
  String get aiCoachSuggestion2;

  /// No description provided for @aiCoachSuggestion3.
  ///
  /// In ro, this message translates to:
  /// **'Analizează-mi săptămâna'**
  String get aiCoachSuggestion3;

  /// No description provided for @aiCoachError.
  ///
  /// In ro, this message translates to:
  /// **'Ne pare rău, a apărut o eroare. Încearcă din nou.'**
  String get aiCoachError;

  /// No description provided for @aiCoachNoResponse.
  ///
  /// In ro, this message translates to:
  /// **'Nu am putut genera un răspuns. Încearcă din nou.'**
  String get aiCoachNoResponse;

  /// No description provided for @aiCoachPremiumTitle.
  ///
  /// In ro, this message translates to:
  /// **'Funcție Premium'**
  String get aiCoachPremiumTitle;

  /// No description provided for @aiCoachPremiumSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Deblochează AI Coach pentru\nsfaturi personalizate nelimitate'**
  String get aiCoachPremiumSubtitle;

  /// No description provided for @aiCoachPremiumCTA.
  ///
  /// In ro, this message translates to:
  /// **'Vezi planuri'**
  String get aiCoachPremiumCTA;

  /// No description provided for @workoutError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare: {error}'**
  String workoutError(String error);

  /// No description provided for @workoutProfileUnavailable.
  ///
  /// In ro, this message translates to:
  /// **'Profil indisponibil'**
  String get workoutProfileUnavailable;

  /// No description provided for @workoutDaysPerWeek.
  ///
  /// In ro, this message translates to:
  /// **'{count} zile / săptămână'**
  String workoutDaysPerWeek(int count);

  /// No description provided for @workoutDayTab.
  ///
  /// In ro, this message translates to:
  /// **'Ziua {number}'**
  String workoutDayTab(int number);

  /// No description provided for @workoutExercisesCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} exerciții'**
  String workoutExercisesCount(int count);

  /// No description provided for @workoutRestSeconds.
  ///
  /// In ro, this message translates to:
  /// **'{seconds}s pauză'**
  String workoutRestSeconds(int seconds);

  /// No description provided for @workoutComplete.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament complet!'**
  String get workoutComplete;

  /// No description provided for @workoutCongrats.
  ///
  /// In ro, this message translates to:
  /// **'Felicitări! Ai terminat toate exercițiile.'**
  String get workoutCongrats;

  /// No description provided for @workoutPremiumTitle.
  ///
  /// In ro, this message translates to:
  /// **'Deblochează planuri de antrenament personalizate'**
  String get workoutPremiumTitle;

  /// No description provided for @workoutPremiumSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Apasă pentru a vedea opțiunile'**
  String get workoutPremiumSubtitle;

  /// No description provided for @homeDailyMissions.
  ///
  /// In ro, this message translates to:
  /// **'Misiuni zilnice'**
  String get homeDailyMissions;

  /// No description provided for @homeInsightsAvailable.
  ///
  /// In ro, this message translates to:
  /// **'Insights săptămânale disponibile'**
  String get homeInsightsAvailable;

  /// No description provided for @homeLevel.
  ///
  /// In ro, this message translates to:
  /// **'Level: {name}'**
  String homeLevel(String name);

  /// No description provided for @goalGradientStreakWarningEvening.
  ///
  /// In ro, this message translates to:
  /// **'O masă și streak-ul tău de {days} zile e în siguranță!'**
  String goalGradientStreakWarningEvening(int days);

  /// No description provided for @goalGradientStreakWarning.
  ///
  /// In ro, this message translates to:
  /// **'Loghează azi pentru a continua streak-ul de {days} zile!'**
  String goalGradientStreakWarning(int days);

  /// No description provided for @goalGradientTargetPerfect.
  ///
  /// In ro, this message translates to:
  /// **'Target atins perfect! Zi excelentă!'**
  String get goalGradientTargetPerfect;

  /// No description provided for @goalGradientOverCalories.
  ///
  /// In ro, this message translates to:
  /// **'Ai depășit cu {count} kcal — mâine e o nouă zi'**
  String goalGradientOverCalories(int count);

  /// No description provided for @goalGradientAlmostLimit.
  ///
  /// In ro, this message translates to:
  /// **'Aproape de limită — {count} kcal rămase'**
  String goalGradientAlmostLimit(int count);

  /// No description provided for @goalGradientAlmostDone.
  ///
  /// In ro, this message translates to:
  /// **'Aproape! Doar {count} kcal rămase — fii atent la cină'**
  String goalGradientAlmostDone(int count);

  /// No description provided for @goalGradientHalfway.
  ///
  /// In ro, this message translates to:
  /// **'Pe jumătate! {count} kcal mai poți consuma azi'**
  String goalGradientHalfway(int count);

  /// No description provided for @goalGradientGoingWell.
  ///
  /// In ro, this message translates to:
  /// **'Merge bine! Ai {count} kcal rămase — gândește-te la prânz'**
  String goalGradientGoingWell(int count);

  /// No description provided for @goalGradientGoodDay.
  ///
  /// In ro, this message translates to:
  /// **'Zi bună! Ai {count} kcal disponibile pentru azi'**
  String goalGradientGoodDay(int count);

  /// No description provided for @goalGradientProtein100.
  ///
  /// In ro, this message translates to:
  /// **'Mai ai {count}g proteine — echivalent cu două piepturi de pui'**
  String goalGradientProtein100(int count);

  /// No description provided for @goalGradientProtein60.
  ///
  /// In ro, this message translates to:
  /// **'Mai ai {count}g proteine — echivalent cu un piept de pui'**
  String goalGradientProtein60(int count);

  /// No description provided for @goalGradientProtein30.
  ///
  /// In ro, this message translates to:
  /// **'Mai ai {count}g proteine — echivalent cu o cutie de ton'**
  String goalGradientProtein30(int count);

  /// No description provided for @goalGradientProteinSmall.
  ///
  /// In ro, this message translates to:
  /// **'Mai ai {count}g proteine — echivalent cu un ou fiert'**
  String goalGradientProteinSmall(int count);

  /// No description provided for @goalGradientWaterRemaining.
  ///
  /// In ro, this message translates to:
  /// **'{count} pahare rămase pentru hidratare perfectă'**
  String goalGradientWaterRemaining(int count);

  /// No description provided for @goalGradientWaterComplete.
  ///
  /// In ro, this message translates to:
  /// **'Hidratare perfectă azi!'**
  String get goalGradientWaterComplete;

  /// No description provided for @goalGradientAllMissions.
  ///
  /// In ro, this message translates to:
  /// **'Zi Perfectă! Toate misiunile completate!'**
  String get goalGradientAllMissions;

  /// No description provided for @goalGradientAlmostPerfect.
  ///
  /// In ro, this message translates to:
  /// **'{completed}/{total} misiuni completate — una mai și ai Perfect Day!'**
  String goalGradientAlmostPerfect(int completed, int total);

  /// No description provided for @missionScan2Meals.
  ///
  /// In ro, this message translates to:
  /// **'Scanează 2 mese'**
  String get missionScan2Meals;

  /// No description provided for @missionHitProtein.
  ///
  /// In ro, this message translates to:
  /// **'Atinge target proteine'**
  String get missionHitProtein;

  /// No description provided for @missionStayUnderCal.
  ///
  /// In ro, this message translates to:
  /// **'Rămâi sub target calorii'**
  String get missionStayUnderCal;

  /// No description provided for @missionBreakfastEarly.
  ///
  /// In ro, this message translates to:
  /// **'Mic dejun înainte de 9:00'**
  String get missionBreakfastEarly;

  /// No description provided for @missionDinnerEarly.
  ///
  /// In ro, this message translates to:
  /// **'Cină înainte de 20:00'**
  String get missionDinnerEarly;

  /// No description provided for @missionLogAll3.
  ///
  /// In ro, this message translates to:
  /// **'Loghează toate 3 mesele'**
  String get missionLogAll3;

  /// No description provided for @missionDrink8Water.
  ///
  /// In ro, this message translates to:
  /// **'Bea 8 pahare de apă'**
  String get missionDrink8Water;

  /// No description provided for @missionWaterEarly.
  ///
  /// In ro, this message translates to:
  /// **'Apă înainte de 9:00'**
  String get missionWaterEarly;

  /// No description provided for @missionPerfectHydration.
  ///
  /// In ro, this message translates to:
  /// **'Hidratare perfectă'**
  String get missionPerfectHydration;

  /// No description provided for @missionCompleteWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Completează un antrenament'**
  String get missionCompleteWorkout;

  /// No description provided for @missionMaintainStreak.
  ///
  /// In ro, this message translates to:
  /// **'Menține streak-ul'**
  String get missionMaintainStreak;

  /// No description provided for @missionOpenApp3.
  ///
  /// In ro, this message translates to:
  /// **'Deschide app de 3 ori'**
  String get missionOpenApp3;

  /// No description provided for @missionScanNewFood.
  ///
  /// In ro, this message translates to:
  /// **'Scanează un aliment nou'**
  String get missionScanNewFood;

  /// No description provided for @missionViewReport.
  ///
  /// In ro, this message translates to:
  /// **'Vezi raportul zilnic'**
  String get missionViewReport;

  /// No description provided for @missionTryRecipe.
  ///
  /// In ro, this message translates to:
  /// **'Încearcă o rețetă'**
  String get missionTryRecipe;

  /// No description provided for @missionCheckLongevity.
  ///
  /// In ro, this message translates to:
  /// **'Verifică scorul longevitate'**
  String get missionCheckLongevity;

  /// No description provided for @commentsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Comentarii'**
  String get commentsTitle;

  /// No description provided for @commentsEmpty.
  ///
  /// In ro, this message translates to:
  /// **'Fii primul care comentează!'**
  String get commentsEmpty;

  /// No description provided for @commentsAddHint.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă un comentariu...'**
  String get commentsAddHint;

  /// No description provided for @commentsDeleteTitle.
  ///
  /// In ro, this message translates to:
  /// **'Șterge comentariu'**
  String get commentsDeleteTitle;

  /// No description provided for @commentsDeleteConfirm.
  ///
  /// In ro, this message translates to:
  /// **'Ești sigur că vrei să ștergi acest comentariu?'**
  String get commentsDeleteConfirm;

  /// No description provided for @activityTitle.
  ///
  /// In ro, this message translates to:
  /// **'Activitate'**
  String get activityTitle;

  /// No description provided for @activityEmpty.
  ///
  /// In ro, this message translates to:
  /// **'Nicio activitate încă'**
  String get activityEmpty;

  /// No description provided for @activityLiked.
  ///
  /// In ro, this message translates to:
  /// **'a apreciat rețeta ta'**
  String get activityLiked;

  /// No description provided for @activityCommented.
  ///
  /// In ro, this message translates to:
  /// **'a comentat la'**
  String get activityCommented;

  /// No description provided for @activityFollowed.
  ///
  /// In ro, this message translates to:
  /// **'a început să te urmărească'**
  String get activityFollowed;

  /// No description provided for @activityNewRecipe.
  ///
  /// In ro, this message translates to:
  /// **'a distribuit o rețetă nouă'**
  String get activityNewRecipe;

  /// No description provided for @savedRecipes.
  ///
  /// In ro, this message translates to:
  /// **'Rețete salvate'**
  String get savedRecipes;

  /// No description provided for @recipeSaved.
  ///
  /// In ro, this message translates to:
  /// **'Rețetă salvată!'**
  String get recipeSaved;

  /// No description provided for @recipeUnsaved.
  ///
  /// In ro, this message translates to:
  /// **'Rețetă eliminată din salvate'**
  String get recipeUnsaved;

  /// No description provided for @blockUser.
  ///
  /// In ro, this message translates to:
  /// **'Blochează utilizatorul'**
  String get blockUser;

  /// No description provided for @blockUserConfirm.
  ///
  /// In ro, this message translates to:
  /// **'Ești sigur că vrei să blochezi acest utilizator? Nu vei mai vedea conținutul său.'**
  String get blockUserConfirm;

  /// No description provided for @blockUserDone.
  ///
  /// In ro, this message translates to:
  /// **'Utilizator blocat'**
  String get blockUserDone;

  /// No description provided for @unblockUser.
  ///
  /// In ro, this message translates to:
  /// **'Deblochează utilizatorul'**
  String get unblockUser;

  /// No description provided for @reportUser.
  ///
  /// In ro, this message translates to:
  /// **'Raportează utilizatorul'**
  String get reportUser;

  /// No description provided for @reportContent.
  ///
  /// In ro, this message translates to:
  /// **'Raportează'**
  String get reportContent;

  /// No description provided for @reportReason.
  ///
  /// In ro, this message translates to:
  /// **'De ce raportezi acest conținut?'**
  String get reportReason;

  /// No description provided for @reportReasonSpam.
  ///
  /// In ro, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonInappropriate.
  ///
  /// In ro, this message translates to:
  /// **'Conținut inadecvat'**
  String get reportReasonInappropriate;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In ro, this message translates to:
  /// **'Hărțuire'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonOther.
  ///
  /// In ro, this message translates to:
  /// **'Altele'**
  String get reportReasonOther;

  /// No description provided for @reportSent.
  ///
  /// In ro, this message translates to:
  /// **'Raport trimis. Mulțumim!'**
  String get reportSent;

  /// No description provided for @reportReasonHateSpeech.
  ///
  /// In ro, this message translates to:
  /// **'Discurs de ură'**
  String get reportReasonHateSpeech;

  /// No description provided for @reportMessageTitle.
  ///
  /// In ro, this message translates to:
  /// **'Raportează mesaj'**
  String get reportMessageTitle;

  /// No description provided for @reportUserTitle.
  ///
  /// In ro, this message translates to:
  /// **'Raportează utilizatorul'**
  String get reportUserTitle;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In ro, this message translates to:
  /// **'Detalii (opțional)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In ro, this message translates to:
  /// **'Spune-ne ce s-a întâmplat...'**
  String get reportDetailsHint;

  /// No description provided for @chatBlockedBanner.
  ///
  /// In ro, this message translates to:
  /// **'Ai blocat acest utilizator.'**
  String get chatBlockedBanner;

  /// No description provided for @chatBlockConfirmTitle.
  ///
  /// In ro, this message translates to:
  /// **'Blochează utilizatorul?'**
  String get chatBlockConfirmTitle;

  /// No description provided for @chatBlockConfirmBody.
  ///
  /// In ro, this message translates to:
  /// **'Nu vei mai vedea mesajele sale. Îl poți debloca din profilul său.'**
  String get chatBlockConfirmBody;

  /// No description provided for @chatBlockSuccess.
  ///
  /// In ro, this message translates to:
  /// **'Utilizator blocat.'**
  String get chatBlockSuccess;

  /// No description provided for @tosTitle.
  ///
  /// In ro, this message translates to:
  /// **'Termeni și Condiții'**
  String get tosTitle;

  /// No description provided for @authAcceptTerms.
  ///
  /// In ro, this message translates to:
  /// **'Accept Termenii și Politica de Confidențialitate'**
  String get authAcceptTerms;

  /// No description provided for @authAcceptTermsRequired.
  ///
  /// In ro, this message translates to:
  /// **'Trebuie să accepți termenii pentru a continua.'**
  String get authAcceptTermsRequired;

  /// No description provided for @settingsTerms.
  ///
  /// In ro, this message translates to:
  /// **'Termeni și condiții'**
  String get settingsTerms;

  /// No description provided for @deleteComment.
  ///
  /// In ro, this message translates to:
  /// **'Șterge'**
  String get deleteComment;

  /// No description provided for @reportComment.
  ///
  /// In ro, this message translates to:
  /// **'Raportează'**
  String get reportComment;

  /// No description provided for @commonConfirm.
  ///
  /// In ro, this message translates to:
  /// **'Confirmă'**
  String get commonConfirm;

  /// No description provided for @justNow.
  ///
  /// In ro, this message translates to:
  /// **'acum'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In ro, this message translates to:
  /// **'acum {count}m'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In ro, this message translates to:
  /// **'acum {count}h'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In ro, this message translates to:
  /// **'acum {count}z'**
  String daysAgo(int count);

  /// No description provided for @gymWorkouts.
  ///
  /// In ro, this message translates to:
  /// **'Antrenamente'**
  String get gymWorkouts;

  /// No description provided for @gymNewWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament Nou'**
  String get gymNewWorkout;

  /// No description provided for @gymFromTemplate.
  ///
  /// In ro, this message translates to:
  /// **'Din Șablon'**
  String get gymFromTemplate;

  /// No description provided for @gymDiscoverPrograms.
  ///
  /// In ro, this message translates to:
  /// **'Descoperă Programe'**
  String get gymDiscoverPrograms;

  /// No description provided for @gymWorkoutHistory.
  ///
  /// In ro, this message translates to:
  /// **'Istoric Antrenamente'**
  String get gymWorkoutHistory;

  /// No description provided for @gymWorkoutCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} antrenamente'**
  String gymWorkoutCount(Object count);

  /// No description provided for @gymVolume.
  ///
  /// In ro, this message translates to:
  /// **'{volume} kg'**
  String gymVolume(Object volume);

  /// No description provided for @gymStreakDays.
  ///
  /// In ro, this message translates to:
  /// **'{days} zile consecutiv'**
  String gymStreakDays(Object days);

  /// No description provided for @gymFinish.
  ///
  /// In ro, this message translates to:
  /// **'Termină'**
  String get gymFinish;

  /// No description provided for @gymDiscard.
  ///
  /// In ro, this message translates to:
  /// **'Renunță'**
  String get gymDiscard;

  /// No description provided for @gymDiscardTitle.
  ///
  /// In ro, this message translates to:
  /// **'Renunți la antrenament?'**
  String get gymDiscardTitle;

  /// No description provided for @gymDiscardMessage.
  ///
  /// In ro, this message translates to:
  /// **'Tot progresul din acest antrenament va fi pierdut.'**
  String get gymDiscardMessage;

  /// No description provided for @gymContinue.
  ///
  /// In ro, this message translates to:
  /// **'Continuă'**
  String get gymContinue;

  /// No description provided for @gymWorkoutSummary.
  ///
  /// In ro, this message translates to:
  /// **'Rezumat antrenament'**
  String get gymWorkoutSummary;

  /// No description provided for @gymDuration.
  ///
  /// In ro, this message translates to:
  /// **'Durată'**
  String get gymDuration;

  /// No description provided for @gymTotalVolume.
  ///
  /// In ro, this message translates to:
  /// **'Volum total'**
  String get gymTotalVolume;

  /// No description provided for @gymCompletedSets.
  ///
  /// In ro, this message translates to:
  /// **'Seturi completate'**
  String get gymCompletedSets;

  /// No description provided for @gymRecords.
  ///
  /// In ro, this message translates to:
  /// **'Recorduri'**
  String get gymRecords;

  /// No description provided for @gymSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează'**
  String get gymSave;

  /// No description provided for @gymContinueWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Continuă antrenamentul'**
  String get gymContinueWorkout;

  /// No description provided for @gymAddExercise.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă Exercițiu'**
  String get gymAddExercise;

  /// No description provided for @gymAddExercises.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă exerciții pentru a începe'**
  String get gymAddExercises;

  /// No description provided for @gymAddSet.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă set'**
  String get gymAddSet;

  /// No description provided for @gymAddNote.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă notă'**
  String get gymAddNote;

  /// No description provided for @gymDeleteExercise.
  ///
  /// In ro, this message translates to:
  /// **'Șterge exercițiu'**
  String get gymDeleteExercise;

  /// No description provided for @gymTapToComplete.
  ///
  /// In ro, this message translates to:
  /// **'Apasă pentru a completa'**
  String get gymTapToComplete;

  /// No description provided for @gymPrevious.
  ///
  /// In ro, this message translates to:
  /// **'Anterior: {weight}kg × {reps}'**
  String gymPrevious(Object reps, Object weight);

  /// No description provided for @gymCompleteSet.
  ///
  /// In ro, this message translates to:
  /// **'Completează Set'**
  String get gymCompleteSet;

  /// No description provided for @gymWeight.
  ///
  /// In ro, this message translates to:
  /// **'GREUTATE (KG)'**
  String get gymWeight;

  /// No description provided for @gymReps.
  ///
  /// In ro, this message translates to:
  /// **'REPETĂRI'**
  String get gymReps;

  /// No description provided for @gymSets.
  ///
  /// In ro, this message translates to:
  /// **'SETURI'**
  String get gymSets;

  /// No description provided for @gymWorkoutName.
  ///
  /// In ro, this message translates to:
  /// **'Numele antrenamentului'**
  String get gymWorkoutName;

  /// No description provided for @gymPersonalRecords.
  ///
  /// In ro, this message translates to:
  /// **'{count} recorduri personale doborâte!'**
  String gymPersonalRecords(Object count);

  /// No description provided for @gymRestTimer.
  ///
  /// In ro, this message translates to:
  /// **'Pauză'**
  String get gymRestTimer;

  /// No description provided for @gymSkip.
  ///
  /// In ro, this message translates to:
  /// **'Sari'**
  String get gymSkip;

  /// No description provided for @gymSet.
  ///
  /// In ro, this message translates to:
  /// **'SET'**
  String get gymSet;

  /// No description provided for @gymKg.
  ///
  /// In ro, this message translates to:
  /// **'KG'**
  String get gymKg;

  /// No description provided for @gymRep.
  ///
  /// In ro, this message translates to:
  /// **'REP'**
  String get gymRep;

  /// No description provided for @pickerTitle.
  ///
  /// In ro, this message translates to:
  /// **'Alege Exerciții'**
  String get pickerTitle;

  /// No description provided for @pickerReset.
  ///
  /// In ro, this message translates to:
  /// **'Resetează'**
  String get pickerReset;

  /// No description provided for @pickerSearch.
  ///
  /// In ro, this message translates to:
  /// **'Caută exerciții...'**
  String get pickerSearch;

  /// No description provided for @pickerAdd.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă'**
  String get pickerAdd;

  /// No description provided for @pickerSelected.
  ///
  /// In ro, this message translates to:
  /// **'{count} exerciții selectate'**
  String pickerSelected(Object count);

  /// No description provided for @pickerAll.
  ///
  /// In ro, this message translates to:
  /// **'Toate'**
  String get pickerAll;

  /// No description provided for @pickerChest.
  ///
  /// In ro, this message translates to:
  /// **'Piept'**
  String get pickerChest;

  /// No description provided for @pickerBack.
  ///
  /// In ro, this message translates to:
  /// **'Spate'**
  String get pickerBack;

  /// No description provided for @pickerShoulders.
  ///
  /// In ro, this message translates to:
  /// **'Umeri'**
  String get pickerShoulders;

  /// No description provided for @pickerBiceps.
  ///
  /// In ro, this message translates to:
  /// **'Biceps'**
  String get pickerBiceps;

  /// No description provided for @pickerTriceps.
  ///
  /// In ro, this message translates to:
  /// **'Triceps'**
  String get pickerTriceps;

  /// No description provided for @pickerLegs.
  ///
  /// In ro, this message translates to:
  /// **'Picioare'**
  String get pickerLegs;

  /// No description provided for @pickerCore.
  ///
  /// In ro, this message translates to:
  /// **'Abdomen'**
  String get pickerCore;

  /// No description provided for @pickerCardio.
  ///
  /// In ro, this message translates to:
  /// **'Cardio'**
  String get pickerCardio;

  /// No description provided for @pickerFullBody.
  ///
  /// In ro, this message translates to:
  /// **'Full Body'**
  String get pickerFullBody;

  /// No description provided for @pickerNoResults.
  ///
  /// In ro, this message translates to:
  /// **'Niciun exercițiu găsit'**
  String get pickerNoResults;

  /// No description provided for @pickerTryAnother.
  ///
  /// In ro, this message translates to:
  /// **'Încearcă un alt termen sau creează unul nou'**
  String get pickerTryAnother;

  /// No description provided for @pickerCreateExercise.
  ///
  /// In ro, this message translates to:
  /// **'Creează Exercițiu'**
  String get pickerCreateExercise;

  /// No description provided for @pickerExerciseName.
  ///
  /// In ro, this message translates to:
  /// **'Nume exercițiu'**
  String get pickerExerciseName;

  /// No description provided for @pickerMuscleGroup.
  ///
  /// In ro, this message translates to:
  /// **'Grup muscular'**
  String get pickerMuscleGroup;

  /// No description provided for @pickerEquipment.
  ///
  /// In ro, this message translates to:
  /// **'Echipament'**
  String get pickerEquipment;

  /// No description provided for @pickerCreate.
  ///
  /// In ro, this message translates to:
  /// **'Creează'**
  String get pickerCreate;

  /// No description provided for @pickerBarbell.
  ///
  /// In ro, this message translates to:
  /// **'Bară'**
  String get pickerBarbell;

  /// No description provided for @pickerDumbbell.
  ///
  /// In ro, this message translates to:
  /// **'Gantere'**
  String get pickerDumbbell;

  /// No description provided for @pickerMachine.
  ///
  /// In ro, this message translates to:
  /// **'Aparat'**
  String get pickerMachine;

  /// No description provided for @pickerCable.
  ///
  /// In ro, this message translates to:
  /// **'Cablu'**
  String get pickerCable;

  /// No description provided for @pickerBodyweight.
  ///
  /// In ro, this message translates to:
  /// **'Corp'**
  String get pickerBodyweight;

  /// No description provided for @pickerKettlebell.
  ///
  /// In ro, this message translates to:
  /// **'Kettlebell'**
  String get pickerKettlebell;

  /// No description provided for @pickerBand.
  ///
  /// In ro, this message translates to:
  /// **'Bandă'**
  String get pickerBand;

  /// No description provided for @leaderboardTitle.
  ///
  /// In ro, this message translates to:
  /// **'Clasament'**
  String get leaderboardTitle;

  /// No description provided for @leaderboardLongevity.
  ///
  /// In ro, this message translates to:
  /// **'Longevitate'**
  String get leaderboardLongevity;

  /// No description provided for @leaderboardStreak.
  ///
  /// In ro, this message translates to:
  /// **'Serie'**
  String get leaderboardStreak;

  /// No description provided for @leaderboardExercises.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții'**
  String get leaderboardExercises;

  /// No description provided for @leaderboardFriends.
  ///
  /// In ro, this message translates to:
  /// **'Prieteni'**
  String get leaderboardFriends;

  /// No description provided for @leaderboardGlobal.
  ///
  /// In ro, this message translates to:
  /// **'Global'**
  String get leaderboardGlobal;

  /// No description provided for @leaderboardGroups.
  ///
  /// In ro, this message translates to:
  /// **'Grupuri'**
  String get leaderboardGroups;

  /// No description provided for @leaderboardPts.
  ///
  /// In ro, this message translates to:
  /// **'pct'**
  String get leaderboardPts;

  /// No description provided for @leaderboardDays.
  ///
  /// In ro, this message translates to:
  /// **'zile'**
  String get leaderboardDays;

  /// No description provided for @leaderboardMin.
  ///
  /// In ro, this message translates to:
  /// **'min'**
  String get leaderboardMin;

  /// No description provided for @leaderboardEmpty.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni pentru a concura!'**
  String get leaderboardEmpty;

  /// No description provided for @leaderboardEmptySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Trimite invitații și provocări prietenilor\npentru a urca în clasament.'**
  String get leaderboardEmptySubtitle;

  /// No description provided for @leaderboardInviteFriends.
  ///
  /// In ro, this message translates to:
  /// **'Invită Prieteni'**
  String get leaderboardInviteFriends;

  /// No description provided for @leaderboardError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea clasamentului'**
  String get leaderboardError;

  /// No description provided for @groupsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Grupuri'**
  String get groupsTitle;

  /// No description provided for @groupsCode.
  ///
  /// In ro, this message translates to:
  /// **'Cod'**
  String get groupsCode;

  /// No description provided for @groupsCreateTitle.
  ///
  /// In ro, this message translates to:
  /// **'Creează Grup Nou'**
  String get groupsCreateTitle;

  /// No description provided for @groupsCreateSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni și concurează împreună.'**
  String get groupsCreateSubtitle;

  /// No description provided for @groupsName.
  ///
  /// In ro, this message translates to:
  /// **'Nume grup'**
  String get groupsName;

  /// No description provided for @groupsNameHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Echipa Fitness'**
  String get groupsNameHint;

  /// No description provided for @groupsDescription.
  ///
  /// In ro, this message translates to:
  /// **'Descriere (opțional)'**
  String get groupsDescription;

  /// No description provided for @groupsDescriptionHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Provocări săptămânale'**
  String get groupsDescriptionHint;

  /// No description provided for @groupsCreate.
  ///
  /// In ro, this message translates to:
  /// **'Creează'**
  String get groupsCreate;

  /// No description provided for @groupsJoinTitle.
  ///
  /// In ro, this message translates to:
  /// **'Alătură-te unui Grup'**
  String get groupsJoinTitle;

  /// No description provided for @groupsJoinSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Introdu codul de invitație de la un prieten.'**
  String get groupsJoinSubtitle;

  /// No description provided for @groupsInviteCode.
  ///
  /// In ro, this message translates to:
  /// **'Cod invitație'**
  String get groupsInviteCode;

  /// No description provided for @groupsInviteCodeHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. ABC12345'**
  String get groupsInviteCodeHint;

  /// No description provided for @groupsJoin.
  ///
  /// In ro, this message translates to:
  /// **'Alătură-te'**
  String get groupsJoin;

  /// No description provided for @groupsError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea grupurilor'**
  String get groupsError;

  /// No description provided for @groupsMembers.
  ///
  /// In ro, this message translates to:
  /// **'{count} membri'**
  String groupsMembers(Object count);

  /// No description provided for @groupsLeaveTitle.
  ///
  /// In ro, this message translates to:
  /// **'Părăsește Grupul'**
  String get groupsLeaveTitle;

  /// No description provided for @groupsLeaveMessage.
  ///
  /// In ro, this message translates to:
  /// **'Sigur dorești să părăsești \"{name}\"?\nPoți reveni oricând cu codul de invitație.'**
  String groupsLeaveMessage(Object name);

  /// No description provided for @groupsCancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get groupsCancel;

  /// No description provided for @groupsLeave.
  ///
  /// In ro, this message translates to:
  /// **'Părăsește'**
  String get groupsLeave;

  /// No description provided for @groupsDetails.
  ///
  /// In ro, this message translates to:
  /// **'Detalii Grup'**
  String get groupsDetails;

  /// No description provided for @groupsCopied.
  ///
  /// In ro, this message translates to:
  /// **'Cod copiat!'**
  String get groupsCopied;

  /// No description provided for @groupsNoMembers.
  ///
  /// In ro, this message translates to:
  /// **'Niciun membru'**
  String get groupsNoMembers;

  /// No description provided for @groupsInviteMembers.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni cu codul de invitație.'**
  String get groupsInviteMembers;

  /// No description provided for @groupsNoResults.
  ///
  /// In ro, this message translates to:
  /// **'Niciun rezultat încă'**
  String get groupsNoResults;

  /// No description provided for @groupsLeaderboardWillAppear.
  ///
  /// In ro, this message translates to:
  /// **'Clasamentul grupului va apărea aici.'**
  String get groupsLeaderboardWillAppear;

  /// No description provided for @groupsCreator.
  ///
  /// In ro, this message translates to:
  /// **'Creator'**
  String get groupsCreator;

  /// No description provided for @groupsAdmin.
  ///
  /// In ro, this message translates to:
  /// **'Admin'**
  String get groupsAdmin;

  /// No description provided for @challengeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Provocare'**
  String get challengeTitle;

  /// No description provided for @challengeSteps.
  ///
  /// In ro, this message translates to:
  /// **'Pași'**
  String get challengeSteps;

  /// No description provided for @challengeCalories.
  ///
  /// In ro, this message translates to:
  /// **'Calorii'**
  String get challengeCalories;

  /// No description provided for @challengeExercises.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții'**
  String get challengeExercises;

  /// No description provided for @challengeWater.
  ///
  /// In ro, this message translates to:
  /// **'Apă'**
  String get challengeWater;

  /// No description provided for @challengeLeaderboard.
  ///
  /// In ro, this message translates to:
  /// **'Clasament Provocare'**
  String get challengeLeaderboard;

  /// No description provided for @challengeParticipants.
  ///
  /// In ro, this message translates to:
  /// **'{count} participanți'**
  String challengeParticipants(Object count);

  /// No description provided for @challengeError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcare'**
  String get challengeError;

  /// No description provided for @challengeNotFound.
  ///
  /// In ro, this message translates to:
  /// **'Provocare negăsită'**
  String get challengeNotFound;

  /// No description provided for @challengeNoParticipants.
  ///
  /// In ro, this message translates to:
  /// **'Niciun participant încă'**
  String get challengeNoParticipants;

  /// No description provided for @challengeCompleted.
  ///
  /// In ro, this message translates to:
  /// **'Completat'**
  String get challengeCompleted;

  /// No description provided for @challengeLastDay.
  ///
  /// In ro, this message translates to:
  /// **'Ultima zi'**
  String get challengeLastDay;

  /// No description provided for @challengeOneDay.
  ///
  /// In ro, this message translates to:
  /// **'1 zi rămasă'**
  String get challengeOneDay;

  /// No description provided for @challengeDaysLeft.
  ///
  /// In ro, this message translates to:
  /// **'{days} zile rămase'**
  String challengeDaysLeft(Object days);

  /// No description provided for @challengeNewChallenge.
  ///
  /// In ro, this message translates to:
  /// **'Provocare Nouă'**
  String get challengeNewChallenge;

  /// No description provided for @challengeNoActive.
  ///
  /// In ro, this message translates to:
  /// **'Nicio provocare activă'**
  String get challengeNoActive;

  /// No description provided for @challengeCreateMotivation.
  ///
  /// In ro, this message translates to:
  /// **'Creează o provocare pentru a motiva echipa.'**
  String get challengeCreateMotivation;

  /// No description provided for @challengeYourProgress.
  ///
  /// In ro, this message translates to:
  /// **'Progresul Tău'**
  String get challengeYourProgress;

  /// No description provided for @calorieRemaining.
  ///
  /// In ro, this message translates to:
  /// **'rămase'**
  String get calorieRemaining;

  /// No description provided for @calorieOf.
  ///
  /// In ro, this message translates to:
  /// **'din {target} kcal'**
  String calorieOf(Object target);

  /// No description provided for @paywallTerms.
  ///
  /// In ro, this message translates to:
  /// **'Termeni'**
  String get paywallTerms;

  /// No description provided for @paywallPrivacy.
  ///
  /// In ro, this message translates to:
  /// **'Confidențialitate'**
  String get paywallPrivacy;

  /// No description provided for @exerciseCompleted.
  ///
  /// In ro, this message translates to:
  /// **'Exercițiu completat!'**
  String get exerciseCompleted;

  /// No description provided for @homeLeaderboardTitle.
  ///
  /// In ro, this message translates to:
  /// **'Clasament & Provocări'**
  String get homeLeaderboardTitle;

  /// No description provided for @homeLeaderboardSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Concurează cu prietenii tăi'**
  String get homeLeaderboardSubtitle;

  /// No description provided for @challengeDefault.
  ///
  /// In ro, this message translates to:
  /// **'Provocare'**
  String get challengeDefault;

  /// No description provided for @challengeFinished.
  ///
  /// In ro, this message translates to:
  /// **'Terminat'**
  String get challengeFinished;

  /// No description provided for @challengeLoadError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea provocării'**
  String get challengeLoadError;

  /// No description provided for @challengeParticipantsError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea participanților'**
  String get challengeParticipantsError;

  /// No description provided for @challengePercentComplete.
  ///
  /// In ro, this message translates to:
  /// **'{percent}% completat'**
  String challengePercentComplete(Object percent);

  /// No description provided for @challengeStreak.
  ///
  /// In ro, this message translates to:
  /// **'Serie'**
  String get challengeStreak;

  /// No description provided for @challengeWorkouts.
  ///
  /// In ro, this message translates to:
  /// **'Antrenamente'**
  String get challengeWorkouts;

  /// No description provided for @groupDetailAdmin.
  ///
  /// In ro, this message translates to:
  /// **'Admin'**
  String get groupDetailAdmin;

  /// No description provided for @groupDetailCancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get groupDetailCancel;

  /// No description provided for @groupDetailChallenges.
  ///
  /// In ro, this message translates to:
  /// **'Provocări'**
  String get groupDetailChallenges;

  /// No description provided for @groupDetailChallengesError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea provocărilor'**
  String get groupDetailChallengesError;

  /// No description provided for @groupDetailCodeCopied.
  ///
  /// In ro, this message translates to:
  /// **'Cod copiat!'**
  String get groupDetailCodeCopied;

  /// No description provided for @groupDetailCompleted.
  ///
  /// In ro, this message translates to:
  /// **'Completat'**
  String get groupDetailCompleted;

  /// No description provided for @groupDetailCreateChallengeHint.
  ///
  /// In ro, this message translates to:
  /// **'Creează o provocare pentru a motiva echipa.'**
  String get groupDetailCreateChallengeHint;

  /// No description provided for @groupDetailCreator.
  ///
  /// In ro, this message translates to:
  /// **'Creator'**
  String get groupDetailCreator;

  /// No description provided for @groupDetailInvite.
  ///
  /// In ro, this message translates to:
  /// **'Invită'**
  String get groupDetailInvite;

  /// No description provided for @groupDetailInviteHint.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni cu codul de invitație.'**
  String get groupDetailInviteHint;

  /// No description provided for @groupDetailJoinedDate.
  ///
  /// In ro, this message translates to:
  /// **'Din {date}'**
  String groupDetailJoinedDate(Object date);

  /// No description provided for @groupDetailLeaderboard.
  ///
  /// In ro, this message translates to:
  /// **'Clasament'**
  String get groupDetailLeaderboard;

  /// No description provided for @groupDetailLeaderboardEmpty.
  ///
  /// In ro, this message translates to:
  /// **'Clasamentul grupului va apărea aici.'**
  String get groupDetailLeaderboardEmpty;

  /// No description provided for @groupDetailLeave.
  ///
  /// In ro, this message translates to:
  /// **'Părăsește'**
  String get groupDetailLeave;

  /// No description provided for @groupDetailLeaveMessage.
  ///
  /// In ro, this message translates to:
  /// **'Sigur dorești să părăsești \"{name}\"?\nPoți reveni oricând cu codul de invitație.'**
  String groupDetailLeaveMessage(Object name);

  /// No description provided for @groupDetailLeaveTitle.
  ///
  /// In ro, this message translates to:
  /// **'Părăsește Grupul'**
  String get groupDetailLeaveTitle;

  /// No description provided for @groupDetailMemberCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} membri'**
  String groupDetailMemberCount(Object count);

  /// No description provided for @groupDetailMembers.
  ///
  /// In ro, this message translates to:
  /// **'Membri'**
  String get groupDetailMembers;

  /// No description provided for @groupDetailMembersError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcarea membrilor'**
  String get groupDetailMembersError;

  /// No description provided for @groupDetailNewChallenge.
  ///
  /// In ro, this message translates to:
  /// **'Provocare Nouă'**
  String get groupDetailNewChallenge;

  /// No description provided for @groupDetailNoChallenges.
  ///
  /// In ro, this message translates to:
  /// **'Nicio provocare activă'**
  String get groupDetailNoChallenges;

  /// No description provided for @groupDetailNoMembers.
  ///
  /// In ro, this message translates to:
  /// **'Niciun membru'**
  String get groupDetailNoMembers;

  /// No description provided for @groupDetailNoResults.
  ///
  /// In ro, this message translates to:
  /// **'Niciun rezultat încă'**
  String get groupDetailNoResults;

  /// No description provided for @groupDetailTitle.
  ///
  /// In ro, this message translates to:
  /// **'Detalii Grup'**
  String get groupDetailTitle;

  /// No description provided for @groupsCodeHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. ABC12345'**
  String get groupsCodeHint;

  /// No description provided for @groupsCodeLabel.
  ///
  /// In ro, this message translates to:
  /// **'Cod invitație'**
  String get groupsCodeLabel;

  /// No description provided for @groupsCreateGroup.
  ///
  /// In ro, this message translates to:
  /// **'Creează'**
  String get groupsCreateGroup;

  /// No description provided for @groupsCreateNew.
  ///
  /// In ro, this message translates to:
  /// **'Grup Nou'**
  String get groupsCreateNew;

  /// No description provided for @groupsDescriptionLabel.
  ///
  /// In ro, this message translates to:
  /// **'Descriere (opțional)'**
  String get groupsDescriptionLabel;

  /// No description provided for @groupsEmptySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Creează un grup sau alătură-te unuia cu un cod.'**
  String get groupsEmptySubtitle;

  /// No description provided for @groupsEmptyTitle.
  ///
  /// In ro, this message translates to:
  /// **'Niciun grup încă'**
  String get groupsEmptyTitle;

  /// No description provided for @groupsHaveCode.
  ///
  /// In ro, this message translates to:
  /// **'Ai un cod?'**
  String get groupsHaveCode;

  /// No description provided for @groupsMemberCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} membri'**
  String groupsMemberCount(Object count);

  /// No description provided for @groupsNameLabel.
  ///
  /// In ro, this message translates to:
  /// **'Nume grup'**
  String get groupsNameLabel;

  /// No description provided for @groupsNewGroup.
  ///
  /// In ro, this message translates to:
  /// **'Grup Nou'**
  String get groupsNewGroup;

  /// No description provided for @gymActiveProgram.
  ///
  /// In ro, this message translates to:
  /// **'Program Activ'**
  String get gymActiveProgram;

  /// No description provided for @gymActiveWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament Activ'**
  String get gymActiveWorkout;

  /// No description provided for @gymChooseTemplate.
  ///
  /// In ro, this message translates to:
  /// **'Alege Șablon'**
  String get gymChooseTemplate;

  /// No description provided for @gymDaysAgo.
  ///
  /// In ro, this message translates to:
  /// **'acum {days}z'**
  String gymDaysAgo(Object days);

  /// No description provided for @gymEmptySubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Începe primul antrenament pentru a urmări progresul.'**
  String get gymEmptySubtitle;

  /// No description provided for @gymEmptyTitle.
  ///
  /// In ro, this message translates to:
  /// **'Niciun antrenament încă'**
  String get gymEmptyTitle;

  /// No description provided for @gymMyTemplates.
  ///
  /// In ro, this message translates to:
  /// **'Șabloanele Mele'**
  String get gymMyTemplates;

  /// No description provided for @gymNameWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Numește antrenamentul'**
  String get gymNameWorkout;

  /// No description provided for @gymNoTemplates.
  ///
  /// In ro, this message translates to:
  /// **'Niciun șablon salvat'**
  String get gymNoTemplates;

  /// No description provided for @gymStartNow.
  ///
  /// In ro, this message translates to:
  /// **'Începe Acum'**
  String get gymStartNow;

  /// No description provided for @gymStartWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Începe Antrenamentul'**
  String get gymStartWorkout;

  /// No description provided for @gymToday.
  ///
  /// In ro, this message translates to:
  /// **'azi'**
  String get gymToday;

  /// No description provided for @gymWeeksAgo.
  ///
  /// In ro, this message translates to:
  /// **'acum {weeks}s'**
  String gymWeeksAgo(Object weeks);

  /// No description provided for @gymYesterday.
  ///
  /// In ro, this message translates to:
  /// **'ieri'**
  String get gymYesterday;

  /// No description provided for @leaderboardInviteSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Trimite invitații și provocări prietenilor\npentru a urca în clasament.'**
  String get leaderboardInviteSubtitle;

  /// No description provided for @leaderboardInviteTitle.
  ///
  /// In ro, this message translates to:
  /// **'Invită prieteni pentru a concura!'**
  String get leaderboardInviteTitle;

  /// No description provided for @paywallAppStoreRating.
  ///
  /// In ro, this message translates to:
  /// **'4.8 pe App Store'**
  String get paywallAppStoreRating;

  /// No description provided for @quoteText_mens_sana.
  ///
  /// In ro, this message translates to:
  /// **'O minte sănătoasă într-un corp sănătos'**
  String get quoteText_mens_sana;

  /// No description provided for @quoteSub_mens_sana.
  ///
  /// In ro, this message translates to:
  /// **'Fundamentul unei vieți bune'**
  String get quoteSub_mens_sana;

  /// No description provided for @quoteText_carpe_diem.
  ///
  /// In ro, this message translates to:
  /// **'Trăiește ziua de azi, nu amâna pe mâine'**
  String get quoteText_carpe_diem;

  /// No description provided for @quoteSub_carpe_diem.
  ///
  /// In ro, this message translates to:
  /// **'Profită de fiecare moment'**
  String get quoteSub_carpe_diem;

  /// No description provided for @quoteText_per_aspera.
  ///
  /// In ro, this message translates to:
  /// **'Prin greutăți ajungi la stele'**
  String get quoteText_per_aspera;

  /// No description provided for @quoteSub_per_aspera.
  ///
  /// In ro, this message translates to:
  /// **'Provocările te fac mai puternic'**
  String get quoteSub_per_aspera;

  /// No description provided for @quoteText_veni_vidi_vici.
  ///
  /// In ro, this message translates to:
  /// **'Am venit, am văzut, am învins'**
  String get quoteText_veni_vidi_vici;

  /// No description provided for @quoteSub_veni_vidi_vici.
  ///
  /// In ro, this message translates to:
  /// **'Victoria aparține celor hotărâți'**
  String get quoteSub_veni_vidi_vici;

  /// No description provided for @quoteText_cibus_est_medicina.
  ///
  /// In ro, this message translates to:
  /// **'Fă din mâncare medicamentul tău'**
  String get quoteText_cibus_est_medicina;

  /// No description provided for @quoteSub_cibus_est_medicina.
  ///
  /// In ro, this message translates to:
  /// **'Și nu vei avea nevoie de medicamente'**
  String get quoteSub_cibus_est_medicina;

  /// No description provided for @quoteText_obstacles.
  ///
  /// In ro, this message translates to:
  /// **'Obstacolul din cale devine calea'**
  String get quoteText_obstacles;

  /// No description provided for @quoteSub_obstacles.
  ///
  /// In ro, this message translates to:
  /// **'Impedimentul acțiunii avansează acțiunea'**
  String get quoteSub_obstacles;

  /// No description provided for @quoteText_suffer_discipline.
  ///
  /// In ro, this message translates to:
  /// **'Alege-ți suferința: disciplina sau regretul'**
  String get quoteText_suffer_discipline;

  /// No description provided for @quoteSub_suffer_discipline.
  ///
  /// In ro, this message translates to:
  /// **'Disciplina cântărește grame, regretul cântărește tone'**
  String get quoteSub_suffer_discipline;

  /// No description provided for @quoteText_socrates_shame.
  ///
  /// In ro, this message translates to:
  /// **'Ce rușine să îmbătrânești'**
  String get quoteText_socrates_shame;

  /// No description provided for @quoteSub_socrates_shame.
  ///
  /// In ro, this message translates to:
  /// **'Fără să vezi ce poate deveni corpul tău'**
  String get quoteSub_socrates_shame;

  /// No description provided for @quoteText_seneca_body.
  ///
  /// In ro, this message translates to:
  /// **'Nu e scurt timpul pe care îl avem'**
  String get quoteText_seneca_body;

  /// No description provided for @quoteSub_seneca_body.
  ///
  /// In ro, this message translates to:
  /// **'Ci mult cel pe care îl irosim'**
  String get quoteSub_seneca_body;

  /// No description provided for @quoteText_aristotle_habit.
  ///
  /// In ro, this message translates to:
  /// **'Noi suntem ceea ce facem în mod repetat'**
  String get quoteText_aristotle_habit;

  /// No description provided for @quoteSub_aristotle_habit.
  ///
  /// In ro, this message translates to:
  /// **'Excelența nu e un act, ci un obicei'**
  String get quoteSub_aristotle_habit;

  /// No description provided for @quoteText_ali_impossible.
  ///
  /// In ro, this message translates to:
  /// **'Imposibilul e doar o părere'**
  String get quoteText_ali_impossible;

  /// No description provided for @quoteSub_ali_impossible.
  ///
  /// In ro, this message translates to:
  /// **'E o provocare care te face să crești'**
  String get quoteSub_ali_impossible;

  /// No description provided for @quoteText_schwarzenegger.
  ///
  /// In ro, this message translates to:
  /// **'Ultima repetare, unde crești'**
  String get quoteText_schwarzenegger;

  /// No description provided for @quoteSub_schwarzenegger.
  ///
  /// In ro, this message translates to:
  /// **'Cele mai grele repetări sunt cele care contează'**
  String get quoteSub_schwarzenegger;

  /// No description provided for @quoteText_jordan_fail.
  ///
  /// In ro, this message translates to:
  /// **'Am ratat de peste 9.000 de ori în carieră'**
  String get quoteText_jordan_fail;

  /// No description provided for @quoteSub_jordan_fail.
  ///
  /// In ro, this message translates to:
  /// **'De aceea am reușit'**
  String get quoteSub_jordan_fail;

  /// No description provided for @quoteText_nike.
  ///
  /// In ro, this message translates to:
  /// **'Corpul tău poate aproape orice'**
  String get quoteText_nike;

  /// No description provided for @quoteSub_nike.
  ///
  /// In ro, this message translates to:
  /// **'Pe mintea ta trebuie s-o convingi'**
  String get quoteSub_nike;

  /// No description provided for @quoteText_bruce_lee.
  ///
  /// In ro, this message translates to:
  /// **'Nu mă tem de cel care a exersat 10.000 de lovituri'**
  String get quoteText_bruce_lee;

  /// No description provided for @quoteSub_bruce_lee.
  ///
  /// In ro, this message translates to:
  /// **'Mă tem de cel care a exersat o lovitură de 10.000 de ori'**
  String get quoteSub_bruce_lee;

  /// No description provided for @quoteText_gutta_cavat.
  ///
  /// In ro, this message translates to:
  /// **'Picătura de apă sparge piatra'**
  String get quoteText_gutta_cavat;

  /// No description provided for @quoteSub_gutta_cavat.
  ///
  /// In ro, this message translates to:
  /// **'Nu prin forță, ci prin perseverență'**
  String get quoteSub_gutta_cavat;

  /// No description provided for @quoteText_labor_omnia_vincit.
  ///
  /// In ro, this message translates to:
  /// **'Munca stăruitoare învinge orice obstacol'**
  String get quoteText_labor_omnia_vincit;

  /// No description provided for @quoteSub_labor_omnia_vincit.
  ///
  /// In ro, this message translates to:
  /// **'Efortul constant depășește orice barieră'**
  String get quoteSub_labor_omnia_vincit;

  /// No description provided for @quoteText_consistency.
  ///
  /// In ro, this message translates to:
  /// **'Nu contează cât de încet mergi'**
  String get quoteText_consistency;

  /// No description provided for @quoteSub_consistency.
  ///
  /// In ro, this message translates to:
  /// **'Atâta timp cât nu te oprești'**
  String get quoteSub_consistency;

  /// No description provided for @quoteText_mandela.
  ///
  /// In ro, this message translates to:
  /// **'Totul pare imposibil'**
  String get quoteText_mandela;

  /// No description provided for @quoteSub_mandela.
  ///
  /// In ro, this message translates to:
  /// **'Până când e făcut'**
  String get quoteSub_mandela;

  /// No description provided for @quoteText_churchill.
  ///
  /// In ro, this message translates to:
  /// **'Succesul nu e final, eșecul nu e fatal'**
  String get quoteText_churchill;

  /// No description provided for @quoteSub_churchill.
  ///
  /// In ro, this message translates to:
  /// **'Contează doar curajul de a continua'**
  String get quoteSub_churchill;

  /// No description provided for @quoteText_da_vinci.
  ///
  /// In ro, this message translates to:
  /// **'Simplitatea e forma supremă a sofisticării'**
  String get quoteText_da_vinci;

  /// No description provided for @quoteSub_da_vinci.
  ///
  /// In ro, this message translates to:
  /// **'Mănâncă simplu, trăiește bine'**
  String get quoteSub_da_vinci;

  /// No description provided for @quoteText_gandhi_health.
  ///
  /// In ro, this message translates to:
  /// **'Sănătatea e adevărata bogăție'**
  String get quoteText_gandhi_health;

  /// No description provided for @quoteSub_gandhi_health.
  ///
  /// In ro, this message translates to:
  /// **'Nu bucățile de aur și argint'**
  String get quoteSub_gandhi_health;

  /// No description provided for @quoteText_water_life.
  ///
  /// In ro, this message translates to:
  /// **'Apa e forța motrice a întregii naturi'**
  String get quoteText_water_life;

  /// No description provided for @quoteSub_water_life.
  ///
  /// In ro, this message translates to:
  /// **'Fiecare pahar te aduce mai aproape de echilibru'**
  String get quoteSub_water_life;

  /// No description provided for @quoteText_sleep_power.
  ///
  /// In ro, this message translates to:
  /// **'Somnul e cel mai bun medicament'**
  String get quoteText_sleep_power;

  /// No description provided for @quoteSub_sleep_power.
  ///
  /// In ro, this message translates to:
  /// **'Un corp odihnit e un corp puternic'**
  String get quoteSub_sleep_power;

  /// No description provided for @quoteText_beginning.
  ///
  /// In ro, this message translates to:
  /// **'Începutul e jumătate din tot'**
  String get quoteText_beginning;

  /// No description provided for @quoteSub_beginning.
  ///
  /// In ro, this message translates to:
  /// **'Cel mai greu pas e primul — l-ai făcut deja'**
  String get quoteSub_beginning;

  /// No description provided for @workoutTitle.
  ///
  /// In ro, this message translates to:
  /// **'Antrenează-te'**
  String get workoutTitle;

  /// No description provided for @workoutSelectProgram.
  ///
  /// In ro, this message translates to:
  /// **'Selectează programul'**
  String get workoutSelectProgram;

  /// No description provided for @workoutContinueWhereLeft.
  ///
  /// In ro, this message translates to:
  /// **'Continuă de unde ai rămas'**
  String get workoutContinueWhereLeft;

  /// No description provided for @workoutExercisesIncluded.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții incluse'**
  String get workoutExercisesIncluded;

  /// No description provided for @workoutStartWorkout.
  ///
  /// In ro, this message translates to:
  /// **'Începe antrenamentul'**
  String get workoutStartWorkout;

  /// No description provided for @workoutCustomize.
  ///
  /// In ro, this message translates to:
  /// **'Personalizează'**
  String get workoutCustomize;

  /// No description provided for @workoutEstimatedMin.
  ///
  /// In ro, this message translates to:
  /// **'~{min} min estimat'**
  String workoutEstimatedMin(int min);

  /// No description provided for @workoutExerciseCount.
  ///
  /// In ro, this message translates to:
  /// **'{count} exerciții'**
  String workoutExerciseCount(int count);

  /// No description provided for @workoutPause.
  ///
  /// In ro, this message translates to:
  /// **'Pauză'**
  String get workoutPause;

  /// No description provided for @workoutSkipRest.
  ///
  /// In ro, this message translates to:
  /// **'Sari pauza'**
  String get workoutSkipRest;

  /// No description provided for @workoutFinishBtn.
  ///
  /// In ro, this message translates to:
  /// **'Termină'**
  String get workoutFinishBtn;

  /// No description provided for @workoutCompleteTitle.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament complet!'**
  String get workoutCompleteTitle;

  /// No description provided for @workoutExercises.
  ///
  /// In ro, this message translates to:
  /// **'Exerciții'**
  String get workoutExercises;

  /// No description provided for @workoutSets.
  ///
  /// In ro, this message translates to:
  /// **'Seturi'**
  String get workoutSets;

  /// No description provided for @workoutVolume.
  ///
  /// In ro, this message translates to:
  /// **'Volum'**
  String get workoutVolume;

  /// No description provided for @workoutCalories.
  ///
  /// In ro, this message translates to:
  /// **'Calorii'**
  String get workoutCalories;

  /// No description provided for @workoutSave.
  ///
  /// In ro, this message translates to:
  /// **'Salvează antrenamentul'**
  String get workoutSave;

  /// No description provided for @workoutReview.
  ///
  /// In ro, this message translates to:
  /// **'Revizuiește'**
  String get workoutReview;

  /// No description provided for @workoutAddSet.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă set'**
  String get workoutAddSet;

  /// No description provided for @workoutSetLabel.
  ///
  /// In ro, this message translates to:
  /// **'SET'**
  String get workoutSetLabel;

  /// No description provided for @workoutKgLabel.
  ///
  /// In ro, this message translates to:
  /// **'KG'**
  String get workoutKgLabel;

  /// No description provided for @workoutRepLabel.
  ///
  /// In ro, this message translates to:
  /// **'REP'**
  String get workoutRepLabel;

  /// No description provided for @workoutDurationLabel.
  ///
  /// In ro, this message translates to:
  /// **'DURATĂ'**
  String get workoutDurationLabel;

  /// No description provided for @workoutMinLabel.
  ///
  /// In ro, this message translates to:
  /// **'MIN'**
  String get workoutMinLabel;

  /// No description provided for @workoutUnfinishedTitle.
  ///
  /// In ro, this message translates to:
  /// **'Seturi necompletate'**
  String get workoutUnfinishedTitle;

  /// No description provided for @workoutUnfinishedMessage.
  ///
  /// In ro, this message translates to:
  /// **'Ai {count} seturi rămase. Termini totuși?'**
  String workoutUnfinishedMessage(int count);

  /// No description provided for @workoutCancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get workoutCancel;

  /// No description provided for @workoutDiscardTitle.
  ///
  /// In ro, this message translates to:
  /// **'Renunți la antrenament?'**
  String get workoutDiscardTitle;

  /// No description provided for @workoutDiscardMessage.
  ///
  /// In ro, this message translates to:
  /// **'Tot progresul va fi pierdut.'**
  String get workoutDiscardMessage;

  /// No description provided for @workoutContinue.
  ///
  /// In ro, this message translates to:
  /// **'Continuă'**
  String get workoutContinue;

  /// No description provided for @workoutDiscard.
  ///
  /// In ro, this message translates to:
  /// **'Renunță'**
  String get workoutDiscard;

  /// No description provided for @workoutChooseFirst.
  ///
  /// In ro, this message translates to:
  /// **'Alege primul antrenament'**
  String get workoutChooseFirst;

  /// No description provided for @workoutMinutes.
  ///
  /// In ro, this message translates to:
  /// **'{min} minute'**
  String workoutMinutes(int min);

  /// No description provided for @workoutChest.
  ///
  /// In ro, this message translates to:
  /// **'Piept'**
  String get workoutChest;

  /// No description provided for @workoutBack.
  ///
  /// In ro, this message translates to:
  /// **'Spate'**
  String get workoutBack;

  /// No description provided for @workoutLegs.
  ///
  /// In ro, this message translates to:
  /// **'Picioare'**
  String get workoutLegs;

  /// No description provided for @workoutShoulders.
  ///
  /// In ro, this message translates to:
  /// **'Umeri'**
  String get workoutShoulders;

  /// No description provided for @workoutArms.
  ///
  /// In ro, this message translates to:
  /// **'Brațe'**
  String get workoutArms;

  /// No description provided for @workoutFullBody.
  ///
  /// In ro, this message translates to:
  /// **'Full Body'**
  String get workoutFullBody;

  /// No description provided for @workoutCardio.
  ///
  /// In ro, this message translates to:
  /// **'Cardio'**
  String get workoutCardio;

  /// No description provided for @workoutCustom.
  ///
  /// In ro, this message translates to:
  /// **'Custom'**
  String get workoutCustom;

  /// No description provided for @workoutHome.
  ///
  /// In ro, this message translates to:
  /// **'Acasă'**
  String get workoutHome;

  /// No description provided for @workoutCreateYour.
  ///
  /// In ro, this message translates to:
  /// **'Creează tu'**
  String get workoutCreateYour;

  /// No description provided for @workoutWorkoutName.
  ///
  /// In ro, this message translates to:
  /// **'Antrenament {name}'**
  String workoutWorkoutName(String name);

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In ro, this message translates to:
  /// **'Email sau parolă incorectă'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorEmailExists.
  ///
  /// In ro, this message translates to:
  /// **'Acest email este deja înregistrat'**
  String get authErrorEmailExists;

  /// No description provided for @authErrorEmailNotConfirmed.
  ///
  /// In ro, this message translates to:
  /// **'Confirmă emailul pentru a te autentifica'**
  String get authErrorEmailNotConfirmed;

  /// No description provided for @authErrorNetwork.
  ///
  /// In ro, this message translates to:
  /// **'Verifică conexiunea la internet'**
  String get authErrorNetwork;

  /// No description provided for @authErrorGeneric.
  ///
  /// In ro, this message translates to:
  /// **'A apărut o eroare. Încearcă din nou.'**
  String get authErrorGeneric;

  /// No description provided for @weightErrorSave.
  ///
  /// In ro, this message translates to:
  /// **'Nu s-a putut salva greutatea. Încearcă din nou.'**
  String get weightErrorSave;

  /// No description provided for @workoutPickExercises.
  ///
  /// In ro, this message translates to:
  /// **'Alege exercițiile'**
  String get workoutPickExercises;

  /// No description provided for @workoutBuildYours.
  ///
  /// In ro, this message translates to:
  /// **'Creează tu'**
  String get workoutBuildYours;

  /// No description provided for @scanFoodVoiceHint.
  ///
  /// In ro, this message translates to:
  /// **'Descrie ce ai mâncat cu vocea'**
  String get scanFoodVoiceHint;

  /// No description provided for @mealSuggestionYes.
  ///
  /// In ro, this message translates to:
  /// **'Da, adaugă'**
  String get mealSuggestionYes;

  /// No description provided for @mealSuggestionNo.
  ///
  /// In ro, this message translates to:
  /// **'Nu, altceva'**
  String get mealSuggestionNo;

  /// No description provided for @barcodeScanlabel.
  ///
  /// In ro, this message translates to:
  /// **'Scanează eticheta'**
  String get barcodeScanlabel;

  /// No description provided for @servingsLabel.
  ///
  /// In ro, this message translates to:
  /// **'{count} porții'**
  String servingsLabel(int count);

  /// No description provided for @monthlySnapshotPageTitle.
  ///
  /// In ro, this message translates to:
  /// **'Raport Lunar'**
  String get monthlySnapshotPageTitle;

  /// No description provided for @authRequiredBody.
  ///
  /// In ro, this message translates to:
  /// **'Trebuie să fii autentificat.'**
  String get authRequiredBody;

  /// No description provided for @notifTestSent.
  ///
  /// In ro, this message translates to:
  /// **'Notificare trimisă!'**
  String get notifTestSent;

  /// No description provided for @commonBack.
  ///
  /// In ro, this message translates to:
  /// **'Înapoi'**
  String get commonBack;

  /// No description provided for @monthlySnapshotLoading.
  ///
  /// In ro, this message translates to:
  /// **'Generăm raportul tău...'**
  String get monthlySnapshotLoading;

  /// No description provided for @monthlySnapshotError.
  ///
  /// In ro, this message translates to:
  /// **'Nu am putut genera raportul.'**
  String get monthlySnapshotError;

  /// No description provided for @monthlySnapshotNoData.
  ///
  /// In ro, this message translates to:
  /// **'Nu există date suficiente pentru raport.'**
  String get monthlySnapshotNoData;

  /// No description provided for @convDeleteTitle.
  ///
  /// In ro, this message translates to:
  /// **'Șterge conversația'**
  String get convDeleteTitle;

  /// No description provided for @convDeleteBody.
  ///
  /// In ro, this message translates to:
  /// **'Ești sigur că vrei să ștergi această conversație?'**
  String get convDeleteBody;

  /// No description provided for @commonRefresh.
  ///
  /// In ro, this message translates to:
  /// **'Reîmprospătează'**
  String get commonRefresh;

  /// No description provided for @commonPasswordShow.
  ///
  /// In ro, this message translates to:
  /// **'Arată parola'**
  String get commonPasswordShow;

  /// No description provided for @commonPasswordHide.
  ///
  /// In ro, this message translates to:
  /// **'Ascunde parola'**
  String get commonPasswordHide;

  /// No description provided for @recipeLike.
  ///
  /// In ro, this message translates to:
  /// **'Apreciază rețeta'**
  String get recipeLike;

  /// No description provided for @recipeBookmark.
  ///
  /// In ro, this message translates to:
  /// **'Salvează rețeta'**
  String get recipeBookmark;

  /// No description provided for @convNewMessage.
  ///
  /// In ro, this message translates to:
  /// **'Mesaj nou'**
  String get convNewMessage;

  /// No description provided for @messagesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Mesaje'**
  String get messagesTitle;

  /// No description provided for @messagesLoadError.
  ///
  /// In ro, this message translates to:
  /// **'Eroare la încărcare'**
  String get messagesLoadError;

  /// No description provided for @messagesEmpty.
  ///
  /// In ro, this message translates to:
  /// **'Nicio conversație'**
  String get messagesEmpty;

  /// No description provided for @messagesEmptyHint.
  ///
  /// In ro, this message translates to:
  /// **'Trimite un mesaj cuiva pentru a începe'**
  String get messagesEmptyHint;

  /// No description provided for @commonFindPeople.
  ///
  /// In ro, this message translates to:
  /// **'Caută utilizatori'**
  String get commonFindPeople;

  /// No description provided for @timeNow.
  ///
  /// In ro, this message translates to:
  /// **'acum'**
  String get timeNow;

  /// No description provided for @commonUser.
  ///
  /// In ro, this message translates to:
  /// **'Utilizator'**
  String get commonUser;

  /// No description provided for @chatMessageHint.
  ///
  /// In ro, this message translates to:
  /// **'Scrie un mesaj...'**
  String get chatMessageHint;

  /// No description provided for @onboardingAgeSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Vârsta influențează metabolismul tău zilnic.'**
  String get onboardingAgeSubtitle;

  /// No description provided for @onboardingHeightTitle.
  ///
  /// In ro, this message translates to:
  /// **'Înălțimea ta'**
  String get onboardingHeightTitle;

  /// No description provided for @onboardingHeightSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Necesarul caloric depinde și de înălțimea ta.'**
  String get onboardingHeightSubtitle;

  /// No description provided for @onboardingWeightTitle.
  ///
  /// In ro, this message translates to:
  /// **'Greutatea ta'**
  String get onboardingWeightTitle;

  /// No description provided for @onboardingWeightSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Vom ajusta planul pe măsură ce progresezi.'**
  String get onboardingWeightSubtitle;

  /// No description provided for @dateToday.
  ///
  /// In ro, this message translates to:
  /// **'Astăzi'**
  String get dateToday;

  /// No description provided for @dateYesterday.
  ///
  /// In ro, this message translates to:
  /// **'Ieri'**
  String get dateYesterday;

  /// No description provided for @notifPermTitle.
  ///
  /// In ro, this message translates to:
  /// **'Rămâi motivat(ă)'**
  String get notifPermTitle;

  /// No description provided for @notifPermSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Trimite-ți remindere prietenoase pentru a-ți atinge obiectivul zilnic.'**
  String get notifPermSubtitle;

  /// No description provided for @notifPermActivate.
  ///
  /// In ro, this message translates to:
  /// **'Activează notificările'**
  String get notifPermActivate;

  /// No description provided for @notifPermSkip.
  ///
  /// In ro, this message translates to:
  /// **'Nu acum'**
  String get notifPermSkip;

  /// No description provided for @notifPreview1Title.
  ///
  /// In ro, this message translates to:
  /// **'Nu uita de prânz!'**
  String get notifPreview1Title;

  /// No description provided for @notifPreview1Body.
  ///
  /// In ro, this message translates to:
  /// **'E momentul perfect să loghezi masa.'**
  String get notifPreview1Body;

  /// No description provided for @notifPreview2Title.
  ///
  /// In ro, this message translates to:
  /// **'Streak-ul tău contează!'**
  String get notifPreview2Title;

  /// No description provided for @notifPreview2Body.
  ///
  /// In ro, this message translates to:
  /// **'5 zile consecutive — ești pe drumul cel bun.'**
  String get notifPreview2Body;

  /// No description provided for @notifPreview3Title.
  ///
  /// In ro, this message translates to:
  /// **'Ai băut suficientă apă?'**
  String get notifPreview3Title;

  /// No description provided for @notifPreview3Body.
  ///
  /// In ro, this message translates to:
  /// **'Hidratarea îți susține metabolismul.'**
  String get notifPreview3Body;

  /// No description provided for @addFoodTitle.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă alimente'**
  String get addFoodTitle;

  /// No description provided for @addFoodSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Alege cum vrei să loghezi'**
  String get addFoodSubtitle;

  /// No description provided for @addFoodScan.
  ///
  /// In ro, this message translates to:
  /// **'Scanează mâncarea'**
  String get addFoodScan;

  /// No description provided for @addFoodScanSub.
  ///
  /// In ro, this message translates to:
  /// **'Detectare automată cu AI'**
  String get addFoodScanSub;

  /// No description provided for @addFoodBarcode.
  ///
  /// In ro, this message translates to:
  /// **'Cod de bare'**
  String get addFoodBarcode;

  /// No description provided for @addFoodBarcodeSub.
  ///
  /// In ro, this message translates to:
  /// **'Scanează codul produsului'**
  String get addFoodBarcodeSub;

  /// No description provided for @addFoodLabel.
  ///
  /// In ro, this message translates to:
  /// **'Etichetă nutrițională'**
  String get addFoodLabel;

  /// No description provided for @addFoodLabelSub.
  ///
  /// In ro, this message translates to:
  /// **'Fotografiază eticheta'**
  String get addFoodLabelSub;

  /// No description provided for @addFoodManual.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă manual'**
  String get addFoodManual;

  /// No description provided for @addFoodManualSub.
  ///
  /// In ro, this message translates to:
  /// **'Introdu valorile nutriționale'**
  String get addFoodManualSub;

  /// No description provided for @addFoodVoice.
  ///
  /// In ro, this message translates to:
  /// **'Voice Logging'**
  String get addFoodVoice;

  /// No description provided for @addFoodVoiceSub.
  ///
  /// In ro, this message translates to:
  /// **'Descrie ce ai mâncat cu vocea'**
  String get addFoodVoiceSub;

  /// No description provided for @addFoodFridge.
  ///
  /// In ro, this message translates to:
  /// **'Scanează frigiderul'**
  String get addFoodFridge;

  /// No description provided for @addFoodFridgeSub.
  ///
  /// In ro, this message translates to:
  /// **'Descoperă rețete din ingrediente'**
  String get addFoodFridgeSub;

  /// No description provided for @sourcesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Surse științifice'**
  String get sourcesTitle;

  /// No description provided for @sourcesCategoryCalories.
  ///
  /// In ro, this message translates to:
  /// **'Calorii & Metabolism'**
  String get sourcesCategoryCalories;

  /// No description provided for @sourcesCategoryMacros.
  ///
  /// In ro, this message translates to:
  /// **'Macronutrienți'**
  String get sourcesCategoryMacros;

  /// No description provided for @sourcesCategoryBmi.
  ///
  /// In ro, this message translates to:
  /// **'Indicele de Masă Corporală'**
  String get sourcesCategoryBmi;

  /// No description provided for @sourcesCategoryLongevity.
  ///
  /// In ro, this message translates to:
  /// **'Scor de Longevitate'**
  String get sourcesCategoryLongevity;

  /// No description provided for @sourcesCaloriesDesc.
  ///
  /// In ro, this message translates to:
  /// **'Ecuația standard pentru calculul ratei metabolice bazale (RMB), utilizată de Calora Ai pentru estimarea necesarului caloric zilnic.'**
  String get sourcesCaloriesDesc;

  /// No description provided for @sourcesMacrosDesc.
  ///
  /// In ro, this message translates to:
  /// **'Intervalele AMDR stabilite de Institute of Medicine, utilizate pentru calculul țintelor de proteine, carbohidrați și grăsimi.'**
  String get sourcesMacrosDesc;

  /// No description provided for @sourcesBmiDesc.
  ///
  /// In ro, this message translates to:
  /// **'Clasificarea IMC utilizată de Organizația Mondială a Sănătății pentru categoriile subponderal, normal, supraponderal și obezitate.'**
  String get sourcesBmiDesc;

  /// No description provided for @sourcesLongevityTitle.
  ///
  /// In ro, this message translates to:
  /// **'Disclaimer — Indicator estimativ'**
  String get sourcesLongevityTitle;

  /// No description provided for @sourcesLongevityDesc.
  ///
  /// In ro, this message translates to:
  /// **'Scorul de longevitate afișat în Calora Ai este un indicator estimativ calculat pe baza IMC, activității fizice și obiectivelor nutriționale. Nu reprezintă un diagnostic medical și nu înlocuiește consultul unui medic specialist.'**
  String get sourcesLongevityDesc;

  /// No description provided for @planCitationsHeading.
  ///
  /// In ro, this message translates to:
  /// **'Baze științifice'**
  String get planCitationsHeading;

  /// No description provided for @planCitationCalories.
  ///
  /// In ro, this message translates to:
  /// **'• Calorii: ecuația Mifflin-St Jeor (PMID 2305711)'**
  String get planCitationCalories;

  /// No description provided for @planCitationMacros.
  ///
  /// In ro, this message translates to:
  /// **'• Macronutrienți: intervalele AMDR (NIH)'**
  String get planCitationMacros;

  /// No description provided for @planCitationBmi.
  ///
  /// In ro, this message translates to:
  /// **'• IMC: clasificarea OMS (WHO)'**
  String get planCitationBmi;

  /// No description provided for @planCitationLongevityDisclaimer.
  ///
  /// In ro, this message translates to:
  /// **'Scorul de longevitate este un indicator estimativ, nu un diagnostic medical. Consultați un medic pentru sfaturi personalizate.'**
  String get planCitationLongevityDisclaimer;

  /// No description provided for @planCitationViewAll.
  ///
  /// In ro, this message translates to:
  /// **'Vezi toate sursele →'**
  String get planCitationViewAll;

  /// No description provided for @restorePurchasesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Restaurează Achizițiile'**
  String get restorePurchasesTitle;

  /// No description provided for @restoreSuccess.
  ///
  /// In ro, this message translates to:
  /// **'Achiziții restaurate cu succes!'**
  String get restoreSuccess;

  /// No description provided for @restoreNoneFound.
  ///
  /// In ro, this message translates to:
  /// **'Nu s-au găsit achiziții anterioare.'**
  String get restoreNoneFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
