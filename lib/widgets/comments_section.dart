import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/providers.dart';

class CommentsSection extends ConsumerStatefulWidget {
  final String recipeId;
  const CommentsSection({super.key, required this.recipeId});

  @override
  ConsumerState<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends ConsumerState<CommentsSection> {
  final _controller = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _addComment() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() => _sending = true);
    try {
      await ref
          .read(socialRepositoryProvider)
          .addComment(widget.recipeId, text);
      _controller.clear();
      Haptics.success();
      ref.invalidate(recipeCommentsProvider(widget.recipeId));
    } catch (e) {
      if (!mounted) return;
      Haptics.error();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${AppLocalizations.of(context).commonError}: $e'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _deleteComment(String commentId) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(l10n.commentsDeleteTitle),
        content: Text(l10n.commentsDeleteConfirm),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: false,
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.deleteComment),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref.read(socialRepositoryProvider).deleteComment(commentId);
      Haptics.medium();
      ref.invalidate(recipeCommentsProvider(widget.recipeId));
    } catch (_) {
      Haptics.error();
    }
  }

  void _showCommentOptions(Map<String, dynamic> comment) {
    final l10n = AppLocalizations.of(context);
    final currentUserId = ref.read(currentUserIdProvider);
    final isOwn = comment['user_id'] == currentUserId;

    showCupertinoModalPopup(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => CupertinoActionSheet(
        actions: [
          if (isOwn)
            CupertinoActionSheetAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(ctx);
                _deleteComment(comment['id'] as String);
              },
              child: Text(l10n.deleteComment),
            )
          else
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(ctx);
                _reportComment(comment['id'] as String);
              },
              child: Text(l10n.reportComment),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.commonCancel),
        ),
      ),
    );
  }

  Future<void> _reportComment(String commentId) async {
    final l10n = AppLocalizations.of(context);
    final reason = await _showReportReasonDialog();
    if (reason == null) return;

    try {
      await ref
          .read(socialRepositoryProvider)
          .reportContent('comment', commentId, reason);
      if (!mounted) return;
      Haptics.success();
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

  String _timeAgo(DateTime date) {
    final l10n = AppLocalizations.of(context);
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return l10n.justNow;
    if (diff.inMinutes < 60) return l10n.minutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.hoursAgo(diff.inHours);
    return l10n.daysAgo(diff.inDays);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final commentsAsync = ref.watch(recipeCommentsProvider(widget.recipeId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          l10n.commentsTitle,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),

        // Comments list
        commentsAsync.when(
          loading: () => const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CupertinoActivityIndicator(),
            ),
          ),
          error: (_, _) => Padding(
            padding: const EdgeInsets.all(20),
            child: Text(l10n.commonError),
          ),
          data: (comments) {
            if (comments.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(
                  child: Text(
                    l10n.commentsEmpty,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ),
              );
            }
            return Column(
              children: comments
                  .map(
                    (c) => _CommentTile(
                      comment: c,
                      isDark: isDark,
                      timeAgo: _timeAgo(
                        DateTime.parse(c['created_at'] as String),
                      ),
                      onLongPress: () => _showCommentOptions(c),
                    ),
                  )
                  .toList(),
            );
          },
        ),

        const SizedBox(height: 8),

        // Add comment input
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: l10n.commentsAddHint,
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontSize: 14,
                    ),
                  ),
                  style: const TextStyle(fontSize: 14),
                  maxLines: 3,
                  minLines: 1,
                  textCapitalization: TextCapitalization.sentences,
                ),
              ),
              const SizedBox(width: 8),
              _sending
                  ? const SizedBox(
                      width: 32,
                      height: 32,
                      child: CupertinoActivityIndicator(),
                    )
                  : GestureDetector(
                      onTap: _addComment,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          CupertinoIcons.arrow_up,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CommentTile extends StatelessWidget {
  final Map<String, dynamic> comment;
  final bool isDark;
  final String timeAgo;
  final VoidCallback onLongPress;

  const _CommentTile({
    required this.comment,
    required this.isDark,
    required this.timeAgo,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final profile = comment['profiles'] as Map<String, dynamic>?;
    final name = profile?['name'] as String? ?? '';
    final avatarUrl = profile?['avatar_url'] as String?;
    final content = comment['content'] as String? ?? '';

    return GestureDetector(
      onLongPress: () {
        Haptics.medium();
        onLongPress();
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isDark
                  ? AppColors.darkSurface
                  : AppColors.lightSurface,
              backgroundImage: avatarUrl != null
                  ? NetworkImage(avatarUrl)
                  : null,
              child: avatarUrl == null
                  ? Text(
                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accent,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        timeAgo,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    content,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.3,
                      letterSpacing: -0.1,
                    ),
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
