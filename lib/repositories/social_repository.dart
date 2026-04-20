import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';

class SocialRepository {
  final SupabaseClient _client;

  SocialRepository(this._client);

  /// Check if current user follows target user.
  Future<bool> isFollowing(String userId, String targetId) async {
    final data = await _client
        .from('follows')
        .select()
        .eq('follower_id', userId)
        .eq('following_id', targetId)
        .maybeSingle();
    return data != null;
  }

  /// Follow a user.
  Future<void> follow(String userId, String targetId) async {
    await _client.from('follows').insert({
      'follower_id': userId,
      'following_id': targetId,
    });
  }

  /// Unfollow a user.
  Future<void> unfollow(String userId, String targetId) async {
    await _client
        .from('follows')
        .delete()
        .eq('follower_id', userId)
        .eq('following_id', targetId);
  }

  /// Get list of users that [userId] follows.
  Future<List<Profile>> getFollowing(String userId) async {
    final data = await _client
        .from('follows')
        .select('following_id, profiles!follows_following_id_fkey(*)')
        .eq('follower_id', userId)
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => Profile.fromJson(e['profiles'] as Map<String, dynamic>))
        .toList();
  }

  /// Get list of followers for [userId].
  Future<List<Profile>> getFollowers(String userId) async {
    final data = await _client
        .from('follows')
        .select('follower_id, profiles!follows_follower_id_fkey(*)')
        .eq('following_id', userId)
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => Profile.fromJson(e['profiles'] as Map<String, dynamic>))
        .toList();
  }

  /// Search users by name.
  Future<List<Profile>> searchUsers(String query) async {
    final sanitized = query.replaceAll(RegExp(r'[%_\\]'), '');
    if (sanitized.isEmpty) return [];
    final data = await _client
        .from('profiles')
        .select()
        .ilike('name', '%$sanitized%')
        .limit(20);
    return (data as List)
        .map((e) => Profile.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Get a user's public profile.
  Future<Profile?> getUserProfile(String userId) async {
    final data = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (data == null) return null;
    return Profile.fromJson(data);
  }

  /// Get community recipes (all public recipes).
  /// [sortBy]: 'popular' (likes), 'rating' (avg_rating), 'new' (created_at)
  Future<List<Map<String, dynamic>>> getCommunityRecipes({
    int limit = 30,
    int offset = 0,
    String sortBy = 'popular',
  }) async {
    final String orderColumn;
    switch (sortBy) {
      case 'rating':
        orderColumn = 'avg_rating';
        break;
      case 'new':
        orderColumn = 'created_at';
        break;
      default:
        orderColumn = 'likes_count';
    }
    final data = await _client
        .from('recipes')
        .select()
        .eq('is_public', true)
        .order(orderColumn, ascending: false)
        .range(offset, offset + limit - 1);
    return List<Map<String, dynamic>>.from(data);
  }

  /// Get recipes by a specific user.
  Future<List<Map<String, dynamic>>> getUserRecipes(String userId) async {
    final data = await _client
        .from('recipes')
        .select()
        .eq('author_id', userId)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(data);
  }

  /// Get IDs of users that current user follows.
  Future<Set<String>> getFollowingIds(String userId) async {
    final data = await _client
        .from('follows')
        .select('following_id')
        .eq('follower_id', userId);
    return (data as List).map((e) => e['following_id'] as String).toSet();
  }

  // ── Comments ──

  /// Get comments for a recipe, with author profile info.
  Future<List<Map<String, dynamic>>> getComments(String recipeId) async {
    final response = await _client
        .from('recipe_comments')
        .select('*, profiles!user_id(name, avatar_url)')
        .eq('recipe_id', recipeId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(response);
  }

  /// Add a comment to a recipe and notify the recipe author.
  Future<void> addComment(String recipeId, String content) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client.from('recipe_comments').insert({
      'recipe_id': recipeId,
      'user_id': userId,
      'content': content,
    });
    // Add to activity feed of recipe author
    try {
      final recipe = await _client
          .from('recipes')
          .select('author_id, title')
          .eq('id', recipeId)
          .maybeSingle();
      if (recipe == null) return;
      if (recipe['author_id'] != userId) {
        await _client.from('activity_feed').insert({
          'user_id': recipe['author_id'],
          'actor_id': userId,
          'action_type': 'comment',
          'target_id': recipeId,
          'target_name': recipe['title'],
        });
      }
    } catch (_) {
      // Activity feed notification is best-effort
    }
  }

  /// Delete a comment by ID.
  Future<void> deleteComment(String commentId) async {
    await _client.from('recipe_comments').delete().eq('id', commentId);
  }

  // ── Saved Recipes ──

  /// Save (bookmark) a recipe.
  Future<void> saveRecipe(String recipeId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client.from('saved_recipes').insert({
      'user_id': userId,
      'recipe_id': recipeId,
    });
  }

  /// Remove a saved recipe.
  Future<void> unsaveRecipe(String recipeId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client
        .from('saved_recipes')
        .delete()
        .eq('user_id', userId)
        .eq('recipe_id', recipeId);
  }

  /// Check if a recipe is saved by the current user.
  Future<bool> isRecipeSaved(String recipeId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return false;
    final response = await _client
        .from('saved_recipes')
        .select('id')
        .eq('user_id', userId)
        .eq('recipe_id', recipeId)
        .maybeSingle();
    return response != null;
  }

  /// Get all saved recipe IDs for the current user.
  Future<List<String>> getSavedRecipeIds() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];
    final response = await _client
        .from('saved_recipes')
        .select('recipe_id')
        .eq('user_id', userId);
    return (response as List).map((r) => r['recipe_id'] as String).toList();
  }

  // ── Activity Feed ──

  /// Get the activity feed for the current user.
  Future<List<Map<String, dynamic>>> getActivityFeed() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];
    final response = await _client
        .from('activity_feed')
        .select('*, profiles!actor_id(name, avatar_url)')
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(50);
    return List<Map<String, dynamic>>.from(response);
  }

  /// Mark all activity feed items as read.
  Future<void> markFeedAsRead() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client
        .from('activity_feed')
        .update({'read': true})
        .eq('user_id', userId)
        .eq('read', false);
  }

  /// Get count of unread activity feed items.
  Future<int> getUnreadCount() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return 0;
    final response = await _client
        .from('activity_feed')
        .select('id')
        .eq('user_id', userId)
        .eq('read', false);
    return (response as List).length;
  }

  // ── Block & Report ──

  /// Block a user and unfollow them.
  Future<void> blockUser(String userId, String blockedUserId) async {
    await _client.from('blocked_users').insert({
      'user_id': userId,
      'blocked_user_id': blockedUserId,
    });
    // Also unfollow
    try {
      await unfollow(userId, blockedUserId);
    } catch (_) {}
  }

  /// Unblock a user.
  Future<void> unblockUser(String userId, String blockedUserId) async {
    await _client
        .from('blocked_users')
        .delete()
        .eq('user_id', userId)
        .eq('blocked_user_id', blockedUserId);
  }

  /// Report content (recipe, comment, or user).
  Future<void> reportContent(
    String contentType,
    String contentId,
    String reason,
  ) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client.from('content_reports').insert({
      'reporter_id': userId,
      'content_type': contentType,
      'content_id': contentId,
      'reason': reason,
    });
  }
}
