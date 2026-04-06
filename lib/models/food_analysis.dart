import 'meal_item.dart';

class FoodAnalysis {
  final String mealName;
  final List<AnalyzedItem> items;
  final int totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;
  final int healthScore;
  final String tip;
  final String proverbKey;

  const FoodAnalysis({
    required this.mealName,
    required this.items,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
    required this.healthScore,
    required this.tip,
    required this.proverbKey,
  });

  factory FoodAnalysis.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List? ?? [];
    return FoodAnalysis(
      mealName: json['meal_name'] as String? ?? 'Masă',
      items: rawItems
          .map((e) => AnalyzedItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalCalories: (json['total_calories'] as num?)?.toInt() ?? 0,
      totalProtein: (json['total_protein'] as num?)?.toDouble() ?? 0,
      totalCarbs: (json['total_carbs'] as num?)?.toDouble() ?? 0,
      totalFat: (json['total_fat'] as num?)?.toDouble() ?? 0,
      healthScore: (json['health_score'] as num?)?.toInt() ?? 7,
      tip: json['tip'] as String? ?? 'Alegere excelentă!',
      proverbKey: json['proverb_key'] as String? ?? 'mens_sana',
    );
  }
}

class AnalyzedItem {
  final String name;
  final String quantity;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;

  const AnalyzedItem({
    required this.name,
    required this.quantity,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory AnalyzedItem.fromJson(Map<String, dynamic> json) {
    return AnalyzedItem(
      name: json['name'] as String? ?? '',
      quantity: json['quantity'] as String? ?? '',
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbs: (json['carbs'] as num?)?.toDouble() ?? 0,
      fat: (json['fat'] as num?)?.toDouble() ?? 0,
    );
  }

  MealItem toMealItem(String mealId) => MealItem(
        id: '',
        mealId: mealId,
        name: name,
        quantity: quantity,
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
      );
}
