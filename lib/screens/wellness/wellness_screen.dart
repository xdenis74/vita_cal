import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/models/wellness_exercise.dart';
import 'package:vita_cal/core/utils/proverbs.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/core/utils/longevity_calculator.dart';
import 'package:vita_cal/core/utils/calorie_calculator.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/widgets/design/calora_widgets.dart';
import 'package:vita_cal/widgets/design/score_ring.dart';

class WellnessScreen extends ConsumerStatefulWidget {
  const WellnessScreen({super.key});

  @override
  ConsumerState<WellnessScreen> createState() => _WellnessScreenState();
}

class _WellnessScreenState extends ConsumerState<WellnessScreen>
    with SingleTickerProviderStateMixin {
  late Proverb _streakProverb;
  late AnimationController _staggerController;

  @override
  void initState() {
    super.initState();
    _streakProverb = Proverbs.random;
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  /// Build a staggered fade+slide animation for a section index (0-based).
  Widget _staggeredEntry({required int index, required Widget child}) {
    final begin = (index * 0.12).clamp(0.0, 0.8);
    final end = (begin + 0.25).clamp(0.0, 1.0);
    final curved = CurvedAnimation(
      parent: _staggerController,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (context, ch) {
        return Opacity(
          opacity: curved.value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - curved.value)),
            child: ch,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileProvider);
    final completionsAsync = ref.watch(todayWellnessProvider);
    final totalCalories = ref.watch(todayCaloriesProvider);
    final longevityAsync = ref.watch(longevityScoreProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          // ── Pull to refresh ──
          CupertinoSliverRefreshControl(
            onRefresh: () async {
              ref.invalidate(profileProvider);
              ref.invalidate(todayWellnessProvider);
              ref.invalidate(longevityScoreProvider);
              await Future.delayed(const Duration(milliseconds: 500));
            },
          ),

          SliverToBoxAdapter(
            child: profileAsync.when(
              data: (profile) {
                if (profile == null) return const SizedBox(height: 200);

                final completedIds = completionsAsync.value ?? <String>{};
                final exercises = WellnessExercise.forGoal(profile.goal);
                final completedCount = exercises
                    .where((e) => completedIds.contains(e.id))
                    .length;
                final totalExercises = exercises.length;

                // Get longevity result (use data if available, fallback to empty)
                final result =
                    longevityAsync.valueOrNull ?? LongevityResult.empty;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      // Header: mono kicker + Instrument Serif title
                      Builder(
                        builder: (context) {
                          final p = PastelPalette.of(context);
                          final isRo =
                              Localizations.localeOf(context).languageCode ==
                              'ro';
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MonoKicker(
                                isRo ? 'Longevitate' : 'Longevity',
                                color: p.ink3,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.navWellness,
                                style: GoogleFonts.instrumentSerif(
                                  fontSize: 34,
                                  color: p.ink1,
                                  height: 1.0,
                                  letterSpacing: -0.6,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),

                      // 1. Longevity Score Hero with 5 categories
                      _staggeredEntry(
                        index: 0,
                        child: result.isBuilding
                            ? _BuildingScoreCard(
                                daysWithData: result.daysWithData,
                              )
                            : _LongevityHeroCard(
                                result: result,
                                age: profile.age,
                              ),
                      ),
                      const SizedBox(height: 16),

                      // 1.5 "What is Longevity Score?" expandable
                      _staggeredEntry(
                        index: 1,
                        child: _LongevityInfoCard(
                          healthkitConnected: result.healthkitConnected,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Connect Apple Health prompt
                      if (!result.healthkitConnected)
                        _staggeredEntry(
                          index: 2,
                          child: _ConnectHealthCard(
                            onConnect: () async {
                              final service = ref.read(healthServiceProvider);
                              await service.requestPermissions();
                              ref.invalidate(longevityScoreProvider);
                            },
                          ),
                        ),

                      if (!result.healthkitConnected)
                        const SizedBox(height: 16),

                      // 1.8 Sleep Tracker Card
                      _staggeredEntry(
                        index: 2,
                        child: _SleepTrackerCard(
                          result: result,
                          onLogSleep: () => _showSleepDialog(context),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 2. Streak Banner
                      _staggeredEntry(
                        index: 3,
                        child: _StreakBanner(
                          streak: profile.currentStreak,
                          proverb: _streakProverb,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // 3. Daily exercises
                      _staggeredEntry(
                        index: 4,
                        child: Text(
                          l10n.wellnessExercisesForYou,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...exercises.asMap().entries.map((entry) {
                        final exercise = entry.value;
                        final isCompleted = completedIds.contains(exercise.id);
                        return _staggeredEntry(
                          index: 5 + entry.key,
                          child: _ExerciseTile(
                            exercise: exercise,
                            isCompleted: isCompleted,
                            onToggle: (value) =>
                                _toggleExercise(exercise.id, value),
                            pointsPerExercise: totalExercises > 0
                                ? (25 / totalExercises).round()
                                : 5,
                          ),
                        );
                      }),
                      const SizedBox(height: 28),

                      // 3.5 AI Guidance
                      _AiGuidanceSection(
                        streak: profile.currentStreak,
                        totalCalories: totalCalories,
                        calorieTarget: profile.dailyCalorieTarget,
                        completedExercises: completedCount,
                        totalExercises: totalExercises,
                      ),
                      const SizedBox(height: 16),

                      // 3.6 AI Coach Personal card
                      _staggeredEntry(
                        index: 5 + exercises.length,
                        child: _AiCoachCard(
                          onTap: () {
                            Haptics.light();
                            context.push('/ai-coach');
                          },
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 3.7 Workout Plans card
                      _staggeredEntry(
                        index: 6 + exercises.length,
                        child: _WorkoutPlansCard(
                          goal: profile.goal,
                          onTap: () {
                            Haptics.light();
                            context.push('/gym');
                          },
                        ),
                      ),
                      const SizedBox(height: 28),

                      // 4. Longevity tips
                      Text(
                        l10n.wellnessLongevityTips,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...LongevityTip.all.asMap().entries.map(
                        (entry) => _LongevityTipCard(
                          tip: entry.value,
                          index: entry.key,
                        ),
                      ),

                      // 5. Body Goal Section
                      if (profile.goal == Goal.remodelare) ...[
                        const SizedBox(height: 28),
                        _BodyGoalSection(),
                      ],

                      const SizedBox(height: 120),
                    ],
                  ),
                );
              },
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(64),
                  child: CupertinoActivityIndicator(radius: 14),
                ),
              ),
              error: (_, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(64),
                  child: Text(
                    l10n.wellnessProfileError,
                    style: TextStyle(
                      fontSize: 14,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSleepDialog(BuildContext context) {
    double sleepHours = 7.5;
    final l10n = AppLocalizations.of(context);

    showCupertinoModalPopup(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          String quality;
          Color qualityColor;
          if (sleepHours >= 7 && sleepHours <= 9) {
            quality = sleepHours >= 8
                ? l10n.sleepQualityGreat
                : l10n.sleepQualityGood;
            qualityColor = const Color(0xFF4ECDC4);
          } else if (sleepHours >= 6) {
            quality = l10n.sleepQualityFair;
            qualityColor = const Color(0xFFD4A843);
          } else {
            quality = l10n.sleepQualityPoor;
            qualityColor = const Color(0xFFCC8844);
          }

          return Material(
            type: MaterialType.transparency,
            child: Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
                top: 24,
                left: 24,
                right: 24,
              ),
              decoration: BoxDecoration(
                color: Theme.of(ctx).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle bar
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Moon icon with glow
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7B68EE), Color(0xFF9B8FFF)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF7B68EE).withValues(alpha: 0.4),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.nightlight_round,
                      size: 32,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      l10n.sleepDialogTitle,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                        color: Theme.of(ctx).colorScheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      l10n.sleepDialogSubtitle,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(ctx).textTheme.bodySmall?.color,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Hours display
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.sleepDialogHours(sleepHours.toStringAsFixed(1)),
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -2,
                        color: qualityColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    quality,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: qualityColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Slider
                  CupertinoSlider(
                    min: 0,
                    max: 14,
                    divisions: 28,
                    value: sleepHours,
                    activeColor: const Color(0xFF7B68EE),
                    onChanged: (v) => setDialogState(() => sleepHours = v),
                  ),
                  const SizedBox(height: 8),
                  // Range label
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '0h',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(ctx).textTheme.bodySmall?.color,
                        ),
                      ),
                      Flexible(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF4ECDC4,
                            ).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.sleepOptimalRange,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4ECDC4),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      Text(
                        '14h',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(ctx).textTheme.bodySmall?.color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Save button
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      borderRadius: BorderRadius.circular(16),
                      color: const Color(0xFF7B68EE),
                      onPressed: () {
                        ref
                            .read(manualSleepProvider.notifier)
                            .logSleep(sleepHours);
                        Haptics.medium();
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              l10n.sleepSaved,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                            backgroundColor: const Color(0xFF7B68EE),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Text(
                        l10n.sleepDialogSave,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _toggleExercise(String exerciseId, bool complete) async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    Haptics.medium();

    try {
      final repo = ref.read(wellnessRepositoryProvider);
      if (complete) {
        await repo.completeExercise(userId, exerciseId);
      } else {
        await repo.uncompleteExercise(userId, exerciseId);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error toggling exercise: $e');
    }

    ref.invalidate(todayWellnessProvider);
    ref.invalidate(longevityScoreProvider);
  }
}

// ─────────────────────────────────────────────────
// Circular Gauge Custom Painter
// ─────────────────────────────────────────────────

class _LongevityGaugePainter extends CustomPainter {
  final double progress; // 0.0 - 1.0
  final Color trackColor;

  _LongevityGaugePainter({required this.progress, required this.trackColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 12;
    const strokeWidth = 10.0;
    const startAngle = -pi / 2; // 12 o'clock
    final sweepAngle = 2 * pi * progress;

    // Track (background ring)
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    // Gradient arc
    if (progress > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      final gradientPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          startAngle: startAngle,
          endAngle: startAngle + 2 * pi,
          colors: const [
            Color(0xFF4ECDC4), // mint
            Color(0xFF64689B), // crown blue
            Color(0xFF7E82B2), // accent light
            Color(0xFFB8A9C9), // lavender
          ],
          stops: const [0.0, 0.35, 0.65, 1.0],
          transform: const GradientRotation(-pi / 2),
        ).createShader(rect);

      canvas.drawArc(rect, startAngle, sweepAngle, false, gradientPaint);

      // Glow dot at the end of the arc
      final endAngle = startAngle + sweepAngle;
      final dotX = center.dx + radius * cos(endAngle);
      final dotY = center.dy + radius * sin(endAngle);
      final glowPaint = Paint()
        ..color = const Color(0xFF7E82B2).withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawCircle(Offset(dotX, dotY), 6, glowPaint);

      final dotPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dotX, dotY), 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LongevityGaugePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

// ─────────────────────────────────────────────────
// 1. Longevity Score Hero Card with animated gauge
// ─────────────────────────────────────────────────

class _LongevityHeroCard extends StatelessWidget {
  final LongevityResult result;
  final int age;

  const _LongevityHeroCard({required this.result, required this.age});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final score = result.totalScore.round();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.accentGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Gauge + Score ──
          Text(
            l10n.wellnessLongevityScore,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 16),

          // Animated circular gauge
          SizedBox(
            width: 180,
            height: 180,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: score / 100.0),
              duration: const Duration(milliseconds: 2000),
              curve: Curves.easeOutCubic,
              builder: (context, animValue, _) {
                final displayScore = (animValue * 100).round();
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(180, 180),
                      painter: _LongevityGaugePainter(
                        progress: animValue,
                        trackColor: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$displayScore',
                          style: const TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -2,
                            height: 1.0,
                          ),
                        ),
                        const Text(
                          '/100',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Colors.white54,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // Longevity insight badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.trending_up, size: 18, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  score >= 75
                      ? (isRo
                            ? 'Top 15% pentru vârsta ta'
                            : 'Top 15% for your age')
                      : score >= 50
                      ? (isRo
                            ? 'Scorul tău e pe drumul cel bun!'
                            : 'Your score is on the right track!')
                      : (isRo ? 'Fiecare zi contează!' : 'Every day counts!'),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ── Weekly Evolution Mini-Chart ──
          _WeeklyMiniChart(dailyScores: result.dailyScores),
          const SizedBox(height: 16),

          // ── Ranking text ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.emoji_events, size: 16, color: Colors.white),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    isRo
                        ? 'Ești în top 15% din utilizatori de vârsta ta'
                        : 'You\'re in the top 15% of users your age',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.85),
                      letterSpacing: -0.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── 6 Category Cards ──
          _CategoryCard(
            icon: Icons.restaurant,
            iconColor: const Color(0xFF4ECDC4),
            name: l10n.wellnessScoreNutrition,
            points: result.scoreNutrition.round(),
            maxPoints: result.maxNutrition.round(),
            explanation: l10n.wellnessNutritionExplanation,
            tip: l10n.wellnessNutritionTip,
          ),
          const SizedBox(height: 10),
          _CategoryCard(
            icon: Icons.water_drop,
            iconColor: const Color(0xFF89CFF0),
            name: l10n.wellnessScoreHydration,
            points: result.scoreHydration.round(),
            maxPoints: result.maxHydration.round(),
            explanation: l10n.wellnessHydrationExplanation,
            tip: l10n.wellnessHydrationTip,
          ),
          const SizedBox(height: 10),
          _CategoryCard(
            icon: Icons.directions_walk,
            iconColor: Colors.orange,
            name: l10n.wellnessScoreMovement,
            points: result.scoreMovement.round(),
            maxPoints: result.maxMovement.round(),
            explanation: result.healthkitConnected
                ? l10n.wellnessMovementExplanation
                : l10n.wellnessMovementExplanationNoHK,
            tip: result.healthkitConnected
                ? l10n.wellnessMovementTip
                : l10n.wellnessConnectAppleHealth,
          ),
          const SizedBox(height: 10),
          if (result.maxSleep > 0)
            _CategoryCard(
              icon: Icons.nightlight_round,
              iconColor: const Color(0xFF7B68EE),
              name: l10n.wellnessScoreSleep,
              points: result.scoreSleep.round(),
              maxPoints: result.maxSleep.round(),
              explanation: l10n.wellnessSleepExplanation,
              tip: l10n.wellnessSleepTip,
            ),
          if (result.maxSleep > 0) const SizedBox(height: 10),
          if (result.healthkitConnected) ...[
            _CategoryCard(
              icon: Icons.favorite,
              iconColor: const Color(0xFFE57373),
              name: l10n.wellnessScoreRecovery,
              points: result.scoreRecovery.round(),
              maxPoints: result.maxRecovery.round(),
              explanation: l10n.wellnessRecoveryExplanation,
              tip: l10n.wellnessRecoveryTip,
            ),
            const SizedBox(height: 10),
          ],
          _CategoryCard(
            icon: Icons.timeline,
            iconColor: const Color(0xFF7E82B2),
            name: l10n.wellnessScoreConsistency,
            points: result.scoreConsistency.round(),
            maxPoints: result.maxConsistency.round(),
            explanation: l10n.wellnessConsistencyExplanation,
            tip: l10n.wellnessConsistencyTip,
          ),
          if (result.maxStrength > 0) ...[
            const SizedBox(height: 10),
            _CategoryCard(
              icon: Icons.fitness_center,
              iconColor: AppColors.accent,
              name: isRo ? 'Forță' : 'Strength',
              points: result.scoreStrength.round(),
              maxPoints: result.maxStrength.round(),
              explanation: isRo
                  ? 'Antrenamente la sală și volum'
                  : 'Gym workouts and volume',
              tip: isRo
                  ? 'Antrenează-te de 3-4 ori pe săptămână'
                  : 'Train 3-4 times per week',
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Category Card (inside Hero)
// ─────────────────────────────────────────────────

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String name;
  final int points;
  final int maxPoints;
  final String explanation;
  final String tip;

  const _CategoryCard({
    required this.icon,
    required this.iconColor,
    required this.name,
    required this.points,
    required this.maxPoints,
    required this.explanation,
    required this.tip,
  });

  @override
  Widget build(BuildContext context) {
    final progress = maxPoints > 0 ? (points / maxPoints).clamp(0.0, 1.0) : 0.0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 12),
              // Name + points
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.2,
                          ),
                        ),
                        Text(
                          '$points / $maxPoints',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      explanation,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.6),
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Gradient progress bar
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: progress),
            duration: const Duration(milliseconds: 1400),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return Stack(
                children: [
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: value,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [iconColor.withValues(alpha: 0.7), iconColor],
                        ),
                        borderRadius: BorderRadius.circular(3),
                        boxShadow: [
                          BoxShadow(
                            color: iconColor.withValues(alpha: 0.4),
                            blurRadius: 6,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          // Tip
          Row(
            children: [
              Icon(
                CupertinoIcons.lightbulb,
                size: 12,
                color: Colors.white.withValues(alpha: 0.5),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  tip,
                  style: TextStyle(
                    fontSize: 11,
                    fontStyle: FontStyle.italic,
                    color: Colors.white.withValues(alpha: 0.5),
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Weekly Mini-Chart (7 bars)
// ─────────────────────────────────────────────────

class _WeeklyMiniChart extends StatelessWidget {
  final List<double> dailyScores;

  const _WeeklyMiniChart({required this.dailyScores});

  @override
  Widget build(BuildContext context) {
    // Pad to 7 entries (oldest first), fill missing with -1 (placeholder)
    final scores = List<double>.filled(7, -1);
    final offset = 7 - dailyScores.length;
    for (int i = 0; i < dailyScores.length && i < 7; i++) {
      scores[offset + i] = dailyScores[i];
    }

    final dayLabels = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
    // Determine which weekday "today" is (1=Mon ... 7=Sun)
    final todayWeekday = DateTime.now().weekday; // 1-7

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Localizations.localeOf(context).languageCode == 'ro'
                ? 'Evoluție săptămânală'
                : 'Weekly progress',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.7),
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 56,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final hasData = scores[i] >= 0;
                final value = hasData ? scores[i] / 100.0 : 0.25;
                // Map index to weekday label
                final dayIndex = (todayWeekday - 7 + i) % 7;
                final label = dayLabels[dayIndex];
                final isToday = i == 6;

                Color barColor;
                if (!hasData) {
                  barColor = Colors.white.withValues(alpha: 0.12);
                } else if (scores[i] > 70) {
                  barColor = const Color(0xFF4ECDC4);
                } else if (scores[i] >= 50) {
                  barColor = const Color(0xFFFFD93D);
                } else {
                  barColor = const Color(0xFFFF6B35);
                }

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        if (hasData)
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: value),
                            duration: Duration(milliseconds: 800 + i * 100),
                            curve: Curves.easeOutCubic,
                            builder: (context, animVal, _) {
                              return Container(
                                height: (36 * animVal).clamp(4.0, 36.0),
                                decoration: BoxDecoration(
                                  color: barColor,
                                  borderRadius: BorderRadius.circular(4),
                                  boxShadow: isToday
                                      ? [
                                          BoxShadow(
                                            color: barColor.withValues(
                                              alpha: 0.5,
                                            ),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                              );
                            },
                          )
                        else
                          Container(
                            height: 10,
                            decoration: BoxDecoration(
                              color: barColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: isToday
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: isToday
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// 1.5 "What is Longevity Score?" Expandable
// ─────────────────────────────────────────────────

class _LongevityInfoCard extends StatefulWidget {
  final bool healthkitConnected;

  const _LongevityInfoCard({this.healthkitConnected = false});

  @override
  State<_LongevityInfoCard> createState() => _LongevityInfoCardState();
}

class _LongevityInfoCardState extends State<_LongevityInfoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return GestureDetector(
      onTap: () {
        Haptics.light();
        setState(() => _expanded = !_expanded);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.accent.withValues(alpha: 0.08)
              : AppColors.accentSurface,
          borderRadius: BorderRadius.circular(16),
          border: _expanded
              ? Border.all(
                  color: AppColors.accent.withValues(alpha: 0.25),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  CupertinoIcons.info_circle,
                  size: 18,
                  color: AppColors.accent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context).wellnessWhatIsLongevity,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    CupertinoIcons.chevron_down,
                    size: 14,
                    color: theme.textTheme.bodySmall?.color,
                  ),
                ),
              ],
            ),
            if (!_expanded)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 28),
                child: Text(
                  AppLocalizations.of(context).wellnessTapToLearnMore,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.accent.withValues(alpha: 0.7),
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(
                      icon: Icons.favorite_border,
                      title: l10n.wellnessInfoWellnessTitle,
                      desc: l10n.wellnessInfoWellnessDesc,
                      theme: theme,
                    ),
                    const SizedBox(height: 12),
                    _infoRow(
                      icon: Icons.biotech,
                      title: l10n.wellnessInfoBioAgeTitle,
                      desc: l10n.wellnessInfoBioAgeDesc,
                      theme: theme,
                    ),
                    const SizedBox(height: 12),
                    _infoRow(
                      icon: Icons.pie_chart_outline,
                      title: l10n.wellnessInfoBreakdownTitle,
                      desc: l10n.wellnessInfoBreakdownDesc,
                      theme: theme,
                    ),
                  ],
                ),
              ),
              crossFadeState: _expanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
              sizeCurve: Curves.easeOutCubic,
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String desc,
    required ThemeData theme,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: AppColors.accent),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.1,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────
// "Building your score" Card (< 3 days of data)
// ─────────────────────────────────────────────────

class _BuildingScoreCard extends StatelessWidget {
  final int daysWithData;
  const _BuildingScoreCard({required this.daysWithData});

  @override
  Widget build(BuildContext context) {
    final daysNeeded = 7;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final weekday = DateTime.now().weekday - 1; // 0=Mon .. 6=Sun
    return _ClaudeWellnessHero(
      building: true,
      daysLogged: daysWithData,
      daysNeeded: daysNeeded,
      weekdayToday: weekday,
      streak: List.generate(7, (i) => i < daysWithData),
      rightBuilder: (_) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.instrumentSerif(
                fontSize: 22,
                color: Colors.white,
                height: 1.1,
                letterSpacing: -0.3,
              ),
              children: [
                TextSpan(
                  text: isRo ? 'Se construiește\nscorul ' : 'Building\nyour ',
                ),
                TextSpan(
                  text: isRo ? 'tău' : 'score',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.65),
                height: 1.45,
              ),
              children: [
                TextSpan(text: isRo ? 'Încă ' : 'Log '),
                TextSpan(
                  text:
                      '${daysNeeded - daysWithData} ${isRo ? 'zile' : 'days'}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(
                  text: isRo
                      ? ' de logat pentru a debloca.'
                      : ' more to unlock.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Claude Design wellness hero — dark gradient with radial ScoreRing,
/// right-side message, and week dots at bottom.
class _ClaudeWellnessHero extends StatelessWidget {
  final bool building;
  final int daysLogged;
  final int daysNeeded;
  final int weekdayToday;
  final List<bool> streak;
  final Widget Function(BuildContext) rightBuilder;

  const _ClaudeWellnessHero({
    required this.building,
    required this.daysLogged,
    required this.daysNeeded,
    required this.weekdayToday,
    required this.streak,
    required this.rightBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final dayLabels = isRo
        ? ['L', 'Ma', 'Mi', 'J', 'V', 'S', 'D']
        : ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Stack(
        children: [
          // Gradient bg
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: building
                      ? const [
                          Color(0xFF2E3248),
                          Color(0xFF3A3E58),
                          Color(0xFF4A3F52),
                        ]
                      : const [
                          Color(0xFF1E2032),
                          Color(0xFF2C2E44),
                          Color(0xFF3A3540),
                        ],
                ),
              ),
            ),
          ),
          // Subtle radial glows
          Positioned.fill(
            child: IgnorePointer(
              child: Stack(
                children: [
                  Positioned(
                    top: -60,
                    right: -40,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFFFFDCB4).withValues(alpha: 0.18),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -60,
                    left: -40,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFF8A77B5).withValues(alpha: 0.22),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Label row
                Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withValues(alpha: 0.22),
                            Colors.white.withValues(alpha: 0.06),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.auto_awesome,
                        size: 12,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isRo ? 'SCOR DE LONGEVITATE' : 'LONGEVITY SCORE',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.6,
                        color: Colors.white.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                // Ring + right content
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ScoreRing(
                      value: daysLogged,
                      max: daysNeeded,
                      building: building,
                      size: 124,
                    ),
                    const SizedBox(width: 20),
                    Expanded(child: rightBuilder(context)),
                  ],
                ),
                const SizedBox(height: 20),
                // Divider
                Container(
                  height: 1,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
                const SizedBox(height: 18),
                // Week dots
                Row(
                  children: List.generate(7, (i) {
                    final isToday = i == weekdayToday;
                    final logged = i < streak.length && streak[i];
                    return Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: logged
                                  ? const Color(0xFFB8E0C3)
                                  : Colors.transparent,
                              border: logged
                                  ? null
                                  : Border.all(
                                      color: isToday
                                          ? Colors.white.withValues(alpha: 0.5)
                                          : Colors.white.withValues(alpha: 0.2),
                                      width: isToday ? 1.5 : 1,
                                      style: isToday
                                          ? BorderStyle.solid
                                          : BorderStyle.solid,
                                    ),
                            ),
                            alignment: Alignment.center,
                            child: logged
                                ? const Icon(
                                    Icons.check,
                                    size: 12,
                                    color: Color(0xFF1F3D29),
                                  )
                                : (isToday
                                      ? Container(
                                          width: 5,
                                          height: 5,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                      : const SizedBox.shrink()),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            dayLabels[i],
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.white.withValues(alpha: 0.45),
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Connect Apple Health Card
// ─────────────────────────────────────────────────

class _ConnectHealthCard extends StatelessWidget {
  final VoidCallback onConnect;
  const _ConnectHealthCard({required this.onConnect});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = PastelPalette.of(context);
    return GestureDetector(
      onTap: () {
        Haptics.medium();
        onConnect();
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: p.blush.base.withValues(alpha: p.isDark ? 0.6 : 0.5),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: p.blush.deep.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: p.blush.base.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.favorite, size: 20, color: p.blush.deep),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.wellnessConnectAppleHealth,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: p.ink1,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.wellnessConnectAppleHealthDesc,
                    style: TextStyle(
                      fontSize: 12,
                      color: p.ink2,
                      letterSpacing: -0.1,
                    ),
                  ),
                ],
              ),
            ),
            Icon(CupertinoIcons.chevron_right, size: 16, color: p.ink3),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// 2. Streak Banner (7-day calendar, pulse flame)
// ─────────────────────────────────────────────────

class _StreakBanner extends StatefulWidget {
  final int streak;
  final Proverb proverb;

  const _StreakBanner({required this.streak, required this.proverb});

  @override
  State<_StreakBanner> createState() => _StreakBannerState();
}

class _StreakBannerState extends State<_StreakBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.15).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    // Determine today's weekday (1=Mon, 7=Sun)
    final now = DateTime.now();
    final todayWeekday = now.weekday; // 1=Mon .. 7=Sun
    final dayLabels = [
      l10n.dayMon,
      l10n.dayTue,
      l10n.dayWed,
      l10n.dayThu,
      l10n.dayFri,
      l10n.daySat,
      l10n.daySun,
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Pulsing flame
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _pulseAnimation.value,
                    child: child,
                  );
                },
                child: const Icon(
                  Icons.local_fire_department,
                  size: 22,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.wellnessConsecutiveDays(widget.streak),
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.4,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 7-day calendar (Mon-Sun)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final dayIndex = index + 1; // 1=Mon .. 7=Sun
              final isToday = dayIndex == todayWeekday;
              final isFilled = index < widget.streak.clamp(0, 7);

              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: index < 6 ? 6 : 0),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300 + (index * 60)),
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isToday
                          ? AppColors.accent.withValues(alpha: 0.12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isToday
                          ? Border.all(
                              color: AppColors.accent.withValues(alpha: 0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Column(
                      children: [
                        Text(
                          dayLabels[index],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: isToday
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isToday
                                ? AppColors.accent
                                : theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.1,
                          ),
                        ),
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: Duration(milliseconds: 300 + (index * 60)),
                          curve: Curves.easeOutCubic,
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isFilled
                                ? AppColors.accent
                                : theme.dividerColor.withValues(alpha: 0.4),
                          ),
                          child: isFilled
                              ? const Icon(
                                  CupertinoIcons.checkmark,
                                  size: 13,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 18),

          // Quote section (bigger)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.accent.withValues(alpha: 0.06)
                  : AppColors.accentSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Text(
                  widget.proverb.latin,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.instrumentSerif(
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                    color: AppColors.accent,
                    letterSpacing: 0.2,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.proverbTranslation(widget.proverb.key),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark
                        ? AppColors.accentLight.withValues(alpha: 0.7)
                        : AppColors.accent.withValues(alpha: 0.6),
                    letterSpacing: -0.1,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// 3. Exercise Tile (bounce + checkmark animation)
// ─────────────────────────────────────────────────

class _ExerciseTile extends StatefulWidget {
  final WellnessExercise exercise;
  final bool isCompleted;
  final ValueChanged<bool> onToggle;
  final int pointsPerExercise;

  const _ExerciseTile({
    required this.exercise,
    required this.isCompleted,
    required this.onToggle,
    required this.pointsPerExercise,
  });

  @override
  State<_ExerciseTile> createState() => _ExerciseTileState();
}

class _ExerciseTileState extends State<_ExerciseTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _bounceAnimation =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.95), weight: 30),
          TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.03), weight: 40),
          TweenSequenceItem(tween: Tween(begin: 1.03, end: 1.0), weight: 30),
        ]).animate(
          CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
        );
  }

  @override
  void didUpdateWidget(covariant _ExerciseTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isCompleted != widget.isCompleted) {
      _bounceController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AnimatedBuilder(
        animation: _bounceAnimation,
        builder: (context, child) {
          return Transform.scale(scale: _bounceAnimation.value, child: child);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: widget.isCompleted
                ? AppColors.accent.withValues(alpha: 0.08)
                : (isDark ? AppColors.darkCard : AppColors.lightCard),
            borderRadius: BorderRadius.circular(20),
            boxShadow: isDark || widget.isCompleted
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 6,
            ),
            leading: Stack(
              alignment: Alignment.center,
              children: [
                Icon(widget.exercise.icon, size: 28, color: AppColors.accent),
                // Checkmark overlay when completed
                if (widget.isCompleted)
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.elasticOut,
                    builder: (context, value, _) {
                      return Transform.scale(
                        scale: value,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            CupertinoIcons.checkmark,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
            title: Text(
              l10n.exerciseName(widget.exercise.id),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.3,
                color: theme.colorScheme.onSurface,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.exerciseDesc(widget.exercise.id),
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.textTheme.bodySmall?.color,
                    letterSpacing: -0.1,
                  ),
                ),
                if (widget.isCompleted)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      l10n.wellnessExercisePoints(widget.pointsPerExercise),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accent,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ),
              ],
            ),
            trailing: GestureDetector(
              onTap: () => widget.onToggle(!widget.isCompleted),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: widget.isCompleted
                      ? AppColors.success
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: widget.isCompleted
                        ? AppColors.success
                        : AppColors.primary300,
                    width: 2,
                  ),
                ),
                child: widget.isCompleted
                    ? const Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
            onTap: () => widget.onToggle(!widget.isCompleted),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// 4. Longevity Tip Card (number badge, gradient icon bg)
// ─────────────────────────────────────────────────

class _LongevityTipCard extends StatefulWidget {
  final LongevityTip tip;
  final int index;

  const _LongevityTipCard({required this.tip, required this.index});

  @override
  State<_LongevityTipCard> createState() => _LongevityTipCardState();
}

class _LongevityTipCardState extends State<_LongevityTipCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final tip = widget.tip;
    final gradientColors = AppColors
        .categoryGradients[widget.index % AppColors.categoryGradients.length];

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () {
          Haptics.light();
          setState(() => _expanded = !_expanded);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            border: _expanded
                ? Border.all(
                    color: AppColors.accent.withValues(alpha: 0.3),
                    width: 1.5,
                  )
                : null,
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: _expanded ? 0.08 : 0.04,
                      ),
                      blurRadius: _expanded ? 20 : 16,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Number badge + gradient icon background
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: gradientColors,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(tip.icon, size: 20, color: Colors.white),
                      ),
                      // Number badge
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.lightCard,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: gradientColors[0].withValues(alpha: 0.5),
                              width: 1.5,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '${widget.index + 1}',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: gradientColors[0],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tipTitle(widget.index),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.tipDesc(widget.index),
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      CupertinoIcons.chevron_down,
                      size: 16,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox.shrink(),
                secondChild: _buildStudySection(context, tip, l10n),
                crossFadeState: _expanded
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
                sizeCurve: Curves.easeOutCubic,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStudySection(
    BuildContext context,
    LongevityTip tip,
    AppLocalizations l10n,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.accent.withValues(alpha: 0.08)
              : AppColors.accentSurface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tip.studyTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
                letterSpacing: -0.2,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${tip.studyAuthors} - ${tip.studyJournal} (${tip.studyYear})',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: theme.textTheme.bodySmall?.color,
                letterSpacing: -0.1,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tipStudySummary(widget.index),
              style: TextStyle(
                fontSize: 13,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.1,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () async {
                Haptics.light();
                final uri = Uri.parse(tip.studyDoi);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.doc_text,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.wellnessTapToReadStudy,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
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
// 4.4 AI Coach Personal Card
// ─────────────────────────────────────────────────

class _AiCoachCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AiCoachCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    AppColors.accent.withValues(alpha: 0.15),
                    AppColors.accentDark.withValues(alpha: 0.1),
                  ]
                : [
                    AppColors.accentSurface,
                    AppColors.accent.withValues(alpha: 0.08),
                  ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.accent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                CupertinoIcons.sparkles,
                size: 22,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isRo ? 'AI Coach Personal' : 'Personal AI Coach',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isRo
                        ? 'Întreabă orice despre nutriție'
                        : 'Ask anything about nutrition',
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isRo ? 'În curând' : 'Coming soon',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF464B65),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: 18,
              color: AppColors.accent.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

// 4.45 Workout Plans Card
// ─────────────────────────────────────────────────

class _WorkoutPlansCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onTap;
  const _WorkoutPlansCard({required this.goal, required this.onTap});

  String _subtitleForGoal(Goal goal, bool isRo) {
    switch (goal) {
      case Goal.slabesc:
        return isRo
            ? '4 zile/săptămână • Cardio + Circuit'
            : '4 days/week • Cardio + Circuit';
      case Goal.mentin:
        return isRo
            ? '3 zile/săptămână • Full Body'
            : '3 days/week • Full Body';
      case Goal.masa:
        return isRo
            ? '5 zile/săptămână • Push/Pull/Legs'
            : '5 days/week • Push/Pull/Legs';
      case Goal.remodelare:
        return isRo
            ? '4 zile/săptămână • Upper/Lower Split'
            : '4 days/week • Upper/Lower Split';
      case Goal.longevitate:
        return isRo
            ? '3 zile/săptămână • Mobilitate + Forță'
            : '3 days/week • Mobility + Strength';
      case Goal.performanta:
        return isRo
            ? '5 zile/săptămână • Sport Specific'
            : '5 days/week • Sport Specific';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    AppColors.accent.withValues(alpha: 0.15),
                    AppColors.accentDark.withValues(alpha: 0.1),
                  ]
                : [
                    AppColors.accentSurface,
                    AppColors.accent.withValues(alpha: 0.08),
                  ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.accent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.fitness_center,
                size: 22,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Localizations.localeOf(context).languageCode == 'ro'
                        ? 'Planuri de Antrenament'
                        : 'Workout Plans',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _subtitleForGoal(
                      goal,
                      Localizations.localeOf(context).languageCode == 'ro',
                    ),
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: 18,
              color: AppColors.accent.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

// 4.5 AI Guidance Section
// ─────────────────────────────────────────────────

class _AiGuidanceSection extends StatelessWidget {
  final int streak;
  final int totalCalories;
  final int calorieTarget;
  final int completedExercises;
  final int totalExercises;

  const _AiGuidanceSection({
    required this.streak,
    required this.totalCalories,
    required this.calorieTarget,
    required this.completedExercises,
    required this.totalExercises,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final tips = <_GuidanceTip>[];

    // Calorie guidance
    final ratio = calorieTarget > 0 ? totalCalories / calorieTarget : 0.0;
    if (totalCalories == 0) {
      tips.add(
        _GuidanceTip(icon: Icons.restaurant, text: l10n.aiGuidanceLowCalories),
      );
    } else if (ratio < 0.5) {
      tips.add(
        _GuidanceTip(icon: Icons.restaurant, text: l10n.aiGuidanceLowCalories),
      );
    } else if (ratio > 1.2) {
      tips.add(
        _GuidanceTip(icon: Icons.bar_chart, text: l10n.aiGuidanceHighCalories),
      );
    } else {
      tips.add(
        _GuidanceTip(
          icon: Icons.check_circle,
          text: l10n.aiGuidanceGoodCalories,
        ),
      );
    }

    // Streak guidance
    if (streak >= 7) {
      tips.add(
        _GuidanceTip(
          icon: Icons.local_fire_department,
          text: l10n.aiGuidanceStreak(streak),
        ),
      );
    }

    // Exercise guidance
    if (completedExercises >= totalExercises && totalExercises > 0) {
      tips.add(
        _GuidanceTip(
          icon: Icons.emoji_events,
          text: l10n.aiGuidanceExerciseDone,
        ),
      );
    } else if (totalExercises > 0) {
      tips.add(
        _GuidanceTip(
          icon: Icons.fitness_center,
          text: l10n.aiGuidanceExerciseReminder,
        ),
      );
    }

    // Rotating daily tips
    final dailyTips = [
      _GuidanceTip(icon: Icons.water_drop, text: l10n.aiGuidanceHydration),
      _GuidanceTip(icon: Icons.directions_walk, text: l10n.aiGuidanceWalk),
    ];
    tips.add(dailyTips[DateTime.now().day % dailyTips.length]);

    // Show max 3 tips
    final displayTips = tips.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.wellnessAiGuidance,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.accent.withValues(alpha: 0.08)
                : AppColors.accentSurface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: displayTips.asMap().entries.map((entry) {
              final tip = entry.value;
              final isLast = entry.key == displayTips.length - 1;
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(tip.icon, size: 20, color: AppColors.accent),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tip.text,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.onSurface,
                            letterSpacing: -0.2,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (!isLast) ...[
                    const SizedBox(height: 10),
                    Divider(
                      height: 1,
                      color: isDark
                          ? AppColors.darkDivider
                          : AppColors.lightDivider,
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _GuidanceTip {
  final IconData icon;
  final String text;
  const _GuidanceTip({required this.icon, required this.text});
}

// ─────────────────────────────────────────────────
// 5. Body Goal Section
// ─────────────────────────────────────────────────

class _BodyGoalSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final recommendedExercises = [
      'Glute Bridge - 3 x 20',
      'Squats - 3 x 15',
      'Plank - 3 x 45s',
      'Hip Thrust - 3 x 12',
      'Side-Lying Leg Raises - 3 x 15',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.wellnessBodyRemodeling,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wellnessRecommendedExercises,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              ...recommendedExercises.map(
                (ex) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          ex,
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.colorScheme.onSurface,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Text(
                      'Roma non fuit una die condita',
                      style: GoogleFonts.instrumentSerif(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: AppColors.accent,
                        letterSpacing: 0.2,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.wellnessRomeNotBuilt,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.accent.withValues(alpha: 0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────
// Sleep Tracker Card (premium, with glow & animations)
// ─────────────────────────────────────────────────

class _SleepTrackerCard extends ConsumerStatefulWidget {
  final LongevityResult result;
  final VoidCallback onLogSleep;

  const _SleepTrackerCard({required this.result, required this.onLogSleep});

  @override
  ConsumerState<_SleepTrackerCard> createState() => _SleepTrackerCardState();
}

class _SleepTrackerCardState extends ConsumerState<_SleepTrackerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.15, end: 0.45).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    // Read manual sleep directly for immediate feedback
    final manualSleep = ref.watch(manualSleepProvider).valueOrNull;
    final avgFromResult = widget.result.avgSleepHours;
    final displayHours = (avgFromResult > 0)
        ? avgFromResult
        : (manualSleep ?? 0.0);
    final hasSleepData = displayHours > 0;
    final sleepDebt = widget.result.sleepDebtHours;

    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                ),
              BoxShadow(
                color: const Color(
                  0xFF7B68EE,
                ).withValues(alpha: _glowAnimation.value * 0.15),
                blurRadius: 24,
                spreadRadius: 1,
              ),
            ],
          ),
          child: child,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7B68EE), Color(0xFF9B8FFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7B68EE).withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.nightlight_round,
                  size: 22,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.sleepTrackingTitle,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    if (hasSleepData)
                      Text(
                        l10n.sleepAverage7Days(displayHours.toStringAsFixed(1)),
                        style: TextStyle(
                          fontSize: 13,
                          color: theme.textTheme.bodySmall?.color,
                          letterSpacing: -0.1,
                        ),
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Haptics.light();
                  widget.onLogSleep();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7B68EE).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF7B68EE).withValues(alpha: 0.25),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add, size: 16, color: Color(0xFF7B68EE)),
                      const SizedBox(width: 4),
                      Text(
                        l10n.sleepLogManually,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF7B68EE),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          if (hasSleepData) ...[
            const SizedBox(height: 20),
            _SleepVisualizationBar(avgHours: displayHours),
            const SizedBox(height: 18),

            // Sleep debt section
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark
                    ? (sleepDebt > 0
                          ? const Color(0xFFCC8844).withValues(alpha: 0.08)
                          : const Color(0xFF4ECDC4).withValues(alpha: 0.08))
                    : (sleepDebt > 0
                          ? const Color(0xFFCC8844).withValues(alpha: 0.06)
                          : const Color(0xFF4ECDC4).withValues(alpha: 0.06)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(
                    sleepDebt > 0
                        ? Icons.warning_amber_rounded
                        : Icons.check_circle_outline,
                    size: 20,
                    color: sleepDebt > 0
                        ? const Color(0xFFCC8844)
                        : const Color(0xFF4ECDC4),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sleepDebt > 0
                              ? l10n.sleepDebtHours(
                                  sleepDebt.toStringAsFixed(1),
                                )
                              : l10n.sleepNoDebt,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: sleepDebt > 0
                                ? const Color(0xFFCC8844)
                                : const Color(0xFF4ECDC4),
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (sleepDebt > 0)
                          Text(
                            l10n.sleepRecoveryEstimate(sleepDebt.ceil()),
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.textTheme.bodySmall?.color,
                              letterSpacing: -0.1,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SleepTipRow(isDark: isDark),
          ] else ...[
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF7B68EE).withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF7B68EE).withValues(alpha: 0.12),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.bedtime_outlined,
                    size: 36,
                    color: const Color(0xFF7B68EE).withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.sleepNoDataYet,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.sleepDialogSubtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      Haptics.medium();
                      widget.onLogSleep();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7B68EE), Color(0xFF9B8FFF)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF7B68EE,
                            ).withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(
                        l10n.sleepLogManually,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Sleep Visualization Bar
// ─────────────────────────────────────────────────

class _SleepVisualizationBar extends StatelessWidget {
  final double avgHours;
  const _SleepVisualizationBar({required this.avgHours});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (avgHours / 14.0).clamp(0.0, 1.0);
    const optimalStart = 7.0 / 14.0;
    const optimalEnd = 9.0 / 14.0;

    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: avgHours),
          duration: const Duration(milliseconds: 1500),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            final h = value.floor();
            final m = ((value - h) * 60).round();
            return Text(
              '${h}h ${m}m',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                letterSpacing: -2,
                color: theme.colorScheme.onSurface,
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 28,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 1800),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return CustomPaint(
                size: const Size(double.infinity, 28),
                painter: _SleepBarPainter(
                  progress: value,
                  optimalStart: optimalStart,
                  optimalEnd: optimalEnd,
                  isDark: theme.brightness == Brightness.dark,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '0h',
              style: TextStyle(
                fontSize: 11,
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
            Text(
              '7h',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4ECDC4),
              ),
            ),
            Text(
              '9h',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4ECDC4),
              ),
            ),
            Text(
              '14h',
              style: TextStyle(
                fontSize: 11,
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SleepBarPainter extends CustomPainter {
  final double progress;
  final double optimalStart;
  final double optimalEnd;
  final bool isDark;

  _SleepBarPainter({
    required this.progress,
    required this.optimalStart,
    required this.optimalEnd,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final w = size.width;
    final radius = h / 2;

    final trackPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.06)
          : Colors.black.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w, h),
        Radius.circular(radius),
      ),
      trackPaint,
    );

    final optimalPaint = Paint()
      ..color = const Color(0xFF4ECDC4).withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(optimalStart * w, 0, (optimalEnd - optimalStart) * w, h),
        Radius.circular(radius),
      ),
      optimalPaint,
    );

    if (progress > 0) {
      final fillWidth = progress * w;
      final isOptimal = progress >= optimalStart && progress <= optimalEnd;
      final gradient = LinearGradient(
        colors: isOptimal
            ? [const Color(0xFF4ECDC4), const Color(0xFF7B68EE)]
            : [const Color(0xFF7B68EE), const Color(0xFF9B8FFF)],
      );
      final fillPaint = Paint()
        ..shader = gradient.createShader(Rect.fromLTWH(0, 0, fillWidth, h))
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, fillWidth, h),
          Radius.circular(radius),
        ),
        fillPaint,
      );

      final dotX = fillWidth;
      final dotY = h / 2;
      final glowPaint = Paint()
        ..color = const Color(0xFF7B68EE).withValues(alpha: 0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawCircle(Offset(dotX, dotY), 6, glowPaint);

      final dotPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dotX, dotY), 5, dotPaint);

      final innerPaint = Paint()
        ..color = const Color(0xFF7B68EE)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dotX, dotY), 3, innerPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SleepBarPainter old) =>
      old.progress != progress || old.isDark != isDark;
}

// ─────────────────────────────────────────────────
// Sleep Tip Row
// ─────────────────────────────────────────────────

class _SleepTipRow extends StatelessWidget {
  final bool isDark;
  const _SleepTipRow({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tips = [
      l10n.sleepTipBedtime,
      l10n.sleepTipNoPhone,
      l10n.sleepTipTemperature,
    ];
    final tip = tips[DateTime.now().day % tips.length];

    return Row(
      children: [
        Icon(
          CupertinoIcons.lightbulb,
          size: 14,
          color: const Color(0xFF7B68EE).withValues(alpha: 0.6),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            tip,
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: isDark
                  ? Colors.white.withValues(alpha: 0.5)
                  : Colors.black.withValues(alpha: 0.5),
              letterSpacing: -0.1,
            ),
          ),
        ),
      ],
    );
  }
}
