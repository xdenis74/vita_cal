import 'package:flutter/material.dart';

enum Sex { masculin, feminin }

enum Goal {
  slabesc,
  mentin,
  masa,
  remodelare,
  longevitate,
  performanta,
}

enum ActivityLevel {
  sedentar,
  usorActiv,
  moderatActiv,
  foarteActiv,
  atlet,
}

class MacroTargets {
  final double protein;
  final double carbs;
  final double fat;

  const MacroTargets({
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  /// Grams from calories
  int proteinGrams(int calories) => ((calories * protein) / 4).round();
  int carbsGrams(int calories) => ((calories * carbs) / 4).round();
  int fatGrams(int calories) => ((calories * fat) / 9).round();
}

class CalorieCalculator {
  CalorieCalculator._();

  static double bmr({
    required double weight,
    required double height,
    required int age,
    required Sex sex,
  }) {
    // Mifflin-St Jeor
    final base = (10 * weight) + (6.25 * height) - (5 * age);
    return sex == Sex.masculin ? base + 5 : base - 161;
  }

  static double activityMultiplier(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return 1.2;
      case ActivityLevel.usorActiv:
        return 1.375;
      case ActivityLevel.moderatActiv:
        return 1.55;
      case ActivityLevel.foarteActiv:
        return 1.725;
      case ActivityLevel.atlet:
        return 1.9;
    }
  }

  static int tdee({
    required double weight,
    required double height,
    required int age,
    required Sex sex,
    required ActivityLevel activityLevel,
  }) {
    final baseBmr = bmr(weight: weight, height: height, age: age, sex: sex);
    return (baseBmr * activityMultiplier(activityLevel)).round();
  }

  static int dailyCalories({
    required double weight,
    required double height,
    required int age,
    required Sex sex,
    required ActivityLevel activityLevel,
    required Goal goal,
  }) {
    final baseTdee = tdee(
      weight: weight,
      height: height,
      age: age,
      sex: sex,
      activityLevel: activityLevel,
    );

    switch (goal) {
      case Goal.slabesc:
        return baseTdee - 500;
      case Goal.mentin:
        return baseTdee;
      case Goal.masa:
        return baseTdee + 300;
      case Goal.remodelare:
        return baseTdee;
      case Goal.longevitate:
        return baseTdee - 200;
      case Goal.performanta:
        return baseTdee + 400;
    }
  }

  static MacroTargets macroTargets(Goal goal) {
    switch (goal) {
      case Goal.slabesc:
        return const MacroTargets(protein: 0.35, carbs: 0.35, fat: 0.30);
      case Goal.masa:
      case Goal.performanta:
        return const MacroTargets(protein: 0.30, carbs: 0.45, fat: 0.25);
      case Goal.longevitate:
        return const MacroTargets(protein: 0.25, carbs: 0.45, fat: 0.30);
      case Goal.mentin:
      case Goal.remodelare:
        return const MacroTargets(protein: 0.30, carbs: 0.40, fat: 0.30);
    }
  }

  static String goalLabel(Goal goal) {
    switch (goal) {
      case Goal.slabesc:
        return 'Slăbesc';
      case Goal.mentin:
        return 'Mă mențin';
      case Goal.masa:
        return 'Masă musculară';
      case Goal.remodelare:
        return 'Remodelare corporală';
      case Goal.longevitate:
        return 'Longevitate';
      case Goal.performanta:
        return 'Performanță';
    }
  }

  static IconData goalIcon(Goal goal) {
    switch (goal) {
      case Goal.slabesc:
        return Icons.local_fire_department;
      case Goal.mentin:
        return Icons.balance;
      case Goal.masa:
        return Icons.fitness_center;
      case Goal.remodelare:
        return Icons.auto_awesome;
      case Goal.longevitate:
        return Icons.eco;
      case Goal.performanta:
        return Icons.track_changes;
    }
  }

  static String activityLabel(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return 'Sedentar';
      case ActivityLevel.usorActiv:
        return 'Ușor activ';
      case ActivityLevel.moderatActiv:
        return 'Moderat activ';
      case ActivityLevel.foarteActiv:
        return 'Foarte activ';
      case ActivityLevel.atlet:
        return 'Atlet';
    }
  }

  static String activityDescription(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return 'Birou, mașină, canapea. Recunosc.';
      case ActivityLevel.usorActiv:
        return 'Plimbări scurte, mișcare ușoară zilnic.';
      case ActivityLevel.moderatActiv:
        return 'Sport de 3-5 ori pe săptămână.';
      case ActivityLevel.foarteActiv:
        return 'Antrenamente intense aproape zilnic.';
      case ActivityLevel.atlet:
        return 'Antrenamente de performanță zilnice.';
    }
  }

  static IconData activityIcon(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.sedentar:
        return Icons.weekend;
      case ActivityLevel.usorActiv:
        return Icons.directions_walk;
      case ActivityLevel.moderatActiv:
        return Icons.directions_run;
      case ActivityLevel.foarteActiv:
        return Icons.fitness_center;
      case ActivityLevel.atlet:
        return Icons.emoji_events;
    }
  }

  // ── BMI ──

  static double bmi({required double weight, required double height}) {
    final heightM = height / 100;
    if (heightM <= 0) return 0;
    return weight / (heightM * heightM);
  }

  static String bmiCategory(double bmi) {
    if (bmi < 18.5) return 'underweight';
    if (bmi < 25.0) return 'normal';
    if (bmi < 30.0) return 'overweight';
    return 'obese';
  }

  static IconData bmiIcon(double bmi) {
    if (bmi < 18.5) return Icons.spa;
    if (bmi < 25.0) return Icons.favorite;
    if (bmi < 30.0) return Icons.warning_amber;
    return Icons.warning;
  }

}
