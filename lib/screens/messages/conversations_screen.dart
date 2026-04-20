import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/providers.dart';

class ConversationsScreen extends ConsumerStatefulWidget {
  const ConversationsScreen({super.key});

  @override
  ConsumerState<ConversationsScreen> createState() =>
      _ConversationsScreenState();
}

class _ConversationsScreenState extends ConsumerState<ConversationsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _staggerController;

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  bool get _isRo => Localizations.localeOf(context).languageCode == 'ro';

  Future<void> _refresh() async {
    ref.invalidate(conversationsProvider);
    ref.invalidate(unreadMessagesProvider);
    await Future.delayed(const Duration(milliseconds: 300));
  }

  void _deleteConversation(String conversationId) async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(_isRo ? 'Sterge conversatia' : 'Delete conversation'),
        content: Text(
          _isRo
              ? 'Esti sigur ca vrei sa stergi aceasta conversatie?'
              : 'Are you sure you want to delete this conversation?',
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(_isRo ? 'Anuleaza' : 'Cancel'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(_isRo ? 'Sterge' : 'Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref
          .read(messageRepositoryProvider)
          .deleteConversation(conversationId);
      Haptics.medium();
      ref.invalidate(conversationsProvider);
      ref.invalidate(unreadMessagesProvider);
    } catch (_) {
      Haptics.error();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final convosAsync = ref.watch(conversationsProvider);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: AppBar(
        backgroundColor: isDark
            ? AppColors.darkBackground
            : AppColors.lightBackground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          _isRo ? 'Mesaje' : 'Messages',
          style: GoogleFonts.instrumentSerif(
            fontSize: 34,
            color: isDark ? AppColors.darkText : AppColors.lightText,
            height: 1.0,
            letterSpacing: -0.6,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Haptics.light();
              context.push('/search-users');
            },
            icon: Icon(
              CupertinoIcons.pencil_ellipsis_rectangle,
              color: isDark
                  ? AppColors.darkIconPrimary
                  : AppColors.lightIconPrimary,
            ),
          ),
        ],
      ),
      body: convosAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (_, _) => Center(
          child: Text(
            _isRo ? 'Eroare la incarcare' : 'Error loading conversations',
            style: TextStyle(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ),
        data: (conversations) {
          if (conversations.isEmpty) {
            return _EmptyState(isRo: _isRo, isDark: isDark);
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            color: AppColors.accent,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: conversations.length,
              itemBuilder: (context, index) {
                final conv = conversations[index];
                final delay = (index * 0.08).clamp(0.0, 0.8);

                return AnimatedBuilder(
                  animation: _staggerController,
                  builder: (context, child) {
                    final progress = CurvedAnimation(
                      parent: _staggerController,
                      curve: Interval(
                        delay,
                        (delay + 0.3).clamp(0.0, 1.0),
                        curve: Curves.easeOutCubic,
                      ),
                    );
                    return FadeTransition(
                      opacity: progress,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.15),
                          end: Offset.zero,
                        ).animate(progress),
                        child: child,
                      ),
                    );
                  },
                  child: _ConversationTile(
                    conversation: conv,
                    isDark: isDark,
                    isRo: _isRo,
                    onTap: () {
                      Haptics.light();
                      context.push('/chat/${conv['id']}');
                    },
                    onDelete: () => _deleteConversation(conv['id']),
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

class _EmptyState extends StatelessWidget {
  final bool isRo;
  final bool isDark;

  const _EmptyState({required this.isRo, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withValues(alpha: 0.1),
              ),
              child: Icon(
                CupertinoIcons.chat_bubble_2,
                size: 36,
                color: AppColors.accent.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isRo ? 'Nicio conversatie' : 'No conversations yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isRo
                  ? 'Trimite un mesaj cuiva pentru a incepe'
                  : 'Send a message to someone to get started',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () {
                Haptics.light();
                context.push('/search-users');
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  isRo ? 'Cauta utilizatori' : 'Find people',
                  style: const TextStyle(
                    fontSize: 14,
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

class _ConversationTile extends StatelessWidget {
  final Map<String, dynamic> conversation;
  final bool isDark;
  final bool isRo;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _ConversationTile({
    required this.conversation,
    required this.isDark,
    required this.isRo,
    required this.onTap,
    required this.onDelete,
  });

  String _formatTime(String? dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr);
    if (date == null) return '';
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) return isRo ? 'acum' : 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${date.day}/${date.month}';
  }

  @override
  Widget build(BuildContext context) {
    final otherUser = conversation['other_user'] as Map<String, dynamic>?;
    final name =
        otherUser?['name'] as String? ?? (isRo ? 'Utilizator' : 'User');
    final avatarUrl = otherUser?['avatar_url'] as String?;
    final lastMessage = conversation['last_message_text'] as String? ?? '';
    final lastMessageAt = conversation['last_message_at'] as String?;
    final unreadCount = conversation['unread_count'] as int? ?? 0;

    return Dismissible(
      key: Key(conversation['id']),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: AppColors.error,
        child: const Icon(CupertinoIcons.trash, color: Colors.white),
      ),
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 26,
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
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 14),

              // Name + last message
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: unreadCount > 0
                            ? FontWeight.w700
                            : FontWeight.w600,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: unreadCount > 0
                            ? FontWeight.w500
                            : FontWeight.w400,
                        color: unreadCount > 0
                            ? (isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText)
                            : (isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Time + unread badge
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatTime(lastMessageAt),
                    style: TextStyle(
                      fontSize: 12,
                      color: unreadCount > 0
                          ? AppColors.accent
                          : (isDark
                                ? AppColors.darkTextTertiary
                                : AppColors.lightTextTertiary),
                    ),
                  ),
                  if (unreadCount > 0) ...[
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$unreadCount',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
