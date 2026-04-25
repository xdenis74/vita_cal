import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MealPattern {
  final String foodName;
  final String mealType; // 'Mic dejun', 'Pranz', 'Cina', 'Gustare'
  final int typicalHour;
  final int frequencyCount;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;
  final DateTime lastLogged;

  const MealPattern({
    required this.foodName,
    required this.mealType,
    required this.typicalHour,
    required this.frequencyCount,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.lastLogged,
  });
}

class MealPatternService {
  final SupabaseClient _supabase;

  MealPatternService(this._supabase);

  /// Analyze meal history and identify patterns.
  /// A pattern = same food logged 3+ times at same meal type.
  Future<List<MealPattern>> getPatterns(String userId) async {
    try {
      final response = await _supabase
          .from('meal_items')
          .select(
            'name, calories, protein, carbs, fat, meals!inner(meal_type, logged_at, user_id)',
          )
          .eq('meals.user_id', userId)
          .order('logged_at', referencedTable: 'meals', ascending: false)
          .limit(200);

      // Group by food name + meal type
      final Map<String, List<Map<String, dynamic>>> grouped = {};
      for (final item in response as List) {
        final meal = item['meals'] as Map<String, dynamic>;
        final key = '${item['name']}|${meal['meal_type']}';
        grouped.putIfAbsent(key, () => []).add({
          'name': item['name'],
          'calories': item['calories'],
          'protein': item['protein'],
          'carbs': item['carbs'],
          'fat': item['fat'],
          'meal_type': meal['meal_type'],
          'logged_at': meal['logged_at'],
        });
      }

      // Filter for patterns (3+ occurrences)
      final patterns = <MealPattern>[];
      for (final entry in grouped.entries) {
        if (entry.value.length >= 3) {
          final items = entry.value;
          final first = items.first;
          final loggedAt = DateTime.parse(first['logged_at'] as String);

          // Average the nutritional values
          final avgCalories =
              items.fold<int>(
                0,
                (s, i) => s + ((i['calories'] as num?)?.toInt() ?? 0),
              ) ~/
              items.length;
          final avgProtein =
              items.fold<double>(
                0,
                (s, i) => s + ((i['protein'] as num?)?.toDouble() ?? 0),
              ) /
              items.length;
          final avgCarbs =
              items.fold<double>(
                0,
                (s, i) => s + ((i['carbs'] as num?)?.toDouble() ?? 0),
              ) /
              items.length;
          final avgFat =
              items.fold<double>(
                0,
                (s, i) => s + ((i['fat'] as num?)?.toDouble() ?? 0),
              ) /
              items.length;

          patterns.add(
            MealPattern(
              foodName: first['name'] as String,
              mealType: first['meal_type'] as String,
              typicalHour: loggedAt.hour,
              frequencyCount: items.length,
              calories: avgCalories,
              protein: avgProtein,
              carbs: avgCarbs,
              fat: avgFat,
              lastLogged: loggedAt,
            ),
          );
        }
      }

      // Sort by frequency descending
      patterns.sort((a, b) => b.frequencyCount.compareTo(a.frequencyCount));
      return patterns.take(10).toList();
    } catch (e) {
      if (kDebugMode) debugPrint('[MealPatternService] pattern load error: $e');
      return [];
    }
  }

  /// Get the most relevant suggestion for the current time of day.
  MealPattern? getSuggestionForNow(List<MealPattern> patterns) {
    final hour = DateTime.now().hour;
    String? mealType;

    if (hour >= 6 && hour < 10) {
      mealType = 'Mic dejun';
    } else if (hour >= 11 && hour < 14) {
      mealType = 'Pranz';
    } else if (hour >= 18 && hour < 21) {
      mealType = 'Cina';
    }

    if (mealType == null) return null;

    // Find the most frequent pattern for the current meal type
    for (final p in patterns) {
      if (p.mealType.toLowerCase() == mealType.toLowerCase()) {
        return p;
      }
    }
    return null;
  }
}
