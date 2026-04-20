import 'package:flutter/material.dart';
import 'meal.dart';

class DailyCalories {
  final DateTime date;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final int mealCount;

  const DailyCalories({
    required this.date,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.mealCount,
  });
}

enum InsightType { positive, neutral, warning }

class Insight {
  final String key;
  final IconData icon;
  final InsightType type;

  const Insight({required this.key, required this.icon, required this.type});
}

class ReportData {
  final List<DailyCalories> days;
  final double averageCalories;
  final double averageProtein;
  final double averageCarbs;
  final double averageFat;
  final int totalMealsLogged;
  final int daysWithMeals;
  final int periodDays;
  final DailyCalories? bestDay;
  final double previousPeriodAverage;
  final bool trendUp;
  final List<Insight> insights;

  const ReportData({
    required this.days,
    required this.averageCalories,
    required this.averageProtein,
    required this.averageCarbs,
    required this.averageFat,
    required this.totalMealsLogged,
    required this.daysWithMeals,
    required this.periodDays,
    this.bestDay,
    required this.previousPeriodAverage,
    required this.trendUp,
    this.insights = const [],
  });

  factory ReportData.empty(int periodDays) => ReportData(
    days: [],
    averageCalories: 0,
    averageProtein: 0,
    averageCarbs: 0,
    averageFat: 0,
    totalMealsLogged: 0,
    daysWithMeals: 0,
    periodDays: periodDays,
    previousPeriodAverage: 0,
    trendUp: false,
  );

  factory ReportData.compute({
    required List<Meal> meals,
    required List<Meal> previousMeals,
    required int periodDays,
    required int calorieTarget,
    required int proteinTarget,
    required int carbsTarget,
    required int fatTarget,
  }) {
    if (meals.isEmpty) return ReportData.empty(periodDays);

    // Group meals by day
    final dayMap = <String, List<Meal>>{};
    for (final meal in meals) {
      final key =
          '${meal.loggedAt.year}-${meal.loggedAt.month}-${meal.loggedAt.day}';
      dayMap.putIfAbsent(key, () => []).add(meal);
    }

    final days = dayMap.entries.map((e) {
      final dayMeals = e.value;
      return DailyCalories(
        date: dayMeals.first.loggedAt,
        calories: dayMeals.fold(0, (s, m) => s + m.totalCalories),
        protein: dayMeals.fold(0.0, (s, m) => s + m.totalProtein),
        carbs: dayMeals.fold(0.0, (s, m) => s + m.totalCarbs),
        fat: dayMeals.fold(0.0, (s, m) => s + m.totalFat),
        mealCount: dayMeals.length,
      );
    }).toList()..sort((a, b) => a.date.compareTo(b.date));

    final totalCals = days.fold(0, (s, d) => s + d.calories);
    final totalProtein = days.fold(0.0, (s, d) => s + d.protein);
    final totalCarbs = days.fold(0.0, (s, d) => s + d.carbs);
    final totalFat = days.fold(0.0, (s, d) => s + d.fat);
    final daysCount = days.length;

    final avgCal = daysCount > 0 ? totalCals / daysCount : 0.0;
    final avgProtein = daysCount > 0 ? totalProtein / daysCount : 0.0;
    final avgCarbs = daysCount > 0 ? totalCarbs / daysCount : 0.0;
    final avgFat = daysCount > 0 ? totalFat / daysCount : 0.0;

    // Best day = closest to calorie target
    DailyCalories? bestDay;
    int bestDiff = 999999;
    for (final d in days) {
      final diff = (d.calories - calorieTarget).abs();
      if (diff < bestDiff) {
        bestDiff = diff;
        bestDay = d;
      }
    }

    // Previous period average
    final prevAvg = previousMeals.isEmpty
        ? 0.0
        : previousMeals.fold(0, (s, m) => s + m.totalCalories) /
              previousMeals.length;

    // Generate insights
    final insights = _generateInsights(
      meals: meals,
      days: days,
      periodDays: periodDays,
      avgCal: avgCal,
      avgProtein: avgProtein,
      avgFat: avgFat,
      calorieTarget: calorieTarget,
      proteinTarget: proteinTarget,
      fatTarget: fatTarget,
      prevAvg: prevAvg,
    );

    return ReportData(
      days: days,
      averageCalories: avgCal,
      averageProtein: avgProtein,
      averageCarbs: avgCarbs,
      averageFat: avgFat,
      totalMealsLogged: meals.length,
      daysWithMeals: daysCount,
      periodDays: periodDays,
      bestDay: bestDay,
      previousPeriodAverage: prevAvg,
      trendUp: avgCal > prevAvg,
      insights: insights,
    );
  }

  static List<Insight> _generateInsights({
    required List<Meal> meals,
    required List<DailyCalories> days,
    required int periodDays,
    required double avgCal,
    required double avgProtein,
    required double avgFat,
    required int calorieTarget,
    required int proteinTarget,
    required int fatTarget,
    required double prevAvg,
  }) {
    final insights = <Insight>[];

    // Logging consistency
    if (periodDays <= 0) return insights;
    final ratio = days.length / periodDays;
    if (ratio >= 0.85) {
      insights.add(
        const Insight(
          key: 'great_consistency',
          icon: Icons.check_circle,
          type: InsightType.positive,
        ),
      );
    } else if (ratio < 0.5 && days.isNotEmpty) {
      insights.add(
        const Insight(
          key: 'low_logging',
          icon: Icons.edit_note,
          type: InsightType.warning,
        ),
      );
    }

    // Weekend vs weekday
    if (meals.length >= 3) {
      double weekdayCal = 0, weekendCal = 0;
      int weekdayCount = 0, weekendCount = 0;
      for (final m in meals) {
        if (m.loggedAt.weekday >= 6) {
          weekendCal += m.totalCalories;
          weekendCount++;
        } else {
          weekdayCal += m.totalCalories;
          weekdayCount++;
        }
      }
      if (weekdayCount > 0 && weekendCount > 0) {
        final avgWeekday = weekdayCal / weekdayCount;
        final avgWeekend = weekendCal / weekendCount;
        if (avgWeekend > avgWeekday * 1.15) {
          insights.add(
            const Insight(
              key: 'weekend_more',
              icon: Icons.weekend,
              type: InsightType.neutral,
            ),
          );
        }
      }
    }

    // Calorie target
    if (days.isNotEmpty && calorieTarget > 0) {
      final calRatio = avgCal / calorieTarget;
      if (calRatio >= 0.9 && calRatio <= 1.1) {
        insights.add(
          const Insight(
            key: 'calories_on_target',
            icon: Icons.stars,
            type: InsightType.positive,
          ),
        );
      } else if (calRatio > 1.2) {
        insights.add(
          const Insight(
            key: 'calories_over',
            icon: Icons.trending_up,
            type: InsightType.warning,
          ),
        );
      }
    }

    // Protein low
    if (days.isNotEmpty && avgProtein < proteinTarget * 0.8) {
      insights.add(
        const Insight(
          key: 'protein_low',
          icon: Icons.fitness_center,
          type: InsightType.warning,
        ),
      );
    }

    // Fat high
    if (days.isNotEmpty && avgFat > fatTarget * 1.2) {
      insights.add(
        const Insight(
          key: 'fat_high',
          icon: Icons.local_pizza,
          type: InsightType.warning,
        ),
      );
    }

    // Improving trend
    if (prevAvg > 0 && days.isNotEmpty) {
      final currentDiff = (avgCal - calorieTarget).abs();
      final prevDiff = (prevAvg - calorieTarget).abs();
      if (currentDiff < prevDiff) {
        insights.add(
          const Insight(
            key: 'improving_trend',
            icon: Icons.trending_down,
            type: InsightType.positive,
          ),
        );
      }
    }

    return insights.take(4).toList();
  }
}
