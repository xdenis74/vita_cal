import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe.dart';

class RecipeRepository {
  final SupabaseClient _client;

  RecipeRepository(this._client);

  Future<List<Recipe>> getRecipes({
    String? category,
    String? search,
    List<String>? tags,
  }) async {
    var query = _client.from('recipes').select();

    if (category != null && category != 'Toate') {
      query = query.eq('category', category);
    }

    if (search != null && search.isNotEmpty) {
      final sanitized = search.replaceAll(RegExp(r'[%_\\]'), '');
      if (sanitized.isNotEmpty) {
        query = query.ilike('title', '%$sanitized%');
      }
    }

    final data = await query.order('created_at', ascending: false);

    final recipes = (data as List)
        .map((json) => Recipe.fromJson(json as Map<String, dynamic>))
        .toList();

    if (tags != null && tags.isNotEmpty) {
      return recipes.where((r) => tags.any((t) => r.tags.contains(t))).toList();
    }

    return recipes;
  }

  Future<Recipe> getRecipeById(String id) async {
    final data = await _client
        .from('recipes')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (data == null) throw Exception('Recipe not found');
    return Recipe.fromJson(data);
  }

  Future<Recipe> addRecipe(Recipe recipe) async {
    final result = await _client
        .from('recipes')
        .insert(recipe.toJson())
        .select()
        .maybeSingle();
    if (result == null) throw Exception('Failed to insert recipe');
    return Recipe.fromJson(result);
  }

  Future<void> deleteRecipe(String id) async {
    await _client.from('recipes').delete().eq('id', id);
  }

  Future<void> toggleLike(String userId, String recipeId) async {
    final existing = await _client
        .from('recipe_likes')
        .select()
        .eq('user_id', userId)
        .eq('recipe_id', recipeId)
        .maybeSingle();

    if (existing != null) {
      await _client
          .from('recipe_likes')
          .delete()
          .eq('user_id', userId)
          .eq('recipe_id', recipeId);
    } else {
      await _client.from('recipe_likes').insert({
        'user_id': userId,
        'recipe_id': recipeId,
      });
    }
  }

  Future<Set<String>> getUserLikedRecipeIds(String userId) async {
    final data = await _client
        .from('recipe_likes')
        .select('recipe_id')
        .eq('user_id', userId);

    return (data as List).map((e) => e['recipe_id'] as String).toSet();
  }

  // ── Ratings ──

  Future<List<Map<String, dynamic>>> getRecipeRatings(String recipeId) async {
    final data = await _client
        .from('recipe_ratings')
        .select('*, profiles:user_id(name, avatar_url)')
        .eq('recipe_id', recipeId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> rateRecipe(
    String recipeId,
    String userId,
    int rating,
    String? review,
  ) async {
    await _client.from('recipe_ratings').upsert({
      'recipe_id': recipeId,
      'user_id': userId,
      'rating': rating,
      'review': review,
    });
  }

  Future<Map<String, dynamic>?> getUserRating(
    String recipeId,
    String userId,
  ) async {
    final data = await _client
        .from('recipe_ratings')
        .select()
        .eq('recipe_id', recipeId)
        .eq('user_id', userId)
        .maybeSingle();
    return data;
  }

  Future<void> deleteRating(String ratingId) async {
    await _client.from('recipe_ratings').delete().eq('id', ratingId);
  }
}
