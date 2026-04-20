import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/gamification.dart';
import 'providers.dart';

// ── Keys for SharedPreferences ──
const _keyMissions = 'gamification_daily_missions';
const _keyMissionsDate = 'gamification_missions_date';
const _keyYesterdayMissionIds = 'gamification_yesterday_ids';
const _keyPerfectDayCount = 'gamification_perfect_day_count';
const _keyPerfectDayBonusAwarded = 'gamification_perfect_day_bonus';
const _keyCachedXP = 'gamification_cached_xp';

// ── State ──

class GamificationState {
  final int totalXP;
  final List<DailyMission> dailyMissions;
  final DateTime missionsDate;
  final int perfectDayCount;
  final bool perfectDayBonusAwarded;

  GamificationState({
    this.totalXP = 0,
    this.dailyMissions = const [],
    DateTime? missionsDate,
    this.perfectDayCount = 0,
    this.perfectDayBonusAwarded = false,
  }) : missionsDate = missionsDate ?? DateTime.now();

  LevelTier get currentLevel => UserLevel.getTier(totalXP);
  LevelTier? get nextLevel => UserLevel.getNextTier(totalXP);
  double get levelProgress => UserLevel.getProgress(totalXP);
  bool get allMissionsCompleted =>
      dailyMissions.isNotEmpty && dailyMissions.every((m) => m.isCompleted);
  int get completedMissionCount =>
      dailyMissions.where((m) => m.isCompleted).length;

  GamificationState copyWith({
    int? totalXP,
    List<DailyMission>? dailyMissions,
    DateTime? missionsDate,
    int? perfectDayCount,
    bool? perfectDayBonusAwarded,
  }) => GamificationState(
    totalXP: totalXP ?? this.totalXP,
    dailyMissions: dailyMissions ?? this.dailyMissions,
    missionsDate: missionsDate ?? this.missionsDate,
    perfectDayCount: perfectDayCount ?? this.perfectDayCount,
    perfectDayBonusAwarded:
        perfectDayBonusAwarded ?? this.perfectDayBonusAwarded,
  );
}

// ── Notifier ──

class GamificationNotifier extends AsyncNotifier<GamificationState> {
  @override
  Future<GamificationState> build() async {
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;

    final prefs = await SharedPreferences.getInstance();

    // Load XP from Supabase (with local cache fallback)
    int xp = prefs.getInt(_keyCachedXP) ?? 0;
    if (userId != null) {
      try {
        final profile = await supabase
            .from('profiles')
            .select('total_xp, perfect_day_count')
            .eq('id', userId)
            .maybeSingle();
        if (profile != null) {
          xp = (profile['total_xp'] as num?)?.toInt() ?? 0;
          final serverPerfect =
              (profile['perfect_day_count'] as num?)?.toInt() ?? 0;
          await prefs.setInt(_keyCachedXP, xp);
          await prefs.setInt(_keyPerfectDayCount, serverPerfect);
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Gamification: failed to load XP: $e');
      }
    }

    // Load perfect day count
    final perfectDayCount = prefs.getInt(_keyPerfectDayCount) ?? 0;

    // Load or generate daily missions
    final storedDateStr = prefs.getString(_keyMissionsDate);
    final todayStr = _dateToString(DateTime.now());
    bool perfectBonusAwarded =
        prefs.getBool(_keyPerfectDayBonusAwarded) ?? false;

    List<DailyMission> missions;

    if (storedDateStr == todayStr) {
      // Same day — restore missions from cache
      missions = _loadMissionsFromPrefs(prefs);
    } else {
      // New day — save yesterday's mission IDs, generate fresh ones
      if (storedDateStr != null) {
        final oldMissions = _loadMissionsFromPrefs(prefs);
        final oldIds = oldMissions.map((m) => m.id).toList();
        await prefs.setStringList(_keyYesterdayMissionIds, oldIds);
      }

      // Reset perfect day bonus for new day
      perfectBonusAwarded = false;
      await prefs.setBool(_keyPerfectDayBonusAwarded, false);

      // Determine user context for mission generation
      final userGoal = _getUserGoal();
      final userLevel = UserLevel.getLevelIndex(xp);
      final yesterdayIds = prefs.getStringList(_keyYesterdayMissionIds);

      missions = MissionPool.generateForToday(
        userGoal: userGoal,
        userLevel: userLevel,
        yesterdayMissionIds: yesterdayIds,
      );

      // Persist new missions
      await _saveMissionsToPrefs(prefs, missions);
      await prefs.setString(_keyMissionsDate, todayStr);
    }

    return GamificationState(
      totalXP: xp,
      dailyMissions: missions,
      missionsDate: DateTime.now(),
      perfectDayCount: perfectDayCount,
      perfectDayBonusAwarded: perfectBonusAwarded,
    );
  }

  // ── Public API ──

  /// Add XP and persist to Supabase + local cache.
  Future<void> addXP(int amount) async {
    final current = state.valueOrNull ?? GamificationState();
    final newXP = current.totalXP + amount;

    // Update state immediately
    state = AsyncData(current.copyWith(totalXP: newXP));

    // Persist locally
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCachedXP, newXP);

    // Persist to Supabase
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId != null) {
      try {
        await supabase
            .from('profiles')
            .update({'total_xp': newXP})
            .eq('id', userId);
      } catch (e) {
        if (kDebugMode) debugPrint('Gamification: failed to save XP: $e');
      }
    }
  }

  /// Update progress for a specific mission type.
  /// Automatically awards XP when a mission is completed.
  Future<void> updateMissionProgress(MissionType type, int newCount) async {
    final current = state.valueOrNull;
    if (current == null) return;

    bool xpAwarded = false;
    final missions = current.dailyMissions.map((m) {
      if (m.type == type && !m.isCompleted) {
        final updated = m.copyWith(currentCount: newCount);
        if (updated.isCompleted) {
          xpAwarded = true;
          // Mark as completed explicitly
          return updated.copyWith(completed: true);
        }
        return updated;
      }
      return m;
    }).toList();

    // Find the mission that was just completed for XP
    DailyMission? completedMission;
    if (xpAwarded) {
      completedMission = missions.firstWhere(
        (m) => m.type == type && m.isCompleted,
      );
    }

    state = AsyncData(current.copyWith(dailyMissions: missions));

    // Save missions to prefs
    final prefs = await SharedPreferences.getInstance();
    await _saveMissionsToPrefs(prefs, missions);

    // Award XP for the completed mission
    if (xpAwarded && completedMission != null) {
      await addXP(completedMission.xpReward);
      // Check for perfect day after awarding
      await checkPerfectDay();
    }
  }

  /// Check if all 3 missions are completed. If so, award +200 XP bonus.
  Future<void> checkPerfectDay() async {
    final current = state.valueOrNull;
    if (current == null) return;
    if (current.perfectDayBonusAwarded) return;
    if (!current.allMissionsCompleted) return;

    // All missions done and bonus not yet awarded — award it!
    final newPerfectCount = current.perfectDayCount + 1;

    state = AsyncData(
      current.copyWith(
        perfectDayBonusAwarded: true,
        perfectDayCount: newPerfectCount,
      ),
    );

    // Persist perfect day bonus flag
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyPerfectDayBonusAwarded, true);
    await prefs.setInt(_keyPerfectDayCount, newPerfectCount);

    // Award bonus XP
    await addXP(XPEvent.perfectDayBonus);

    // Persist perfect day count to Supabase
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId != null) {
      try {
        await supabase
            .from('profiles')
            .update({'perfect_day_count': newPerfectCount})
            .eq('id', userId);

        // Also save to daily_missions table
        final todayStr = _dateToString(DateTime.now());
        await supabase.from('daily_missions').upsert({
          'user_id': userId,
          'mission_date': todayStr,
          'missions': current.dailyMissions.map((m) => m.toJson()).toList(),
          'completion_status': {
            'completed': current.completedMissionCount,
            'total': current.dailyMissions.length,
          },
          'perfect_day': true,
        }, onConflict: 'user_id,mission_date');
      } catch (e) {
        if (kDebugMode) {
          debugPrint('Gamification: failed to save perfect day: $e');
        }
      }
    }
  }

  /// Returns Duration until midnight (for countdown display).
  Duration getMissionsResetDuration() {
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    return midnight.difference(now);
  }

  // ── Private Helpers ──

  String _getUserGoal() {
    try {
      final profile = ref.read(profileProvider).valueOrNull;
      return profile?.goal.name ?? 'mentin';
    } catch (_) {
      return 'mentin';
    }
  }

  static String _dateToString(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  List<DailyMission> _loadMissionsFromPrefs(SharedPreferences prefs) {
    final jsonStr = prefs.getString(_keyMissions);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    try {
      final List<dynamic> list = json.decode(jsonStr) as List<dynamic>;
      return list
          .map((e) => DailyMission.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Gamification: failed to parse cached missions: $e');
      }
      return [];
    }
  }

  Future<void> _saveMissionsToPrefs(
    SharedPreferences prefs,
    List<DailyMission> missions,
  ) async {
    final jsonStr = json.encode(missions.map((m) => m.toJson()).toList());
    await prefs.setString(_keyMissions, jsonStr);
  }
}

// ── Provider ──

final gamificationProvider =
    AsyncNotifierProvider<GamificationNotifier, GamificationState>(
      GamificationNotifier.new,
    );
