import 'meal_item.dart';

class Meal {
  final String id;
  final String userId;
  final String? photoUrl;
  final String mealType;
  final int totalCalories;
  final double totalProtein;
  final double totalCarbs;
  final double totalFat;
  final int healthScore;
  final String? aiTip;
  final String? proverbKey;
  final DateTime loggedAt;
  final List<MealItem> items;

  const Meal({
    required this.id,
    required this.userId,
    this.photoUrl,
    required this.mealType,
    required this.totalCalories,
    required this.totalProtein,
    required this.totalCarbs,
    required this.totalFat,
    required this.healthScore,
    this.aiTip,
    this.proverbKey,
    required this.loggedAt,
    this.items = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json, {List<MealItem>? items}) {
    return Meal(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      photoUrl: json['photo_url'] as String?,
      mealType: json['meal_type'] as String? ?? 'Gustare',
      totalCalories: (json['total_calories'] as num?)?.toInt() ?? 0,
      totalProtein: (json['total_protein'] as num?)?.toDouble() ?? 0,
      totalCarbs: (json['total_carbs'] as num?)?.toDouble() ?? 0,
      totalFat: (json['total_fat'] as num?)?.toDouble() ?? 0,
      healthScore: (json['health_score'] as num?)?.toInt() ?? 7,
      aiTip: json['ai_tip'] as String?,
      proverbKey: json['proverb_key'] as String?,
      loggedAt: DateTime.parse(json['logged_at'] as String),
      items: items ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'photo_url': photoUrl,
        'meal_type': mealType,
        'total_calories': totalCalories,
        'total_protein': totalProtein,
        'total_carbs': totalCarbs,
        'total_fat': totalFat,
        'health_score': healthScore,
        'ai_tip': aiTip,
        'proverb_key': proverbKey,
        'logged_at': loggedAt.toIso8601String(),
      };
}
