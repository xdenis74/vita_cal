import 'package:supabase_flutter/supabase_flutter.dart';

class AchievementRepository {
  final SupabaseClient _client;

  AchievementRepository(this._client);

  Future<Set<String>> getUnlockedAchievements(String userId) async {
    final data = await _client
        .from('user_achievements')
        .select('achievement_key')
        .eq('user_id', userId);
    return (data as List).map((e) => e['achievement_key'] as String).toSet();
  }

  Future<void> unlockAchievement(String userId, String key) async {
    await _client.from('user_achievements').upsert({
      'user_id': userId,
      'achievement_key': key,
    }, onConflict: 'user_id,achievement_key');
  }

  Future<int> userRecipeCount(String userId) async {
    final data = await _client
        .from('recipes')
        .select('id')
        .eq('author_id', userId);
    return (data as List).length;
  }

  Future<bool> hasFollowed(String userId) async {
    final data = await _client
        .from('follows')
        .select('following_id')
        .eq('follower_id', userId)
        .limit(1);
    return (data as List).isNotEmpty;
  }
}
