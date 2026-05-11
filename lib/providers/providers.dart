import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../repositories/auth_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/meal_repository.dart';
import '../repositories/recipe_repository.dart';
import '../repositories/wellness_repository.dart';
import '../repositories/weight_repository.dart';
import '../repositories/social_repository.dart';
import '../repositories/achievement_repository.dart';
import '../repositories/water_repository.dart';
import '../repositories/daily_health_repository.dart';
import '../repositories/gym_repository.dart';
import '../repositories/program_repository.dart';
import '../repositories/leaderboard_repository.dart';
import '../repositories/message_repository.dart';
import '../models/leaderboard.dart';
import '../models/profile.dart';
import '../models/workout_program.dart';
import '../models/user_enrollment.dart';
import '../models/gym_session.dart';
import '../models/gym_exercise.dart';
import '../models/report_data.dart';
import '../models/meal.dart';
import '../models/recipe.dart';
import '../models/weight_log.dart';
import '../services/health_service.dart';
import '../services/daily_snapshot_service.dart';
import '../services/meal_pattern_service.dart';
import '../core/utils/longevity_calculator.dart';

// ── Supabase client ──
final supabaseProvider = Provider<SupabaseClient>(
  (ref) => Supabase.instance.client,
);

// ── Repositories ──
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(supabaseProvider)),
);

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(supabaseProvider)),
);

final mealRepositoryProvider = Provider<MealRepository>(
  (ref) => MealRepository(ref.watch(supabaseProvider)),
);

final recipeRepositoryProvider = Provider<RecipeRepository>(
  (ref) => RecipeRepository(ref.watch(supabaseProvider)),
);

final wellnessRepositoryProvider = Provider<WellnessRepository>(
  (ref) => WellnessRepository(ref.watch(supabaseProvider)),
);

final weightRepositoryProvider = Provider<WeightRepository>(
  (ref) => WeightRepository(ref.watch(supabaseProvider)),
);

final socialRepositoryProvider = Provider<SocialRepository>(
  (ref) => SocialRepository(ref.watch(supabaseProvider)),
);

final waterRepositoryProvider = Provider<WaterRepository>(
  (ref) => WaterRepository(ref.watch(supabaseProvider)),
);

final dailyHealthRepositoryProvider = Provider<DailyHealthRepository>(
  (ref) => DailyHealthRepository(ref.watch(supabaseProvider)),
);

final gymRepositoryProvider = Provider<GymRepository>(
  (ref) => GymRepository(ref.watch(supabaseProvider)),
);

final healthServiceProvider = Provider<HealthService>((ref) => HealthService());

final dailySnapshotServiceProvider = Provider<DailySnapshotService>(
  (ref) => DailySnapshotService(
    healthRepo: ref.watch(dailyHealthRepositoryProvider),
    waterRepo: ref.watch(waterRepositoryProvider),
    mealRepo: ref.watch(mealRepositoryProvider),
    wellnessRepo: ref.watch(wellnessRepositoryProvider),
    profileRepo: ref.watch(profileRepositoryProvider),
    healthService: ref.watch(healthServiceProvider),
    gymRepo: ref.watch(gymRepositoryProvider),
  ),
);

// ── Auth State ──
final authStateProvider = StreamProvider<AuthState>(
  (ref) => ref.watch(authRepositoryProvider).authStateChanges,
);

final currentUserIdProvider = Provider<String?>(
  (ref) => ref.watch(authRepositoryProvider).userId,
);

/// Pending profile collected during onboarding BEFORE account creation.
final pendingOnboardingProfileProvider = StateProvider<Profile?>((ref) => null);

/// Name provided by Apple Sign In — used to pre-fill onboarding name field
/// so the user is not asked to re-enter information Apple already supplied.
final appleProvidedNameProvider = StateProvider<String?>((ref) => null);

// ── Profile ──
final profileProvider = AsyncNotifierProvider<ProfileNotifier, Profile?>(
  ProfileNotifier.new,
);

class ProfileNotifier extends AsyncNotifier<Profile?> {
  @override
  Future<Profile?> build() async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return null;
    try {
      return await ref.read(profileRepositoryProvider).getProfile(userId);
    } catch (e) {
      if (kDebugMode) debugPrint('Profile fetch error: $e');
      return null;
    }
  }

  Future<void> saveProfile(Profile profile) async {
    final repo = ref.read(profileRepositoryProvider);
    await repo.createProfile(profile);
    state = AsyncValue.data(profile);
  }

  Future<void> updateProfile(Profile profile) async {
    final repo = ref.read(profileRepositoryProvider);
    await repo.updateProfile(profile);
    state = AsyncValue.data(profile);
  }

  void refresh() => ref.invalidateSelf();
}

// ── Today's Meals ──
final todayMealsProvider =
    AsyncNotifierProvider<TodayMealsNotifier, List<Meal>>(
      TodayMealsNotifier.new,
    );

class TodayMealsNotifier extends AsyncNotifier<List<Meal>> {
  @override
  Future<List<Meal>> build() async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return [];
    try {
      return await ref.read(mealRepositoryProvider).getTodayMeals(userId);
    } catch (e) {
      if (kDebugMode) debugPrint('Today meals fetch error: $e');
      return [];
    }
  }

  Future<void> addMeal(Meal meal) async {
    final current = state.value ?? [];
    state = AsyncValue.data([...current, meal]);

    // Check achievements after adding a meal
    _checkAchievements();
  }

  void _checkAchievements() {
    Future.microtask(() async {
      try {
        final unlocked = await ref
            .read(unlockedAchievementsProvider.notifier)
            .checkAndUnlock();
        if (unlocked.isNotEmpty) {
          ref.read(achievementPopupProvider.notifier).state = unlocked.first;
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Achievement check error: $e');
      }
    });
  }

  Future<void> removeMeal(String mealId) async {
    await ref.read(mealRepositoryProvider).deleteMeal(mealId);
    final current = state.value ?? [];
    state = AsyncValue.data(current.where((m) => m.id != mealId).toList());
  }

  void refresh() => ref.invalidateSelf();
}

// ── Today's calorie totals ──
final todayCaloriesProvider = Provider<int>((ref) {
  final meals = ref.watch(todayMealsProvider).value ?? [];
  return meals.fold(0, (sum, m) => sum + m.totalCalories);
});

final todayProteinProvider = Provider<double>((ref) {
  final meals = ref.watch(todayMealsProvider).value ?? [];
  return meals.fold(0.0, (sum, m) => sum + m.totalProtein);
});

final todayCarbsProvider = Provider<double>((ref) {
  final meals = ref.watch(todayMealsProvider).value ?? [];
  return meals.fold(0.0, (sum, m) => sum + m.totalCarbs);
});

final todayFatProvider = Provider<double>((ref) {
  final meals = ref.watch(todayMealsProvider).value ?? [];
  return meals.fold(0.0, (sum, m) => sum + m.totalFat);
});

// ── Recipes ──
final recipesProvider = AsyncNotifierProvider<RecipesNotifier, List<Recipe>>(
  RecipesNotifier.new,
);

class RecipesNotifier extends AsyncNotifier<List<Recipe>> {
  @override
  Future<List<Recipe>> build() async {
    return ref.read(recipeRepositoryProvider).getRecipes();
  }

  Future<void> search({String? category, String? query}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(recipeRepositoryProvider)
          .getRecipes(category: category, search: query),
    );
  }

  void refresh() => ref.invalidateSelf();
}

// ── Wellness completions ──
final todayWellnessProvider = FutureProvider<Set<String>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return {};
  try {
    return await ref
        .read(wellnessRepositoryProvider)
        .getTodayCompletions(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Wellness fetch error: $e');
    return {};
  }
});

// ── Weight logs ──
final weightLogsProvider = FutureProvider<List<WeightLog>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  try {
    return await ref.read(weightRepositoryProvider).getWeightLogs(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Weight logs fetch error: $e');
    return [];
  }
});

// ── Stats ──
final totalMealsLoggedProvider = FutureProvider<int>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  try {
    return await ref.read(mealRepositoryProvider).totalMealsLogged(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Total meals fetch error: $e');
    return 0;
  }
});

final averageCaloriesProvider = FutureProvider<double>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  try {
    return await ref.read(mealRepositoryProvider).averageCalories(userId, 7);
  } catch (e) {
    if (kDebugMode) debugPrint('Average calories fetch error: $e');
    return 0;
  }
});

// ── Active days (days with at least one meal) ──
final activeDaysProvider = FutureProvider<int>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  try {
    final meals = await ref
        .read(mealRepositoryProvider)
        .getMealsForDateRange(
          userId,
          DateTime.now().subtract(const Duration(days: 365)),
          DateTime.now().add(const Duration(days: 1)),
        );
    final uniqueDays = meals
        .map((m) => '${m.loggedAt.year}-${m.loggedAt.month}-${m.loggedAt.day}')
        .toSet();
    return uniqueDays.length;
  } catch (e) {
    if (kDebugMode) debugPrint('Active days fetch error: $e');
    return 0;
  }
});

// ── Social ──

/// Check if current user follows a specific user.
final isFollowingProvider = FutureProvider.family<bool, String>((
  ref,
  targetId,
) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return false;
  return ref.read(socialRepositoryProvider).isFollowing(userId, targetId);
});

/// Get a user's profile by ID.
final userProfileProvider = FutureProvider.family<Profile?, String>((
  ref,
  userId,
) async {
  return ref.read(socialRepositoryProvider).getUserProfile(userId);
});

/// Sort mode for community recipes: 'popular', 'rating', 'new'.
final communitySortProvider = StateProvider<String>((ref) => 'popular');

/// Get community recipes (public, sorted by selected mode).
final communityRecipesProvider = FutureProvider<List<Recipe>>((ref) async {
  final sortBy = ref.watch(communitySortProvider);
  final data = await ref
      .read(socialRepositoryProvider)
      .getCommunityRecipes(sortBy: sortBy);
  return data.map((json) => Recipe.fromJson(json)).toList();
});

/// Get ratings for a recipe.
final recipeRatingsProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((
      ref,
      recipeId,
    ) async {
      return ref.read(recipeRepositoryProvider).getRecipeRatings(recipeId);
    });

/// Get current user's rating for a recipe.
final userRatingProvider = FutureProvider.family<Map<String, dynamic>?, String>(
  (ref, recipeId) async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return null;
    return ref.read(recipeRepositoryProvider).getUserRating(recipeId, userId);
  },
);

/// Get recipes by a specific user.
final userRecipesProvider = FutureProvider.family<List<Recipe>, String>((
  ref,
  userId,
) async {
  final data = await ref.read(socialRepositoryProvider).getUserRecipes(userId);
  return data.map((json) => Recipe.fromJson(json)).toList();
});

/// Search users by name.
final userSearchProvider = FutureProvider.family<List<Profile>, String>((
  ref,
  query,
) async {
  if (query.trim().isEmpty) return [];
  return ref.read(socialRepositoryProvider).searchUsers(query);
});

/// Get followers list.
final followersProvider = FutureProvider.family<List<Profile>, String>((
  ref,
  userId,
) async {
  return ref.read(socialRepositoryProvider).getFollowers(userId);
});

/// Get following list.
final followingProvider = FutureProvider.family<List<Profile>, String>((
  ref,
  userId,
) async {
  return ref.read(socialRepositoryProvider).getFollowing(userId);
});

// ── Reports ──

final weeklyReportProvider = FutureProvider<ReportData>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return ReportData.empty(7);
  try {
    final repo = ref.read(mealRepositoryProvider);
    final profile = ref.read(profileProvider).valueOrNull;

    final now = DateTime.now();
    final weekStart = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 6));
    final weekEnd = DateTime(
      now.year,
      now.month,
      now.day,
    ).add(const Duration(days: 1));
    final prevStart = weekStart.subtract(const Duration(days: 7));

    final meals = await repo.getMealsForDateRange(userId, weekStart, weekEnd);
    final prevMeals = await repo.getMealsForDateRange(
      userId,
      prevStart,
      weekStart,
    );

    return ReportData.compute(
      meals: meals,
      previousMeals: prevMeals,
      periodDays: 7,
      calorieTarget: profile?.dailyCalorieTarget ?? 2000,
      proteinTarget: profile?.proteinTarget ?? 150,
      carbsTarget: profile?.carbsTarget ?? 200,
      fatTarget: profile?.fatTarget ?? 65,
    );
  } catch (e) {
    if (kDebugMode) debugPrint('Weekly report fetch error: $e');
    return ReportData.empty(7);
  }
});

final monthlyReportProvider = FutureProvider<ReportData>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return ReportData.empty(30);
  try {
    final repo = ref.read(mealRepositoryProvider);
    final profile = ref.read(profileProvider).valueOrNull;

    final now = DateTime.now();
    final monthStart = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 29));
    final monthEnd = DateTime(
      now.year,
      now.month,
      now.day,
    ).add(const Duration(days: 1));
    final prevStart = monthStart.subtract(const Duration(days: 30));

    final meals = await repo.getMealsForDateRange(userId, monthStart, monthEnd);
    final prevMeals = await repo.getMealsForDateRange(
      userId,
      prevStart,
      monthStart,
    );

    return ReportData.compute(
      meals: meals,
      previousMeals: prevMeals,
      periodDays: 30,
      calorieTarget: profile?.dailyCalorieTarget ?? 2000,
      proteinTarget: profile?.proteinTarget ?? 150,
      carbsTarget: profile?.carbsTarget ?? 200,
      fatTarget: profile?.fatTarget ?? 65,
    );
  } catch (e) {
    if (kDebugMode) debugPrint('Monthly report fetch error: $e');
    return ReportData.empty(30);
  }
});

// ── Water ──

final todayWaterProvider = AsyncNotifierProvider<TodayWaterNotifier, int>(
  TodayWaterNotifier.new,
);

class TodayWaterNotifier extends AsyncNotifier<int> {
  @override
  Future<int> build() async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return 0;
    try {
      final repo = ref.read(waterRepositoryProvider);
      final log = await repo.getWaterLog(userId, DateTime.now());
      return log?.glasses ?? 0;
    } catch (e) {
      if (kDebugMode) debugPrint('Water log fetch error: $e');
      return 0;
    }
  }

  Future<void> updateGlasses(int glasses) async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    final profile = ref.read(profileProvider).valueOrNull;
    final target = profile?.waterGoalGlasses ?? 8;
    final previous = state.valueOrNull ?? 0;
    state = AsyncValue.data(glasses);
    try {
      await ref
          .read(waterRepositoryProvider)
          .upsertWaterLog(
            userId: userId,
            glasses: glasses,
            target: target,
            date: DateTime.now(),
          );
    } catch (e) {
      // Revert on failure
      state = AsyncValue.data(previous);
      if (kDebugMode) debugPrint('Water save error: $e');
    }
  }
}

// ── Manual Sleep ──

final manualSleepProvider = AsyncNotifierProvider<ManualSleepNotifier, double?>(
  ManualSleepNotifier.new,
);

class ManualSleepNotifier extends AsyncNotifier<double?> {
  @override
  Future<double?> build() async {
    final service = ref.read(dailySnapshotServiceProvider);
    return service.getManualSleepHours();
  }

  Future<void> logSleep(double hours) async {
    final service = ref.read(dailySnapshotServiceProvider);
    await service.saveManualSleepHours(hours);
    state = AsyncValue.data(hours);
    // Re-capture the longevity score with new sleep data
    ref.invalidate(longevityScoreProvider);
  }
}

// ── Longevity Score ──

final longevityScoreProvider = FutureProvider<LongevityResult>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return LongevityResult.empty;
  try {
    final service = ref.read(dailySnapshotServiceProvider);
    return await service
        .captureAndScore(userId)
        .timeout(const Duration(seconds: 15));
  } catch (e) {
    if (kDebugMode) debugPrint('Longevity score error: $e');
    return LongevityResult.empty;
  }
});

// ── Achievements ──

final achievementRepositoryProvider = Provider<AchievementRepository>(
  (ref) => AchievementRepository(ref.watch(supabaseProvider)),
);

/// Currently unlocked achievements for the logged-in user.
final unlockedAchievementsProvider =
    AsyncNotifierProvider<UnlockedAchievementsNotifier, Set<String>>(
      UnlockedAchievementsNotifier.new,
    );

/// Provider that holds the key of achievement to show popup for.
final achievementPopupProvider = StateProvider<String?>((ref) => null);

class UnlockedAchievementsNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return {};
    return ref
        .read(achievementRepositoryProvider)
        .getUnlockedAchievements(userId);
  }

  /// Check all achievement conditions and unlock any new ones.
  /// Returns list of newly unlocked keys (for popup).
  Future<List<String>> checkAndUnlock() async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return [];

    final repo = ref.read(achievementRepositoryProvider);
    final current = state.valueOrNull ?? {};
    final newlyUnlocked = <String>[];

    // Gather stats
    final profile = ref.read(profileProvider).valueOrNull;
    final totalMeals = ref.read(totalMealsLoggedProvider).valueOrNull ?? 0;
    final streak = profile?.currentStreak ?? 0;

    final checks = <String, bool>{
      'first_meal': totalMeals >= 1,
      'streak_7': streak >= 7,
      'streak_30': streak >= 30,
      'meals_100': totalMeals >= 100,
    };

    // Check recipe & follow (async)
    try {
      final recipeCount = await repo.userRecipeCount(userId);
      checks['first_recipe'] = recipeCount >= 1;
    } catch (e) {
      if (kDebugMode) debugPrint('Achievement check (first_recipe) error: $e');
    }

    try {
      final hasFollow = await repo.hasFollowed(userId);
      checks['first_follow'] = hasFollow;
    } catch (e) {
      if (kDebugMode) debugPrint('Achievement check (first_follow) error: $e');
    }

    for (final entry in checks.entries) {
      if (entry.value && !current.contains(entry.key)) {
        await repo.unlockAchievement(userId, entry.key);
        newlyUnlocked.add(entry.key);
      }
    }

    if (newlyUnlocked.isNotEmpty) {
      state = AsyncValue.data({...current, ...newlyUnlocked});
    }

    return newlyUnlocked;
  }
}

// ── Meal Patterns ──

final mealPatternServiceProvider = Provider<MealPatternService>(
  (ref) => MealPatternService(ref.watch(supabaseProvider)),
);

final mealPatternsProvider = FutureProvider<List<MealPattern>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  try {
    return await ref.read(mealPatternServiceProvider).getPatterns(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Meal patterns fetch error: $e');
    return [];
  }
});

final mealSuggestionProvider = Provider<MealPattern?>((ref) {
  final patterns = ref.watch(mealPatternsProvider).valueOrNull ?? [];
  if (patterns.isEmpty) return null;
  return ref.read(mealPatternServiceProvider).getSuggestionForNow(patterns);
});

// ── Comments ──

/// Get comments for a recipe.
final recipeCommentsProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((
      ref,
      recipeId,
    ) async {
      return ref.read(socialRepositoryProvider).getComments(recipeId);
    });

// ── Liked Recipes ──

/// Set of recipe IDs the current user has liked.
final likedRecipeIdsProvider = FutureProvider<Set<String>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return {};
  try {
    return await ref.read(recipeRepositoryProvider).getUserLikedRecipeIds(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('[likedRecipeIdsProvider] error: $e');
    return {};
  }
});

// ── Saved Recipes ──

/// Check if a recipe is saved.
final isRecipeSavedProvider = FutureProvider.family<bool, String>((
  ref,
  recipeId,
) async {
  return ref.read(socialRepositoryProvider).isRecipeSaved(recipeId);
});

// ── Activity Feed ──

/// Get activity feed for current user.
final activityFeedProvider = FutureProvider<List<Map<String, dynamic>>>((
  ref,
) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  return ref.read(socialRepositoryProvider).getActivityFeed();
});

/// Get unread activity count.
final unreadActivityCountProvider = FutureProvider<int>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  return ref.read(socialRepositoryProvider).getUnreadCount();
});

// ── Gym ──

// Exercise library (all exercises, cached)
final exerciseLibraryProvider = FutureProvider<List<GymExercise>>((ref) async {
  try {
    return await ref.read(gymRepositoryProvider).getExercises();
  } catch (e) {
    if (kDebugMode) debugPrint('Exercise library fetch error: $e');
    return [];
  }
});

// Exercise library filtered by muscle group
final exercisesByGroupProvider =
    FutureProvider.family<List<GymExercise>, String?>((ref, muscleGroup) {
      return ref
          .read(gymRepositoryProvider)
          .getExercises(muscleGroup: muscleGroup);
    });

// User's workout templates
final workoutTemplatesProvider = FutureProvider<List<WorkoutTemplate>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  return ref.read(gymRepositoryProvider).getTemplates(userId);
});

// Active workout session
final activeWorkoutProvider =
    AsyncNotifierProvider<ActiveWorkoutNotifier, ActiveWorkoutState>(
      ActiveWorkoutNotifier.new,
    );

class ActiveWorkoutState {
  final GymSession? session;
  final Map<String, List<WorkoutSet>> setsByExercise; // exerciseId -> sets
  final Map<String, GymExercise> exerciseMap; // exerciseId -> exercise info
  final Map<String, List<WorkoutSet>>
  previousSets; // exerciseId -> previous workout's sets
  final List<String> exerciseOrder; // ordered exercise IDs
  final int elapsedSeconds;
  // Program tracking
  final String? programEnrollmentId;
  final String? programDayId;
  final int? programPhaseNumber;
  final int? programWeekNumber;
  final int? programDayNumber;

  const ActiveWorkoutState({
    this.session,
    this.setsByExercise = const {},
    this.exerciseMap = const {},
    this.previousSets = const {},
    this.exerciseOrder = const [],
    this.elapsedSeconds = 0,
    this.programEnrollmentId,
    this.programDayId,
    this.programPhaseNumber,
    this.programWeekNumber,
    this.programDayNumber,
  });

  bool get isActive => session != null && session!.isActive;
  bool get isFromProgram => programEnrollmentId != null;

  ActiveWorkoutState copyWith({
    GymSession? session,
    Map<String, List<WorkoutSet>>? setsByExercise,
    Map<String, GymExercise>? exerciseMap,
    Map<String, List<WorkoutSet>>? previousSets,
    List<String>? exerciseOrder,
    int? elapsedSeconds,
    String? programEnrollmentId,
    String? programDayId,
    int? programPhaseNumber,
    int? programWeekNumber,
    int? programDayNumber,
  }) {
    return ActiveWorkoutState(
      session: session ?? this.session,
      setsByExercise: setsByExercise ?? this.setsByExercise,
      exerciseMap: exerciseMap ?? this.exerciseMap,
      previousSets: previousSets ?? this.previousSets,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      programEnrollmentId: programEnrollmentId ?? this.programEnrollmentId,
      programDayId: programDayId ?? this.programDayId,
      programPhaseNumber: programPhaseNumber ?? this.programPhaseNumber,
      programWeekNumber: programWeekNumber ?? this.programWeekNumber,
      programDayNumber: programDayNumber ?? this.programDayNumber,
    );
  }
}

class ActiveWorkoutNotifier extends AsyncNotifier<ActiveWorkoutState> {
  @override
  Future<ActiveWorkoutState> build() async {
    // Check for existing active session on app start
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return const ActiveWorkoutState();

    final repo = ref.read(gymRepositoryProvider);
    final activeSession = await repo.getActiveSession(userId);
    if (activeSession == null) return const ActiveWorkoutState();

    // Resume active session - load its sets
    final sets = await repo.getSetsForSession(activeSession.id);

    // Group sets by exercise
    final setsByExercise = <String, List<WorkoutSet>>{};
    final exerciseIds = <String>{};
    final exerciseOrder = <String>[];

    for (final s in sets) {
      exerciseIds.add(s.exerciseId);
      setsByExercise.putIfAbsent(s.exerciseId, () => []).add(s);
      if (!exerciseOrder.contains(s.exerciseId)) {
        exerciseOrder.add(s.exerciseId);
      }
    }

    // Load exercise info for all exercises in this session
    final allExercises = await repo.getExercises();
    final exerciseMap = <String, GymExercise>{};
    for (final e in allExercises) {
      if (exerciseIds.contains(e.id)) {
        exerciseMap[e.id] = e;
      }
    }

    // Load previous sets for each exercise
    final previousSets = <String, List<WorkoutSet>>{};
    for (final exerciseId in exerciseIds) {
      final prev = await repo.getPreviousSetsForExercise(userId, exerciseId);
      if (prev.isNotEmpty) previousSets[exerciseId] = prev;
    }

    return ActiveWorkoutState(
      session: activeSession,
      setsByExercise: setsByExercise,
      exerciseMap: exerciseMap,
      previousSets: previousSets,
      exerciseOrder: exerciseOrder,
    );
  }

  /// Start a new workout (from template or freestyle)
  Future<void> startWorkout({
    required String name,
    WorkoutTemplate? template,
  }) async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    final repo = ref.read(gymRepositoryProvider);

    final session = await repo.startSession(
      userId: userId,
      name: name,
      templateId: template?.id,
    );

    // If from template, pre-populate exercises and empty sets
    if (template != null) {
      final exercises = await repo.getExercises();
      final exerciseMap = {for (final e in exercises) e.id: e};
      final setsByExercise = <String, List<WorkoutSet>>{};
      final previousSets = <String, List<WorkoutSet>>{};
      final exerciseOrder = <String>[];

      for (final te in template.exercises) {
        exerciseOrder.add(te.exerciseId);
        final sets = <WorkoutSet>[];
        for (int i = 1; i <= te.targetSets; i++) {
          final set = await repo.addSet(
            WorkoutSet(
              id: '',
              sessionId: session.id,
              exerciseId: te.exerciseId,
              setNumber: i,
              setType: 'normal',
              weight: te.targetWeight,
              reps: int.tryParse(te.targetReps) ?? 0,
              isCompleted: false,
              isPr: false,
            ),
          );
          sets.add(set);
        }
        setsByExercise[te.exerciseId] = sets;

        // Load previous sets for this exercise
        final prev = await repo.getPreviousSetsForExercise(
          userId,
          te.exerciseId,
        );
        if (prev.isNotEmpty) previousSets[te.exerciseId] = prev;
      }

      state = AsyncData(
        ActiveWorkoutState(
          session: session,
          setsByExercise: setsByExercise,
          exerciseMap: exerciseMap,
          previousSets: previousSets,
          exerciseOrder: exerciseOrder,
        ),
      );
    } else {
      state = AsyncData(ActiveWorkoutState(session: session));
    }
  }

  /// Add an exercise to the current workout
  Future<void> addExercise(GymExercise exercise, {int initialSets = 3}) async {
    final current = state.value;
    if (current == null || current.session == null) return;

    final repo = ref.read(gymRepositoryProvider);
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    // Create initial empty sets for the exercise
    final sets = <WorkoutSet>[];
    for (int i = 1; i <= initialSets; i++) {
      final set = await repo.addSet(
        WorkoutSet(
          id: '',
          sessionId: current.session!.id,
          exerciseId: exercise.id,
          setNumber: i,
          setType: 'normal',
          isCompleted: false,
          isPr: false,
        ),
      );
      sets.add(set);
    }

    // Load previous sets for this exercise
    final prev = await repo.getPreviousSetsForExercise(userId, exercise.id);

    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    );
    newSetsByExercise[exercise.id] = sets;

    final newExerciseMap = Map<String, GymExercise>.from(current.exerciseMap);
    newExerciseMap[exercise.id] = exercise;

    final newPreviousSets = Map<String, List<WorkoutSet>>.from(
      current.previousSets,
    );
    if (prev.isNotEmpty) newPreviousSets[exercise.id] = prev;

    final newOrder = List<String>.from(current.exerciseOrder)..add(exercise.id);

    state = AsyncData(
      current.copyWith(
        setsByExercise: newSetsByExercise,
        exerciseMap: newExerciseMap,
        previousSets: newPreviousSets,
        exerciseOrder: newOrder,
      ),
    );
  }

  /// Add a set to an exercise
  Future<void> addSet(String exerciseId) async {
    final current = state.value;
    if (current == null || current.session == null) return;

    final repo = ref.read(gymRepositoryProvider);
    final existingSets = current.setsByExercise[exerciseId] ?? [];
    final nextSetNumber = existingSets.isEmpty
        ? 1
        : existingSets.map((s) => s.setNumber).reduce((a, b) => a > b ? a : b) +
              1;

    final set = await repo.addSet(
      WorkoutSet(
        id: '',
        sessionId: current.session!.id,
        exerciseId: exerciseId,
        setNumber: nextSetNumber,
        setType: 'normal',
        isCompleted: false,
        isPr: false,
      ),
    );

    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    );
    newSetsByExercise[exerciseId] = [...existingSets, set];

    state = AsyncData(current.copyWith(setsByExercise: newSetsByExercise));
  }

  /// Update set data (weight, reps)
  Future<void> updateSet(
    String setId, {
    double? weight,
    int? reps,
    String? setType,
  }) async {
    final current = state.value;
    if (current == null) return;

    final repo = ref.read(gymRepositoryProvider);

    // Find the set across all exercises
    String? targetExerciseId;
    WorkoutSet? targetSet;
    for (final entry in current.setsByExercise.entries) {
      for (final s in entry.value) {
        if (s.id == setId) {
          targetExerciseId = entry.key;
          targetSet = s;
          break;
        }
      }
      if (targetSet != null) break;
    }

    if (targetSet == null || targetExerciseId == null) return;

    final updated = targetSet.copyWith(
      weight: weight ?? targetSet.weight,
      reps: reps ?? targetSet.reps,
      setType: setType ?? targetSet.setType,
    );

    await repo.updateSet(updated);

    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    );
    newSetsByExercise[targetExerciseId] = newSetsByExercise[targetExerciseId]!
        .map((s) => s.id == setId ? updated : s)
        .toList();

    state = AsyncData(current.copyWith(setsByExercise: newSetsByExercise));
  }

  /// Complete a set (mark checkmark)
  Future<bool> completeSet(
    String setId,
    String exerciseId,
    double? weight,
    int? reps,
  ) async {
    final current = state.value;
    if (current == null) return false;

    final repo = ref.read(gymRepositoryProvider);
    final isPr = await repo.completeSet(setId, weight, reps);

    // Update set in local state
    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    );
    final exerciseSets = newSetsByExercise[exerciseId];
    if (exerciseSets != null) {
      newSetsByExercise[exerciseId] = exerciseSets
          .map(
            (s) => s.id == setId
                ? s.copyWith(
                    isCompleted: true,
                    weight: weight ?? s.weight,
                    reps: reps ?? s.reps,
                    isPr: isPr,
                  )
                : s,
          )
          .toList();
    }

    state = AsyncData(current.copyWith(setsByExercise: newSetsByExercise));
    return isPr;
  }

  /// Remove a set
  Future<void> removeSet(String setId, String exerciseId) async {
    final current = state.value;
    if (current == null) return;

    final repo = ref.read(gymRepositoryProvider);
    await repo.deleteSet(setId);

    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    );
    final exerciseSets = newSetsByExercise[exerciseId];
    if (exerciseSets != null) {
      newSetsByExercise[exerciseId] = exerciseSets
          .where((s) => s.id != setId)
          .toList();
    }

    state = AsyncData(current.copyWith(setsByExercise: newSetsByExercise));
  }

  /// Remove an exercise from workout
  Future<void> removeExercise(String exerciseId) async {
    final current = state.value;
    if (current == null) return;

    final repo = ref.read(gymRepositoryProvider);

    // Delete all sets for this exercise
    final exerciseSets = current.setsByExercise[exerciseId] ?? [];
    for (final s in exerciseSets) {
      await repo.deleteSet(s.id);
    }

    final newSetsByExercise = Map<String, List<WorkoutSet>>.from(
      current.setsByExercise,
    )..remove(exerciseId);
    final newExerciseMap = Map<String, GymExercise>.from(current.exerciseMap)
      ..remove(exerciseId);
    final newPreviousSets = Map<String, List<WorkoutSet>>.from(
      current.previousSets,
    )..remove(exerciseId);
    final newOrder = List<String>.from(current.exerciseOrder)
      ..remove(exerciseId);

    state = AsyncData(
      current.copyWith(
        setsByExercise: newSetsByExercise,
        exerciseMap: newExerciseMap,
        previousSets: newPreviousSets,
        exerciseOrder: newOrder,
      ),
    );
  }

  /// Start a workout from a program day
  Future<void> startProgramWorkout({
    required ProgramDay programDay,
    required UserEnrollment enrollment,
  }) async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    final repo = ref.read(gymRepositoryProvider);

    final session = await repo.startSession(
      userId: userId,
      name: programDay.name,
    );

    final exercises = await repo.getExercises();
    final exerciseMap = {for (final e in exercises) e.id: e};
    final setsByExercise = <String, List<WorkoutSet>>{};
    final previousSets = <String, List<WorkoutSet>>{};
    final exerciseOrder = <String>[];

    for (final pe in programDay.exercises) {
      exerciseOrder.add(pe.exerciseId);
      final sets = <WorkoutSet>[];
      final repsInt = int.tryParse(pe.targetReps.split('-').first) ?? 0;
      for (int i = 1; i <= pe.targetSets; i++) {
        final set = await repo.addSet(
          WorkoutSet(
            id: '',
            sessionId: session.id,
            exerciseId: pe.exerciseId,
            setNumber: i,
            setType: 'normal',
            reps: repsInt,
            isCompleted: false,
            isPr: false,
          ),
        );
        sets.add(set);
      }
      setsByExercise[pe.exerciseId] = sets;

      final prev = await repo.getPreviousSetsForExercise(userId, pe.exerciseId);
      if (prev.isNotEmpty) previousSets[pe.exerciseId] = prev;
    }

    state = AsyncData(
      ActiveWorkoutState(
        session: session,
        setsByExercise: setsByExercise,
        exerciseMap: exerciseMap,
        previousSets: previousSets,
        exerciseOrder: exerciseOrder,
        programEnrollmentId: enrollment.id,
        programDayId: programDay.id,
        programPhaseNumber: enrollment.currentPhase,
        programWeekNumber: enrollment.currentWeek,
        programDayNumber: enrollment.currentDay,
      ),
    );
  }

  /// Finish the workout
  Future<GymSession> finishWorkout() async {
    final repo = ref.read(gymRepositoryProvider);
    final current = state.valueOrNull;
    if (current == null) throw StateError('No active workout to finish');
    final session = current.session;
    if (session == null) throw StateError('Workout has no active session');
    final finished = await repo.finishSession(session.id);

    // If this workout is from a program, log completion and advance
    if (current.isFromProgram) {
      try {
        final programRepo = ref.read(programRepositoryProvider);
        await programRepo.logProgramWorkout(
          enrollmentId: current.programEnrollmentId!,
          sessionId: session.id,
          programDayId: current.programDayId!,
          phaseNumber: current.programPhaseNumber!,
          weekNumber: current.programWeekNumber!,
          dayNumber: current.programDayNumber!,
        );

        // Advance to next day
        final enrollmentUserId = ref.read(currentUserIdProvider);
        if (enrollmentUserId == null) return finished;
        final enrollment = await programRepo.getActiveEnrollment(
          enrollmentUserId,
        );
        if (enrollment != null) {
          final program = await ref
              .read(programRepositoryProvider)
              .getProgramWithDetails(enrollment.programId);

          final phaseIdx = (enrollment.currentPhase - 1).clamp(
            0,
            program.phases.length - 1,
          );
          final phase = program.phases[phaseIdx];
          final totalDaysInPhase = phase.days.length;

          int nextDay = enrollment.currentDay + 1;
          int nextWeek = enrollment.currentWeek;
          int nextPhase = enrollment.currentPhase;

          if (nextDay > totalDaysInPhase) {
            nextDay = 1;
            nextWeek++;
          }
          if (nextWeek > phase.durationWeeks) {
            nextWeek = 1;
            nextPhase++;
          }

          if (nextPhase > program.phases.length) {
            // Program completed!
            await programRepo.updateEnrollmentProgress(
              enrollment.id,
              status: 'completed',
            );
          } else {
            await programRepo.updateEnrollmentProgress(
              enrollment.id,
              phase: nextPhase,
              week: nextWeek,
              day: nextDay,
            );
          }
        }

        ref.invalidate(activeEnrollmentProvider);
        ref.invalidate(programCompletedDaysProvider);
      } catch (e) {
        if (kDebugMode) debugPrint('[WorkoutProvider] program logging error: $e');
      }
    }

    state = const AsyncData(ActiveWorkoutState());
    ref.invalidate(workoutHistoryProvider);
    return finished;
  }

  /// Cancel/discard the workout
  Future<void> cancelWorkout() async {
    final repo = ref.read(gymRepositoryProvider);
    final session = state.value?.session;
    if (session != null) await repo.deleteSession(session.id);
    state = const AsyncData(ActiveWorkoutState());
  }
}

// Workout history (paginated)
final workoutHistoryProvider = FutureProvider<List<GymSession>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  try {
    return await ref.read(gymRepositoryProvider).getSessionHistory(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Workout history fetch error: $e');
    return [];
  }
});

// PRs for a specific exercise
final exercisePRsProvider = FutureProvider.family<List<PersonalRecord>, String>(
  (ref, exerciseId) {
    final userId = ref.watch(currentUserIdProvider);
    if (userId == null) return [];
    return ref
        .read(gymRepositoryProvider)
        .getPRsForExercise(userId, exerciseId);
  },
);

// Exercise history (for charts)
final exerciseHistoryProvider =
    FutureProvider.family<List<Map<String, dynamic>>, String>((
      ref,
      exerciseId,
    ) {
      final userId = ref.watch(currentUserIdProvider);
      if (userId == null) return [];
      return ref
          .read(gymRepositoryProvider)
          .getExerciseHistory(userId, exerciseId);
    });

// Gym stats
final gymStatsProvider = FutureProvider<GymStats>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return const GymStats();
  try {
    final repo = ref.read(gymRepositoryProvider);
    final totalWorkouts = await repo.getTotalWorkouts(userId);
    final totalVolume = await repo.getTotalVolume(userId);
    final streak = await repo.getWorkoutStreak(userId);
    return GymStats(
      totalWorkouts: totalWorkouts,
      totalVolume: totalVolume,
      streak: streak,
    );
  } catch (e) {
    if (kDebugMode) debugPrint('Gym stats fetch error: $e');
    return const GymStats();
  }
});

class GymStats {
  final int totalWorkouts;
  final double totalVolume;
  final int streak;
  const GymStats({
    this.totalWorkouts = 0,
    this.totalVolume = 0,
    this.streak = 0,
  });

  static const empty = GymStats();

  String get formattedVolume {
    if (totalVolume >= 1000000) {
      return '${(totalVolume / 1000000).toStringAsFixed(1)}M kg';
    } else if (totalVolume >= 1000) {
      return '${(totalVolume / 1000).toStringAsFixed(1)}K kg';
    }
    return '${totalVolume.toStringAsFixed(0)} kg';
  }
}

// ── Workout Programs ──

final programRepositoryProvider = Provider<ProgramRepository>(
  (ref) => ProgramRepository(ref.watch(supabaseProvider)),
);

// All available programs (filtered by user's profile)
final availableProgramsProvider = FutureProvider<List<WorkoutProgram>>((
  ref,
) async {
  final profile = ref.watch(profileProvider).valueOrNull;
  if (profile == null) {
    return ref.read(programRepositoryProvider).getAllPrograms();
  }
  return ref
      .read(programRepositoryProvider)
      .getPrograms(gender: profile.sex.name);
});

// Active enrollment for current user
final activeEnrollmentProvider = FutureProvider<UserEnrollment?>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return null;
  try {
    return await ref
        .read(programRepositoryProvider)
        .getActiveEnrollment(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('Active enrollment fetch error: $e');
    return null;
  }
});

// Program detail with all phases/days/exercises
final programDetailProvider = FutureProvider.family<WorkoutProgram, String>((
  ref,
  programId,
) {
  return ref.read(programRepositoryProvider).getProgramWithDetails(programId);
});

// Completed days count for active enrollment
final programCompletedDaysProvider = FutureProvider<int>((ref) async {
  final enrollment = ref.watch(activeEnrollmentProvider).valueOrNull;
  if (enrollment == null) return 0;
  return ref
      .read(programRepositoryProvider)
      .getCompletedDaysCount(enrollment.id);
});

// ── Leaderboard ──

final leaderboardRepositoryProvider = Provider<LeaderboardRepository>(
  (ref) => LeaderboardRepository(ref.watch(supabaseProvider)),
);

/// Leaderboard entries for a given metric and type.
/// type: 'global', 'friends', or a group ID.
final leaderboardProvider =
    FutureProvider.family<
      List<LeaderboardEntry>,
      ({String metric, String type})
    >((ref, params) async {
      final userId = ref.watch(currentUserIdProvider);
      if (userId == null) return [];
      final repo = ref.read(leaderboardRepositoryProvider);

      switch (params.type) {
        case 'global':
          return repo.getGlobalLeaderboard(params.metric);
        case 'friends':
          return repo.getFriendsLeaderboard(userId, params.metric);
        default:
          // Treat as group ID
          return repo.getGroupLeaderboard(params.type, params.metric);
      }
    });

/// Current user's rank for a given metric.
final userRankProvider = FutureProvider.family<int, String>((
  ref,
  metric,
) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  return ref.read(leaderboardRepositoryProvider).getUserRank(userId, metric);
});

/// Groups the current user belongs to.
final userGroupsProvider = FutureProvider<List<CommunityGroup>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  return ref.read(leaderboardRepositoryProvider).getUserGroups(userId);
});

/// Members of a specific group.
final groupMembersProvider = FutureProvider.family<List<GroupMember>, String>((
  ref,
  groupId,
) async {
  return ref.read(leaderboardRepositoryProvider).getGroupMembers(groupId);
});

/// Active challenges for the current user (global + group-based).
final activeChallengesProvider = FutureProvider<List<Challenge>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  return ref.read(leaderboardRepositoryProvider).getActiveChallenges(userId);
});

/// Challenge leaderboard (participants ranked by progress).
final challengeLeaderboardProvider =
    FutureProvider.family<List<ChallengeParticipant>, String>((
      ref,
      challengeId,
    ) async {
      return ref
          .read(leaderboardRepositoryProvider)
          .getChallengeLeaderboard(challengeId);
    });

// ── Messages ──
final messageRepositoryProvider = Provider<MessageRepository>((ref) {
  return MessageRepository(ref.watch(supabaseProvider));
});

final conversationsProvider = FutureProvider<List<Map<String, dynamic>>>((
  ref,
) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  try {
    return await ref.read(messageRepositoryProvider).getConversations(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('[conversationsProvider] error: $e');
    return [];
  }
});

final unreadMessagesProvider = FutureProvider<int>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return 0;
  try {
    return await ref.read(messageRepositoryProvider).getUnreadCount(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('[unreadMessagesProvider] error: $e');
    return 0;
  }
});

final blockedUserIdsProvider = FutureProvider<List<String>>((ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return [];
  try {
    return await ref.read(messageRepositoryProvider).getBlockedUserIds(userId);
  } catch (e) {
    if (kDebugMode) debugPrint('[blockedUserIdsProvider] error: $e');
    return [];
  }
});
