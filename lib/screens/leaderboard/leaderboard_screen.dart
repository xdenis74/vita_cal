import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/models/leaderboard.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen>
    with TickerProviderStateMixin {
  int _selectedMetricIndex = 0;
  int _selectedTabIndex = 0;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _rankCountController;

  List<String> _metrics(AppLocalizations l10n) => [l10n.leaderboardLongevity, l10n.leaderboardStreak, l10n.leaderboardExercises];
  final _metricKeys = const ['longevity', 'streak', 'exercises'];
  List<String> _tabs(AppLocalizations l10n) => [l10n.leaderboardFriends, l10n.leaderboardGlobal, l10n.leaderboardGroups];
  final _tabKeys = const ['friends', 'global', 'groups'];

  static const _gold = Color(0xFFFFD700);
  static const _silver = Color(0xFFC0C0C0);
  static const _bronze = Color(0xFFCD7F32);

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _fadeController.forward();

    _rankCountController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _rankCountController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _rankCountController.dispose();
    super.dispose();
  }

  void _onMetricChanged(int index) {
    if (index == _selectedMetricIndex) return;
    HapticFeedback.selectionClick();
    _fadeController.reverse().then((_) {
      setState(() => _selectedMetricIndex = index);
      _rankCountController.reset();
      _rankCountController.forward();
      _fadeController.forward();
    });
  }

  void _onTabChanged(int index) {
    if (index == _selectedTabIndex) return;
    HapticFeedback.selectionClick();
    _fadeController.reverse().then((_) {
      setState(() => _selectedTabIndex = index);
      _rankCountController.reset();
      _rankCountController.forward();
      _fadeController.forward();
    });
  }

  Color _rankAccentColor(int rank) {
    switch (rank) {
      case 1:
        return _gold;
      case 2:
        return _silver;
      case 3:
        return _bronze;
      default:
        return AppColors.primary300;
    }
  }

  // ignore: unused_element
  IconData _rankIcon(int rank) {
    if (rank <= 3) return CupertinoIcons.flame_fill;
    return CupertinoIcons.circle_fill;
  }

  String _metricUnit(int metricIndex, AppLocalizations l10n) {
    switch (metricIndex) {
      case 0:
        return l10n.leaderboardPts;
      case 1:
        return l10n.leaderboardDays;
      case 2:
        return l10n.leaderboardMin;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final metric = _metricKeys[_selectedMetricIndex];
    final type = _tabKeys[_selectedTabIndex];

    final leaderboardAsync = ref.watch(
      leaderboardProvider((metric: metric, type: type)),
    );
    final userRankAsync = ref.watch(userRankProvider(metric));

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Text(
                    l10n.leaderboardTitle,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 34,
                      height: 1.0,
                      letterSpacing: -0.6,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      ref.invalidate(
                        leaderboardProvider((metric: metric, type: type)),
                      );
                      ref.invalidate(userRankProvider(metric));
                    },
                    icon: Icon(
                      CupertinoIcons.arrow_clockwise,
                      color: isDark
                          ? AppColors.darkIconSecondary
                          : AppColors.lightIconSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Metric Segmented Control ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _MetricSelector(
                labels: _metrics(l10n),
                selectedIndex: _selectedMetricIndex,
                onChanged: _onMetricChanged,
                isDark: isDark,
              ),
            ),

            const SizedBox(height: 12),

            // ── Tab Bar ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _TabBar(
                labels: _tabs(l10n),
                selectedIndex: _selectedTabIndex,
                onChanged: _onTabChanged,
                isDark: isDark,
              ),
            ),

            const SizedBox(height: 12),

            // ── Content ──
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: leaderboardAsync.when(
                  loading: () => const Center(
                    child: CupertinoActivityIndicator(),
                  ),
                  error: (error, _) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          CupertinoIcons.exclamationmark_triangle,
                          size: 40,
                          color: isDark
                              ? AppColors.darkTextTertiary
                              : AppColors.lightTextTertiary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.leaderboardError,
                          style: TextStyle(
                            fontSize: 15,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  data: (entries) {
                    if (entries.isEmpty) {
                      return _buildEmptyState(isDark);
                    }

                    return Column(
                      children: [
                        // ── Current User Rank Card ──
                        userRankAsync.when(
                          loading: () => const SizedBox.shrink(),
                          error: (_, _) => const SizedBox.shrink(),
                          data: (rank) {
                            final currentUser = entries.cast<LeaderboardEntry?>().firstWhere(
                              (e) => e!.isCurrentUser,
                              orElse: () => null,
                            );
                            if (currentUser == null) {
                              return const SizedBox.shrink();
                            }
                            final percentile = entries.isNotEmpty
                                ? ((rank / entries.length) * 100)
                                    .clamp(1, 100)
                                    .toInt()
                                : 100;
                            return _CurrentUserCard(
                              entry: currentUser,
                              percentile: percentile,
                              metricUnit: _metricUnit(_selectedMetricIndex, l10n),
                              isDark: isDark,
                              animationController: _rankCountController,
                            );
                          },
                        ),

                        // ── Leaderboard List ──
                        Expanded(
                          child: ListView.builder(
                            physics: const BouncingScrollPhysics(
                              parent: AlwaysScrollableScrollPhysics(),
                            ),
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            itemCount: entries.length,
                            itemBuilder: (context, index) {
                              final entry = entries[index];
                              return _LeaderboardRow(
                                entry: entry,
                                rankAccent: _rankAccentColor(entry.rank),
                                metricUnit:
                                    _metricUnit(_selectedMetricIndex, l10n),
                                isDark: isDark,
                                animationController: _rankCountController,
                                delay: min(index * 0.08, 0.8),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.coral.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                CupertinoIcons.person_2_fill,
                size: 36,
                color: AppColors.coral,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context).leaderboardInviteTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.darkText : AppColors.lightText,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).leaderboardInviteSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Share.share(
                    AppLocalizations.of(context).leaderboardInviteSubtitle,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.coral,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context).leaderboardInviteFriends,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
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

// ═══════════════════════════════════════════════════════════════
// Metric Segmented Selector
// ═══════════════════════════════════════════════════════════════

class _MetricSelector extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final bool isDark;

  const _MetricSelector({
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    labels[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : (isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary),
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Tab Bar (Friends / Global / Groups)
// ═══════════════════════════════════════════════════════════════

class _TabBar extends StatelessWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final bool isDark;

  const _TabBar({
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(labels.length, (index) {
        final isSelected = index == selectedIndex;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(index),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isSelected
                        ? AppColors.coral
                        : Colors.transparent,
                    width: 2.5,
                  ),
                ),
              ),
              child: Center(
                child: Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.coral
                        : (isDark
                            ? AppColors.darkTextTertiary
                            : AppColors.lightTextTertiary),
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Current User Rank Card (Pinned)
// ═══════════════════════════════════════════════════════════════

class _CurrentUserCard extends StatelessWidget {
  final LeaderboardEntry entry;
  final int percentile;
  final String metricUnit;
  final bool isDark;
  final AnimationController animationController;

  const _CurrentUserCard({
    required this.entry,
    required this.percentile,
    required this.metricUnit,
    required this.isDark,
    required this.animationController,
  });

  Color get _rankColor {
    switch (entry.rank) {
      case 1:
        return const Color(0xFFFFD700);
      case 2:
        return const Color(0xFFC0C0C0);
      case 3:
        return const Color(0xFFCD7F32);
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  AppColors.primary.withValues(alpha: 0.2),
                  AppColors.darkCard,
                ]
              : [
                  AppColors.primary50,
                  AppColors.lightCard,
                ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank badge
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _rankColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: _rankColor.withValues(alpha: 0.4),
                width: 2,
              ),
            ),
            child: Center(
              child: entry.rank <= 3
                  ? Icon(
                      CupertinoIcons.flame_fill,
                      size: 20,
                      color: _rankColor,
                    )
                  : AnimatedBuilder(
                      animation: animationController,
                      builder: (context, _) {
                        final value =
                            (entry.rank * animationController.value).round();
                        return Text(
                          '#$value',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: _rankColor,
                          ),
                        );
                      },
                    ),
            ),
          ),
          const SizedBox(width: 14),

          // Avatar + Name
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.primary.withValues(alpha: 0.15),
            backgroundImage: entry.avatarUrl != null
                ? NetworkImage(entry.avatarUrl!)
                : null,
            child: entry.avatarUrl == null
                ? Text(
                    entry.name.isNotEmpty
                        ? entry.name[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 12),

          // Name + percentile
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Top $percentile%',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.teal,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Score
          AnimatedBuilder(
            animation: animationController,
            builder: (context, _) {
              final value =
                  (entry.score * animationController.value).round();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color:
                          isDark ? AppColors.darkText : AppColors.lightText,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    metricUnit,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isDark
                          ? AppColors.darkTextTertiary
                          : AppColors.lightTextTertiary,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Leaderboard Row
// ═══════════════════════════════════════════════════════════════

class _LeaderboardRow extends StatelessWidget {
  final LeaderboardEntry entry;
  final Color rankAccent;
  final String metricUnit;
  final bool isDark;
  final AnimationController animationController;
  final double delay;

  const _LeaderboardRow({
    required this.entry,
    required this.rankAccent,
    required this.metricUnit,
    required this.isDark,
    required this.animationController,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final isTop3 = entry.rank <= 3;

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final progress = Curves.easeOut.transform(
          (animationController.value - delay).clamp(0.0, 1.0 - delay) /
              (1.0 - delay),
        );

        return Opacity(
          opacity: progress.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - progress.clamp(0.0, 1.0))),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: entry.isCurrentUser
              ? (isDark
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : AppColors.primary50)
              : (isDark ? AppColors.darkCard : AppColors.lightCard),
          borderRadius: BorderRadius.circular(14),
          border: entry.isCurrentUser
              ? Border.all(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  width: 1,
                )
              : isTop3
                  ? Border.all(
                      color: rankAccent.withValues(alpha: 0.2),
                      width: 1,
                    )
                  : null,
        ),
        child: Row(
          children: [
            // Rank
            SizedBox(
              width: 36,
              child: isTop3
                  ? Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: rankAccent.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${entry.rank}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: rankAccent,
                          ),
                        ),
                      ),
                    )
                  : AnimatedBuilder(
                      animation: animationController,
                      builder: (context, _) {
                        final val = (entry.rank * animationController.value)
                            .round();
                        return Text(
                          '$val',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkTextTertiary
                                : AppColors.lightTextTertiary,
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(width: 10),

            // Avatar
            CircleAvatar(
              radius: 20,
              backgroundColor: isDark
                  ? AppColors.darkSurface
                  : AppColors.lightSurface,
              backgroundImage: entry.avatarUrl != null
                  ? NetworkImage(entry.avatarUrl!)
                  : null,
              child: entry.avatarUrl == null
                  ? Text(
                      entry.name.isNotEmpty
                          ? entry.name[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.primary,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),

            // Name
            Expanded(
              child: Text(
                entry.name,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: entry.isCurrentUser
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                  letterSpacing: -0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Score
            AnimatedBuilder(
              animation: animationController,
              builder: (context, _) {
                final val =
                    (entry.score * animationController.value).round();
                return Text(
                  '$val',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: isTop3
                        ? rankAccent
                        : (isDark
                            ? AppColors.darkText
                            : AppColors.lightText),
                    letterSpacing: -0.3,
                  ),
                );
              },
            ),
            const SizedBox(width: 4),
            Text(
              metricUnit,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.darkTextTertiary
                    : AppColors.lightTextTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
