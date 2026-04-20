import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/meal.dart';
import '../models/meal_item.dart';
import '../models/food_analysis.dart';
import '../models/fridge_analysis.dart';

class MealRepository {
  final SupabaseClient _client;

  MealRepository(this._client);

  Future<List<Meal>> getTodayMeals(String userId) async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final data = await _client
        .from('meals')
        .select('*, meal_items(*)')
        .eq('user_id', userId)
        .gte('logged_at', startOfDay.toIso8601String())
        .lt('logged_at', endOfDay.toIso8601String())
        .order('logged_at', ascending: true);

    return (data as List).map((json) {
      final itemsJson = json['meal_items'] as List? ?? [];
      final items = itemsJson
          .map((i) => MealItem.fromJson(i as Map<String, dynamic>))
          .toList();
      return Meal.fromJson(json as Map<String, dynamic>, items: items);
    }).toList();
  }

  Future<List<Meal>> getMealsForDateRange(
    String userId,
    DateTime start,
    DateTime end,
  ) async {
    final data = await _client
        .from('meals')
        .select()
        .eq('user_id', userId)
        .gte('logged_at', start.toIso8601String())
        .lt('logged_at', end.toIso8601String())
        .order('logged_at', ascending: true);

    return (data as List)
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<Meal> addMeal({
    required String userId,
    required String? photoUrl,
    required String mealType,
    required FoodAnalysis analysis,
  }) async {
    final mealData = {
      'user_id': userId,
      'photo_url': photoUrl,
      'meal_type': mealType,
      'total_calories': analysis.totalCalories,
      'total_protein': analysis.totalProtein,
      'total_carbs': analysis.totalCarbs,
      'total_fat': analysis.totalFat,
      'health_score': analysis.healthScore,
      'ai_tip': analysis.tip,
      'proverb_key': analysis.proverbKey,
    };

    final mealResult = await _client
        .from('meals')
        .insert(mealData)
        .select()
        .maybeSingle();

    if (mealResult == null) {
      throw Exception('Failed to insert meal');
    }

    final mealId = mealResult['id'] as String;

    if (analysis.items.isNotEmpty) {
      final itemsData = analysis.items
          .map((item) => item.toMealItem(mealId).toJson())
          .toList();
      await _client.from('meal_items').insert(itemsData);
    }

    final items = analysis.items
        .map((item) => item.toMealItem(mealId))
        .toList();

    return Meal.fromJson(mealResult, items: items);
  }

  Future<void> deleteMeal(String mealId) async {
    await _client.from('meals').delete().eq('id', mealId);
  }

  Future<String?> uploadMealPhoto(String userId, String filePath) async {
    final fileName = '$userId/${DateTime.now().millisecondsSinceEpoch}.jpg';
    await _client.storage
        .from('meal-photos')
        .upload(
          fileName,
          await _readFile(filePath),
          fileOptions: const FileOptions(contentType: 'image/jpeg'),
        );
    return _client.storage.from('meal-photos').getPublicUrl(fileName);
  }

  Future<FoodAnalysis> analyzeFood(String imageBase64, String mimeType) async {
    final response = await _client.functions.invoke(
      'analyze-food',
      body: {'imageBase64': imageBase64, 'mimeType': mimeType},
    );

    if (response.status != 200) {
      throw Exception('Eroare la analiza alimentelor');
    }

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return FoodAnalysis.fromJson(data);
    }
    return FoodAnalysis.fromJson(jsonDecode(data.toString()));
  }

  Future<FoodAnalysis> estimateFromText(String description) async {
    final response = await _client.functions.invoke(
      'estimate-food',
      body: {'description': description},
    );

    if (response.status != 200) {
      throw Exception('Eroare la estimarea alimentelor');
    }

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return FoodAnalysis.fromJson(data);
    }
    return FoodAnalysis.fromJson(jsonDecode(data.toString()));
  }

  Future<FoodAnalysis> analyzeFoodLabel(
    String imageBase64,
    String mimeType,
  ) async {
    final response = await _client.functions.invoke(
      'analyze-food',
      body: {'imageBase64': imageBase64, 'mimeType': mimeType, 'mode': 'label'},
    );

    if (response.status != 200) {
      throw Exception('Eroare la analiza etichetei');
    }

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return FoodAnalysis.fromJson(data);
    }
    return FoodAnalysis.fromJson(jsonDecode(data.toString()));
  }

  Future<FridgeAnalysis> analyzeFridge(
    String imageBase64,
    String mimeType,
  ) async {
    final response = await _client.functions.invoke(
      'analyze-fridge',
      body: {'imageBase64': imageBase64, 'mimeType': mimeType},
    );

    if (response.status != 200) {
      throw Exception('Eroare la analiza frigiderului');
    }

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return FridgeAnalysis.fromJson(data);
    }
    return FridgeAnalysis.fromJson(jsonDecode(data.toString()));
  }

  Future<int> totalMealsLogged(String userId) async {
    final data = await _client.from('meals').select('id').eq('user_id', userId);
    return (data as List).length;
  }

  Future<double> averageCalories(String userId, int days) async {
    final start = DateTime.now().subtract(Duration(days: days));
    final data = await _client
        .from('meals')
        .select('total_calories')
        .eq('user_id', userId)
        .gte('logged_at', start.toIso8601String());

    final meals = data as List;
    if (meals.isEmpty) return 0;
    final total = meals.fold<int>(
      0,
      (sum, m) => sum + ((m['total_calories'] as num?)?.toInt() ?? 0),
    );
    return days > 0 ? total / days : 0;
  }

  // Helper to read file bytes — in real usage, pass Uint8List directly
  Future<dynamic> _readFile(String path) async {
    // This would use dart:io File in actual implementation
    throw UnimplementedError('Use Uint8List directly for upload');
  }
}
