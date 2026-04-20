import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/models/leaderboard.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class ChallengeDetailScreen extends ConsumerStatefulWidget {
  final String challengeId;

  const ChallengeDetailScreen({super.key, required this.challengeId});

  @override
  ConsumerState<ChallengeDetailScreen> createState() =>
      _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends ConsumerState<ChallengeDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  IconData _typeIcon(String type) {
    switch (type) {
      case 'steps':
        return CupertinoIcons.sportscourt;
      case 'calories':
        return CupertinoIcons.flame_fill;
      case 'streak':
        return CupertinoIcons.bolt_fill;
      case 'workout':
        return CupertinoIcons.hand_raised_fill;
      default:
        return CupertinoIcons.star_fill;
    }
  }

  Color _typeColor(String type) {
    switch (type) {
      case 'steps':
        return AppColors.teal;
      case 'calories':
        return AppColors.coral;
      case 'streak':
        return AppColors.warning;
      case 'workout':
        return AppColors.primary;
      default:
        return AppColors.primary;
    }
  }

  String _typeLabel(String type, AppLocalizations l10n) {
    switch (type) {
      case 'steps':
        return l10n.challengeSteps;
      case 'calories':
        return l10n.challengeCalories;
      case 'streak':
        return l10n.challengeStreak;
      case 'workout':
        return l10n.challengeWorkouts;
      default:
        return l10n.challengeDefault;
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'ian',
      'feb',
      'mar',
      'apr',
      'mai',
      'iun',
      'iul',
      'aug',
      'sep',
      'oct',
      'nov',
      'dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final challengesAsync = ref.watch(activeChallengesProvider);
    final participantsAsync = ref.watch(
      challengeLeaderboardProvider(widget.challengeId),
    );

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      body: SafeArea(
        child: challengesAsync.when(
          loading: () => const Center(child: CupertinoActivityIndicator()),
          error: (_, _) => Center(
            child: Text(
              l10n.challengeLoadError,
              style: TextStyle(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ),
          data: (challenges) {
            final challenge = challenges.cast<Challenge?>().firstWhere(
              (c) => c!.id == widget.challengeId,
              orElse: () => null,
            );

            if (challenge == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      CupertinoIcons.xmark_octagon,
                      size: 48,
                      color: isDark
                          ? AppColors.darkTextTertiary
                          : AppColors.lightTextTertiary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.challengeNotFound,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }

            final color = _typeColor(challenge.challengeType);
            final totalDays = challenge.endDate
                .difference(challenge.startDate)
                .inDays
                .clamp(1, 9999);
            final elapsedDays = DateTime.now()
                .difference(challenge.startDate)
                .inDays
                .clamp(0, totalDays);
            final timeProgress = elapsedDays / totalDays;
            final daysLeft = challenge.endDate
                .difference(DateTime.now())
                .inDays
                .clamp(0, 9999);

            final userProgress =
                (challenge.targetValue != null &&
                    challenge.targetValue! > 0 &&
                    challenge.currentUserValue != null)
                ? (challenge.currentUserValue! / challenge.targetValue!).clamp(
                    0.0,
                    1.0,
                  )
                : 0.0;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                // ── Header ──
                SliverToBoxAdapter(
                  child: _buildHeader(
                    context,
                    isDark,
                    challenge,
                    color,
                    timeProgress,
                    daysLeft,
                    userProgress,
                  ),
                ),

                // ── Current User Progress ──
                if (challenge.currentUserValue != null)
                  SliverToBoxAdapter(
                    child: _buildUserProgress(
                      isDark,
                      challenge,
                      color,
                      userProgress,
                    ),
                  ),

                // ── Participant Leaderboard Title ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
                    child: Row(
                      children: [
                        Text(
                          l10n.challengeLeaderboard,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                            color: isDark
                                ? AppColors.darkText
                                : AppColors.lightText,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          l10n.challengeParticipants(
                            challenge.participantCount,
                          ),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isDark
                                ? AppColors.darkTextTertiary
                                : AppColors.lightTextTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Participants ──
                participantsAsync.when(
                  loading: () => const SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(40),
                        child: CupertinoActivityIndicator(),
                      ),
                    ),
                  ),
                  error: (_, _) => SliverToBoxAdapter(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: Text(
                          l10n.challengeParticipantsError,
                          style: TextStyle(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  data: (participants) {
                    if (participants.isEmpty) {
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Text(
                              l10n.challengeNoParticipants,
                              style: TextStyle(
                                fontSize: 15,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final p = participants[index];
                          return _ParticipantRow(
                            participant: p,
                            challengeColor: color,
                            targetValue: challenge.targetValue,
                            isDark: isDark,
                            animationController: _progressController,
                            delay: min(index * 0.08, 0.7),
                          );
                        }, childCount: participants.length),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    bool isDark,
    Challenge challenge,
    Color color,
    double timeProgress,
    int daysLeft,
    double userProgress,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).maybePop(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    CupertinoIcons.back,
                    size: 18,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                ),
              ),
              const Spacer(),
              // Share
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  final isRo =
                      Localizations.localeOf(context).languageCode == 'ro';
                  final typeLabel = _typeLabel(
                    challenge.challengeType,
                    AppLocalizations.of(context),
                  );
                  final target = challenge.targetValue != null
                      ? ' - ${challenge.targetValue} $typeLabel'
                      : '';
                  final text = isRo
                      ? '${challenge.title}$target\n\nAccepti provocarea? Hai sa vedem ce poti! 💪\n\nCalora Ai'
                      : '${challenge.title}$target\n\nUp for the challenge? Let\'s see what you\'ve got! 💪\n\nCalora Ai';
                  Share.share(text);
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    CupertinoIcons.share,
                    size: 18,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Challenge card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [color, color.withValues(alpha: 0.7)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Type badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _typeIcon(challenge.challengeType),
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _typeLabel(
                              challenge.challengeType,
                              AppLocalizations.of(context),
                            ),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (challenge.isGlobal)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'GLOBAL',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 16),

                // Title
                Text(
                  challenge.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.6,
                    height: 1.2,
                  ),
                ),

                if (challenge.description != null &&
                    challenge.description!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    challenge.description!,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.8),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],

                const SizedBox(height: 20),

                // Date range
                Row(
                  children: [
                    Icon(
                      CupertinoIcons.calendar,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${_formatDate(challenge.startDate)} - ${_formatDate(challenge.endDate)}',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Time progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: AnimatedBuilder(
                    animation: _progressController,
                    builder: (context, _) {
                      return LinearProgressIndicator(
                        value: timeProgress * _progressController.value,
                        minHeight: 5,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      daysLeft == 0
                          ? AppLocalizations.of(context).challengeLastDay
                          : AppLocalizations.of(
                              context,
                            ).challengeDaysLeft(daysLeft),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          CupertinoIcons.person_2_fill,
                          size: 13,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${challenge.participantCount}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserProgress(
    bool isDark,
    Challenge challenge,
    Color color,
    double progress,
  ) {
    final completed = challenge.currentUserCompleted == true;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: completed
              ? Border.all(
                  color: AppColors.success.withValues(alpha: 0.3),
                  width: 1.5,
                )
              : Border.all(color: color.withValues(alpha: 0.15), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.03),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  AppLocalizations.of(context).challengeYourProgress,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                if (completed)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          CupertinoIcons.checkmark_seal_fill,
                          size: 14,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          AppLocalizations.of(context).challengeCompleted,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),

            // Big value
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, _) {
                    final val =
                        ((challenge.currentUserValue ?? 0) *
                                _progressController.value)
                            .round();
                    return Text(
                      '$val',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: completed ? AppColors.success : color,
                        letterSpacing: -1,
                        height: 1,
                      ),
                    );
                  },
                ),
                if (challenge.targetValue != null) ...[
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '/ ${challenge.targetValue}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkTextTertiary
                            : AppColors.lightTextTertiary,
                      ),
                    ),
                  ),
                ],
              ],
            ),

            if (challenge.targetValue != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, _) {
                    return LinearProgressIndicator(
                      value: progress * _progressController.value,
                      minHeight: 8,
                      backgroundColor: isDark
                          ? AppColors.darkSurface
                          : AppColors.lightSurface,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        completed ? AppColors.success : color,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 6),
              Text(
                AppLocalizations.of(
                  context,
                ).challengePercentComplete((progress * 100).toInt()),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// Participant Row
// ═══════════════════════════════════════════════════════════════

class _ParticipantRow extends StatelessWidget {
  final ChallengeParticipant participant;
  final Color challengeColor;
  final int? targetValue;
  final bool isDark;
  final AnimationController animationController;
  final double delay;

  const _ParticipantRow({
    required this.participant,
    required this.challengeColor,
    required this.targetValue,
    required this.isDark,
    required this.animationController,
    required this.delay,
  });

  static const _gold = Color(0xFFFFD700);
  static const _silver = Color(0xFFC0C0C0);
  static const _bronze = Color(0xFFCD7F32);

  Color get _rankColor {
    switch (participant.rank) {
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

  @override
  Widget build(BuildContext context) {
    final isTop3 = participant.rank <= 3;
    final progress = (targetValue != null && targetValue! > 0)
        ? (participant.currentValue / targetValue!).clamp(0.0, 1.0)
        : 0.0;

    return AnimatedBuilder(
      animation: animationController,
      builder: (context, child) {
        final p = Curves.easeOut.transform(
          (animationController.value - delay).clamp(0.0, 1.0 - delay) /
              (1.0 - delay).clamp(0.01, 1.0),
        );
        return Opacity(
          opacity: p.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - p.clamp(0.0, 1.0))),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(14),
          border: participant.completed
              ? Border.all(
                  color: AppColors.success.withValues(alpha: 0.2),
                  width: 1,
                )
              : isTop3
              ? Border.all(color: _rankColor.withValues(alpha: 0.2), width: 1)
              : null,
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Rank
                SizedBox(
                  width: 36,
                  child: isTop3
                      ? Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: _rankColor.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${participant.rank}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: _rankColor,
                              ),
                            ),
                          ),
                        )
                      : Text(
                          '${participant.rank}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.darkTextTertiary
                                : AppColors.lightTextTertiary,
                          ),
                        ),
                ),
                const SizedBox(width: 10),

                // Avatar
                CircleAvatar(
                  radius: 19,
                  backgroundColor: isDark
                      ? AppColors.darkSurface
                      : AppColors.lightSurface,
                  backgroundImage: participant.avatarUrl != null
                      ? NetworkImage(participant.avatarUrl!)
                      : null,
                  child: participant.avatarUrl == null
                      ? Text(
                          participant.name.isNotEmpty
                              ? participant.name[0].toUpperCase()
                              : '?',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.darkText
                                : AppColors.primary,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 10),

                // Name
                Expanded(
                  child: Text(
                    participant.name,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.darkText : AppColors.lightText,
                      letterSpacing: -0.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // Value
                AnimatedBuilder(
                  animation: animationController,
                  builder: (context, _) {
                    final val =
                        (participant.currentValue * animationController.value)
                            .round();
                    return Text(
                      '$val',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: isTop3
                            ? _rankColor
                            : (isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText),
                      ),
                    );
                  },
                ),

                if (participant.completed) ...[
                  const SizedBox(width: 8),
                  const Icon(
                    CupertinoIcons.checkmark_seal_fill,
                    size: 18,
                    color: AppColors.success,
                  ),
                ],
              ],
            ),

            // Progress bar
            if (targetValue != null) ...[
              const SizedBox(height: 10),
              AnimatedBuilder(
                animation: animationController,
                builder: (context, _) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: progress * animationController.value,
                      minHeight: 4,
                      backgroundColor: isDark
                          ? AppColors.darkSurface
                          : AppColors.lightSurface,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        participant.completed
                            ? AppColors.success
                            : (isTop3 ? _rankColor : challengeColor),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
