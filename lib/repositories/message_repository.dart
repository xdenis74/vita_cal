import 'package:supabase_flutter/supabase_flutter.dart';

class MessageRepository {
  final SupabaseClient _client;

  MessageRepository(this._client);

  /// Get all conversations for [userId] with last message + other participant's profile.
  Future<List<Map<String, dynamic>>> getConversations(String userId) async {
    final data = await _client
        .from('conversations')
        .select(
          '*, profiles_p1:profiles!conversations_participant_1_fkey(id, name, avatar_url), profiles_p2:profiles!conversations_participant_2_fkey(id, name, avatar_url)',
        )
        .or('participant_1.eq.$userId,participant_2.eq.$userId')
        .order('last_message_at', ascending: false);

    // Reshape: attach the "other" participant's profile and unread count
    final results = <Map<String, dynamic>>[];
    for (final row in (data as List)) {
      final map = Map<String, dynamic>.from(row);
      final p1 = map['profiles_p1'] as Map<String, dynamic>?;
      final p2 = map['profiles_p2'] as Map<String, dynamic>?;
      final isP1 = map['participant_1'] == userId;
      map['other_user'] = isP1 ? p2 : p1;
      results.add(map);
    }

    // Fetch unread counts per conversation
    for (final conv in results) {
      final convId = conv['id'] as String;
      final unread = await _client
          .from('messages')
          .select('id')
          .eq('conversation_id', convId)
          .neq('sender_id', userId)
          .eq('read', false);
      conv['unread_count'] = (unread as List).length;
    }

    return results;
  }

  /// Find an existing conversation between two users, or create a new one.
  Future<Map<String, dynamic>> getOrCreateConversation(
    String userId,
    String otherUserId,
  ) async {
    // Normalise: smaller UUID is always participant_1
    final p1 = userId.compareTo(otherUserId) < 0 ? userId : otherUserId;
    final p2 = userId.compareTo(otherUserId) < 0 ? otherUserId : userId;

    // Try to find existing
    final existing = await _client
        .from('conversations')
        .select()
        .eq('participant_1', p1)
        .eq('participant_2', p2)
        .maybeSingle();

    if (existing != null) return Map<String, dynamic>.from(existing);

    // Create new conversation
    final created = await _client
        .from('conversations')
        .insert({'participant_1': p1, 'participant_2': p2})
        .select()
        .maybeSingle();

    if (created == null) throw Exception('Failed to create conversation');
    return Map<String, dynamic>.from(created);
  }

  /// Get paginated messages for a conversation.
  /// Pass [blockedUserIds] to filter out messages from blocked users.
  Future<List<Map<String, dynamic>>> getMessages(
    String conversationId, {
    int limit = 50,
    DateTime? before,
    List<String> blockedUserIds = const [],
  }) async {
    var query = _client
        .from('messages')
        .select('*, profiles!messages_sender_id_fkey(name, avatar_url)')
        .eq('conversation_id', conversationId);

    if (before != null) {
      query = query.lt('created_at', before.toIso8601String());
    }

    final data = await query.order('created_at', ascending: false).limit(limit);
    var messages = List<Map<String, dynamic>>.from(data);

    if (blockedUserIds.isNotEmpty) {
      messages = messages
          .where((m) => !blockedUserIds.contains(m['sender_id'] as String?))
          .toList();
    }

    return messages;
  }

  /// Send a message and update the conversation's last_message fields.
  Future<Map<String, dynamic>> sendMessage(
    String conversationId,
    String senderId,
    String content,
  ) async {
    final message = await _client
        .from('messages')
        .insert({
          'conversation_id': conversationId,
          'sender_id': senderId,
          'content': content,
        })
        .select()
        .maybeSingle();

    if (message == null) throw Exception('Failed to send message');

    // Update conversation preview
    await _client
        .from('conversations')
        .update({
          'last_message_text': content,
          'last_message_at': DateTime.now().toUtc().toIso8601String(),
        })
        .eq('id', conversationId);

    return Map<String, dynamic>.from(message);
  }

  /// Mark all messages in a conversation as read (messages NOT sent by [userId]).
  Future<void> markAsRead(String conversationId, String userId) async {
    await _client
        .from('messages')
        .update({'read': true})
        .eq('conversation_id', conversationId)
        .neq('sender_id', userId)
        .eq('read', false);
  }

  /// Get total unread messages count for [userId].
  Future<int> getUnreadCount(String userId) async {
    // Get all conversation IDs the user is part of
    final convos = await _client
        .from('conversations')
        .select('id')
        .or('participant_1.eq.$userId,participant_2.eq.$userId');

    if ((convos as List).isEmpty) return 0;

    final ids = convos.map((c) => c['id'] as String).toList();

    int total = 0;
    for (final id in ids) {
      final unread = await _client
          .from('messages')
          .select('id')
          .eq('conversation_id', id)
          .neq('sender_id', userId)
          .eq('read', false);
      total += (unread as List).length;
    }

    return total;
  }

  /// Delete a conversation and all its messages (cascade).
  Future<void> deleteConversation(String conversationId) async {
    await _client.from('conversations').delete().eq('id', conversationId);
  }

  // ── Block / Unblock ──────────────────────────────────────────

  Future<List<String>> getBlockedUserIds(String userId) async {
    final data = await _client
        .from('blocked_users')
        .select('blocked_id')
        .eq('blocker_id', userId);
    return (data as List)
        .map((r) => r['blocked_id'] as String)
        .toList();
  }

  Future<bool> isUserBlocked(String blockerId, String blockedId) async {
    final result = await _client
        .from('blocked_users')
        .select('blocker_id')
        .eq('blocker_id', blockerId)
        .eq('blocked_id', blockedId)
        .maybeSingle();
    return result != null;
  }

  Future<void> blockUser(String blockerId, String blockedId) async {
    await _client.from('blocked_users').upsert({
      'blocker_id': blockerId,
      'blocked_id': blockedId,
    });
  }

  Future<void> unblockUser(String blockerId, String blockedId) async {
    await _client
        .from('blocked_users')
        .delete()
        .eq('blocker_id', blockerId)
        .eq('blocked_id', blockedId);
  }

  // ── Reports ──────────────────────────────────────────────────

  Future<void> reportMessage({
    required String reporterId,
    required String messageId,
    required String reportedUserId,
    required String reason,
    String? details,
  }) async {
    await _client.from('reports').insert({
      'reporter_id': reporterId,
      'reported_message_id': messageId,
      'reported_user_id': reportedUserId,
      'reason': reason,
      if (details != null && details.isNotEmpty) 'details': details,
    });
  }

  Future<void> reportUser({
    required String reporterId,
    required String reportedUserId,
    required String reason,
    String? details,
  }) async {
    await _client.from('reports').insert({
      'reporter_id': reporterId,
      'reported_user_id': reportedUserId,
      'reason': reason,
      if (details != null && details.isNotEmpty) 'details': details,
    });
  }
}
