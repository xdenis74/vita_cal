import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';

class ProfileRepository {
  final SupabaseClient _client;

  ProfileRepository(this._client);

  Future<Profile?> getProfile(String userId) async {
    final data = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (data == null) return null;
    return Profile.fromJson(data);
  }

  Future<Profile> createProfile(Profile profile) async {
    await _client.from('profiles').upsert(profile.toJson());
    return profile;
  }

  Future<Profile> updateProfile(Profile profile) async {
    await _client
        .from('profiles')
        .update(profile.toJson())
        .eq('id', profile.id);
    return profile;
  }

  Future<void> updateStreak(String userId, int streak) async {
    await _client
        .from('profiles')
        .update({'current_streak': streak})
        .eq('id', userId);
  }

  Future<void> updateLongevityScore(String userId, int score) async {
    await _client
        .from('profiles')
        .update({'longevity_score': score})
        .eq('id', userId);
  }
}
