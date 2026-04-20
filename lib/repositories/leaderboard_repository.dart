import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/leaderboard.dart';

class LeaderboardRepository {
  final SupabaseClient _client;

  LeaderboardRepository(this._client);

  // ── Leaderboards ──

  /// Get global leaderboard for a given metric.
  /// [metric] can be: 'longevity_score', 'current_streak', 'followers_count'
  Future<List<LeaderboardEntry>> getGlobalLeaderboard(
    String metric, {
    int limit = 50,
  }) async {
    final userId = _client.auth.currentUser?.id;
    final data = await _client
        .from('profiles')
        .select('id, name, avatar_url, $metric')
        .order(metric, ascending: false)
        .limit(limit);

    return (data as List).asMap().entries.map((entry) {
      return LeaderboardEntry.fromJson(
        entry.value as Map<String, dynamic>,
        rank: entry.key + 1,
        metric: metric,
        currentUserId: userId,
      );
    }).toList();
  }

  /// Get leaderboard among friends (people the user follows + self).
  Future<List<LeaderboardEntry>> getFriendsLeaderboard(
    String userId,
    String metric,
  ) async {
    // Get IDs of users this user follows
    final followData = await _client
        .from('follows')
        .select('following_id')
        .eq('follower_id', userId);
    final followingIds = (followData as List)
        .map((e) => e['following_id'] as String)
        .toList();

    // Include self
    final allIds = [...followingIds, userId];

    // Validate each ID is a UUID before using in filter
    final safeIds = allIds
        .where((id) => RegExp(r'^[a-f0-9\-]{36}$').hasMatch(id))
        .toList();
    if (safeIds.isEmpty) return [];

    final data = await _client
        .from('profiles')
        .select('id, name, avatar_url, $metric')
        .filter('id', 'in', '(${safeIds.map((id) => '"$id"').join(',')})')
        .order(metric, ascending: false);

    return (data as List).asMap().entries.map((entry) {
      return LeaderboardEntry.fromJson(
        entry.value as Map<String, dynamic>,
        rank: entry.key + 1,
        metric: metric,
        currentUserId: userId,
      );
    }).toList();
  }

  /// Get the current user's rank for a given metric.
  /// Returns 1-based rank.
  Future<int> getUserRank(String userId, String metric) async {
    // Get the user's score first
    final userData = await _client
        .from('profiles')
        .select(metric)
        .eq('id', userId)
        .maybeSingle();

    if (userData == null) return 1;

    final userScore = (userData[metric] as num?)?.toInt() ?? 0;

    // Count how many users have a higher score
    final countData = await _client
        .from('profiles')
        .select('id')
        .gt(metric, userScore);

    return (countData as List).length + 1;
  }

  // ── Groups ──

  /// Get all groups the user belongs to.
  Future<List<CommunityGroup>> getUserGroups(String userId) async {
    final data = await _client
        .from('group_members')
        .select('group_id, community_groups(*, group_members(id))')
        .eq('user_id', userId)
        .order('joined_at', ascending: false);

    return (data as List).map((e) {
      final group = e['community_groups'] as Map<String, dynamic>;
      return CommunityGroup.fromJson(group);
    }).toList();
  }

  /// Create a new group and add the creator as admin.
  Future<CommunityGroup> createGroup(String name, String? description) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final data = await _client
        .from('community_groups')
        .insert({
          'name': name,
          'description': description,
          'created_by': userId,
        })
        .select()
        .maybeSingle();

    if (data == null) throw Exception('Failed to create group');

    // Add creator as admin member
    await _client.from('group_members').insert({
      'group_id': data['id'],
      'user_id': userId,
      'role': 'admin',
    });

    return CommunityGroup.fromJson({...data, 'member_count': 1});
  }

  /// Join a group by invite code.
  Future<void> joinGroupByCode(String inviteCode) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;

    // Find the group
    final group = await _client
        .from('community_groups')
        .select('id, max_members')
        .eq('invite_code', inviteCode.trim().toLowerCase())
        .maybeSingle();

    if (group == null) throw Exception('Group not found');

    // Check member count
    final members = await _client
        .from('group_members')
        .select('id')
        .eq('group_id', group['id']);

    final maxMembers = (group['max_members'] as num?)?.toInt() ?? 20;
    if ((members as List).length >= maxMembers) {
      throw Exception('Group is full');
    }

    await _client.from('group_members').insert({
      'group_id': group['id'],
      'user_id': userId,
      'role': 'member',
    });
  }

  /// Leave a group.
  Future<void> leaveGroup(String groupId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client
        .from('group_members')
        .delete()
        .eq('group_id', groupId)
        .eq('user_id', userId);
  }

  /// Get leaderboard for a specific group.
  Future<List<LeaderboardEntry>> getGroupLeaderboard(
    String groupId,
    String metric,
  ) async {
    final userId = _client.auth.currentUser?.id;

    // Get member IDs
    final memberData = await _client
        .from('group_members')
        .select('user_id')
        .eq('group_id', groupId);

    final memberIds = (memberData as List)
        .map((e) => e['user_id'] as String)
        .toList();

    if (memberIds.isEmpty) return [];

    // Validate each ID is a UUID before using in filter
    final safeMemberIds = memberIds
        .where((id) => RegExp(r'^[a-f0-9\-]{36}$').hasMatch(id))
        .toList();
    if (safeMemberIds.isEmpty) return [];

    final data = await _client
        .from('profiles')
        .select('id, name, avatar_url, $metric')
        .filter('id', 'in', '(${safeMemberIds.map((id) => '"$id"').join(',')})')
        .order(metric, ascending: false);

    return (data as List).asMap().entries.map((entry) {
      return LeaderboardEntry.fromJson(
        entry.value as Map<String, dynamic>,
        rank: entry.key + 1,
        metric: metric,
        currentUserId: userId,
      );
    }).toList();
  }

  /// Get all members of a group with profile info.
  Future<List<GroupMember>> getGroupMembers(String groupId) async {
    final data = await _client
        .from('group_members')
        .select('*, profiles!user_id(name, avatar_url)')
        .eq('group_id', groupId)
        .order('joined_at', ascending: true);

    return (data as List)
        .map((e) => GroupMember.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // ── Challenges ──

  /// Get active challenges for a user (global + group challenges they're in).
  Future<List<Challenge>> getActiveChallenges(String userId) async {
    final today = DateTime.now().toIso8601String().substring(0, 10);

    final data = await _client
        .from('challenges')
        .select('*, challenge_participants(*)')
        .lte('start_date', today)
        .gte('end_date', today)
        .order('end_date', ascending: true);

    return (data as List)
        .map(
          (e) => Challenge.fromJson(
            e as Map<String, dynamic>,
            currentUserId: userId,
          ),
        )
        .toList();
  }

  /// Create a challenge in a group.
  Future<Challenge> createChallenge({
    required String groupId,
    required String title,
    required String type,
    required int target,
    required DateTime startDate,
    required DateTime endDate,
    String? description,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final data = await _client
        .from('challenges')
        .insert({
          'group_id': groupId,
          'title': title,
          'description': description,
          'challenge_type': type,
          'target_value': target,
          'start_date': startDate.toIso8601String().substring(0, 10),
          'end_date': endDate.toIso8601String().substring(0, 10),
          'is_global': false,
          'created_by': userId,
        })
        .select()
        .maybeSingle();

    if (data == null) throw Exception('Failed to create challenge');

    // Auto-join the creator
    await _client.from('challenge_participants').insert({
      'challenge_id': data['id'],
      'user_id': userId,
    });

    return Challenge.fromJson(data, currentUserId: userId);
  }

  /// Join a challenge.
  Future<void> joinChallenge(String challengeId) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;
    await _client.from('challenge_participants').insert({
      'challenge_id': challengeId,
      'user_id': userId,
    });
  }

  /// Update the current user's progress on a challenge.
  Future<void> updateChallengeProgress(String challengeId, int value) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return;

    // Get target value
    final challenge = await _client
        .from('challenges')
        .select('target_value')
        .eq('id', challengeId)
        .maybeSingle();

    if (challenge == null) return;

    final targetValue = (challenge['target_value'] as num?)?.toInt();
    final completed = targetValue != null && value >= targetValue;

    await _client
        .from('challenge_participants')
        .update({'current_value': value, 'completed': completed})
        .eq('challenge_id', challengeId)
        .eq('user_id', userId);
  }

  /// Get challenge leaderboard (participants ranked by current_value).
  Future<List<ChallengeParticipant>> getChallengeLeaderboard(
    String challengeId,
  ) async {
    final data = await _client
        .from('challenge_participants')
        .select('*, profiles!user_id(name, avatar_url)')
        .eq('challenge_id', challengeId)
        .order('current_value', ascending: false);

    return (data as List).asMap().entries.map((entry) {
      return ChallengeParticipant.fromJson(
        entry.value as Map<String, dynamic>,
        rank: entry.key + 1,
      );
    }).toList();
  }
}
