class FridgeAnalysis {
  final List<String> ingredients;
  final List<FridgeRecipeSuggestion> recipes;

  const FridgeAnalysis({
    required this.ingredients,
    required this.recipes,
  });

  factory FridgeAnalysis.fromJson(Map<String, dynamic> json) {
    final rawIngredients = json['ingredients'] as List? ?? [];
    final rawRecipes = json['recipes'] as List? ?? [];

    return FridgeAnalysis(
      ingredients:
          rawIngredients.map((e) => e.toString()).toList(),
      recipes: rawRecipes
          .map((e) =>
              FridgeRecipeSuggestion.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class FridgeRecipeSuggestion {
  final String name;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final int prepTimeMinutes;
  final int servings;
  final int estimatedCalories;
  final double estimatedProtein;
  final double estimatedCarbs;
  final double estimatedFat;

  const FridgeRecipeSuggestion({
    required this.name,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.prepTimeMinutes,
    required this.servings,
    required this.estimatedCalories,
    required this.estimatedProtein,
    required this.estimatedCarbs,
    required this.estimatedFat,
  });

  factory FridgeRecipeSuggestion.fromJson(Map<String, dynamic> json) {
    return FridgeRecipeSuggestion(
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      ingredients: (json['ingredients'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      steps: (json['steps'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      prepTimeMinutes: (json['prep_time_minutes'] as num?)?.toInt() ?? 30,
      servings: (json['servings'] as num?)?.toInt() ?? 2,
      estimatedCalories:
          (json['estimated_calories'] as num?)?.toInt() ?? 0,
      estimatedProtein:
          (json['estimated_protein'] as num?)?.toDouble() ?? 0,
      estimatedCarbs:
          (json['estimated_carbs'] as num?)?.toDouble() ?? 0,
      estimatedFat:
          (json['estimated_fat'] as num?)?.toDouble() ?? 0,
    );
  }
}
