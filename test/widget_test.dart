import 'package:flutter_test/flutter_test.dart';
import 'package:vita_cal/core/utils/calorie_calculator.dart';

void main() {
  test('Calorie calculator BMR masculin', () {
    final bmr = CalorieCalculator.bmr(
      weight: 70,
      height: 170,
      age: 25,
      sex: Sex.masculin,
    );
    // (10 * 70) + (6.25 * 170) - (5 * 25) + 5 = 700 + 1062.5 - 125 + 5 = 1642.5
    expect(bmr, 1642.5);
  });

  test('Calorie calculator BMR feminin', () {
    final bmr = CalorieCalculator.bmr(
      weight: 60,
      height: 165,
      age: 30,
      sex: Sex.feminin,
    );
    // (10 * 60) + (6.25 * 165) - (5 * 30) - 161 = 600 + 1031.25 - 150 - 161 = 1320.25
    expect(bmr, 1320.25);
  });

  test('Daily calories with goal adjustment', () {
    final cals = CalorieCalculator.dailyCalories(
      weight: 70,
      height: 170,
      age: 25,
      sex: Sex.masculin,
      activityLevel: ActivityLevel.moderatActiv,
      goal: Goal.slabesc,
    );
    // TDEE = 1642.5 * 1.55 = 2545.875 ≈ 2546, minus 500 = 2046
    expect(cals, 2046);
  });
}
