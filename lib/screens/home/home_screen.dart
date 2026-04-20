import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/utils/proverbs.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/gamification_provider.dart';
import 'package:vita_cal/models/gamification.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/widgets/goal_gradient_message.dart';
import 'package:vita_cal/widgets/meal_suggestion_banner.dart';
import 'package:vita_cal/providers/streak_freeze_provider.dart';
import 'package:vita_cal/widgets/streak_lost_overlay.dart';
import 'package:vita_cal/services/revenue_cat_service.dart';
import 'widgets/calorie_ring.dart';
import 'widgets/macro_summary.dart';
import 'widgets/meal_card.dart';
import 'widgets/water_tracker.dart';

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

  // Proverb gradient animation controller
  late AnimationController _proverbGradientController;

  // Typewriter greeting animation
  late AnimationController _typewriterController;
  bool _isFirstOpenToday = false;
  bool _typewriterDone = false;

  // Reports shimmer animation
  late AnimationController _reportsShimmerController;

  // Parallax scroll offset
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _migrateWaterIfNeeded();
    _checkFirstOpenToday();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Proverb animated gradient - 5 second loop
    _proverbGradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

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

    // Create 9 staggered animations for each section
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
        // Start typewriter animation for first daily open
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
    _proverbGradientController.dispose();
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

    // Migrate any recent water_YYYY-MM-DD keys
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

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(profileProvider);
    final mealsAsync = ref.watch(todayMealsProvider);
    final totalCalories = ref.watch(todayCaloriesProvider);
    final totalProtein = ref.watch(todayProteinProvider);
    final totalCarbs = ref.watch(todayCarbsProvider);
    final totalFat = ref.watch(todayFatProvider);
    final gamificationAsync = ref.watch(gamificationProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final proverb = Proverbs.dailyProverb;

    final streakFreezeAsync = ref.watch(streakFreezeProvider);
    final streakFreezeState = streakFreezeAsync.valueOrNull;

    return Stack(
      children: [
        SafeArea(
          bottom: false,
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification) {
                setState(() {
                  _scrollOffset = notification.metrics.pixels;
                });
              }
              return false;
            },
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
                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                ),

                // ── XP & Level Badge ──
                SliverToBoxAdapter(
                  child: _animated(
                    0,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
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
                                color: isDark
                                    ? AppColors.darkCard
                                    : AppColors.lightCard,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: isDark
                                    ? null
                                    : [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.04,
                                          ),
                                          blurRadius: 10,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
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
                                    AppLocalizations.of(context).homeLevel(
                                      AppLocalizations.of(
                                        context,
                                      ).levelName(level.name),
                                    ),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -0.3,
                                      color: theme.colorScheme.onSurface,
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
                                    style: TextStyle(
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
                                    color: theme.textTheme.bodySmall?.color,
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

                // ── Header with greeting & avatar (parallax) ──
                SliverToBoxAdapter(
                  child: _animated(
                    0,
                    Transform.translate(
                      offset: Offset(0, _scrollOffset * 0.3),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: isDark
                                  ? [
                                      AppColors.accent.withValues(alpha: 0.08),
                                      AppColors.mintGreen.withValues(
                                        alpha: 0.04,
                                      ),
                                    ]
                                  : [
                                      AppColors.accent.withValues(alpha: 0.06),
                                      AppColors.mintGreen.withValues(
                                        alpha: 0.03,
                                      ),
                                    ],
                            ),
                          ),
                          child: profileAsync.when(
                            data: (profile) {
                              final greeting = AppLocalizations.of(
                                context,
                              ).greetingFromHour(DateTime.now().hour);
                              final name = profile?.name ?? '';
                              final fullGreeting =
                                  '$greeting${name.isNotEmpty ? ',' : ''}';
                              return Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Typewriter effect for first daily open
                                        if (_isFirstOpenToday &&
                                            !_typewriterDone)
                                          AnimatedBuilder(
                                            animation: _typewriterController,
                                            builder: (context, child) {
                                              final charCount =
                                                  (_typewriterController.value *
                                                          fullGreeting.length)
                                                      .round();
                                              return Text(
                                                fullGreeting.substring(
                                                  0,
                                                  charCount,
                                                ),
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w400,
                                                  color: theme
                                                      .textTheme
                                                      .bodySmall
                                                      ?.color,
                                                  letterSpacing: -0.2,
                                                ),
                                              );
                                            },
                                          )
                                        else
                                          Text(
                                            fullGreeting,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w400,
                                              color: theme
                                                  .textTheme
                                                  .bodySmall
                                                  ?.color,
                                              letterSpacing: -0.2,
                                            ),
                                          ),
                                        if (name.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            name,
                                            style: TextStyle(
                                              fontSize: 28,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: -0.8,
                                              color:
                                                  theme.colorScheme.onSurface,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  // Messages icon
                                  GestureDetector(
                                    onTap: () {
                                      Haptics.light();
                                      context.push('/messages');
                                    },
                                    child: Consumer(
                                      builder: (context, ref, _) {
                                        final unread =
                                            ref
                                                .watch(unreadMessagesProvider)
                                                .valueOrNull ??
                                            0;
                                        return Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isDark
                                                    ? Colors.white.withValues(
                                                        alpha: 0.06,
                                                      )
                                                    : Colors.black.withValues(
                                                        alpha: 0.04,
                                                      ),
                                              ),
                                              child: Icon(
                                                CupertinoIcons.chat_bubble_fill,
                                                size: 18,
                                                color: isDark
                                                    ? AppColors
                                                          .darkIconSecondary
                                                    : AppColors
                                                          .lightIconSecondary,
                                              ),
                                            ),
                                            if (unread > 0)
                                              Positioned(
                                                top: -2,
                                                right: -2,
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 5,
                                                        vertical: 1,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: AppColors.coral,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                    border: Border.all(
                                                      color: isDark
                                                          ? AppColors
                                                                .darkBackground
                                                          : AppColors
                                                                .lightBackground,
                                                      width: 1.5,
                                                    ),
                                                  ),
                                                  child: Text(
                                                    unread > 9
                                                        ? '9+'
                                                        : '$unread',
                                                    style: const TextStyle(
                                                      fontSize: 9,
                                                      fontWeight:
                                                          FontWeight.w700,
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
                                  const SizedBox(width: 10),
                                  // Avatar & streak
                                  GestureDetector(
                                    onTap: () => context.go('/profile'),
                                    child: Stack(
                                      children: [
                                        FutureBuilder<String?>(
                                          future:
                                              SharedPreferences.getInstance()
                                                  .then(
                                                    (p) => p.getString(
                                                      'avatar_path',
                                                    ),
                                                  ),
                                          builder: (context, snap) {
                                            final path = snap.data;
                                            final hasLocalAvatar =
                                                path != null &&
                                                File(path).existsSync();
                                            final remoteUrl =
                                                profile?.avatarUrl;
                                            final hasRemoteAvatar =
                                                !hasLocalAvatar &&
                                                remoteUrl != null &&
                                                remoteUrl.isNotEmpty;
                                            ImageProvider? imageProvider;
                                            if (hasLocalAvatar) {
                                              imageProvider = FileImage(
                                                File(path),
                                              );
                                            } else if (hasRemoteAvatar) {
                                              imageProvider = NetworkImage(
                                                remoteUrl,
                                              );
                                            }
                                            return Container(
                                              width: 48,
                                              height: 48,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: imageProvider == null
                                                    ? AppColors.accentGradient
                                                    : null,
                                                image: imageProvider != null
                                                    ? DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : null,
                                              ),
                                              child: imageProvider == null
                                                  ? Center(
                                                      child: Text(
                                                        name.isNotEmpty
                                                            ? name[0]
                                                                  .toUpperCase()
                                                            : 'V',
                                                        style: const TextStyle(
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    )
                                                  : null,
                                            );
                                          },
                                        ),
                                        if (profile != null &&
                                            profile.currentStreak > 0)
                                          Positioned(
                                            right: -2,
                                            top: -2,
                                            child: Builder(
                                              builder: (context) {
                                                final isMilestone =
                                                    const {
                                                      7,
                                                      14,
                                                      30,
                                                      50,
                                                      100,
                                                    }.contains(
                                                      profile.currentStreak,
                                                    );
                                                return Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 5,
                                                        vertical: 2,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    gradient: isMilestone
                                                        ? const LinearGradient(
                                                            colors: [
                                                              AppColors
                                                                  .warmOrange,
                                                              AppColors
                                                                  .goldenYellow,
                                                            ],
                                                          )
                                                        : null,
                                                    color: isMilestone
                                                        ? null
                                                        : Colors.orange,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                    border: Border.all(
                                                      color: isDark
                                                          ? Colors.black
                                                          : Colors.white,
                                                      width: 2,
                                                    ),
                                                    boxShadow: isMilestone
                                                        ? [
                                                            BoxShadow(
                                                              color: AppColors
                                                                  .warmOrange
                                                                  .withValues(
                                                                    alpha: 0.6,
                                                                  ),
                                                              blurRadius: 8,
                                                              spreadRadius: 1,
                                                            ),
                                                          ]
                                                        : null,
                                                  ),
                                                  child: Transform.scale(
                                                    scale: isMilestone
                                                        ? 1.1
                                                        : 1.0,
                                                    child: Text(
                                                      '${profile.currentStreak}',
                                                      style: const TextStyle(
                                                        fontSize: 9,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                            loading: () => const SizedBox(height: 60),
                            error: (_, _) => const SizedBox(height: 60),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Daily proverb — premium quote card (moved to top) ──
                SliverToBoxAdapter(
                  child: _animated(
                    1,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: AnimatedBuilder(
                        animation: _proverbGradientController,
                        builder: (context, child) {
                          final t = _proverbGradientController.value;
                          return Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.lerp(
                                    isDark
                                        ? AppColors.darkCard
                                        : AppColors.lightCard,
                                    AppColors.accent.withValues(
                                      alpha: isDark ? 0.12 : 0.06,
                                    ),
                                    (sin(t * 2 * pi) * 0.5 + 0.5),
                                  )!,
                                  Color.lerp(
                                    isDark
                                        ? AppColors.darkCard
                                        : AppColors.lightCard,
                                    AppColors.lavender.withValues(
                                      alpha: isDark ? 0.10 : 0.05,
                                    ),
                                    (cos(t * 2 * pi) * 0.5 + 0.5),
                                  )!,
                                  Color.lerp(
                                    isDark
                                        ? AppColors.darkCard
                                        : AppColors.lightCard,
                                    AppColors.mintGreen.withValues(
                                      alpha: isDark ? 0.08 : 0.04,
                                    ),
                                    (sin((t + 0.33) * 2 * pi) * 0.5 + 0.5),
                                  )!,
                                ],
                              ),
                              boxShadow: isDark
                                  ? null
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.04,
                                        ),
                                        blurRadius: 16,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                            ),
                            child: IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Container(
                                    width: 4,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(16),
                                        bottomLeft: Radius.circular(16),
                                      ),
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          AppColors.accent,
                                          AppColors.lavender,
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        16,
                                        18,
                                        12,
                                        18,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\u201E${AppLocalizations.of(context).quoteText(proverb.key)}\u201D',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontStyle: FontStyle.italic,
                                              fontWeight: FontWeight.w600,
                                              color: isDark
                                                  ? AppColors.darkText
                                                  : AppColors.primary,
                                              letterSpacing: 0.1,
                                              height: 1.35,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            AppLocalizations.of(
                                              context,
                                            ).quoteSub(proverb.key),
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: isDark
                                                  ? AppColors.darkTextSecondary
                                                  : AppColors
                                                        .lightTextSecondary,
                                              height: 1.4,
                                            ),
                                          ),
                                          if (proverb.author.isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            Text(
                                              '\u2014 ${proverb.author}',
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color:
                                                    (isDark
                                                            ? AppColors
                                                                  .darkTextTertiary
                                                            : AppColors.primary)
                                                        .withValues(alpha: 0.7),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // ── Calorie Ring ──
                SliverToBoxAdapter(
                  child: _animated(
                    1,
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Center(
                        child: profileAsync.when(
                          data: (profile) => CalorieRing(
                            consumed: totalCalories,
                            target: profile?.dailyCalorieTarget ?? 2000,
                            proteinConsumed: totalProtein,
                            proteinTarget: profile?.proteinTarget ?? 150,
                            carbsConsumed: totalCarbs,
                            carbsTarget: profile?.carbsTarget ?? 200,
                            fatConsumed: totalFat,
                            fatTarget: profile?.fatTarget ?? 65,
                          ),
                          loading: () =>
                              const CalorieRing(consumed: 0, target: 2000),
                          error: (_, _) =>
                              const CalorieRing(consumed: 0, target: 2000),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Goal Gradient Message (moved up — context for ring) ──
                SliverToBoxAdapter(
                  child: profileAsync.when(
                    data: (profile) {
                      if (profile == null) return const SizedBox.shrink();
                      final waterGlasses =
                          ref.watch(todayWaterProvider).valueOrNull ?? 0;
                      final gamState = gamificationAsync.valueOrNull;
                      final completedMissions =
                          gamState?.dailyMissions
                              .where((m) => m.isCompleted)
                              .length ??
                          0;
                      return GoalGradientMessage(
                        caloriesConsumed: totalCalories,
                        calorieTarget: profile.dailyCalorieTarget,
                        proteinConsumed: totalProtein.toInt(),
                        proteinTarget: profile.proteinTarget,
                        waterGlasses: waterGlasses,
                        waterTarget: profile.waterGoalGlasses,
                        currentStreak: profile.currentStreak,
                        completedMissions: completedMissions,
                        totalMissions: 3,
                        userGoal: profile.goal.name,
                        hasLoggedToday:
                            mealsAsync.valueOrNull?.isNotEmpty ?? false,
                      );
                    },
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),
                ),

                // ── Macro Summary (moved up — pairs with ring) ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: profileAsync.when(
                        data: (profile) => MacroSummary(
                          proteinConsumed: totalProtein,
                          carbsConsumed: totalCarbs,
                          fatConsumed: totalFat,
                          proteinTarget: profile?.proteinTarget ?? 150,
                          carbsTarget: profile?.carbsTarget ?? 200,
                          fatTarget: profile?.fatTarget ?? 65,
                        ),
                        loading: () => const MacroSummary(
                          proteinConsumed: 0,
                          carbsConsumed: 0,
                          fatConsumed: 0,
                          proteinTarget: 150,
                          carbsTarget: 200,
                          fatTarget: 65,
                        ),
                        error: (_, _) => const MacroSummary(
                          proteinConsumed: 0,
                          carbsConsumed: 0,
                          fatConsumed: 0,
                          proteinTarget: 150,
                          carbsTarget: 200,
                          fatTarget: 65,
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Quick Workout — premium glass card ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                      child: GestureDetector(
                        onTap: () {
                          Haptics.medium();
                          context.push('/gym');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.lightCard,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.accent.withValues(alpha: 0.15),
                            ),
                            boxShadow: isDark
                                ? null
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.06,
                                      ),
                                      blurRadius: 20,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  gradient: AppColors.accentGradient,
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  CupertinoIcons.flame_fill,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      Localizations.localeOf(
                                                context,
                                              ).languageCode ==
                                              'ro'
                                          ? 'Antrenament rapid'
                                          : 'Quick Workout',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isDark
                                            ? AppColors.darkText
                                            : AppColors.lightText,
                                        letterSpacing: -0.3,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      Localizations.localeOf(
                                                context,
                                              ).languageCode ==
                                              'ro'
                                          ? 'Alege un program sau creează-ți propriul'
                                          : 'Pick a program or build your own',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark
                                            ? AppColors.darkTextTertiary
                                            : AppColors.lightTextTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                CupertinoIcons.chevron_right,
                                size: 18,
                                color: AppColors.accent,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Streak + Longevity Banner ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: profileAsync.when(
                        data: (profile) {
                          if (profile == null) return const SizedBox.shrink();
                          return _StreakLongevityBanner(
                            streak: profile.currentStreak,
                            longevityScore: profile.longevityScore,
                            age: profile.age,
                          );
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),

                // ── Leaderboard Quick Access ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                      child: GestureDetector(
                        onTap: () {
                          Haptics.light();
                          context.push('/leaderboard');
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.coral.withValues(
                                  alpha: isDark ? 0.15 : 0.08,
                                ),
                                AppColors.teal.withValues(
                                  alpha: isDark ? 0.10 : 0.05,
                                ),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.coral.withValues(alpha: 0.2),
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.coral.withValues(
                                    alpha: 0.15,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  CupertinoIcons.flame_fill,
                                  color: AppColors.coral,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(
                                        context,
                                      ).homeLeaderboardTitle,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: isDark
                                            ? AppColors.darkText
                                            : AppColors.lightText,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      AppLocalizations.of(
                                        context,
                                      ).homeLeaderboardSubtitle,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: isDark
                                            ? AppColors.darkTextTertiary
                                            : AppColors.lightTextTertiary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                CupertinoIcons.chevron_right,
                                size: 16,
                                color: isDark
                                    ? AppColors.darkTextTertiary
                                    : AppColors.lightTextTertiary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Mini Sleep Indicator ──
                SliverToBoxAdapter(
                  child: _animated(
                    2,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                      child: _MiniSleepCard(),
                    ),
                  ),
                ),

                // ── Water Tracker ──
                SliverToBoxAdapter(
                  child: _animated(
                    5,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: WaterTracker(
                        glasses: ref.watch(todayWaterProvider).valueOrNull ?? 0,
                        onChanged: (glasses) {
                          ref
                              .read(todayWaterProvider.notifier)
                              .updateGlasses(glasses);
                        },
                      ),
                    ),
                  ),
                ),

                // ── Daily Missions Card ──
                SliverToBoxAdapter(
                  child: _animated(
                    6,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: gamificationAsync.when(
                        data: (gamState) {
                          final missions = gamState.dailyMissions;
                          if (missions.isEmpty) return const SizedBox.shrink();
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkCard
                                  : theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: isDark
                                  ? null
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.05,
                                        ),
                                        blurRadius: 12,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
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
                                      AppLocalizations.of(
                                        context,
                                      ).homeDailyMissions,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.3,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      '${missions.where((m) => m.isCompleted).length}/${missions.length}',
                                      style: TextStyle(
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
                                                  AppLocalizations.of(
                                                    context,
                                                  ).missionTitle(
                                                    mission.titleKey,
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: -0.2,
                                                    color: mission.isCompleted
                                                        ? AppColors.healthGreen
                                                        : theme
                                                              .colorScheme
                                                              .onSurface,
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

                // ── Reports Card with shimmer effect ──
                SliverToBoxAdapter(
                  child: _animated(
                    7,
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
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
                                color: isDark
                                    ? AppColors.darkCard
                                    : AppColors.lightCard,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: isDark
                                    ? null
                                    : [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.05,
                                          ),
                                          blurRadius: 10,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                children: [
                                  // Shimmer gradient overlay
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
                                        height: 78,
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
                                                      AppLocalizations.of(
                                                        context,
                                                      ).reportsViewReports,
                                                      style: const TextStyle(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: -0.3,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      AppLocalizations.of(
                                                        context,
                                                      ).homeInsightsAvailable,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w400,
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
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 3,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: AppColors.accent
                                                      .withValues(alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                child: Text(
                                                  'NEW',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.accent,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Icon(
                                                CupertinoIcons.chevron_right,
                                                size: 16,
                                                color: isDark
                                                    ? AppColors
                                                          .darkTextSecondary
                                                    : AppColors
                                                          .lightTextSecondary,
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
                    padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                    child: _animated(8, const _AiCoachHomeCard()),
                  ),
                ),

                // ── Section title — Today's meals ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                    child: Row(
                      children: [
                        Text(
                          AppLocalizations.of(context).homeTodaysMeals,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Haptics.light();
                            context.push('/camera');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              gradient: AppColors.accentGradient,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.accent.withValues(
                                    alpha: 0.3,
                                  ),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  CupertinoIcons.plus,
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  AppLocalizations.of(context).homeAdd,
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
                ),

                // ── Meal Suggestion Banner ──
                SliverToBoxAdapter(
                  child: Builder(
                    builder: (context) {
                      final suggestion = ref.watch(mealSuggestionProvider);
                      final meals = mealsAsync.valueOrNull ?? [];
                      if (suggestion == null) return const SizedBox.shrink();
                      // Don't show if user already logged this meal type
                      final alreadyLogged = meals.any(
                        (m) =>
                            m.mealType.toLowerCase() ==
                            suggestion.mealType.toLowerCase(),
                      );
                      if (alreadyLogged) return const SizedBox.shrink();
                      return MealSuggestionBanner(
                        suggestion: suggestion,
                        onAccept: () {
                          context.push('/camera');
                        },
                        onDismiss: () {
                          // Dismissed by user
                        },
                      );
                    },
                  ),
                ),

                // ── Meals list ──
                mealsAsync.when(
                  data: (meals) {
                    if (meals.isEmpty) {
                      return SliverToBoxAdapter(
                        child: _EmptyMealsCard(proverb: proverb),
                      );
                    }
                    return SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      sliver: SliverList.separated(
                        itemCount: meals.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final meal = meals[index];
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
                                  title: Text(
                                    AppLocalizations.of(
                                      context,
                                    ).homeDeleteMealTitle,
                                  ),
                                  content: Text(
                                    AppLocalizations.of(
                                      context,
                                    ).homeDeleteMealConfirm,
                                  ),
                                  actions: [
                                    CupertinoDialogAction(
                                      isDefaultAction: true,
                                      onPressed: () =>
                                          Navigator.pop(ctx, false),
                                      child: Text(
                                        AppLocalizations.of(
                                          context,
                                        ).commonCancel,
                                      ),
                                    ),
                                    CupertinoDialogAction(
                                      isDestructiveAction: true,
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: Text(
                                        AppLocalizations.of(
                                          context,
                                        ).commonDelete,
                                      ),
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
                  error: (error, _) => SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          AppLocalizations.of(context).homeLoadingMealsError,
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.textTheme.bodySmall?.color,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Bottom padding for tab bar
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ),
        ),
        // ── Streak Lost Overlay ──
        if (streakFreezeState != null && streakFreezeState.streakLostToday)
          StreakLostOverlay(
            lostStreakLength: streakFreezeState.lostStreakLength,
            longestStreak: streakFreezeState.longestStreak,
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────
// Streak + Longevity Banner (redesigned with mini gauge)
// ─────────────────────────────────────────────────

class _StreakLongevityBanner extends StatelessWidget {
  final int streak;
  final int longevityScore;
  final int age;

  const _StreakLongevityBanner({
    required this.streak,
    required this.longevityScore,
    required this.age,
  });

  static const _milestones = {7, 14, 30, 50, 100};

  bool get _isMilestone => _milestones.contains(streak);
  bool get _isGoldStreak => streak > 7;
  bool get _isGlowStreak => streak > 30;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    // Streak color logic: >7 days = gold, otherwise orange
    final streakColor = _isGoldStreak
        ? AppColors.goldenYellow
        : AppColors.warmOrange;

    return Row(
      children: [
        // Streak chip with milestone glow
        if (streak > 0)
          Expanded(
            child: GestureDetector(
              onTap: () => context.go('/wellness'),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [
                            AppColors.darkCard,
                            _isMilestone || _isGoldStreak
                                ? streakColor.withValues(alpha: 0.18)
                                : AppColors.warmOrange.withValues(alpha: 0.08),
                          ]
                        : [
                            AppColors.lightCard,
                            _isMilestone || _isGoldStreak
                                ? streakColor.withValues(alpha: 0.14)
                                : AppColors.warmOrange.withValues(alpha: 0.06),
                          ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: _isMilestone || _isGoldStreak
                      ? Border.all(
                          color: streakColor.withValues(alpha: 0.5),
                          width: 1.5,
                        )
                      : null,
                  boxShadow: _isGlowStreak
                      ? [
                          BoxShadow(
                            color: AppColors.goldenYellow.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 20,
                            spreadRadius: 2,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: AppColors.warmOrange.withValues(alpha: 0.25),
                            blurRadius: 32,
                            spreadRadius: 4,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : _isMilestone
                      ? [
                          BoxShadow(
                            color: AppColors.warmOrange.withValues(alpha: 0.3),
                            blurRadius: 16,
                            spreadRadius: 1,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: AppColors.goldenYellow.withValues(
                              alpha: 0.15,
                            ),
                            blurRadius: 24,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      size: _isMilestone || _isGoldStreak ? 26 : 22,
                      color: _isGoldStreak
                          ? AppColors.goldenYellow
                          : _isMilestone
                          ? AppColors.warmOrange
                          : AppColors.accent,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Scale animation at milestones (1.1x)
                          Transform.scale(
                            scale: _isMilestone ? 1.1 : 1.0,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '$streak',
                              style: TextStyle(
                                fontSize: _isMilestone ? 22 : 20,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                                color: _isGoldStreak
                                    ? AppColors.goldenYellow
                                    : _isMilestone
                                    ? AppColors.warmOrange
                                    : theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          Text(
                            AppLocalizations.of(context).streakConsecutiveDays,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: _isMilestone || _isGoldStreak
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: _isGoldStreak
                                  ? AppColors.goldenYellow.withValues(
                                      alpha: 0.8,
                                    )
                                  : _isMilestone
                                  ? AppColors.warmOrange.withValues(alpha: 0.8)
                                  : theme.textTheme.bodySmall?.color,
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
          ),
        if (streak > 0) const SizedBox(width: 10),
        // Longevity card with mini circular gauge
        Expanded(
          child: GestureDetector(
            onTap: () => context.go('/wellness'),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          AppColors.darkCard,
                          AppColors.accent.withValues(alpha: 0.12),
                        ]
                      : [
                          AppColors.lightCard,
                          AppColors.accent.withValues(alpha: 0.08),
                        ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Row(
                children: [
                  // Mini circular gauge for longevity score
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: CustomPaint(
                      painter: _MiniGaugePainter(
                        score: longevityScore,
                        isDark: isDark,
                      ),
                      child: Center(
                        child: Text(
                          '$longevityScore',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.accent,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isRo
                              ? 'Scor: $longevityScore/100'
                              : 'Score: $longevityScore/100',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                            color: theme.colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          l10n.homeLongevityScore,
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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

    // Background track
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.black.withValues(alpha: 0.06);

    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc with gradient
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
// Empty meals card (redesigned, more inviting)
// ─────────────────────────────────────────────────

class _EmptyMealsCard extends StatelessWidget {
  final Proverb proverb;

  const _EmptyMealsCard({required this.proverb});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [AppColors.darkCard, AppColors.accent.withValues(alpha: 0.06)]
                : [
                    AppColors.lightCard,
                    AppColors.accent.withValues(alpha: 0.04),
                  ],
          ),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          children: [
            // Illustration-like icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.accent.withValues(alpha: 0.12),
                    AppColors.mintGreen.withValues(alpha: 0.08),
                  ],
                ),
              ),
              child: Icon(
                Icons.restaurant_menu,
                size: 36,
                color: AppColors.accent.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context).homePhotographFirstMeal,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            // Proverb in bigger italic font
            Text(
              '\u201E${AppLocalizations.of(context).proverbTranslation(proverb.key)}\u201D',
              style: GoogleFonts.instrumentSerif(
                fontSize: 17,
                fontStyle: FontStyle.italic,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Haptics.medium();
                  context.push('/camera');
                },
                icon: const Icon(CupertinoIcons.camera_fill, size: 18),
                label: Text(AppLocalizations.of(context).homeScanFood),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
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
// Mini Sleep Card for Home Screen
// ─────────────────────────────────────────────────

class _MiniSleepCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final longevityAsync = ref.watch(longevityScoreProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final result = longevityAsync.valueOrNull;
    if (result == null) return const SizedBox.shrink();

    final hasSleep = result.avgSleepHours > 0;

    return GestureDetector(
      onTap: () => context.go('/wellness'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
                    AppColors.darkCard,
                    const Color(0xFF7B68EE).withValues(alpha: 0.10),
                  ]
                : [
                    AppColors.lightCard,
                    const Color(0xFF7B68EE).withValues(alpha: 0.06),
                  ],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7B68EE), Color(0xFF9B8FFF)],
                ),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.nightlight_round,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: hasSleep
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${result.avgSleepHours.toStringAsFixed(1)}h',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.3,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          l10n.sleepAverage7Days(
                            result.avgSleepHours.toStringAsFixed(1),
                          ),
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    )
                  : Text(
                      l10n.sleepLogManually,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF7B68EE),
                        letterSpacing: -0.2,
                      ),
                    ),
            ),
            if (hasSleep && result.sleepDebtHours > 0) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFCC8844).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.sleepDebtHours(result.sleepDebtHours.toStringAsFixed(1)),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFCC8844),
                  ),
                ),
              ),
            ] else if (hasSleep) ...[
              const Icon(
                Icons.check_circle,
                size: 18,
                color: Color(0xFF4ECDC4),
              ),
            ],
            const SizedBox(width: 4),
            Icon(
              CupertinoIcons.chevron_right,
              size: 14,
              color: theme.textTheme.bodySmall?.color,
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------
// XP Level Detail Sheet (shown on tap)
// -------------------------------------------------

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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    return Material(
      type: MaterialType.transparency,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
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
            // Level icon large
            Icon(currentLevel.iconData, size: 48, color: AppColors.accent),
            const SizedBox(height: 12),
            Text(
              currentLevel.name,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: theme.colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              '$totalXP XP',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 20),
            // Progress to next level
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
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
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
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      letterSpacing: -0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ] else
              Text(
                isRo ? 'Nivel maxim atins!' : 'Max level reached!',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.goldenYellow,
                ),
              ),
            const SizedBox(height: 20),
            // All levels overview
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
                        color: isCurrentOrPast
                            ? AppColors.accent
                            : (isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary),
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
                            color: isCurrentOrPast
                                ? theme.colorScheme.onSurface
                                : (isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary),
                          ),
                        ),
                      ),
                      Text(
                        '${tier.minXP} XP',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isCurrentOrPast
                              ? AppColors.accent
                              : (isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary),
                        ),
                      ),
                      if (isCurrentOrPast) ...[
                        const SizedBox(width: 8),
                        Icon(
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
        margin: const EdgeInsets.symmetric(horizontal: 24),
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
                              style: GoogleFonts.jetBrainsMono(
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
