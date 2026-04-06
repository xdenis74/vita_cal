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
      query = query.ilike('title', '%$search%');
    }

    final data = await query.order('created_at', ascending: false);

    final recipes = (data as List)
        .map((json) => Recipe.fromJson(json as Map<String, dynamic>))
        .toList();

    if (tags != null && tags.isNotEmpty) {
      return recipes
          .where((r) => tags.any((t) => r.tags.contains(t)))
          .toList();
    }

    return recipes;
  }

  Future<Recipe> getRecipeById(String id) async {
    final data =
        await _client.from('recipes').select().eq('id', id).single();
    return Recipe.fromJson(data);
  }

  Future<Recipe> addRecipe(Recipe recipe) async {
    final result = await _client
        .from('recipes')
        .insert(recipe.toJson())
        .select()
        .single();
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
      await _client
          .from('recipe_likes')
          .insert({'user_id': userId, 'recipe_id': recipeId});
    }
  }

  Future<Set<String>> getUserLikedRecipeIds(String userId) async {
    final data = await _client
        .from('recipe_likes')
        .select('recipe_id')
        .eq('user_id', userId);

    return (data as List)
        .map((e) => e['recipe_id'] as String)
        .toSet();
  }
}
