import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/models/recipe.dart';

class UserProfileScreen extends ConsumerStatefulWidget {
  final String userId;

  const UserProfileScreen({super.key, required this.userId});

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  bool _isFollowLoading = false;

  Future<void> _blockUser() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(l10n.blockUser),
        content: Text(l10n.blockUserConfirm),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: false,
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      await ref.read(socialRepositoryProvider).blockUser(userId, widget.userId);
      Haptics.medium();
      ref.invalidate(isFollowingProvider(widget.userId));
      ref.invalidate(userProfileProvider(widget.userId));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.blockUserDone),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      Navigator.of(context).pop();
    } catch (_) {
      Haptics.error();
    }
  }

  Future<void> _reportUser() async {
    final l10n = AppLocalizations.of(context);
    final reason = await _showReportReasonDialog();
    if (reason == null) return;

    try {
      await ref
          .read(socialRepositoryProvider)
          .reportContent('user', widget.userId, reason);
      Haptics.success();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.reportSent),
          backgroundColor: AppColors.accent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } catch (_) {
      Haptics.error();
    }
  }

  Future<String?> _showReportReasonDialog() async {
    final l10n = AppLocalizations.of(context);
    return showCupertinoModalPopup<String>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => CupertinoActionSheet(
        title: Text(l10n.reportReason),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, l10n.reportReasonSpam),
            child: Text(l10n.reportReasonSpam),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, l10n.reportReasonInappropriate),
            child: Text(l10n.reportReasonInappropriate),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, l10n.reportReasonHarassment),
            child: Text(l10n.reportReasonHarassment),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, l10n.reportReasonOther),
            child: Text(l10n.reportReasonOther),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.commonCancel),
        ),
      ),
    );
  }

  void _showMoreMenu() {
    final l10n = AppLocalizations.of(context);
    showCupertinoModalPopup(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(ctx);
              _blockUser();
            },
            child: Text(l10n.blockUser),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(ctx);
              _reportUser();
            },
            child: Text(l10n.reportUser),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.commonCancel),
        ),
      ),
    );
  }

  Future<void> _toggleFollow() async {
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    setState(() => _isFollowLoading = true);
    final social = ref.read(socialRepositoryProvider);
    final following = await ref.read(isFollowingProvider(widget.userId).future);

    if (following) {
      await social.unfollow(userId, widget.userId);
      Haptics.light();
    } else {
      await social.follow(userId, widget.userId);
      Haptics.success();
    }

    ref.invalidate(isFollowingProvider(widget.userId));
    ref.invalidate(userProfileProvider(widget.userId));
    ref.invalidate(profileProvider);
    setState(() => _isFollowLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final profileAsync = ref.watch(userProfileProvider(widget.userId));
    final isFollowingAsync = ref.watch(isFollowingProvider(widget.userId));
    final recipesAsync = ref.watch(userRecipesProvider(widget.userId));
    final currentUserId = ref.watch(currentUserIdProvider);
    final isOwnProfile = currentUserId == widget.userId;

    return Scaffold(
      body: profileAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (e, _) => Center(child: Text(l10n.commonError)),
        data: (profile) {
          if (profile == null) {
            return Center(child: Text(l10n.commonError));
          }

          return CustomScrollView(
            slivers: [
              // App bar
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: isDark
                    ? AppColors.darkBackground
                    : AppColors.lightBackground,
                actions: [
                  if (!isOwnProfile)
                    IconButton(
                      icon: const Icon(
                        CupertinoIcons.ellipsis,
                        color: Colors.white,
                      ),
                      onPressed: _showMoreMenu,
                    ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -50),
                  child: Column(
                    children: [
                      // Avatar
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: isDark
                            ? AppColors.darkSurface
                            : AppColors.lightSurface,
                        backgroundImage: profile.avatarUrl != null
                            ? NetworkImage(profile.avatarUrl!)
                            : null,
                        child: profile.avatarUrl == null
                            ? Text(
                                profile.name.isNotEmpty
                                    ? profile.name[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.accent,
                                ),
                              )
                            : null,
                      ),
                      const SizedBox(height: 12),

                      // Name
                      Text(
                        profile.name,
                        style: GoogleFonts.instrumentSerif(
                          fontSize: 30,
                          height: 1.1,
                          letterSpacing: -0.5,
                        ),
                      ),

                      // Bio
                      if (profile.bio.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            profile.bio,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 16),

                      // Followers / Following / Streak
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _StatColumn(
                            value: '${profile.followersCount}',
                            label: l10n.socialFollowers,
                          ),
                          const SizedBox(width: 32),
                          _StatColumn(
                            value: '${profile.followingCount}',
                            label: l10n.socialFollowing,
                          ),
                          const SizedBox(width: 32),
                          _StatColumn(
                            value: '${profile.currentStreak}',
                            label: l10n.socialStreak,
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Follow button (only show for other users)
                      if (!isOwnProfile)
                        isFollowingAsync.when(
                          loading: () => const CupertinoActivityIndicator(),
                          error: (_, _) => const SizedBox.shrink(),
                          data: (isFollowing) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 40),
                            child: Row(
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    height: 44,
                                    child: _isFollowLoading
                                        ? const Center(
                                            child: CupertinoActivityIndicator(),
                                          )
                                        : isFollowing
                                        ? OutlinedButton(
                                            onPressed: _toggleFollow,
                                            style: OutlinedButton.styleFrom(
                                              side: const BorderSide(
                                                color: AppColors.accent,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                            child: Text(
                                              l10n.socialUnfollow,
                                              style: const TextStyle(
                                                color: AppColors.accent,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          )
                                        : ElevatedButton(
                                            onPressed: _toggleFollow,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: AppColors.accent,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                            child: Text(
                                              l10n.socialFollow,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  height: 44,
                                  width: 44,
                                  child: OutlinedButton(
                                    onPressed: () async {
                                      Haptics.light();
                                      final userId = ref.read(
                                        currentUserIdProvider,
                                      );
                                      if (userId == null) return;
                                      try {
                                        final conv = await ref
                                            .read(messageRepositoryProvider)
                                            .getOrCreateConversation(
                                              userId,
                                              widget.userId,
                                            );
                                        if (!context.mounted) return;
                                        context.push('/chat/${conv['id']}');
                                      } catch (_) {
                                        Haptics.error();
                                      }
                                    },
                                    style: OutlinedButton.styleFrom(
                                      side: BorderSide(
                                        color: AppColors.accent.withValues(
                                          alpha: 0.5,
                                        ),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      padding: EdgeInsets.zero,
                                    ),
                                    child: const Icon(
                                      CupertinoIcons.chat_bubble,
                                      size: 18,
                                      color: AppColors.accent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      const SizedBox(height: 24),

                      // User's recipes header
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            l10n.socialUserRecipes,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              // User's recipes grid
              recipesAsync.when(
                loading: () => const SliverToBoxAdapter(
                  child: Center(child: CupertinoActivityIndicator()),
                ),
                error: (_, _) => SliverToBoxAdapter(
                  child: Center(child: Text(l10n.commonError)),
                ),
                data: (recipes) => recipes.isEmpty
                    ? SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(40),
                          child: Center(
                            child: Text(
                              l10n.recipesNoResults,
                              style: TextStyle(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                          ),
                        ),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverGrid(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                              ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => _RecipeCard(
                              recipe: recipes[index],
                              isDark: isDark,
                              onTap: () =>
                                  context.push('/recipes/${recipes[index].id}'),
                            ),
                            childCount: recipes.length,
                          ),
                        ),
                      ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String value;
  final String label;

  const _StatColumn({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final bool isDark;
  final VoidCallback onTap;

  const _RecipeCard({
    required this.recipe,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Haptics.light();
        onTap();
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo
            Expanded(
              child: recipe.photoUrl != null
                  ? CachedNetworkImage(
                      imageUrl: recipe.photoUrl!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      memCacheHeight: 400,
                      memCacheWidth: 400,
                      fadeInDuration: const Duration(milliseconds: 200),
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.accentSurface,
                        child: const Center(
                          child: Icon(
                            CupertinoIcons.photo,
                            size: 32,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    )
                  : Container(
                      color: AppColors.accentSurface,
                      child: const Center(
                        child: Icon(
                          CupertinoIcons.photo,
                          size: 32,
                          color: AppColors.accent,
                        ),
                      ),
                    ),
            ),
            // Info
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        CupertinoIcons.heart_fill,
                        size: 12,
                        color: AppColors.accent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${recipe.likesCount}',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${recipe.caloriesPerServing} kcal',
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
