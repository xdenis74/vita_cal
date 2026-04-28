import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/utils/proverbs.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/gamification_provider.dart';
import 'package:vita_cal/models/gamification.dart';
import 'package:vita_cal/models/meal.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/models/report_data.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/widgets/meal_suggestion_banner.dart';
import 'package:vita_cal/providers/streak_freeze_provider.dart';
import 'package:vita_cal/widgets/streak_lost_overlay.dart';
import 'package:vita_cal/services/revenue_cat_service.dart';
import 'widgets/calorie_ring.dart';
import 'widgets/meal_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;

  // Typewriter greeting animation
  late AnimationController _typewriterController;
  bool _isFirstOpenToday = false;
  bool _typewriterDone = false;

  // Reports shimmer animation
  late AnimationController _reportsShimmerController;

  @override
  void initState() {
    super.initState();
    _migrateWaterIfNeeded();
    _checkFirstOpenToday();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Typewriter effect - 800ms
    _typewriterController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    // Reports shimmer - 2 second loop
    _reportsShimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    // 9 staggered animations (header + 6 cards + extras)
    _fadeAnimations = List.generate(9, (i) {
      final start = i * 0.1;
      final end = start + 0.4;
      return CurvedAnimation(
        parent: _staggerController,
        curve: Interval(
          start.clamp(0.0, 1.0),
          end.clamp(0.0, 1.0),
          curve: Curves.easeOut,
        ),
      );
    });

    _slideAnimations = List.generate(9, (i) {
      final start = i * 0.1;
      final end = start + 0.4;
      return Tween<Offset>(
        begin: const Offset(0, 0.15),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            start.clamp(0.0, 1.0),
            end.clamp(0.0, 1.0),
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    });

    _staggerController.forward();
  }

  Future<void> _checkFirstOpenToday() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final lastOpen = prefs.getString('last_open_date');
    if (lastOpen != today) {
      await prefs.setString('last_open_date', today);
      if (mounted) {
        setState(() => _isFirstOpenToday = true);
        Future.delayed(const Duration(milliseconds: 400), () {
          if (mounted) {
            _typewriterController.forward().then((_) {
              if (mounted) {
                setState(() => _typewriterDone = true);
                Haptics.light();
              }
            });
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _staggerController.dispose();
    _typewriterController.dispose();
    _reportsShimmerController.dispose();
    super.dispose();
  }

  Widget _animated(int index, Widget child) {
    return FadeTransition(
      opacity: _fadeAnimations[index.clamp(0, 8)],
      child: SlideTransition(
        position: _slideAnimations[index.clamp(0, 8)],
        child: child,
      ),
    );
  }

  Future<void> _migrateWaterIfNeeded() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('water_migrated') == true) return;
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    final repo = ref.read(waterRepositoryProvider);

    final keys = prefs.getKeys().where((k) => k.startsWith('water_'));
    for (final key in keys) {
      final dateStr = key.replaceFirst('water_', '');
      final glasses = prefs.getInt(key) ?? 0;
      if (glasses > 0) {
        try {
          final date = DateTime.parse(dateStr);
          await repo.upsertWaterLog(
            userId: userId,
            glasses: glasses,
            target: 8,
            date: date,
          );
        } catch (e) {
          if (kDebugMode) debugPrint('Water migration error: $e');
        }
      }
      await prefs.remove(key);
    }
    await prefs.setBool('water_migrated', true);
    ref.invalidate(todayWaterProvider);
  }

  // ─────────────────────────────────────────────────
  // Helper: compute calories for a meal type
  // ─────────────────────────────────────────────────
  int _typeCals(List<Meal> meals, String roName, String enName) => meals
      .where(
        (m) =>
            m.mealType == roName ||
            m.mealType.toLowerCase() == enName.toLowerCase(),
      )
      .fold(0, (s, m) => s + m.totalCalories);

  // ─────────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileProvider);
    final mealsAsync = ref.watch(todayMealsProvider);
    final totalCalories = ref.watch(todayCaloriesProvider);
    final totalProtein = ref.watch(todayProteinProvider);
    final totalCarbs = ref.watch(todayCarbsProvider);
    final totalFat = ref.watch(todayFatProvider);
    final waterGlasses = ref.watch(todayWaterProvider).valueOrNull ?? 0;
    final gamificationAsync = ref.watch(gamificationProvider);
    final weeklyReport = ref.watch(weeklyReportProvider).valueOrNull;
    final streakFreezeAsync = ref.watch(streakFreezeProvider);
    final streakFreezeState = streakFreezeAsync.valueOrNull;

    final p = PastelPalette.of(context);
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final now = DateTime.now();
    final proverb = Proverbs.dailyProverb;

    final profile = profileAsync.valueOrNull;
    final calorieTarget = profile?.dailyCalorieTarget ?? 2000;
    final proteinTarget = profile?.proteinTarget ?? 150;
    final carbsTarget = profile?.carbsTarget ?? 200;
    final fatTarget = profile?.fatTarget ?? 65;
    final waterTarget = profile?.waterGoalGlasses ?? 8;
    final remaining = (calorieTarget - totalCalories).clamp(0, calorieTarget);

    final meals = mealsAsync.valueOrNull ?? [];
    final breakfastCals = _typeCals(meals, 'Mic dejun', 'Breakfast');
    final lunchCals = _typeCals(meals, 'Prânz', 'Lunch');
    final dinnerCals = _typeCals(meals, 'Cină', 'Dinner');
    final snackCals = _typeCals(meals, 'Gustare', 'Snack');
    final currentMealType = l10n.mealTypeFromHour(now.hour);

    return Stack(
      children: [
        SafeArea(
          bottom: false,
          child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                // ── Pull to refresh ──
                CupertinoSliverRefreshControl(
                  onRefresh: () async {
                    ref.invalidate(todayMealsProvider);
                    ref.invalidate(profileProvider);
                    ref.invalidate(todayWaterProvider);
                    ref.invalidate(gamificationProvider);
                    ref.invalidate(weeklyReportProvider);
                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                ),

                // ── HEADER — Greeting + Streak badge ──
                SliverToBoxAdapter(
                  child: _animated(
                    0,
                    _buildHeader(context, profileAsync, l10n, p, isDark, now),
                  ),
                ),

                // ── Card 1 — Calorie Hero ──
                SliverToBoxAdapter(
                  child: _animated(
                    1,
                    _buildCalorieHeroCard(
                      context,
                      p,
                      l10n,
                      profile,
                      totalCalories,
                      totalProtein,
                      totalCarbs,
                      totalFat,
                      calorieTarget,
                      proteinTarget,
                      carbsTarget,
                      fatTarget,
                    ),
                  ),
                ),

                // ── Card 2 — 4 Meal Slots ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    _buildMealSlotsCard(
                      context,
                      p,
                      l10n,
                      breakfastCals,
                      lunchCals,
                      dinnerCals,
                      snackCals,
                      currentMealType,
                    ),
                  ),
                ),

                // ── Card 3 — Compact Water ──
                SliverToBoxAdapter(
                  child: _animated(
                    3,
                    _buildWaterCard(context, p, l10n, waterGlasses, waterTarget),
                  ),
                ),

                // ── Card 4 — Weekly Context ──
                SliverToBoxAdapter(
                  child: _animated(
                    4,
                    _buildWeeklyCard(
                      context,
                      p,
                      l10n,
                      weeklyReport,
                      calorieTarget,
                      isDark,
                    ),
                  ),
                ),

                // ── Card 5 — Streak | Longevity split ──
                SliverToBoxAdapter(
                  child: _animated(
                    5,
                    _buildStreakLongevityCard(context, p, l10n, profile, isDark),
                  ),
                ),

                // ── Card 6 — AI Insight ──
                SliverToBoxAdapter(
                  child: _animated(
                    6,
                    _buildAiInsightCard(
                      context,
                      p,
                      l10n,
                      remaining,
                      totalCalories,
                      calorieTarget,
                      totalProtein,
                      proteinTarget,
                    ),
                  ),
                ),

                // ── XP & Level Badge ──
                SliverToBoxAdapter(
                  child: _animated(
                    7,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: gamificationAsync.when(
                        data: (gamState) {
                          final level = gamState.currentLevel;
                          final nextLevel = gamState.nextLevel;
                          final progress = gamState.levelProgress;
                          return GestureDetector(
                            onTap: () {
                              Haptics.light();
                              showCupertinoModalPopup(
                                context: context,
                                builder: (ctx) => _XPLevelDetailSheet(
                                  totalXP: gamState.totalXP,
                                  currentLevel: level,
                                  nextLevel: nextLevel,
                                  progress: progress,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: p.card,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: p.line2),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    level.iconData,
                                    size: 22,
                                    color: AppColors.accent,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    l10n.homeLevel(l10n.levelName(level.name)),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.3,
                                      color: p.ink1,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 6,
                                        backgroundColor: isDark
                                            ? Colors.white.withValues(
                                                alpha: 0.08,
                                              )
                                            : Colors.black.withValues(
                                                alpha: 0.06,
                                              ),
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                              AppColors.accent,
                                            ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    '${gamState.totalXP} XP',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.accent,
                                      letterSpacing: -0.2,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    CupertinoIcons.chevron_right,
                                    size: 14,
                                    color: p.ink3,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),

                // ── Daily Missions Card ──
                SliverToBoxAdapter(
                  child: _animated(
                    7,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: gamificationAsync.when(
                        data: (gamState) {
                          final missions = gamState.dailyMissions;
                          if (missions.isEmpty) return const SizedBox.shrink();
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: p.card,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: p.line2),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.track_changes,
                                      size: 20,
                                      color: AppColors.accent,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      l10n.homeDailyMissions,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.3,
                                        color: p.ink1,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${missions.where((m) => m.isCompleted).length}/${missions.length}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.accent,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                ...missions.map((mission) {
                                  final iconData = switch (mission.type) {
                                    MissionType.scanMeals =>
                                      CupertinoIcons.camera_fill,
                                    MissionType.drinkWater =>
                                      CupertinoIcons.drop_fill,
                                    MissionType.stayUnderCalories =>
                                      CupertinoIcons.flame_fill,
                                    MissionType.hitProteinTarget =>
                                      CupertinoIcons.bolt_fill,
                                    MissionType.logBreakfastEarly ||
                                    MissionType.logDinnerEarly ||
                                    MissionType.logAllMeals =>
                                      CupertinoIcons.chart_bar_fill,
                                    MissionType.drinkWaterEarly ||
                                    MissionType.perfectHydration =>
                                      CupertinoIcons.drop_fill,
                                    MissionType.completeWorkout =>
                                      CupertinoIcons.sportscourt_fill,
                                    MissionType.maintainStreak =>
                                      CupertinoIcons.flame_fill,
                                    MissionType.openApp3Times =>
                                      CupertinoIcons.star_fill,
                                    MissionType.scanNewFood =>
                                      CupertinoIcons.globe,
                                    MissionType.viewReport =>
                                      CupertinoIcons.book_fill,
                                    MissionType.tryRecipe =>
                                      CupertinoIcons.heart_fill,
                                    MissionType.checkLongevity =>
                                      CupertinoIcons.heart_circle_fill,
                                    MissionType.allMissionsBonus =>
                                      CupertinoIcons.gift_fill,
                                  };
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: mission.isCompleted
                                            ? AppColors.healthGreen.withValues(
                                                alpha: 0.08,
                                              )
                                            : (isDark
                                                  ? Colors.white.withValues(
                                                      alpha: 0.04,
                                                    )
                                                  : Colors.black.withValues(
                                                      alpha: 0.02,
                                                    )),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 34,
                                            height: 34,
                                            decoration: BoxDecoration(
                                              color: mission.isCompleted
                                                  ? AppColors.healthGreen
                                                        .withValues(alpha: 0.15)
                                                  : AppColors.accent.withValues(
                                                      alpha: 0.10,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Icon(
                                              mission.isCompleted
                                                  ? CupertinoIcons.checkmark_alt
                                                  : iconData,
                                              size: 16,
                                              color: mission.isCompleted
                                                  ? AppColors.healthGreen
                                                  : AppColors.accent,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  l10n.missionTitle(
                                                    mission.titleKey,
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: -0.2,
                                                    color: mission.isCompleted
                                                        ? AppColors.healthGreen
                                                        : p.ink1,
                                                    decoration:
                                                        mission.isCompleted
                                                        ? TextDecoration
                                                              .lineThrough
                                                        : null,
                                                  ),
                                                ),
                                                const SizedBox(height: 5),
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(3),
                                                  child: LinearProgressIndicator(
                                                    value: mission.progress,
                                                    minHeight: 5,
                                                    backgroundColor: isDark
                                                        ? Colors.white
                                                              .withValues(
                                                                alpha: 0.08,
                                                              )
                                                        : Colors.black
                                                              .withValues(
                                                                alpha: 0.06,
                                                              ),
                                                    valueColor:
                                                        AlwaysStoppedAnimation<
                                                          Color
                                                        >(
                                                          mission.isCompleted
                                                              ? AppColors
                                                                    .healthGreen
                                                              : AppColors
                                                                    .accent,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: mission.isCompleted
                                                  ? AppColors.healthGreen
                                                        .withValues(alpha: 0.12)
                                                  : AppColors.accent.withValues(
                                                      alpha: 0.08,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              '+${mission.xpReward} XP',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: mission.isCompleted
                                                    ? AppColors.healthGreen
                                                    : AppColors.accent,
                                                letterSpacing: -0.2,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),

                // ── Reports Card ──
                SliverToBoxAdapter(
                  child: _animated(
                    8,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: GestureDetector(
                        onTap: () {
                          Haptics.light();
                          context.push('/reports');
                        },
                        child: AnimatedBuilder(
                          animation: _reportsShimmerController,
                          builder: (context, child) {
                            final shimmerT = _reportsShimmerController.value;
                            return Container(
                              decoration: BoxDecoration(
                                color: p.card,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: p.line2),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: Opacity(
                                      opacity: 0.06,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment(
                                              -1.0 + shimmerT * 3.0,
                                              -0.3,
                                            ),
                                            end: Alignment(
                                              -0.5 + shimmerT * 3.0,
                                              0.3,
                                            ),
                                            colors: [
                                              Colors.transparent,
                                              AppColors.accent,
                                              Colors.transparent,
                                            ],
                                            stops: const [0.0, 0.5, 1.0],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        width: 4,
                                        height: 72,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              AppColors.accent,
                                              AppColors.mintGreen,
                                            ],
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                            horizontal: 12,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 36,
                                                height: 36,
                                                decoration: BoxDecoration(
                                                  color: AppColors.accent
                                                      .withValues(alpha: 0.12),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: const Icon(
                                                  CupertinoIcons
                                                      .chart_bar_alt_fill,
                                                  color: AppColors.accent,
                                                  size: 18,
                                                ),
                                              ),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      l10n.reportsViewReports,
                                                      style: TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: -0.3,
                                                        color: p.ink1,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      l10n.homeInsightsAvailable,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: AppColors.accent
                                                            .withValues(
                                                              alpha: 0.7,
                                                            ),
                                                        letterSpacing: -0.1,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Icon(
                                                CupertinoIcons.chevron_right,
                                                size: 16,
                                                color: p.ink3,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),

                // ── AI Coach Card ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                    child: _animated(8, const _AiCoachHomeCard()),
                  ),
                ),

                // ── Today's meals — detailed list ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
                    child: Text(
                      l10n.homeTodaysMeals,
                      style: GoogleFonts.instrumentSerif(
                        fontSize: 22,
                        color: p.ink1,
                        height: 1.1,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ),
                ),

                // ── Meal Suggestion Banner ──
                SliverToBoxAdapter(
                  child: Builder(
                    builder: (context) {
                      final suggestion = ref.watch(mealSuggestionProvider);
                      if (suggestion == null) return const SizedBox.shrink();
                      final alreadyLogged = meals.any(
                        (m) =>
                            m.mealType.toLowerCase() ==
                            suggestion.mealType.toLowerCase(),
                      );
                      if (alreadyLogged) return const SizedBox.shrink();
                      return MealSuggestionBanner(
                        suggestion: suggestion,
                        onAccept: () => context.push('/camera'),
                        onDismiss: () {},
                      );
                    },
                  ),
                ),

                // ── Meals list ──
                mealsAsync.when(
                  data: (mealList) {
                    if (mealList.isEmpty) {
                      return SliverToBoxAdapter(
                        child: _EmptyMealsCard(proverb: proverb),
                      );
                    }
                    return SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverList.separated(
                        itemCount: mealList.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final meal = mealList[index];
                          return Dismissible(
                            key: ValueKey(meal.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              decoration: BoxDecoration(
                                color: AppColors.destructive.withValues(
                                  alpha: 0.1,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                CupertinoIcons.delete,
                                color: AppColors.destructive,
                              ),
                            ),
                            confirmDismiss: (direction) async {
                              Haptics.medium();
                              return await showCupertinoDialog<bool>(
                                context: context,
                                builder: (ctx) => CupertinoAlertDialog(
                                  title: Text(l10n.homeDeleteMealTitle),
                                  content: Text(l10n.homeDeleteMealConfirm),
                                  actions: [
                                    CupertinoDialogAction(
                                      isDefaultAction: true,
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: Text(l10n.commonCancel),
                                    ),
                                    CupertinoDialogAction(
                                      isDestructiveAction: true,
                                      onPressed: () =>
                                          Navigator.pop(ctx, true),
                                      child: Text(l10n.commonDelete),
                                    ),
                                  ],
                                ),
                              );
                            },
                            onDismissed: (_) {
                              ref
                                  .read(todayMealsProvider.notifier)
                                  .removeMeal(meal.id);
                            },
                            child: MealCard(meal: meal),
                          );
                        },
                      ),
                    );
                  },
                  loading: () => const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: CupertinoActivityIndicator(radius: 14),
                      ),
                    ),
                  ),
                  error: (_, _) => SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          l10n.homeLoadingMealsError,
                          style: TextStyle(fontSize: 14, color: p.ink3),
                        ),
                      ),
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ),
        if (streakFreezeState != null && streakFreezeState.streakLostToday)
          StreakLostOverlay(
            lostStreakLength: streakFreezeState.lostStreakLength,
            longestStreak: streakFreezeState.longestStreak,
          ),
      ],
    );
  }

  // ─────────────────────────────────────────────────
  // HEADER — Greeting + avatar + streak badge
  // ─────────────────────────────────────────────────
  Widget _buildHeader(
    BuildContext context,
    AsyncValue<Profile?> profileAsync,
    AppLocalizations l10n,
    PastelPalette p,
    bool isDark,
    DateTime now,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: profileAsync.when(
        data: (profile) {
          final greeting = l10n.greetingFromHour(now.hour);
          final name = profile?.name ?? '';
          final streak = profile?.currentStreak ?? 0;
          final fullGreeting = '$greeting${name.isNotEmpty ? ', $name' : ''} 👋';

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_isFirstOpenToday && !_typewriterDone)
                      AnimatedBuilder(
                        animation: _typewriterController,
                        builder: (context, child) {
                          final charCount = (_typewriterController.value *
                                  fullGreeting.length)
                              .round();
                          return Text(
                            fullGreeting.substring(0, charCount),
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.5,
                              color: p.ink1,
                            ),
                          );
                        },
                      )
                    else
                      Text(
                        fullGreeting,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                          color: p.ink1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Streak badge
              if (streak > 0)
                GestureDetector(
                  onTap: () {
                    Haptics.light();
                    context.go('/wellness');
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: streak > 7
                          ? AppColors.goldenYellow.withValues(alpha: 0.15)
                          : AppColors.warmOrange.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: streak > 7
                            ? AppColors.goldenYellow.withValues(alpha: 0.4)
                            : AppColors.warmOrange.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_fire_department,
                          size: 16,
                          color: streak > 7
                              ? AppColors.goldenYellow
                              : AppColors.warmOrange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$streak',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: streak > 7
                                ? AppColors.goldenYellow
                                : AppColors.warmOrange,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(width: 8),
              // Messages bubble
              GestureDetector(
                onTap: () {
                  Haptics.light();
                  context.push('/messages');
                },
                child: Consumer(
                  builder: (context, ref, _) {
                    final unread =
                        ref.watch(unreadMessagesProvider).valueOrNull ?? 0;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.06)
                                : Colors.black.withValues(alpha: 0.04),
                          ),
                          child: Icon(
                            CupertinoIcons.chat_bubble_fill,
                            size: 17,
                            color: p.ink3,
                          ),
                        ),
                        if (unread > 0)
                          Positioned(
                            top: -2,
                            right: -2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.coral,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.darkBackground
                                      : AppColors.lightBackground,
                                  width: 1.5,
                                ),
                              ),
                              child: Text(
                                unread > 9 ? '9+' : '$unread',
                                style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              // Avatar
              GestureDetector(
                onTap: () => context.go('/profile'),
                child: FutureBuilder<String?>(
                  future: SharedPreferences.getInstance()
                      .then((p) => p.getString('avatar_path')),
                  builder: (context, snap) {
                    final path = snap.data;
                    final hasLocal = path != null && File(path).existsSync();
                    final remoteUrl = profile?.avatarUrl;
                    final hasRemote =
                        !hasLocal && remoteUrl != null && remoteUrl.isNotEmpty;
                    ImageProvider? img;
                    if (hasLocal) { img = FileImage(File(path)); }
                    else if (hasRemote) { img = NetworkImage(remoteUrl); }
                    final name2 = profile?.name ?? '';
                    return Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: img == null ? AppColors.accentGradient : null,
                        image: img != null
                            ? DecorationImage(image: img, fit: BoxFit.cover)
                            : null,
                      ),
                      child: img == null
                          ? Center(
                              child: Text(
                                name2.isNotEmpty
                                    ? name2[0].toUpperCase()
                                    : 'C',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          : null,
                    );
                  },
                ),
              ),
            ],
          );
        },
        loading: () => const SizedBox(height: 52),
        error: (_, _) => const SizedBox(height: 52),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 1 — Calorie Hero (ring + macros inline)
  // ─────────────────────────────────────────────────
  Widget _buildCalorieHeroCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    Profile? profile,
    int calories,
    double protein,
    double carbs,
    double fat,
    int calTarget,
    int protTarget,
    int carbTarget,
    int fatTarget,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          children: [
            CalorieRing(
              consumed: calories,
              target: calTarget,
              size: 200,
              proteinConsumed: protein,
              proteinTarget: protTarget,
              carbsConsumed: carbs,
              carbsTarget: carbTarget,
              fatConsumed: fat,
              fatTarget: fatTarget,
            ),
            const SizedBox(height: 16),
            IntrinsicHeight(
              child: Row(
                children: [
                  _MacroColumn(
                    label: l10n.macroProtein,
                    value: protein.toInt(),
                    target: protTarget,
                    color: const Color(0xFF4ECDC4),
                    p: p,
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: p.line,
                  ),
                  _MacroColumn(
                    label: l10n.macroCarbs,
                    value: carbs.toInt(),
                    target: carbTarget,
                    color: AppColors.goldenYellow,
                    p: p,
                  ),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: p.line,
                  ),
                  _MacroColumn(
                    label: l10n.macroFat,
                    value: fat.toInt(),
                    target: fatTarget,
                    color: AppColors.coral,
                    p: p,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 2 — 4 Meal Slots
  // ─────────────────────────────────────────────────
  Widget _buildMealSlotsCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    int breakfastCals,
    int lunchCals,
    int dinnerCals,
    int snackCals,
    String currentMealType,
  ) {
    final slots = [
      (
        icon: CupertinoIcons.sunrise_fill,
        label: l10n.mealTypeBreakfast,
        cals: breakfastCals,
        roName: 'Mic dejun',
        enName: 'Breakfast',
        tone: p.peach,
      ),
      (
        icon: CupertinoIcons.sun_max_fill,
        label: l10n.mealTypeLunch,
        cals: lunchCals,
        roName: 'Prânz',
        enName: 'Lunch',
        tone: p.sand,
      ),
      (
        icon: CupertinoIcons.moon_stars_fill,
        label: l10n.mealTypeDinner,
        cals: dinnerCals,
        roName: 'Cină',
        enName: 'Dinner',
        tone: p.sky,
      ),
      (
        icon: CupertinoIcons.leaf_arrow_circlepath,
        label: l10n.mealTypeSnack,
        cals: snackCals,
        roName: 'Gustare',
        enName: 'Snack',
        tone: p.mint,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Row(
                children: [
                  Text(
                    l10n.homeNewMealsTitle,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.3,
                      color: p.ink1,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Haptics.medium();
                      context.push('/camera');
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        CupertinoIcons.camera_fill,
                        size: 15,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ...slots.asMap().entries.map((entry) {
              final i = entry.key;
              final s = entry.value;
              final isLast = i == slots.length - 1;
              final isCurrent =
                  s.label == currentMealType ||
                  s.roName == currentMealType ||
                  s.enName == currentMealType;
              final isLogged = s.cals > 0;

              return Column(
                children: [
                  if (i > 0)
                    Divider(
                      height: 1,
                      thickness: 1,
                      indent: 16,
                      endIndent: 16,
                      color: p.line2,
                    ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      Haptics.light();
                      // Open AddFoodSheet — meal type pre-context comes from label
                      context.push('/camera');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isCurrent && !isLogged
                            ? AppColors.accent.withValues(alpha: 0.04)
                            : Colors.transparent,
                        borderRadius: BorderRadius.only(
                          bottomLeft: isLast
                              ? const Radius.circular(20)
                              : Radius.zero,
                          bottomRight: isLast
                              ? const Radius.circular(20)
                              : Radius.zero,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: s.tone.base,
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              s.icon,
                              size: 17,
                              color: s.tone.deep,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.label,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: p.ink1,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                const SizedBox(height: 1),
                                Text(
                                  isLogged
                                      ? '${s.cals} kcal'
                                      : l10n.homeNewMealsNotLogged,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isLogged
                                        ? AppColors.accent
                                        : p.ink3,
                                    letterSpacing: -0.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isCurrent && !isLogged)
                            Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accent.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                'ACUM',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accent,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          GestureDetector(
                            onTap: () {
                              Haptics.medium();
                              context.push('/camera');
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: isLogged
                                    ? AppColors.healthGreen.withValues(
                                        alpha: 0.1,
                                      )
                                    : AppColors.accent.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                isLogged
                                    ? CupertinoIcons.plus
                                    : CupertinoIcons.plus,
                                size: 14,
                                color: isLogged
                                    ? AppColors.healthGreen
                                    : AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 3 — Compact Water (8 glass icons, tap = +1)
  // ─────────────────────────────────────────────────
  Widget _buildWaterCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    int glasses,
    int target,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: p.sky.base,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    CupertinoIcons.drop_fill,
                    size: 16,
                    color: p.sky.deep,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  l10n.waterTitle,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: p.ink1,
                  ),
                ),
                const Spacer(),
                Text(
                  l10n.waterGlasses(glasses, target),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: p.sky.deep,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(target.clamp(4, 10), (i) {
                final filled = i < glasses;
                return GestureDetector(
                  onTap: () {
                    Haptics.light();
                    final newCount = filled ? i : i + 1;
                    ref
                        .read(todayWaterProvider.notifier)
                        .updateGlasses(newCount);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 34,
                    height: 40,
                    decoration: BoxDecoration(
                      color: filled
                          ? p.sky.base
                          : p.sky.base.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: filled
                            ? p.sky.deep.withValues(alpha: 0.4)
                            : p.line,
                        width: 1.2,
                      ),
                    ),
                    child: Icon(
                      CupertinoIcons.drop_fill,
                      size: 16,
                      color: filled
                          ? p.sky.deep
                          : p.sky.deep.withValues(alpha: 0.25),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 4 — Weekly Context mini-bars
  // ─────────────────────────────────────────────────
  Widget _buildWeeklyCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    ReportData? report,
    int calorieTarget,
    bool isDark,
  ) {
    final locale = Localizations.localeOf(context).toString();
    final today = DateTime.now();

    // Build last 7 days (Mon-aligned so today is last)
    final days = List.generate(7, (i) {
      return today.subtract(Duration(days: 6 - i));
    });

    // Map date key → DailyCalories
    final calsByDate = <String, int>{};
    if (report != null) {
      for (final d in report.days) {
        final key =
            '${d.date.year}-${d.date.month.toString().padLeft(2, '0')}-${d.date.day.toString().padLeft(2, '0')}';
        calsByDate[key] = d.calories;
      }
    }

    // Max calories for bar scaling
    final maxCals = calsByDate.values.isEmpty
        ? calorieTarget.toDouble()
        : calsByDate.values.reduce(max).toDouble().clamp(
            calorieTarget.toDouble(),
            calorieTarget.toDouble() * 1.5,
          );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.homeNewWeekTitle,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: p.ink1,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: days.map((day) {
                final key =
                    '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
                final cals = calsByDate[key] ?? 0;
                final ratio = maxCals > 0 ? (cals / maxCals).clamp(0.0, 1.0) : 0.0;
                final isToday = day.day == today.day &&
                    day.month == today.month &&
                    day.year == today.year;
                final hasData = cals > 0;
                final overTarget = cals > calorieTarget;
                final dayLabel = DateFormat(
                  'EEEEE',
                  locale,
                ).format(day);

                final barColor = overTarget
                    ? AppColors.coral
                    : hasData
                        ? AppColors.accent
                        : (isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.black.withValues(alpha: 0.06));

                return Column(
                  children: [
                    // Calorie label above bar
                    if (hasData)
                      Text(
                        '${(cals / 1000).toStringAsFixed(1)}k',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: overTarget ? AppColors.coral : AppColors.accent,
                          letterSpacing: -0.2,
                        ),
                      )
                    else
                      const SizedBox(height: 14),
                    const SizedBox(height: 3),
                    // Bar
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutCubic,
                      width: 28,
                      height: (ratio * 56).clamp(4.0, 56.0),
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: BorderRadius.circular(6),
                        border: isToday && !hasData
                            ? Border.all(
                                color: AppColors.accent.withValues(alpha: 0.4),
                                width: 1.5,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Day label
                    Text(
                      dayLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isToday
                            ? FontWeight.w700
                            : FontWeight.w400,
                        color: isToday ? AppColors.accent : p.ink3,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 5 — Streak | Longevity split row
  // ─────────────────────────────────────────────────
  Widget _buildStreakLongevityCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    Profile? profile,
    bool isDark,
  ) {
    final streak = profile?.currentStreak ?? 0;
    final longevityScore = profile?.longevityScore ?? 0;
    final isGold = streak > 7;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        children: [
          // Streak half
          Expanded(
            child: GestureDetector(
              onTap: () {
                Haptics.light();
                context.go('/wellness');
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: p.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: streak > 0
                        ? (isGold
                              ? AppColors.goldenYellow.withValues(alpha: 0.4)
                              : AppColors.warmOrange.withValues(alpha: 0.25))
                        : p.line2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isGold
                                ? AppColors.goldenYellow.withValues(alpha: 0.15)
                                : AppColors.warmOrange.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.local_fire_department,
                            size: 17,
                            color: isGold
                                ? AppColors.goldenYellow
                                : AppColors.warmOrange,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          CupertinoIcons.chevron_right,
                          size: 13,
                          color: p.ink3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      streak > 0 ? '$streak' : '0',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                        color: streak > 0
                            ? (isGold
                                  ? AppColors.goldenYellow
                                  : AppColors.warmOrange)
                            : p.ink3,
                      ),
                    ),
                    Text(
                      l10n.streakConsecutiveDays,
                      style: TextStyle(
                        fontSize: 12,
                        color: p.ink3,
                        letterSpacing: -0.1,
                      ),
                    ),
                    // Mini 7-dot streak calendar
                    const SizedBox(height: 10),
                    Row(
                      children: List.generate(7, (i) {
                        final filled = i < streak.clamp(0, 7);
                        return Container(
                          margin: EdgeInsets.only(right: i < 6 ? 4 : 0),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: filled
                                ? (isGold
                                      ? AppColors.goldenYellow
                                      : AppColors.warmOrange)
                                : p.line,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Longevity half
          Expanded(
            child: GestureDetector(
              onTap: () {
                Haptics.light();
                context.go('/wellness');
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: p.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: p.mint.base.withValues(alpha: 0.6)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: p.mint.base,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            CupertinoIcons.heart_fill,
                            size: 16,
                            color: p.mint.deep,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          CupertinoIcons.chevron_right,
                          size: 13,
                          color: p.ink3,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Mini gauge + score
                    SizedBox(
                      width: 56,
                      height: 56,
                      child: CustomPaint(
                        painter: _MiniGaugePainter(
                          score: longevityScore,
                          isDark: isDark,
                        ),
                        child: Center(
                          child: Text(
                            '$longevityScore',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: AppColors.accent,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.homeLongevityScore,
                      style: TextStyle(
                        fontSize: 12,
                        color: p.ink3,
                        letterSpacing: -0.1,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────
  // CARD 6 — AI Insight (template-based)
  // ─────────────────────────────────────────────────
  Widget _buildAiInsightCard(
    BuildContext context,
    PastelPalette p,
    AppLocalizations l10n,
    int remaining,
    int totalCalories,
    int calorieTarget,
    double totalProtein,
    int proteinTarget,
  ) {
    final String insightText;
    if (totalCalories == 0) {
      insightText = l10n.homeNewInsightEmpty;
    } else if (totalCalories > calorieTarget) {
      insightText = l10n.homeNewInsightOver;
    } else if (totalCalories < calorieTarget * 0.4) {
      insightText = l10n.homeNewInsightLow;
    } else if (remaining > 200 && totalProtein < proteinTarget * 0.7) {
      insightText = l10n.homeNewInsightProtein(remaining);
    } else {
      insightText = l10n.homeNewInsightOnTrack;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: GestureDetector(
        onTap: () {
          Haptics.light();
          context.push('/ai-coach');
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: p.lilac.base.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: p.lilac.base.withValues(alpha: 0.8),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: p.lilac.deep.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  CupertinoIcons.sparkles,
                  size: 17,
                  color: p.lilac.deep,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeNewInsightTitle,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                        color: p.lilac.deep.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      insightText,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: p.ink1,
                        height: 1.4,
                        letterSpacing: -0.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.homeNewInsightViewCoach,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: p.lilac.deep,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Macro column widget (for Card 1)
// ─────────────────────────────────────────────────
class _MacroColumn extends StatelessWidget {
  final String label;
  final int value;
  final int target;
  final Color color;
  final PastelPalette p;

  const _MacroColumn({
    required this.label,
    required this.value,
    required this.target,
    required this.color,
    required this.p,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${value}g',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: p.ink3,
              letterSpacing: -0.1,
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 40,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: target > 0 ? (value / target).clamp(0.0, 1.0) : 0.0,
                minHeight: 4,
                backgroundColor: color.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Mini circular gauge painter for longevity score
// ─────────────────────────────────────────────────

class _MiniGaugePainter extends CustomPainter {
  final int score;
  final bool isDark;

  _MiniGaugePainter({required this.score, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 3;
    const strokeWidth = 4.0;

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.black.withValues(alpha: 0.06);

    canvas.drawCircle(center, radius, trackPaint);

    final progress = (score / 100).clamp(0.0, 1.0);
    final sweepAngle = 2 * pi * progress;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final gradientPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -pi / 2,
        endAngle: -pi / 2 + 2 * pi,
        colors: const [
          AppColors.mintGreen,
          AppColors.accent,
          AppColors.accentLight,
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(rect);

    canvas.drawArc(rect, -pi / 2, sweepAngle, false, gradientPaint);
  }

  @override
  bool shouldRepaint(covariant _MiniGaugePainter oldDelegate) =>
      oldDelegate.score != score || oldDelegate.isDark != isDark;
}

// ─────────────────────────────────────────────────
// Empty meals card
// ─────────────────────────────────────────────────

class _EmptyMealsCard extends StatelessWidget {
  final Proverb proverb;

  const _EmptyMealsCard({required this.proverb});

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.08),
              ),
              child: Icon(
                Icons.restaurant_menu,
                size: 32,
                color: AppColors.accent.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.homePhotographFirstMeal,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: p.ink1,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              '„${l10n.proverbTranslation(proverb.key)}”',
              style: GoogleFonts.instrumentSerif(
                fontSize: 15,
                fontStyle: FontStyle.italic,
                color: p.ink3,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Haptics.medium();
                  (context as Element).findAncestorStateOfType<NavigatorState>() != null
                      ? Navigator.of(context).pushNamed('/camera')
                      : GoRouter.of(context).push('/camera');
                },
                icon: const Icon(CupertinoIcons.camera_fill, size: 17),
                label: Text(l10n.homeScanFood),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// XP Level Detail Sheet
// ─────────────────────────────────────────────────

class _XPLevelDetailSheet extends StatelessWidget {
  final int totalXP;
  final LevelTier currentLevel;
  final LevelTier? nextLevel;
  final double progress;

  const _XPLevelDetailSheet({
    required this.totalXP,
    required this.currentLevel,
    this.nextLevel,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final isDark = p.isDark;

    return Material(
      type: MaterialType.transparency,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.2)
                    : Colors.black.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Icon(currentLevel.iconData, size: 48, color: AppColors.accent),
            const SizedBox(height: 12),
            Text(
              currentLevel.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: p.ink1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              '$totalXP XP',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 20),
            if (nextLevel != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  backgroundColor: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.06),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.accent,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      '${nextLevel!.minXP - totalXP} XP până la ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: p.ink2,
                        letterSpacing: -0.2,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  Icon(nextLevel!.iconData, size: 16, color: AppColors.accent),
                  const SizedBox(width: 4),
                  Text(
                    nextLevel!.name,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: p.ink2,
                      letterSpacing: -0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ] else
              Text(
                'Nivel maxim atins!',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.goldenYellow,
                ),
              ),
            const SizedBox(height: 20),
            ...UserLevel.levels.map((tier) {
              final isCurrentOrPast = totalXP >= tier.minXP;
              final isCurrent = tier.name == currentLevel.name;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? AppColors.accent.withValues(alpha: 0.10)
                        : (isDark
                              ? Colors.white.withValues(alpha: 0.03)
                              : Colors.black.withValues(alpha: 0.02)),
                    borderRadius: BorderRadius.circular(12),
                    border: isCurrent
                        ? Border.all(
                            color: AppColors.accent.withValues(alpha: 0.3),
                            width: 1.5,
                          )
                        : null,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        tier.iconData,
                        size: 22,
                        color: isCurrentOrPast ? AppColors.accent : p.ink3,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          tier.name,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isCurrent
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isCurrentOrPast ? p.ink1 : p.ink3,
                          ),
                        ),
                      ),
                      Text(
                        '${tier.minXP} XP',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isCurrentOrPast ? AppColors.accent : p.ink3,
                        ),
                      ),
                      if (isCurrentOrPast) ...[
                        const SizedBox(width: 8),
                        const Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          size: 18,
                          color: AppColors.healthGreen,
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// AI Coach Home Card
// ─────────────────────────────────────────────────

class _AiCoachHomeCard extends ConsumerWidget {
  const _AiCoachHomeCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPremium =
        ref.watch(subscriptionProvider).valueOrNull?.isPremium ?? false;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    final suggestions = isRo
        ? [
            'Ce să mănânc la cină?',
            'Analizează-mi dieta de azi',
            'Sfat rapid pentru energie',
          ]
        : [
            'What to eat for dinner?',
            'Analyze my diet today',
            'Quick energy tip',
          ];

    return GestureDetector(
      onTap: () async {
        Haptics.light();
        if (isPremium) {
          context.push('/ai-coach');
        } else if (RevenueCatService.isInitialized) {
          await RevenueCatService.presentPaywall();
        } else {
          context.push('/paywall');
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2E3248), Color(0xFF3A3E58), Color(0xFF4C516C)],
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4C516C).withValues(alpha: 0.28),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(
                          CupertinoIcons.sparkles,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AI COACH',
                              style: TextStyle(
                                fontSize: 10,
                                letterSpacing: 1.2,
                                color: Colors.white.withValues(alpha: 0.5),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Coach Calora',
                              style: GoogleFonts.instrumentSerif(
                                fontSize: 21,
                                color: Colors.white,
                                height: 1.1,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFFA3E635),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            isRo ? 'Activ' : 'Active',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.65),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: suggestions
                        .map((s) => _CoachChip(label: s, isPremium: isPremium))
                        .toList(),
                  ),
                ],
              ),
            ),
            if (!isPremium)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E3248).withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              CupertinoIcons.lock_fill,
                              size: 24,
                              color: Colors.white70,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              isRo
                                  ? 'Disponibil la Premium'
                                  : 'Premium Feature',
                              style: GoogleFonts.instrumentSerif(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.28),
                                ),
                              ),
                              child: Text(
                                isRo ? 'Activează Premium' : 'Unlock Premium',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CoachChip extends StatelessWidget {
  final String label;
  final bool isPremium;

  const _CoachChip({required this.label, required this.isPremium});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: Colors.white.withValues(alpha: isPremium ? 0.88 : 0.45),
          letterSpacing: -0.1,
        ),
      ),
    );
  }
}
