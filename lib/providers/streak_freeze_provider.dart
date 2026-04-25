import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';

class StreakFreezeState {
  final int availableFreezes;
  final int maxFreezes;
  final bool freezeActiveToday;
  final int totalFreezesUsed;
  final DateTime? lastFreezeUsed;
  final int longestStreak;
  final bool streakLostToday;
  final int lostStreakLength;

  const StreakFreezeState({
    this.availableFreezes = 0,
    this.maxFreezes = 2,
    this.freezeActiveToday = false,
    this.totalFreezesUsed = 0,
    this.lastFreezeUsed,
    this.longestStreak = 0,
    this.streakLostToday = false,
    this.lostStreakLength = 0,
  });

  StreakFreezeState copyWith({
    int? availableFreezes,
    int? maxFreezes,
    bool? freezeActiveToday,
    int? totalFreezesUsed,
    DateTime? lastFreezeUsed,
    int? longestStreak,
    bool? streakLostToday,
    int? lostStreakLength,
  }) => StreakFreezeState(
    availableFreezes: availableFreezes ?? this.availableFreezes,
    maxFreezes: maxFreezes ?? this.maxFreezes,
    freezeActiveToday: freezeActiveToday ?? this.freezeActiveToday,
    totalFreezesUsed: totalFreezesUsed ?? this.totalFreezesUsed,
    lastFreezeUsed: lastFreezeUsed ?? this.lastFreezeUsed,
    longestStreak: longestStreak ?? this.longestStreak,
    streakLostToday: streakLostToday ?? this.streakLostToday,
    lostStreakLength: lostStreakLength ?? this.lostStreakLength,
  );
}

class StreakFreezeNotifier extends AsyncNotifier<StreakFreezeState> {
  @override
  Future<StreakFreezeState> build() async {
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return const StreakFreezeState();

    try {
      final response = await supabase
          .from('streak_freezes')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (response == null) {
        // Initialize streak freeze record
        await supabase.from('streak_freezes').insert({
          'user_id': userId,
          'available_freezes': 0,
          'total_used': 0,
          'longest_streak': 0,
          'freeze_active_today': false,
        });
        return const StreakFreezeState();
      }

      return StreakFreezeState(
        availableFreezes: (response['available_freezes'] as num?)?.toInt() ?? 0,
        totalFreezesUsed: (response['total_used'] as num?)?.toInt() ?? 0,
        longestStreak: (response['longest_streak'] as num?)?.toInt() ?? 0,
        freezeActiveToday: response['freeze_active_today'] as bool? ?? false,
        lastFreezeUsed: response['last_used_at'] != null
            ? DateTime.parse(response['last_used_at'] as String)
            : null,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('[StreakFreezeProvider] Supabase fetch error: $e');
      return const StreakFreezeState();
    }
  }

  /// Grant weekly freeze for premium users (called on app open)
  Future<void> checkWeeklyFreezeGrant() async {
    final sub = ref.read(subscriptionProvider).valueOrNull;
    if (sub == null || !sub.isPremium) return;

    final current = state.valueOrNull ?? const StreakFreezeState();
    if (current.availableFreezes >= current.maxFreezes) return;

    // Check if it's been a week since last grant (simplified: just ensure they have at least 1)
    // In production, track last_grant_date
    final newFreezes = (current.availableFreezes + 1).clamp(
      0,
      current.maxFreezes,
    );

    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    await supabase
        .from('streak_freezes')
        .update({'available_freezes': newFreezes})
        .eq('user_id', userId);

    state = AsyncData(current.copyWith(availableFreezes: newFreezes));
  }

  /// Activate freeze (auto or manual)
  Future<bool> activateFreeze() async {
    final current = state.valueOrNull ?? const StreakFreezeState();
    if (current.availableFreezes <= 0) return false;

    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return false;

    final now = DateTime.now().toUtc();
    await supabase
        .from('streak_freezes')
        .update({
          'available_freezes': current.availableFreezes - 1,
          'total_used': current.totalFreezesUsed + 1,
          'freeze_active_today': true,
          'last_used_at': now.toIso8601String(),
        })
        .eq('user_id', userId);

    state = AsyncData(
      current.copyWith(
        availableFreezes: current.availableFreezes - 1,
        totalFreezesUsed: current.totalFreezesUsed + 1,
        freezeActiveToday: true,
        lastFreezeUsed: now,
      ),
    );
    return true;
  }

  /// Buy freeze with XP (free users, 200 XP)
  Future<bool> buyFreezeWithXP(int currentXP, Function(int) deductXP) async {
    if (currentXP < 200) return false;
    final current = state.valueOrNull ?? const StreakFreezeState();
    if (current.availableFreezes >= current.maxFreezes) return false;

    await deductXP(200);

    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return false;

    await supabase
        .from('streak_freezes')
        .update({'available_freezes': current.availableFreezes + 1})
        .eq('user_id', userId);

    state = AsyncData(
      current.copyWith(availableFreezes: current.availableFreezes + 1),
    );
    return true;
  }

  /// Update longest streak record
  Future<void> updateLongestStreak(int currentStreak) async {
    final current = state.valueOrNull ?? const StreakFreezeState();
    if (currentStreak <= current.longestStreak) return;

    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    await supabase
        .from('streak_freezes')
        .update({'longest_streak': currentStreak})
        .eq('user_id', userId);

    state = AsyncData(current.copyWith(longestStreak: currentStreak));
  }

  /// Mark streak as lost
  void markStreakLost(int lostLength) {
    final current = state.valueOrNull ?? const StreakFreezeState();
    state = AsyncData(
      current.copyWith(streakLostToday: true, lostStreakLength: lostLength),
    );
  }

  /// Dismiss streak lost overlay
  void dismissStreakLost() {
    final current = state.valueOrNull ?? const StreakFreezeState();
    state = AsyncData(current.copyWith(streakLostToday: false));
  }
}

final streakFreezeProvider =
    AsyncNotifierProvider<StreakFreezeNotifier, StreakFreezeState>(
      StreakFreezeNotifier.new,
    );
