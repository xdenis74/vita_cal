import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/providers.dart';

class ActivityFeedScreen extends ConsumerStatefulWidget {
  const ActivityFeedScreen({super.key});

  @override
  ConsumerState<ActivityFeedScreen> createState() => _ActivityFeedScreenState();
}

class _ActivityFeedScreenState extends ConsumerState<ActivityFeedScreen> {
  @override
  void initState() {
    super.initState();
    // Mark all as read when opening
    Future.microtask(() {
      ref.read(socialRepositoryProvider).markFeedAsRead();
      ref.invalidate(unreadActivityCountProvider);
    });
  }

  String _timeAgo(DateTime date) {
    final l10n = AppLocalizations.of(context);
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return l10n.justNow;
    if (diff.inMinutes < 60) return l10n.minutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.hoursAgo(diff.inHours);
    return l10n.daysAgo(diff.inDays);
  }

  String _actionText(String actionType, AppLocalizations l10n) {
    switch (actionType) {
      case 'like':
        return l10n.activityLiked;
      case 'comment':
        return l10n.activityCommented;
      case 'follow':
        return l10n.activityFollowed;
      case 'recipe':
        return l10n.activityNewRecipe;
      default:
        return '';
    }
  }

  IconData _actionIcon(String actionType) {
    switch (actionType) {
      case 'like':
        return CupertinoIcons.heart_fill;
      case 'comment':
        return CupertinoIcons.chat_bubble_fill;
      case 'follow':
        return CupertinoIcons.person_add_solid;
      case 'recipe':
        return CupertinoIcons.book_fill;
      default:
        return CupertinoIcons.bell_fill;
    }
  }

  Color _actionColor(String actionType) {
    switch (actionType) {
      case 'like':
        return AppColors.softPink;
      case 'comment':
        return AppColors.accent;
      case 'follow':
        return AppColors.mintGreen;
      case 'recipe':
        return AppColors.warmOrange;
      default:
        return AppColors.accent;
    }
  }

  void _onTapActivity(Map<String, dynamic> activity) {
    final actionType = activity['action_type'] as String? ?? '';
    final targetId = activity['target_id'] as String?;
    final actorId = activity['actor_id'] as String?;

    if (actionType == 'follow' && actorId != null) {
      context.push('/user/$actorId');
    } else if (targetId != null &&
        (actionType == 'like' ||
            actionType == 'comment' ||
            actionType == 'recipe')) {
      context.push('/recipes/$targetId');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final feedAsync = ref.watch(activityFeedProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.activityTitle,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        backgroundColor:
            isDark ? AppColors.darkBackground : AppColors.lightBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: feedAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (_, __) => Center(child: Text(l10n.commonError)),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    CupertinoIcons.bell_slash,
                    size: 48,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.activityEmpty,
                    style: TextStyle(
                      fontSize: 16,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: AppColors.accent,
            onRefresh: () async {
              ref.invalidate(activityFeedProvider);
              ref.invalidate(unreadActivityCountProvider);
            },
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isRead = item['read'] as bool? ?? true;
                final profile =
                    item['profiles'] as Map<String, dynamic>?;
                final name = profile?['name'] as String? ?? '';
                final avatarUrl = profile?['avatar_url'] as String?;
                final actionType = item['action_type'] as String? ?? '';
                final targetName = item['target_name'] as String? ?? '';
                final createdAt =
                    DateTime.parse(item['created_at'] as String);

                final actionText = _actionText(actionType, l10n);
                final displayText = targetName.isNotEmpty
                    ? '$actionText "$targetName"'
                    : actionText;

                return GestureDetector(
                  onTap: () => _onTapActivity(item),
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isRead
                          ? (isDark
                              ? AppColors.darkCard
                              : AppColors.lightCard)
                          : (isDark
                              ? AppColors.accent.withValues(alpha: 0.12)
                              : AppColors.accentSurface),
                      borderRadius: BorderRadius.circular(14),
                      border: !isRead
                          ? Border.all(
                              color:
                                  AppColors.accent.withValues(alpha: 0.25),
                              width: 0.5,
                            )
                          : null,
                    ),
                    child: Row(
                      children: [
                        // Avatar
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: isDark
                              ? AppColors.darkSurface
                              : AppColors.lightSurface,
                          backgroundImage: avatarUrl != null
                              ? NetworkImage(avatarUrl)
                              : null,
                          child: avatarUrl == null
                              ? Text(
                                  name.isNotEmpty
                                      ? name[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.accent,
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 12),

                        // Text
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDark
                                        ? AppColors.darkText
                                        : AppColors.lightText,
                                    height: 1.3,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(text: ' $displayText'),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _timeAgo(createdAt),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Action icon
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: _actionColor(actionType)
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            _actionIcon(actionType),
                            size: 16,
                            color: _actionColor(actionType),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
