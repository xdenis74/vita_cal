import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/providers.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;

  const ChatScreen({super.key, required this.conversationId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen>
    with TickerProviderStateMixin {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  List<Map<String, dynamic>> _messages = [];
  Map<String, dynamic>? _otherUser;
  bool _isLoading = true;
  bool _isSending = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  Timer? _pollTimer;

  // Animation tracking for new messages
  final Set<String> _animatedMessageIds = {};

  bool get _isRo => Localizations.localeOf(context).languageCode == 'ro';

  @override
  void initState() {
    super.initState();
    _loadConversation();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _pollTimer?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        !_isLoadingMore &&
        _hasMore) {
      _loadMoreMessages();
    }
  }

  Future<void> _loadConversation() async {
    final repo = ref.read(messageRepositoryProvider);
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      // Load messages
      final messages = await repo.getMessages(widget.conversationId);

      // Get conversation details
      final convos = await repo.getConversations(userId);
      Map<String, dynamic>? conv;
      for (final c in convos) {
        if (c['id'] == widget.conversationId) {
          conv = c;
          break;
        }
      }

      // Mark as read
      await repo.markAsRead(widget.conversationId, userId);

      if (mounted) {
        setState(() {
          _messages = messages;
          _otherUser = conv?['other_user'] as Map<String, dynamic>?;
          _isLoading = false;
          // Pre-fill animated IDs so existing messages don't animate
          for (final m in messages) {
            _animatedMessageIds.add(m['id'] as String);
          }
        });

        // Start polling for new messages
        _startPolling();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _startPolling() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(seconds: 3), (_) async {
      if (!mounted) return;
      final repo = ref.read(messageRepositoryProvider);
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) return;

      try {
        final latest = await repo.getMessages(widget.conversationId, limit: 10);
        if (!mounted) return;

        // Find truly new messages
        final existingIds = _messages.map((m) => m['id']).toSet();
        final newMessages = latest
            .where((m) => !existingIds.contains(m['id']))
            .toList();

        if (newMessages.isNotEmpty) {
          setState(() {
            _messages.insertAll(0, newMessages);
          });
          await repo.markAsRead(widget.conversationId, userId);
          _scrollToBottom();
        }
      } catch (_) {}
    });
  }

  Future<void> _loadMoreMessages() async {
    if (_messages.isEmpty) return;
    setState(() => _isLoadingMore = true);

    final repo = ref.read(messageRepositoryProvider);
    final oldestDate = DateTime.tryParse(
      _messages.last['created_at'] as String? ?? '',
    );

    try {
      final older = await repo.getMessages(
        widget.conversationId,
        before: oldestDate,
      );
      if (mounted) {
        setState(() {
          if (older.isEmpty) {
            _hasMore = false;
          } else {
            // Pre-fill animated IDs for older messages
            for (final m in older) {
              _animatedMessageIds.add(m['id'] as String);
            }
            _messages.addAll(older);
          }
          _isLoadingMore = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingMore = false);
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Future<void> _sendMessage() async {
    final content = _textController.text.trim();
    if (content.isEmpty || _isSending) return;

    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    setState(() => _isSending = true);
    _textController.clear();
    Haptics.medium();

    try {
      final repo = ref.read(messageRepositoryProvider);
      final message = await repo.sendMessage(
        widget.conversationId,
        userId,
        content,
      );

      if (mounted) {
        setState(() {
          _messages.insert(0, message);
          _isSending = false;
        });
        _scrollToBottom();
        ref.invalidate(conversationsProvider);
        ref.invalidate(unreadMessagesProvider);
      }
    } catch (_) {
      Haptics.error();
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final userId = ref.watch(currentUserIdProvider);
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    final otherName =
        _otherUser?['name'] as String? ?? (_isRo ? 'Utilizator' : 'User');
    final otherAvatar = _otherUser?['avatar_url'] as String?;
    final otherUserId = _otherUser?['id'] as String?;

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
        titleSpacing: 0,
        title: GestureDetector(
          onTap: () {
            if (otherUserId != null) {
              Haptics.light();
              context.push('/user/$otherUserId');
            }
          },
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: isDark
                    ? AppColors.darkSurface
                    : AppColors.lightSurface,
                backgroundImage: otherAvatar != null
                    ? NetworkImage(otherAvatar)
                    : null,
                child: otherAvatar == null
                    ? Text(
                        otherName.isNotEmpty ? otherName[0].toUpperCase() : '?',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  otherName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CupertinoActivityIndicator())
          : Column(
              children: [
                // Messages list (reversed)
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    reverse: true,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    itemCount: _messages.length + (_isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isLoadingMore && index == _messages.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CupertinoActivityIndicator()),
                        );
                      }

                      final message = _messages[index];
                      final isMine = message['sender_id'] == userId;
                      final msgId = message['id'] as String;

                      // Show date separator
                      Widget? dateSeparator;
                      if (index < _messages.length - 1) {
                        final currentDate = DateTime.tryParse(
                          message['created_at'] ?? '',
                        );
                        final nextDate = DateTime.tryParse(
                          _messages[index + 1]['created_at'] ?? '',
                        );
                        if (currentDate != null &&
                            nextDate != null &&
                            (currentDate.day != nextDate.day ||
                                currentDate.month != nextDate.month ||
                                currentDate.year != nextDate.year)) {
                          dateSeparator = _DateSeparator(
                            date: nextDate,
                            isRo: _isRo,
                            isDark: isDark,
                          );
                        }
                      } else if (index == _messages.length - 1) {
                        final date = DateTime.tryParse(
                          message['created_at'] ?? '',
                        );
                        if (date != null) {
                          dateSeparator = _DateSeparator(
                            date: date,
                            isRo: _isRo,
                            isDark: isDark,
                          );
                        }
                      }

                      // Animate new messages (not pre-existing)
                      final shouldAnimate = !_animatedMessageIds.contains(
                        msgId,
                      );
                      if (shouldAnimate) {
                        _animatedMessageIds.add(msgId);
                      }

                      final bubble = _MessageBubble(
                        message: message,
                        isMine: isMine,
                        isDark: isDark,
                        isRo: _isRo,
                        shouldAnimate: shouldAnimate,
                      );

                      if (dateSeparator != null) {
                        return Column(children: [bubble, dateSeparator]);
                      }
                      return bubble;
                    },
                  ),
                ),

                // Input bar
                Container(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    10,
                    8,
                    bottomPadding > 0 ? bottomPadding : 10,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkBackground
                        : AppColors.lightBackground,
                    border: Border(
                      top: BorderSide(
                        color: isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider,
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkSurface
                                : AppColors.lightSurface,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: TextField(
                            controller: _textController,
                            focusNode: _focusNode,
                            maxLines: 4,
                            minLines: 1,
                            textCapitalization: TextCapitalization.sentences,
                            style: TextStyle(
                              fontSize: 15,
                              color: isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText,
                            ),
                            decoration: InputDecoration(
                              hintText: _isRo
                                  ? 'Scrie un mesaj...'
                                  : 'Message...',
                              hintStyle: TextStyle(
                                color: isDark
                                    ? AppColors.darkTextTertiary
                                    : AppColors.lightTextTertiary,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      GestureDetector(
                        onTap: _sendMessage,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Icon(
                              CupertinoIcons.arrow_up,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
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

class _DateSeparator extends StatelessWidget {
  final DateTime date;
  final bool isRo;
  final bool isDark;

  const _DateSeparator({
    required this.date,
    required this.isRo,
    required this.isDark,
  });

  String _formatDate() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateDay = DateTime(date.year, date.month, date.day);
    final diff = today.difference(dateDay).inDays;

    if (diff == 0) return isRo ? 'Astazi' : 'Today';
    if (diff == 1) return isRo ? 'Ieri' : 'Yesterday';

    final months = isRo
        ? [
            '',
            'Ian',
            'Feb',
            'Mar',
            'Apr',
            'Mai',
            'Iun',
            'Iul',
            'Aug',
            'Sep',
            'Oct',
            'Nov',
            'Dec',
          ]
        : [
            '',
            'Jan',
            'Feb',
            'Mar',
            'Apr',
            'May',
            'Jun',
            'Jul',
            'Aug',
            'Sep',
            'Oct',
            'Nov',
            'Dec',
          ];
    return '${date.day} ${months[date.month]}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkSurface.withValues(alpha: 0.8)
                : AppColors.lightSurface.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            _formatDate(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? AppColors.darkTextTertiary
                  : AppColors.lightTextTertiary,
            ),
          ),
        ),
      ),
    );
  }
}

class _MessageBubble extends StatefulWidget {
  final Map<String, dynamic> message;
  final bool isMine;
  final bool isDark;
  final bool isRo;
  final bool shouldAnimate;

  const _MessageBubble({
    required this.message,
    required this.isMine,
    required this.isDark,
    required this.isRo,
    required this.shouldAnimate,
  });

  @override
  State<_MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<_MessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );

    if (widget.shouldAnimate) {
      _animController.forward();
    } else {
      _animController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  String _formatTime(String? dateStr) {
    if (dateStr == null) return '';
    final date = DateTime.tryParse(dateStr)?.toLocal();
    if (date == null) return '';
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.message['content'] as String? ?? '';
    final time = _formatTime(widget.message['created_at'] as String?);
    final isRead = widget.message['read'] as bool? ?? false;

    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            mainAxisAlignment: widget.isMine
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              if (widget.isMine) const Spacer(flex: 2),
              Flexible(
                flex: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: widget.isMine
                        ? AppColors.accent
                        : (widget.isDark
                              ? AppColors.darkSurface
                              : AppColors.lightSurface),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(widget.isMine ? 18 : 4),
                      bottomRight: Radius.circular(widget.isMine ? 4 : 18),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: widget.isMine
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Text(
                        content,
                        style: TextStyle(
                          fontSize: 15,
                          color: widget.isMine
                              ? Colors.white
                              : (widget.isDark
                                    ? AppColors.darkText
                                    : AppColors.lightText),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 11,
                              color: widget.isMine
                                  ? Colors.white.withValues(alpha: 0.6)
                                  : (widget.isDark
                                        ? AppColors.darkTextTertiary
                                        : AppColors.lightTextTertiary),
                            ),
                          ),
                          if (widget.isMine) ...[
                            const SizedBox(width: 4),
                            Icon(
                              isRead
                                  ? CupertinoIcons.checkmark_alt_circle_fill
                                  : CupertinoIcons.checkmark_alt_circle,
                              size: 13,
                              color: Colors.white.withValues(alpha: 0.6),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (!widget.isMine) const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
