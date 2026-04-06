class MealItem {
  final String id;
  final String mealId;
  final String name;
  final String quantity;
  final int calories;
  final double protein;
  final double carbs;
  final double fat;

  const MealItem({
    required this.id,
    required this.mealId,
    required this.name,
    required this.quantity,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory MealItem.fromJson(Map<String, dynamic> json) {
    return MealItem(
      id: json['id'] as String? ?? '',
      mealId: json['meal_id'] as String? ?? '',
      name: json['name'] as String,
      quantity: json['quantity'] as String? ?? '',
      calories: (json['calories'] as num?)?.toInt() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbs: (json['carbs'] as num?)?.toDouble() ?? 0,
      fat: (json['fat'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'meal_id': mealId,
        'name': name,
        'quantity': quantity,
        'calories': calories,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
      };
}
