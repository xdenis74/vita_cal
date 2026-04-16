class Recipe {
  final String id;
  final String authorId;
  final String authorName;
  final String title;
  final String? photoUrl;
  final List<RecipeIngredient> ingredients;
  final List<String> steps;
  final int prepTimeMinutes;
  final int servings;
  final int caloriesPerServing;
  final double protein;
  final double carbs;
  final double fat;
  final String category;
  final List<String> tags;
  final int likesCount;
  final double avgRating;
  final int ratingsCount;
  final bool isVerified;
  final bool isPublic;
  final DateTime createdAt;
  bool isLiked;

  Recipe({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.title,
    this.photoUrl,
    required this.ingredients,
    required this.steps,
    required this.prepTimeMinutes,
    required this.servings,
    required this.caloriesPerServing,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.category,
    this.tags = const [],
    this.likesCount = 0,
    this.avgRating = 0,
    this.ratingsCount = 0,
    this.isVerified = false,
    this.isPublic = true,
    required this.createdAt,
    this.isLiked = false,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final rawIngredients = json['ingredients'];
    final List<RecipeIngredient> ingredients;
    if (rawIngredients is List) {
      ingredients = rawIngredients
          .map((e) => RecipeIngredient.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      ingredients = [];
    }

    final rawSteps = json['steps'];
    final List<String> steps;
    if (rawSteps is List) {
      steps = rawSteps.map((e) => e.toString()).toList();
    } else {
      steps = [];
    }

    final rawTags = json['tags'];
    final List<String> tags;
    if (rawTags is List) {
      tags = rawTags.map((e) => e.toString()).toList();
    } else {
      tags = [];
    }

    return Recipe(
      id: json['id'] as String,
      authorId: json['author_id'] as String? ?? '',
      authorName: json['author_name'] as String? ?? '',
      title: json['title'] as String,
      photoUrl: json['photo_url'] as String?,
      ingredients: ingredients,
      steps: steps,
      prepTimeMinutes: (json['prep_time_minutes'] as num?)?.toInt() ?? 0,
      servings: (json['servings'] as num?)?.toInt() ?? 1,
      caloriesPerServing: (json['calories_per_serving'] as num?)?.toInt() ?? 0,
      protein: (json['protein'] as num?)?.toDouble() ?? 0,
      carbs: (json['carbs'] as num?)?.toDouble() ?? 0,
      fat: (json['fat'] as num?)?.toDouble() ?? 0,
      category: json['category'] as String? ?? 'Toate',
      tags: tags,
      likesCount: (json['likes_count'] as num?)?.toInt() ?? 0,
      avgRating: (json['avg_rating'] as num?)?.toDouble() ?? 0,
      ratingsCount: (json['ratings_count'] as num?)?.toInt() ?? 0,
      isVerified: json['is_verified'] as bool? ?? false,
      isPublic: json['is_public'] as bool? ?? true,
      createdAt: DateTime.parse(
          json['created_at'] as String? ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() => {
        'author_id': authorId,
        'author_name': authorName,
        'title': title,
        'photo_url': photoUrl,
        'ingredients': ingredients.map((e) => e.toJson()).toList(),
        'steps': steps,
        'prep_time_minutes': prepTimeMinutes,
        'servings': servings,
        'calories_per_serving': caloriesPerServing,
        'protein': protein,
        'carbs': carbs,
        'fat': fat,
        'category': category,
        'tags': tags,
        'is_public': isPublic,
      };
}

class RecipeIngredient {
  final String name;
  final String quantity;

  const RecipeIngredient({required this.name, required this.quantity});

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) {
    return RecipeIngredient(
      name: json['name'] as String? ?? '',
      quantity: json['quantity'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'name': name, 'quantity': quantity};
}
