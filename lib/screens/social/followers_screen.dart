import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/providers.dart';

class FollowersScreen extends ConsumerWidget {
  final String userId;
  final bool showFollowers;

  const FollowersScreen({
    super.key,
    required this.userId,
    required this.showFollowers,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final listAsync = showFollowers
        ? ref.watch(followersProvider(userId))
        : ref.watch(followingProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          showFollowers ? l10n.socialFollowersList : l10n.socialFollowingList,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: listAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (_, __) => Center(child: Text(l10n.commonError)),
        data: (users) {
          if (users.isEmpty) {
            return Center(
              child: Text(
                showFollowers ? l10n.socialNoFollowers : l10n.socialNoFollowing,
                style: TextStyle(
                  fontSize: 15,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            );
          }

          return CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              CupertinoSliverRefreshControl(
                onRefresh: () async {
                  if (showFollowers) {
                    ref.invalidate(followersProvider(userId));
                  } else {
                    ref.invalidate(followingProvider(userId));
                  }
                },
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index.isOdd) {
                        return Divider(
                          height: 1,
                          indent: 72,
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.06)
                              : Colors.black.withValues(alpha: 0.06),
                        );
                      }
                      final userIndex = index ~/ 2;
                      final user = users[userIndex];
                      return ListTile(
                        onTap: () {
                          Haptics.light();
                          context.push('/user/${user.id}');
                        },
                        leading: CircleAvatar(
                          radius: 22,
                          backgroundColor: isDark
                              ? AppColors.darkSurface
                              : AppColors.lightSurface,
                          backgroundImage: user.avatarUrl != null
                              ? NetworkImage(user.avatarUrl!)
                              : null,
                          child: user.avatarUrl == null
                              ? Text(
                                  user.name.isNotEmpty
                                      ? user.name[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.accent,
                                  ),
                                )
                              : null,
                        ),
                        title: Text(
                          user.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                          ),
                        ),
                        subtitle: user.bio.isNotEmpty
                            ? Text(
                                user.bio,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                ),
                              )
                            : null,
                        trailing: const Icon(
                          CupertinoIcons.chevron_right,
                          size: 16,
                          color: AppColors.accent,
                        ),
                      );
                    },
                    childCount: users.length * 2 - 1,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
