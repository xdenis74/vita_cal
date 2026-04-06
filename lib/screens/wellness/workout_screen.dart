import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/models/workout.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/screens/wellness/data/workout_data.dart';

class WorkoutScreen extends ConsumerStatefulWidget {
  const WorkoutScreen({super.key});

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final Map<int, Set<int>> _completedExercises = {};
  bool _showCelebration = false;
  int _celebrationDayIndex = -1;

  // XP animation
  bool _showXpAnimation = false;
  int _xpAmount = 0;

  @override
  void initState() {
    super.initState();
    // We'll initialize the tab controller once we know the plan
    _tabController = TabController(length: 1, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _initTabController(int length) {
    if (_tabController.length != length) {
      _tabController.dispose();
      _tabController = TabController(length: length, vsync: this);
    }
  }

  void _toggleExercise(int dayIndex, int exerciseIndex, int totalExercises) {
    setState(() {
      _completedExercises[dayIndex] ??= {};
      final daySet = _completedExercises[dayIndex]!;

      if (daySet.contains(exerciseIndex)) {
        daySet.remove(exerciseIndex);
        _showCelebration = false;
      } else {
        daySet.add(exerciseIndex);
        Haptics.light();

        // Check if all exercises completed for this day
        if (daySet.length == totalExercises) {
          _showCelebration = true;
          _celebrationDayIndex = dayIndex;
          _triggerXpAnimation(50);
          Haptics.success();
        }
      }
    });
  }

  void _triggerXpAnimation(int xp) {
    setState(() {
      _showXpAnimation = true;
      _xpAmount = xp;
    });
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _showXpAnimation = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileProvider);
    final subAsync = ref.watch(subscriptionProvider);
    final isPremium = subAsync.valueOrNull?.isPremium ?? false;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return profileAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text(AppLocalizations.of(context).workoutError(e.toString()))),
      ),
      data: (profile) {
        if (profile == null) {
          return Scaffold(
            body: Center(child: Text(AppLocalizations.of(context).workoutProfileUnavailable)),
          );
        }

        final plan = WorkoutData.getPlanForGoal(profile.goal.name);
        _initTabController(plan.days.length);

        return Scaffold(
          backgroundColor:
              isDark ? AppColors.darkBackground : AppColors.lightBackground,
          body: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: [
                  // ── App Bar ──
                  SliverAppBar(
                    pinned: true,
                    expandedHeight: 140,
                    backgroundColor: isDark
                        ? AppColors.darkBackground
                        : AppColors.lightBackground,
                    leading: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                        size: 20,
                      ),
                      onPressed: () => context.pop(),
                    ),
                    flexibleSpace: FlexibleSpaceBar(
                      titlePadding: const EdgeInsets.only(
                        left: 52,
                        bottom: 16,
                      ),
                      title: Text(
                        plan.name,
                        style: GoogleFonts.dmSerifDisplay(
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                          color: isDark
                              ? AppColors.darkText
                              : AppColors.lightText,
                        ),
                      ),
                      background: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isDark
                                ? [
                                    AppColors.accent.withValues(alpha: 0.15),
                                    AppColors.darkBackground,
                                  ]
                                : [
                                    AppColors.accent.withValues(alpha: 0.08),
                                    AppColors.lightBackground,
                                  ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ── Plan Info ──
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.description,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppLocalizations.of(context).workoutDaysPerWeek(plan.daysPerWeek),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ── Day Tabs ──
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _TabBarDelegate(
                      tabBar: TabBar(
                        controller: _tabController,
                        isScrollable: plan.days.length > 3,
                        labelColor: AppColors.accent,
                        unselectedLabelColor: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                        indicatorColor: AppColors.accent,
                        indicatorWeight: 2.5,
                        labelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        tabs: plan.days.map((day) {
                          return Tab(text: AppLocalizations.of(context).workoutDayTab(day.dayNumber));
                        }).toList(),
                        onTap: (_) => Haptics.selection(),
                      ),
                      isDark: isDark,
                    ),
                  ),

                  // ── Exercise List ──
                  SliverFillRemaining(
                    child: TabBarView(
                      controller: _tabController,
                      children: plan.days.asMap().entries.map((entry) {
                        final dayIndex = entry.key;
                        final day = entry.value;
                        return _buildDayContent(
                          dayIndex: dayIndex,
                          day: day,
                          isDark: isDark,
                          isPremium: isPremium,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),

              // ── Premium Lock Overlay ──
              if (!isPremium) _buildPremiumOverlay(isDark),

              // ── XP Animation ──
              if (_showXpAnimation) _buildXpAnimation(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDayContent({
    required int dayIndex,
    required WorkoutDay day,
    required bool isDark,
    required bool isPremium,
  }) {
    final completedSet = _completedExercises[dayIndex] ?? {};
    final allDone = completedSet.length == day.exercises.length &&
        day.exercises.isNotEmpty;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      physics: const BouncingScrollPhysics(),
      children: [
        // Day Header
        _buildDayHeader(day, isDark),
        const SizedBox(height: 16),

        // Badges
        _buildBadges(day, isDark),
        const SizedBox(height: 20),

        // Exercises
        ...day.exercises.asMap().entries.map((entry) {
          final exIndex = entry.key;
          final exercise = entry.value;
          final isCompleted = completedSet.contains(exIndex);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildExerciseCard(
              exercise: exercise,
              isCompleted: isCompleted,
              isDark: isDark,
              onTap: isPremium
                  ? () => _toggleExercise(
                      dayIndex, exIndex, day.exercises.length)
                  : null,
            ),
          );
        }),

        // Celebration
        if (allDone &&
            _showCelebration &&
            _celebrationDayIndex == dayIndex)
          _buildCelebration(isDark),
      ],
    );
  }

  Widget _buildDayHeader(WorkoutDay day, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          day.name,
          style: GoogleFonts.dmSerifDisplay(
            fontSize: 22,
            fontStyle: FontStyle.italic,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          day.focus,
          style: TextStyle(
            fontSize: 14,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildBadges(WorkoutDay day, bool isDark) {
    return Row(
      children: [
        _badge(
          icon: Icons.timer_outlined,
          label: '${day.estimatedMinutes} min',
          isDark: isDark,
        ),
        const SizedBox(width: 10),
        _badge(
          icon: Icons.local_fire_department_outlined,
          label: '~${day.estimatedCalories} kcal',
          isDark: isDark,
        ),
        const SizedBox(width: 10),
        _badge(
          icon: Icons.fitness_center,
          label: AppLocalizations.of(context).workoutExercisesCount(day.exercises.length),
          isDark: isDark,
        ),
      ],
    );
  }

  Widget _badge({
    required IconData icon,
    required String label,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface
            : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 14,
            color: AppColors.accent,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard({
    required Exercise exercise,
    required bool isCompleted,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCompleted
              ? AppColors.accent.withValues(alpha: isDark ? 0.15 : 0.08)
              : isDark
                  ? AppColors.darkCard
                  : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCompleted
                ? AppColors.accent.withValues(alpha: 0.4)
                : isDark
                    ? AppColors.darkDivider
                    : AppColors.lightDivider,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? AppColors.accent
                    : Colors.transparent,
                border: Border.all(
                  color: isCompleted
                      ? AppColors.accent
                      : isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    )
                  : null,
            ),

            const SizedBox(width: 14),

            // Exercise details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exercise.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkText
                          : AppColors.lightText,
                      decoration: isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                      decorationColor: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _detailChip(
                        '${exercise.sets} x ${exercise.reps}',
                        isDark,
                      ),
                      const SizedBox(width: 8),
                      if (exercise.restSeconds > 0)
                        _detailChip(
                          AppLocalizations.of(context).workoutRestSeconds(exercise.restSeconds),
                          isDark,
                        ),
                    ],
                  ),
                  if (exercise.notes != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      exercise.notes!,
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: isDark
                            ? AppColors.darkTextSecondary
                                .withValues(alpha: 0.7)
                            : AppColors.lightTextSecondary
                                .withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailChip(String text, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: isDark
              ? AppColors.darkTextSecondary
              : AppColors.lightTextSecondary,
        ),
      ),
    );
  }

  Widget _buildCelebration(bool isDark) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: child,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.accent.withValues(alpha: 0.15),
              AppColors.accentLight.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.accent.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              AppLocalizations.of(context).workoutComplete,
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).workoutCongrats,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '+50 XP',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumOverlay(bool isDark) {
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: false,
        child: GestureDetector(
          onTap: () => context.push('/paywall'),
          child: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.5),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Premium badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.workspace_premium,
                              color: Colors.white,
                              size: 22,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Premium',
                              style: GoogleFonts.dmSerifDisplay(
                                fontSize: 20,
                                fontStyle: FontStyle.italic,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          AppLocalizations.of(context).workoutPremiumTitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: isDark
                                ? AppColors.darkText
                                : AppColors.lightText,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context).workoutPremiumSubtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildXpAnimation() {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.35,
      left: 0,
      right: 0,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: 0.0),
        duration: const Duration(milliseconds: 2000),
        curve: Curves.easeOutCubic,
        builder: (context, value, child) {
          return Opacity(
            opacity: value.clamp(0.0, 1.0),
            child: Transform.translate(
              offset: Offset(0, -80 * (1 - value)),
              child: child,
            ),
          );
        },
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Text(
              '+$_xpAmount XP',
              style: GoogleFonts.dmSans(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── TabBar Delegate for SliverPersistentHeader ──

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  final bool isDark;

  const _TabBarDelegate({
    required this.tabBar,
    required this.isDark,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      child: tabBar,
    );
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
