import 'package:vita_cal/l10n/app_localizations.dart';
import '../utils/calorie_calculator.dart';

extension GoalL10n on AppLocalizations {
  String goalLabel(Goal goal) {
    switch (goal) {
      case Goal.slabesc:
        return goalLoseWeight;
      case Goal.mentin:
        return goalMaintain;
      case Goal.masa:
        return goalMuscle;
      case Goal.remodelare:
        return goalRemodel;
      case Goal.longevitate:
        return goalLongevity;
      case Goal.performanta:
        return goalPerformance;
    }
  }

  String activityLabel(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return activitySedentary;
      case ActivityLevel.usorActiv:
        return activityLightlyActive;
      case ActivityLevel.moderatActiv:
        return activityModeratelyActive;
      case ActivityLevel.foarteActiv:
        return activityVeryActive;
      case ActivityLevel.atlet:
        return activityAthlete;
    }
  }

  String activityDesc(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return activitySedentaryDesc;
      case ActivityLevel.usorActiv:
        return activityLightlyActiveDesc;
      case ActivityLevel.moderatActiv:
        return activityModeratelyActiveDesc;
      case ActivityLevel.foarteActiv:
        return activityVeryActiveDesc;
      case ActivityLevel.atlet:
        return activityAthleteDesc;
    }
  }

  String greetingFromHour(int hour) {
    if (hour >= 5 && hour < 12) return greetingMorning;
    if (hour >= 12 && hour < 18) return greetingAfternoon;
    return greetingEvening;
  }

  String mealTypeFromHour(int hour) {
    if (hour >= 5 && hour < 11) return mealTypeBreakfast;
    if (hour >= 11 && hour < 16) return mealTypeLunch;
    if (hour >= 16 && hour < 21) return mealTypeDinner;
    return mealTypeSnack;
  }

  String mealTypeName(String key) {
    switch (key) {
      case 'breakfast':
      case 'Mic dejun':
        return mealTypeBreakfast;
      case 'lunch':
      case 'Prânz':
        return mealTypeLunch;
      case 'dinner':
      case 'Cină':
        return mealTypeDinner;
      case 'snack':
      case 'Gustare':
        return mealTypeSnack;
      default:
        return key;
    }
  }

  String achievementLabel(String key) {
    switch (key) {
      case 'primul_pas':
        return profileBadgeFirstStep;
      case '7_zile':
        return profileBadge7Days;
      case '30_zile':
        return profileBadge30Days;
      case '50_mese':
        return profileBadge50Meals;
      case 'prima_reteta':
        return profileBadgeFirstRecipe;
      case '100_zile':
        return profileBadge100Days;
      case '200_mese':
        return profileBadge200Meals;
      case '365_zile':
        return profileBadge365Days;
      case 'bmi_sanatos':
        return profileBadgeHealthyBmi;
      default:
        return key;
    }
  }

  String bmiCategoryLabel(String category) {
    switch (category) {
      case 'underweight':
        return profileBmiUnderweight;
      case 'normal':
        return profileBmiNormal;
      case 'overweight':
        return profileBmiOverweight;
      case 'obese':
        return profileBmiObese;
      default:
        return category;
    }
  }

  String exerciseName(String id) {
    switch (id) {
      case 'stretching':
        return exerciseStretchingName;
      case 'genuflexiuni':
        return exerciseSquatsName;
      case 'glute_bridge':
        return exerciseGluteBridgeName;
      case 'plank':
        return exercisePlankName;
      case 'mers_dupa_masa':
        return exercisePostMealWalkName;
      case 'respiratie':
        return exerciseBreathingName;
      default:
        return id;
    }
  }

  String exerciseDesc(String id) {
    switch (id) {
      case 'stretching':
        return exerciseStretchingDesc;
      case 'genuflexiuni':
        return exerciseSquatsDesc;
      case 'glute_bridge':
        return exerciseGluteBridgeDesc;
      case 'plank':
        return exercisePlankDesc;
      case 'mers_dupa_masa':
        return exercisePostMealWalkDesc;
      case 'respiratie':
        return exerciseBreathingDesc;
      default:
        return id;
    }
  }

  String tipTitle(int index) {
    const keys = [
      'hydration',
      'harvardPlate',
      'postMealWalk',
      'sleep',
      'omega3',
      'stress',
      'eatRainbow',
      'muscle',
      'social',
    ];
    if (index < 0 || index >= keys.length) return '';
    switch (keys[index]) {
      case 'hydration':
        return tipHydrationTitle;
      case 'harvardPlate':
        return tipHarvardPlateTitle;
      case 'postMealWalk':
        return tipPostMealWalkTitle;
      case 'sleep':
        return tipSleepTitle;
      case 'omega3':
        return tipOmega3Title;
      case 'stress':
        return tipStressTitle;
      case 'eatRainbow':
        return tipEatRainbowTitle;
      case 'muscle':
        return tipMuscleTitle;
      case 'social':
        return tipSocialTitle;
      default:
        return '';
    }
  }

  String tipDesc(int index) {
    const keys = [
      'hydration',
      'harvardPlate',
      'postMealWalk',
      'sleep',
      'omega3',
      'stress',
      'eatRainbow',
      'muscle',
      'social',
    ];
    if (index < 0 || index >= keys.length) return '';
    switch (keys[index]) {
      case 'hydration':
        return tipHydrationDesc;
      case 'harvardPlate':
        return tipHarvardPlateDesc;
      case 'postMealWalk':
        return tipPostMealWalkDesc;
      case 'sleep':
        return tipSleepDesc;
      case 'omega3':
        return tipOmega3Desc;
      case 'stress':
        return tipStressDesc;
      case 'eatRainbow':
        return tipEatRainbowDesc;
      case 'muscle':
        return tipMuscleDesc;
      case 'social':
        return tipSocialDesc;
      default:
        return '';
    }
  }

  String tipStudySummary(int index) {
    const keys = [
      'hydration',
      'harvardPlate',
      'postMealWalk',
      'sleep',
      'omega3',
      'stress',
      'eatRainbow',
      'muscle',
      'social',
    ];
    if (index < 0 || index >= keys.length) return '';
    switch (keys[index]) {
      case 'hydration':
        return tipHydrationStudy;
      case 'harvardPlate':
        return tipHarvardPlateStudy;
      case 'postMealWalk':
        return tipPostMealWalkStudy;
      case 'sleep':
        return tipSleepStudy;
      case 'omega3':
        return tipOmega3Study;
      case 'stress':
        return tipStressStudy;
      case 'eatRainbow':
        return tipEatRainbowStudy;
      case 'muscle':
        return tipMuscleStudy;
      case 'social':
        return tipSocialStudy;
      default:
        return '';
    }
  }

  String proverbTranslation(String key) {
    switch (key) {
      case 'mens_sana':
        return proverbMensSana;
      case 'nulla_dies':
        return proverbNullaDies;
      case 'gutta_cavat':
        return proverbGuttaCavat;
      case 'festina_lente':
        return proverbFestinaLente;
      case 'faber_est':
        return proverbFaberEst;
      case 'per_aspera':
        return proverbPerAspera;
      case 'in_medio':
        return proverbInMedio;
      case 'omul_sfinteste':
        return proverbOmulSfinteste;
      case 'grija_de_azi':
        return proverbGrijaDeAzi;
      case 'cine_se_scoala':
        return proverbCineSeScola;
      case 'picatura_mica':
        return proverbPicaturaMica;
      case 'edimus_ut_vivamus':
        return proverbEdimusUtVivamus;
      case 'valetudo_bonum':
        return proverbValetudobonum;
      case 'natura_non_facit':
        return proverbNaturaNonFacit;
      case 'vires_acquirit':
        return proverbViresAcquirit;
      case 'anima_sana':
        return proverbAnimaSana;
      case 'qui_bene_bibit':
        return proverbQuiBeneBibit;
      case 'medice_cura':
        return proverbMediceCura;
      case 'non_est_vivere':
        return proverbNonEstVivere;
      case 'sanus_per_aquam':
        return proverbSanusPerAquam;
      case 'similia_similibus':
        return proverbSimiliaSimilibus;
      case 'vita_brevis':
        return proverbVitaBrevis;
      case 'mens_agitat':
        return proverbMensAgitat;
      case 'labor_omnia_vincit':
        return proverbLaborOmniaVincit;
      case 'citius_altius_fortius':
        return proverbCitiusAltiusFortius;
      case 'cibus_est_medicina':
        return proverbCibusEstMedicina;
      case 'vincit_qui_patitur':
        return proverbVincitQuiPatitur;
      case 'tempus_fugit':
        return proverbTempusFugit;
      case 'carpe_diem':
        return proverbCarpeDiem;
      default:
        return key;
    }
  }

  String levelName(String name) {
    switch (name) {
      case 'Beginner':
        return levelBeginner;
      case 'Warrior':
        return levelWarrior;
      case 'Champion':
        return levelChampion;
      case 'Legend':
        return levelLegend;
      default:
        return name;
    }
  }

  String quoteText(String key) {
    switch (key) {
      case 'mens_sana':
        return quoteText_mens_sana;
      case 'carpe_diem':
        return quoteText_carpe_diem;
      case 'per_aspera':
        return quoteText_per_aspera;
      case 'veni_vidi_vici':
        return quoteText_veni_vidi_vici;
      case 'cibus_est_medicina':
        return quoteText_cibus_est_medicina;
      case 'obstacles':
        return quoteText_obstacles;
      case 'suffer_discipline':
        return quoteText_suffer_discipline;
      case 'socrates_shame':
        return quoteText_socrates_shame;
      case 'seneca_body':
        return quoteText_seneca_body;
      case 'aristotle_habit':
        return quoteText_aristotle_habit;
      case 'ali_impossible':
        return quoteText_ali_impossible;
      case 'schwarzenegger':
        return quoteText_schwarzenegger;
      case 'jordan_fail':
        return quoteText_jordan_fail;
      case 'nike':
        return quoteText_nike;
      case 'bruce_lee':
        return quoteText_bruce_lee;
      case 'gutta_cavat':
        return quoteText_gutta_cavat;
      case 'labor_omnia_vincit':
        return quoteText_labor_omnia_vincit;
      case 'consistency':
        return quoteText_consistency;
      case 'mandela':
        return quoteText_mandela;
      case 'churchill':
        return quoteText_churchill;
      case 'da_vinci':
        return quoteText_da_vinci;
      case 'gandhi_health':
        return quoteText_gandhi_health;
      case 'water_life':
        return quoteText_water_life;
      case 'sleep_power':
        return quoteText_sleep_power;
      case 'beginning':
        return quoteText_beginning;
      default:
        return key;
    }
  }

  String quoteSub(String key) {
    switch (key) {
      case 'mens_sana':
        return quoteSub_mens_sana;
      case 'carpe_diem':
        return quoteSub_carpe_diem;
      case 'per_aspera':
        return quoteSub_per_aspera;
      case 'veni_vidi_vici':
        return quoteSub_veni_vidi_vici;
      case 'cibus_est_medicina':
        return quoteSub_cibus_est_medicina;
      case 'obstacles':
        return quoteSub_obstacles;
      case 'suffer_discipline':
        return quoteSub_suffer_discipline;
      case 'socrates_shame':
        return quoteSub_socrates_shame;
      case 'seneca_body':
        return quoteSub_seneca_body;
      case 'aristotle_habit':
        return quoteSub_aristotle_habit;
      case 'ali_impossible':
        return quoteSub_ali_impossible;
      case 'schwarzenegger':
        return quoteSub_schwarzenegger;
      case 'jordan_fail':
        return quoteSub_jordan_fail;
      case 'nike':
        return quoteSub_nike;
      case 'bruce_lee':
        return quoteSub_bruce_lee;
      case 'gutta_cavat':
        return quoteSub_gutta_cavat;
      case 'labor_omnia_vincit':
        return quoteSub_labor_omnia_vincit;
      case 'consistency':
        return quoteSub_consistency;
      case 'mandela':
        return quoteSub_mandela;
      case 'churchill':
        return quoteSub_churchill;
      case 'da_vinci':
        return quoteSub_da_vinci;
      case 'gandhi_health':
        return quoteSub_gandhi_health;
      case 'water_life':
        return quoteSub_water_life;
      case 'sleep_power':
        return quoteSub_sleep_power;
      case 'beginning':
        return quoteSub_beginning;
      default:
        return key;
    }
  }

  List<String> recipeCategories() => [
    recipesCategoryAll,
    recipesCategoryBreakfast,
    recipesCategoryLunch,
    recipesCategoryDinner,
    recipesCategorySnack,
    recipesCategoryQuick,
    recipesCategoryVegetarian,
  ];

  String missionTitle(String titleKey) {
    switch (titleKey) {
      case 'missionScan2Meals':
        return missionScan2Meals;
      case 'missionHitProtein':
        return missionHitProtein;
      case 'missionStayUnderCal':
        return missionStayUnderCal;
      case 'missionBreakfastEarly':
        return missionBreakfastEarly;
      case 'missionDinnerEarly':
        return missionDinnerEarly;
      case 'missionLogAll3':
        return missionLogAll3;
      case 'missionDrink8Water':
        return missionDrink8Water;
      case 'missionWaterEarly':
        return missionWaterEarly;
      case 'missionPerfectHydration':
        return missionPerfectHydration;
      case 'missionCompleteWorkout':
        return missionCompleteWorkout;
      case 'missionMaintainStreak':
        return missionMaintainStreak;
      case 'missionOpenApp3':
        return missionOpenApp3;
      case 'missionScanNewFood':
        return missionScanNewFood;
      case 'missionViewReport':
        return missionViewReport;
      case 'missionTryRecipe':
        return missionTryRecipe;
      case 'missionCheckLongevity':
        return missionCheckLongevity;
      default:
        return titleKey;
    }
  }
}
