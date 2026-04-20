class LeaderboardEntry {
  final int rank;
  final String userId;
  final String name;
  final String? avatarUrl;
  final int score;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.userId,
    required this.name,
    this.avatarUrl,
    required this.score,
    this.isCurrentUser = false,
  });

  factory LeaderboardEntry.fromJson(
    Map<String, dynamic> json, {
    required int rank,
    required String metric,
    String? currentUserId,
  }) {
    return LeaderboardEntry(
      rank: rank,
      userId: json['id'] as String,
      name: json['name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      score: (json[metric] as num?)?.toInt() ?? 0,
      isCurrentUser: currentUserId != null && json['id'] == currentUserId,
    );
  }
}

class CommunityGroup {
  final String id;
  final String name;
  final String? description;
  final String? avatarUrl;
  final String inviteCode;
  final int memberCount;
  final String createdBy;
  final DateTime createdAt;

  const CommunityGroup({
    required this.id,
    required this.name,
    this.description,
    this.avatarUrl,
    required this.inviteCode,
    required this.memberCount,
    required this.createdBy,
    required this.createdAt,
  });

  factory CommunityGroup.fromJson(Map<String, dynamic> json) {
    // memberCount can come from a nested count or a direct field
    int memberCount = 0;
    if (json['member_count'] != null) {
      memberCount = (json['member_count'] as num?)?.toInt() ?? 0;
    } else if (json['group_members'] is List) {
      memberCount = (json['group_members'] as List).length;
    }

    return CommunityGroup(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      inviteCode: json['invite_code'] as String? ?? '',
      memberCount: memberCount,
      createdBy: json['created_by'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}

class GroupMember {
  final String userId;
  final String name;
  final String? avatarUrl;
  final String role;
  final DateTime joinedAt;

  const GroupMember({
    required this.userId,
    required this.name,
    this.avatarUrl,
    required this.role,
    required this.joinedAt,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] as Map<String, dynamic>?;
    return GroupMember(
      userId: json['user_id'] as String,
      name: profile?['name'] as String? ?? json['name'] as String? ?? '',
      avatarUrl:
          profile?['avatar_url'] as String? ?? json['avatar_url'] as String?,
      role: json['role'] as String? ?? 'member',
      joinedAt: DateTime.parse(json['joined_at'] as String),
    );
  }
}

class Challenge {
  final String id;
  final String? groupId;
  final String title;
  final String? description;
  final String challengeType;
  final int? targetValue;
  final DateTime startDate;
  final DateTime endDate;
  final bool isGlobal;
  final int participantCount;
  final int? currentUserValue;
  final bool? currentUserCompleted;

  const Challenge({
    required this.id,
    this.groupId,
    required this.title,
    this.description,
    required this.challengeType,
    this.targetValue,
    required this.startDate,
    required this.endDate,
    this.isGlobal = false,
    this.participantCount = 0,
    this.currentUserValue,
    this.currentUserCompleted,
  });

  factory Challenge.fromJson(
    Map<String, dynamic> json, {
    String? currentUserId,
  }) {
    // Participant count from nested array or direct field
    int participantCount = 0;
    int? currentUserValue;
    bool? currentUserCompleted;

    if (json['participant_count'] != null) {
      participantCount = (json['participant_count'] as num?)?.toInt() ?? 0;
    } else if (json['challenge_participants'] is List) {
      final participants = json['challenge_participants'] as List;
      participantCount = participants.length;

      // Find current user's progress
      if (currentUserId != null) {
        for (final p in participants) {
          final pMap = p as Map<String, dynamic>;
          if (pMap['user_id'] == currentUserId) {
            currentUserValue = (pMap['current_value'] as num?)?.toInt() ?? 0;
            currentUserCompleted = pMap['completed'] as bool? ?? false;
            break;
          }
        }
      }
    }

    return Challenge(
      id: json['id'] as String,
      groupId: json['group_id'] as String?,
      title: json['title'] as String,
      description: json['description'] as String?,
      challengeType: json['challenge_type'] as String,
      targetValue: (json['target_value'] as num?)?.toInt(),
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      isGlobal: json['is_global'] as bool? ?? false,
      participantCount: participantCount,
      currentUserValue: currentUserValue,
      currentUserCompleted: currentUserCompleted,
    );
  }

  /// Whether the challenge is currently active (today is between start and end).
  bool get isActive {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return !today.isBefore(startDate) && !today.isAfter(endDate);
  }

  /// Days remaining until end.
  int get daysRemaining {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final diff = endDate.difference(today).inDays;
    return diff < 0 ? 0 : diff;
  }
}

class ChallengeParticipant {
  final int rank;
  final String userId;
  final String name;
  final String? avatarUrl;
  final int currentValue;
  final bool completed;

  const ChallengeParticipant({
    required this.rank,
    required this.userId,
    required this.name,
    this.avatarUrl,
    required this.currentValue,
    this.completed = false,
  });

  factory ChallengeParticipant.fromJson(
    Map<String, dynamic> json, {
    required int rank,
  }) {
    final profile = json['profiles'] as Map<String, dynamic>?;
    return ChallengeParticipant(
      rank: rank,
      userId: json['user_id'] as String,
      name: profile?['name'] as String? ?? json['name'] as String? ?? '',
      avatarUrl:
          profile?['avatar_url'] as String? ?? json['avatar_url'] as String?,
      currentValue: (json['current_value'] as num?)?.toInt() ?? 0,
      completed: json['completed'] as bool? ?? false,
    );
  }
}
