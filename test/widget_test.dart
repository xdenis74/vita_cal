import 'package:flutter_test/flutter_test.dart';
import 'package:vita_cal/core/utils/calorie_calculator.dart';
import 'package:vita_cal/features/workout/providers/workout_provider.dart';
import 'package:vita_cal/features/workout/models/exercise_template.dart';
import 'package:vita_cal/core/constants/app_constants.dart';

void main() {
  // ══════════════════════════════════════════════════════════════
  // CALORIE CALCULATOR TESTS
  // ══════════════════════════════════════════════════════════════

  group('Calorie Calculator', () {
    test('BMR masculin (Mifflin-St Jeor)', () {
      final bmr = CalorieCalculator.bmr(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
      );
      expect(bmr, 1642.5);
    });

    test('BMR feminin (Mifflin-St Jeor)', () {
      final bmr = CalorieCalculator.bmr(
        weight: 60,
        height: 165,
        age: 30,
        sex: Sex.feminin,
      );
      expect(bmr, 1320.25);
    });

    test('TDEE calculation', () {
      final result = CalorieCalculator.tdee(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
      );
      expect(result, 2546);
    });

    test('Daily calories with goal slabesc (-500)', () {
      final cals = CalorieCalculator.dailyCalories(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
        goal: Goal.slabesc,
      );
      expect(cals, 2046);
    });

    test('Daily calories with goal mentin (0)', () {
      final cals = CalorieCalculator.dailyCalories(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
        goal: Goal.mentin,
      );
      expect(cals, 2546);
    });

    test('Daily calories with goal masa (+300)', () {
      final cals = CalorieCalculator.dailyCalories(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
        goal: Goal.masa,
      );
      expect(cals, 2846);
    });

    test('Daily calories with goal longevitate (-200)', () {
      final cals = CalorieCalculator.dailyCalories(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
        goal: Goal.longevitate,
      );
      expect(cals, 2346);
    });

    test('Daily calories with goal performanta (+400)', () {
      final cals = CalorieCalculator.dailyCalories(
        weight: 70,
        height: 170,
        age: 25,
        sex: Sex.masculin,
        activityLevel: ActivityLevel.moderatActiv,
        goal: Goal.performanta,
      );
      expect(cals, 2946);
    });

    test('Activity multipliers are correct', () {
      expect(CalorieCalculator.activityMultiplier(ActivityLevel.sedentar), 1.2);
      expect(
        CalorieCalculator.activityMultiplier(ActivityLevel.usorActiv),
        1.375,
      );
      expect(
        CalorieCalculator.activityMultiplier(ActivityLevel.moderatActiv),
        1.55,
      );
      expect(
        CalorieCalculator.activityMultiplier(ActivityLevel.foarteActiv),
        1.725,
      );
      expect(CalorieCalculator.activityMultiplier(ActivityLevel.atlet), 1.9);
    });

    test('Macro targets for each goal', () {
      final slabesc = CalorieCalculator.macroTargets(Goal.slabesc);
      expect(slabesc.protein, 0.35);
      expect(slabesc.carbs, 0.35);
      expect(slabesc.fat, 0.30);

      final masa = CalorieCalculator.macroTargets(Goal.masa);
      expect(masa.protein, 0.30);
      expect(masa.carbs, 0.45);
      expect(masa.fat, 0.25);
    });

    test('Macro grams calculation', () {
      final targets = const MacroTargets(protein: 0.30, carbs: 0.40, fat: 0.30);
      // 2000 cal: protein = 2000*0.30/4 = 150g
      expect(targets.proteinGrams(2000), 150);
      // 2000 cal: carbs = 2000*0.40/4 = 200g
      expect(targets.carbsGrams(2000), 200);
      // 2000 cal: fat = 2000*0.30/9 ≈ 67g
      expect(targets.fatGrams(2000), 67);
    });
  });

  // ══════════════════════════════════════════════════════════════
  // BMI TESTS
  // ══════════════════════════════════════════════════════════════

  group('BMI Calculator', () {
    test('Normal BMI', () {
      final bmi = CalorieCalculator.bmi(weight: 70, height: 175);
      expect(bmi, closeTo(22.86, 0.1));
      expect(CalorieCalculator.bmiCategory(bmi), 'normal');
    });

    test('Underweight BMI', () {
      final bmi = CalorieCalculator.bmi(weight: 45, height: 170);
      expect(bmi, lessThan(18.5));
      expect(CalorieCalculator.bmiCategory(bmi), 'underweight');
    });

    test('Overweight BMI', () {
      final bmi = CalorieCalculator.bmi(weight: 85, height: 170);
      expect(bmi, greaterThanOrEqualTo(25.0));
      expect(CalorieCalculator.bmiCategory(bmi), 'overweight');
    });

    test('Obese BMI', () {
      final bmi = CalorieCalculator.bmi(weight: 120, height: 170);
      expect(bmi, greaterThanOrEqualTo(30.0));
      expect(CalorieCalculator.bmiCategory(bmi), 'obese');
    });

    test('BMI with zero height returns 0', () {
      final bmi = CalorieCalculator.bmi(weight: 70, height: 0);
      expect(bmi, 0);
    });
  });

  // ══════════════════════════════════════════════════════════════
  // WORKOUT STATE TESTS
  // ══════════════════════════════════════════════════════════════

  group('WorkoutState', () {
    test('Empty state defaults', () {
      const state = WorkoutState();
      expect(state.isActive, false);
      expect(state.totalSets, 0);
      expect(state.completedSets, 0);
      expect(state.totalExercises, 0);
      expect(state.completedExercises, 0);
      expect(state.remainingSets, 0);
      expect(state.totalVolume, 0.0);
      expect(state.estimatedCalories, 0);
    });

    test('Active state with session', () {
      const state = WorkoutState(
        sessionId: 'test-session',
        workoutName: 'Push Day',
      );
      expect(state.isActive, true);
      expect(state.workoutName, 'Push Day');
    });

    test('Finished state is not active', () {
      const state = WorkoutState(sessionId: 'test-session', isFinished: true);
      expect(state.isActive, false);
    });

    test('Total sets counts across exercises', () {
      final state = WorkoutState(
        sessionId: 'test',
        exercises: [
          ExerciseData(
            template: _makeTemplate('Bench Press'),
            sets: [
              const SetData(setNumber: 1),
              const SetData(setNumber: 2),
              const SetData(setNumber: 3),
            ],
          ),
          ExerciseData(
            template: _makeTemplate('Rows'),
            sets: [const SetData(setNumber: 1), const SetData(setNumber: 2)],
          ),
        ],
      );
      expect(state.totalSets, 5);
      expect(state.totalExercises, 2);
      expect(state.completedSets, 0);
    });

    test('Completed sets and exercises tracked', () {
      final state = WorkoutState(
        sessionId: 'test',
        exercises: [
          ExerciseData(
            template: _makeTemplate('Bench'),
            sets: [
              const SetData(
                setNumber: 1,
                isCompleted: true,
                weightKg: 60,
                reps: 10,
              ),
              const SetData(
                setNumber: 2,
                isCompleted: true,
                weightKg: 60,
                reps: 8,
              ),
              const SetData(setNumber: 3, isCompleted: false),
            ],
          ),
        ],
      );
      expect(state.completedSets, 2);
      expect(state.remainingSets, 1);
      expect(state.completedExercises, 0); // not all sets done
    });

    test('Volume calculation', () {
      final state = WorkoutState(
        sessionId: 'test',
        exercises: [
          ExerciseData(
            template: _makeTemplate('Bench'),
            sets: [
              const SetData(
                setNumber: 1,
                isCompleted: true,
                weightKg: 100,
                reps: 5,
              ),
              const SetData(
                setNumber: 2,
                isCompleted: true,
                weightKg: 100,
                reps: 5,
              ),
              const SetData(setNumber: 3, isCompleted: false), // not counted
            ],
          ),
        ],
      );
      // Volume = (100*5) + (100*5) = 1000
      expect(state.totalVolume, 1000.0);
      // Calories = volume * 0.1 = 100
      expect(state.estimatedCalories, 100);
    });

    test('copyWith preserves and overrides values', () {
      const original = WorkoutState(
        sessionId: 'abc',
        workoutName: 'Legs',
        currentExerciseIndex: 2,
      );

      final modified = original.copyWith(workoutName: 'Arms');
      expect(modified.sessionId, 'abc');
      expect(modified.workoutName, 'Arms');
      expect(modified.currentExerciseIndex, 2);
    });
  });

  // ══════════════════════════════════════════════════════════════
  // SET DATA TESTS
  // ══════════════════════════════════════════════════════════════

  group('SetData', () {
    test('copyWith preserves values', () {
      const set = SetData(setNumber: 1, weightKg: 50, reps: 10);
      final completed = set.copyWith(isCompleted: true);
      expect(completed.weightKg, 50);
      expect(completed.reps, 10);
      expect(completed.isCompleted, true);
    });

    test('copyWith can set nullable fields to null', () {
      const set = SetData(setNumber: 1, weightKg: 50);
      final cleared = set.copyWith(weightKg: null);
      expect(cleared.weightKg, isNull);
    });
  });

  // ══════════════════════════════════════════════════════════════
  // APP CONSTANTS TESTS
  // ══════════════════════════════════════════════════════════════

  group('App Constants', () {
    test('Greeting returns correct time of day (RO)', () {
      expect(AppConstants.greetingFromHour(7), contains('dimineața'));
      expect(AppConstants.greetingFromHour(13), contains('ziua'));
      expect(AppConstants.greetingFromHour(20), contains('seara'));
    });

    test('Greeting returns correct time of day (EN)', () {
      expect(
        AppConstants.greetingFromHour(7, isRo: false),
        contains('morning'),
      );
      expect(
        AppConstants.greetingFromHour(13, isRo: false),
        contains('afternoon'),
      );
      expect(
        AppConstants.greetingFromHour(20, isRo: false),
        contains('evening'),
      );
    });

    test('Meal type from hour', () {
      expect(AppConstants.mealTypeFromHour(8), 'Mic dejun');
      expect(AppConstants.mealTypeFromHour(13), 'Prânz');
      expect(AppConstants.mealTypeFromHour(19), 'Cină');
      expect(AppConstants.mealTypeFromHour(16), 'Cină'); // 16-21 = dinner
      expect(
        AppConstants.mealTypeFromHour(23),
        'Gustare',
      ); // outside 5-21 = snack
    });

    test('Meal type from hour (EN)', () {
      expect(
        AppConstants.mealTypeFromHour(8, isRo: false).toLowerCase(),
        contains('breakfast'),
      );
      expect(
        AppConstants.mealTypeFromHour(13, isRo: false).toLowerCase(),
        contains('lunch'),
      );
      expect(
        AppConstants.mealTypeFromHour(19, isRo: false).toLowerCase(),
        contains('dinner'),
      );
    });

    test('Health score labels', () {
      expect(AppConstants.healthScoreLabel(8), isNotEmpty);
      expect(AppConstants.healthScoreLabel(5), isNotEmpty);
      expect(AppConstants.healthScoreLabel(3), isNotEmpty);
    });

    test('Achievements exist for both languages', () {
      final ro = AppConstants.achievements();
      final en = AppConstants.achievements(isRo: false);
      expect(ro.length, en.length);
      expect(ro.isNotEmpty, true);
    });
  });

  // ══════════════════════════════════════════════════════════════
  // EXERCISE DATA TESTS
  // ══════════════════════════════════════════════════════════════

  group('ExerciseData', () {
    test('isCompleted when all sets done', () {
      final exercise = ExerciseData(
        template: _makeTemplate('Squat'),
        sets: [
          const SetData(setNumber: 1, isCompleted: true),
          const SetData(setNumber: 2, isCompleted: true),
        ],
      );
      expect(exercise.isCompleted, true);
      expect(exercise.completedSets, 2);
    });

    test('not completed when some sets remain', () {
      final exercise = ExerciseData(
        template: _makeTemplate('Squat'),
        sets: [
          const SetData(setNumber: 1, isCompleted: true),
          const SetData(setNumber: 2, isCompleted: false),
        ],
      );
      expect(exercise.isCompleted, false);
      expect(exercise.completedSets, 1);
    });

    test('empty sets means not completed', () {
      final exercise = ExerciseData(
        template: _makeTemplate('Squat'),
        sets: const [],
      );
      expect(exercise.isCompleted, false);
      expect(exercise.completedSets, 0);
    });
  });
}

// Helper to create a minimal ExerciseTemplate for testing
ExerciseTemplate _makeTemplate(String name) {
  return ExerciseTemplate(
    id: name.toLowerCase().replaceAll(' ', '_'),
    nameKey: name.toLowerCase().replaceAll(' ', '_'),
    name: name,
    nameEn: name,
    muscleGroup: 'Full Body',
    muscles: const ['Full Body'],
    equipment: 'barbell',
    defaultSets: 3,
    defaultRepsMin: 8,
    defaultRepsMax: 12,
    restSeconds: 90,
  );
}
