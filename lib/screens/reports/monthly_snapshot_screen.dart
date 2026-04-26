import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/services/monthly_snapshot_service.dart';
import 'package:vita_cal/services/share_card_service.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/subscription_provider.dart';

// ── Provider ──

final monthlySnapshotServiceProvider = Provider<MonthlySnapshotService>(
  (ref) => MonthlySnapshotService(ref.watch(supabaseProvider)),
);

final monthlySnapshotProvider = FutureProvider.family<MonthlySnapshot?, String>(
  (ref, userId) async {
    final service = ref.read(monthlySnapshotServiceProvider);
    final now = DateTime.now();
    final prevMonth = DateTime(now.year, now.month - 1, 1);

    // Try cached first
    final cached = await service.getSnapshot(
      userId,
      prevMonth.year,
      prevMonth.month,
    );
    if (cached != null) return cached;

    // Generate new
    return service.generateSnapshot(userId);
  },
);

// ── Screen ──

class MonthlySnapshotScreen extends ConsumerStatefulWidget {
  const MonthlySnapshotScreen({super.key});

  @override
  ConsumerState<MonthlySnapshotScreen> createState() =>
      _MonthlySnapshotScreenState();
}

class _MonthlySnapshotScreenState extends ConsumerState<MonthlySnapshotScreen>
    with TickerProviderStateMixin {
  final GlobalKey _repaintKey = GlobalKey();
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _fadeAnimations;
  late final List<Animation<Offset>> _slideAnimations;

  static const _sectionCount = 9;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      _sectionCount,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      ),
    );
    _fadeAnimations = _controllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOut))
        .map((a) => Tween<double>(begin: 0.0, end: 1.0).animate(a))
        .toList();
    _slideAnimations = _controllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutCubic))
        .map(
          (a) => Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(a),
        )
        .toList();

    _startAnimations();
  }

  Future<void> _startAnimations() async {
    for (var i = 0; i < _sectionCount; i++) {
      await Future.delayed(const Duration(milliseconds: 80));
      if (mounted) _controllers[i].forward();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _animated(int index, Widget child) {
    return SlideTransition(
      position: _slideAnimations[index],
      child: FadeTransition(opacity: _fadeAnimations[index], child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(currentUserIdProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subState = ref.watch(subscriptionProvider).valueOrNull;
    final isPremium = subState?.isPremium ?? false;

    final l10n = AppLocalizations.of(context);

    if (userId == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.monthlySnapshotPageTitle)),
        body: Center(child: Text(l10n.authRequiredBody)),
      );
    }

    final snapshotAsync = ref.watch(monthlySnapshotProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.monthlySnapshotPageTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
        leading: IconButton(
          tooltip: AppLocalizations.of(context).commonBack,
          icon: const Icon(CupertinoIcons.back),
          onPressed: () => context.pop(),
        ),
      ),
      body: snapshotAsync.when(
        loading: () => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CupertinoActivityIndicator(radius: 14),
              const SizedBox(height: 16),
              Text(
                l10n.monthlySnapshotLoading,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.exclamationmark_circle,
                  size: 48,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.monthlySnapshotError,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Text(
                  e.toString(),
                  textAlign: TextAlign.center,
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
        data: (snapshot) {
          if (snapshot == null) {
            return Center(
              child: Text(
                l10n.monthlySnapshotNoData,
                style: const TextStyle(fontSize: 15),
              ),
            );
          }

          return Stack(
            children: [
              RepaintBoundary(
                key: _repaintKey,
                child: _SnapshotContent(
                  snapshot: snapshot,
                  isDark: isDark,
                  animatedBuilder: _animated,
                ),
              ),
              // Premium gate overlay
              if (!isPremium)
                Positioned.fill(child: _PremiumGate(isDark: isDark)),
            ],
          );
        },
      ),
    );
  }
}

// ── Snapshot Content ──

class _SnapshotContent extends StatelessWidget {
  final MonthlySnapshot snapshot;
  final bool isDark;
  final Widget Function(int index, Widget child) animatedBuilder;

  const _SnapshotContent({
    required this.snapshot,
    required this.isDark,
    required this.animatedBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final prevMonth = DateTime(now.year, now.month - 1, 1);
    const monthNames = [
      '',
      'Ianuarie',
      'Februarie',
      'Martie',
      'Aprilie',
      'Mai',
      'Iunie',
      'Iulie',
      'August',
      'Septembrie',
      'Octombrie',
      'Noiembrie',
      'Decembrie',
    ];
    final monthLabel = monthNames[prevMonth.month];
    final yearLabel = prevMonth.year;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
      children: [
        // 0 - Header
        animatedBuilder(
          0,
          Column(
            children: [
              Text(
                '$monthLabel $yearLabel',
                style: GoogleFonts.instrumentSerif(
                  fontSize: 34,
                  height: 1.0,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Raport Lunar',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),

        // 1 - Headline
        animatedBuilder(
          1,
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              snapshot.headline,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                height: 1.4,
                letterSpacing: -0.3,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
          ),
        ),

        // 2 - Longevity Score Card
        animatedBuilder(
          2,
          _LongevityScoreCard(snapshot: snapshot, isDark: isDark),
        ),

        const SizedBox(height: 16),
        _sectionDivider(isDark),
        const SizedBox(height: 16),

        // 3 - Top Foods
        animatedBuilder(
          3,
          _TopFoodsSection(snapshot: snapshot, isDark: isDark),
        ),

        const SizedBox(height: 16),
        _sectionDivider(isDark),
        const SizedBox(height: 16),

        // 4 - Improvements
        if (snapshot.improvements.isNotEmpty) ...[
          animatedBuilder(
            4,
            _ImprovementsSection(snapshot: snapshot, isDark: isDark),
          ),
          const SizedBox(height: 16),
          _sectionDivider(isDark),
          const SizedBox(height: 16),
        ],

        // 5 - Monthly Stats Grid
        animatedBuilder(
          5,
          _MonthlyStatsGrid(stats: snapshot.stats, isDark: isDark),
        ),

        const SizedBox(height: 16),
        _sectionDivider(isDark),
        const SizedBox(height: 16),

        // 6 - Motivational Message
        animatedBuilder(
          6,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              snapshot.motivationalMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w500,
                color: AppColors.accent,
                height: 1.5,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // 7 - Next Month Goal
        animatedBuilder(
          7,
          _NextMonthGoalCard(goal: snapshot.nextMonthGoal, isDark: isDark),
        ),

        const SizedBox(height: 24),

        // 8 - Share Button
        animatedBuilder(8, _ShareButton(repaintKey: GlobalKey())),
      ],
    );
  }

  Widget _sectionDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 0.5,
      color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
    );
  }
}

// ── Longevity Score Card ──

class _LongevityScoreCard extends StatelessWidget {
  final MonthlySnapshot snapshot;
  final bool isDark;

  const _LongevityScoreCard({required this.snapshot, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        children: [
          const Text(
            'Scor Longevitate',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '${snapshot.longevityScore}/100',
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.heart_fill,
                color: AppColors.accent,
                size: 16,
              ),
              const SizedBox(width: 6),
              Text(
                snapshot.longevityScore >= 75
                    ? 'Excelent! Continua asa!'
                    : snapshot.longevityScore >= 50
                    ? 'Pe drumul cel bun!'
                    : 'Fiecare zi conteaza!',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Top Foods Section ──

class _TopFoodsSection extends StatelessWidget {
  final MonthlySnapshot snapshot;
  final bool isDark;

  const _TopFoodsSection({required this.snapshot, required this.isDark});

  @override
  Widget build(BuildContext context) {
    if (snapshot.topFoods.isEmpty) {
      return const SizedBox.shrink();
    }

    const medalColors = [
      Color(0xFFFFD700),
      Color(0xFFC0C0C0),
      Color(0xFFCD7F32),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Top Alimente',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 12),
        ...snapshot.topFoods.asMap().entries.map((entry) {
          final i = entry.key;
          final food = entry.value;
          final medalColor = i < medalColors.length
              ? medalColors[i]
              : AppColors.accent;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(16),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Row(
                children: [
                  Icon(Icons.workspace_premium, size: 24, color: medalColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          food.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          food.benefit,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.accent,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${food.count}x',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

// ── Improvements Section ──

class _ImprovementsSection extends StatelessWidget {
  final MonthlySnapshot snapshot;
  final bool isDark;

  const _ImprovementsSection({required this.snapshot, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'De imbunatatit',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 12),
        ...snapshot.improvements.asMap().entries.map((entry) {
          final i = entry.key;
          final improvement = entry.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.healthYellow.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.healthYellow.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.healthYellow,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          improvement.area,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          improvement.detail,
                          style: TextStyle(
                            fontSize: 13,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

// ── Monthly Stats Grid ──

class _MonthlyStatsGrid extends StatelessWidget {
  final MonthlyStats stats;
  final bool isDark;

  const _MonthlyStatsGrid({required this.stats, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final items = [
      _StatItem(
        icon: CupertinoIcons.flame,
        label: 'Mese logate',
        value: '${stats.totalMeals}',
      ),
      _StatItem(
        icon: CupertinoIcons.bolt_fill,
        label: 'Streak',
        value: '${stats.streakDays} zile',
      ),
      _StatItem(
        icon: CupertinoIcons.chart_bar,
        label: 'Medie kcal',
        value: '${stats.avgCalories}',
      ),
      _StatItem(
        icon: CupertinoIcons.flag_fill,
        label: 'Misiuni',
        value: '${stats.missionsCompleted}',
      ),
      _StatItem(
        icon: CupertinoIcons.star_fill,
        label: 'Badge-uri',
        value: '${stats.badgesEarned}',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Statistici Lunare',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: items.map((item) {
            return SizedBox(
              width: (MediaQuery.of(context).size.width - 50) / 2,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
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
                        color: AppColors.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(item.icon, color: AppColors.accent, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.value,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          Text(
                            item.label,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _StatItem {
  final IconData icon;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });
}

// ── Next Month Goal Card ──

class _NextMonthGoalCard extends StatelessWidget {
  final String goal;
  final bool isDark;

  const _NextMonthGoalCard({required this.goal, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.accentGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              CupertinoIcons.scope,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Obiectivul lunii viitoare',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  goal,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.3,
                    letterSpacing: -0.2,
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

// ── Share Button ──

class _ShareButton extends StatelessWidget {
  final GlobalKey repaintKey;

  const _ShareButton({required this.repaintKey});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: CupertinoButton(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(14),
        onPressed: () {
          ShareCardService.captureAndShare(repaintKey);
        },
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(CupertinoIcons.share, size: 18, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'Share progresul',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Premium Gate Overlay ──

class _PremiumGate extends StatelessWidget {
  final bool isDark;

  const _PremiumGate({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.3, 0.6],
          colors: [
            (isDark ? Colors.black : Colors.white).withValues(alpha: 0.0),
            (isDark ? Colors.black : Colors.white).withValues(alpha: 0.7),
            (isDark ? Colors.black : Colors.white).withValues(alpha: 0.95),
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                CupertinoIcons.lock_fill,
                color: AppColors.accent,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Deblocheaza cu Premium',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Rapoartele lunare sunt disponibile\ncu abonamentul Premium.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 220,
              height: 48,
              child: CupertinoButton(
                color: AppColors.accent,
                borderRadius: BorderRadius.circular(14),
                onPressed: () => context.push('/paywall'),
                child: const Text(
                  'Vezi Premium',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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
