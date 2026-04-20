import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

// ── Data model ──

class _ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  _ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}

// ── Screen ──

class AiCoachScreen extends ConsumerStatefulWidget {
  const AiCoachScreen({super.key});

  @override
  ConsumerState<AiCoachScreen> createState() => _AiCoachScreenState();
}

class _AiCoachScreenState extends ConsumerState<AiCoachScreen>
    with SingleTickerProviderStateMixin {
  final List<_ChatMessage> _messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  bool _isLoading = false;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  List<String> _suggestions(AppLocalizations l10n) => [
    l10n.aiCoachSuggestion1,
    l10n.aiCoachSuggestion2,
    l10n.aiCoachSuggestion3,
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty || _isLoading) return;

    Haptics.light();
    final userMessage = _ChatMessage(text: text.trim(), isUser: true);

    setState(() {
      _messages.add(userMessage);
      _isLoading = true;
      _textController.clear();
    });

    _scrollToBottom();

    try {
      final reply = await _callAiCoach(userMessage.text);
      if (!mounted) return;

      setState(() {
        _messages.add(_ChatMessage(text: reply, isUser: false));
        _isLoading = false;
      });
      Haptics.success();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.add(_ChatMessage(
          text: AppLocalizations.of(context).aiCoachError,
          isUser: false,
        ));
        _isLoading = false;
      });
      Haptics.error();
    }

    _scrollToBottom();
  }

  Future<String> _callAiCoach(String message) async {
    final supabase = Supabase.instance.client;

    // Gather context
    final profile = ref.read(profileProvider).valueOrNull;
    final todayCals = ref.read(todayCaloriesProvider);
    final meals = ref.read(todayMealsProvider).valueOrNull ?? [];

    final recentMeals = meals
        .map((m) => {
              'type': m.mealType,
              'calories': m.totalCalories,
              'protein': m.totalProtein,
              'carbs': m.totalCarbs,
              'fat': m.totalFat,
            })
        .toList();

    final body = {
      'message': message,
      'context': {
        'todayCalories': todayCals,
        'target': profile?.dailyCalorieTarget ?? 2000,
        'proteinTarget': profile?.proteinTarget ?? 150,
        'carbsTarget': profile?.carbsTarget ?? 200,
        'fatTarget': profile?.fatTarget ?? 65,
        'recentMeals': recentMeals,
        'goal': profile?.goal.name ?? 'mentin',
        'streak': profile?.currentStreak ?? 0,
      },
    };

    try {
      final response = await supabase.functions.invoke(
        'ai-coach',
        body: body,
      );

      if (response.status != 200) {
        throw Exception('Edge function returned ${response.status}');
      }

      final data = response.data;
      if (data is Map<String, dynamic>) {
        return data['reply'] as String? ??
            'Could not generate a response.';
      }
      final decoded = jsonDecode(data.toString());
      return decoded['reply'] as String? ??
          'Could not generate a response.';
    } catch (e) {
      // Fallback: provide a helpful offline response
      return _generateFallbackResponse(message, todayCals,
          profile?.dailyCalorieTarget ?? 2000, recentMeals);
    }
  }

  String _generateFallbackResponse(
    String question,
    int todayCalories,
    int target,
    List<Map<String, dynamic>> meals,
  ) {
    final remaining = target - todayCalories;
    final q = question.toLowerCase();

    if (q.contains('cina') || q.contains('seara')) {
      if (remaining > 400) {
        return 'Mai ai $remaining kcal disponibile azi. '
            'Pentru cina, iti recomand o portie de peste la gratar '
            'cu legume la abur si o salata verde. '
            'Aceasta combinatie iti ofera proteine de calitate si fibre.';
      }
      return 'Ai deja $todayCalories kcal azi din $target. '
          'Pentru cina, alege ceva usor: o supa de legume '
          'sau o salata cu piept de pui la gratar.';
    }

    if (q.contains('sanatos') || q.contains('sanatat')) {
      return 'Cateva sfaturi pentru o alimentatie mai sanatoasa:\n\n'
          '1. Mananca cel putin 5 portii de fructe si legume pe zi\n'
          '2. Alege cereale integrale in loc de cele rafinate\n'
          '3. Bea minim 2 litri de apa pe zi\n'
          '4. Limiteaza zaharurile adaugate\n'
          '5. Include proteine la fiecare masa';
    }

    if (q.contains('saptamana') || q.contains('analiz')) {
      final mealCount = meals.length;
      return 'Azi ai logat $mealCount mese, '
          'totalizand $todayCalories kcal din $target tinta. '
          '${remaining > 0 ? "Mai ai $remaining kcal disponibile." : "Ai depasit tinta cu ${-remaining} kcal."}\n\n'
          'Sfat: Incearca sa loghezi toate mesele pentru o analiza mai precisa.';
    }

    return 'Ai consumat $todayCalories kcal din $target azi. '
        '${remaining > 0 ? "Mai ai $remaining kcal disponibile." : "Ai depasit tinta cu ${-remaining} kcal."}\n\n'
        'Intreaba-ma orice despre nutritie, '
        'si iti voi oferi sfaturi personalizate!';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => context.pop(),
          child: Icon(
            CupertinoIcons.back,
            color: theme.colorScheme.onSurface,
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                CupertinoIcons.sparkles,
                size: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'AI Coach',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w400,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: _buildComingSoon(theme),
    );
  }

  // ── Coming soon state ──

  Widget _buildComingSoon(ThemeData theme) {
    // Claude Design AI Coach hero card — premium entry point
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final suggestions = isRo
        ? ['Ce mănânc la cină?', 'Idei snack 200 kcal', 'Analizează ziua']
        : [
            'What should I eat for dinner?',
            'Snack ideas under 200 kcal',
            'Analyze my day'
          ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      physics: const BouncingScrollPhysics(),
      children: [
        // ── Coach hero (Claude Design: dark gradient with glow) ──
        Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF2A2824), Color(0xFF4A3A6A)],
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF4A3A6A).withValues(alpha: 0.28),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Decorative glow top-right
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFDDD2E9).withValues(alpha: 0.3),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Coach identity row
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.auto_awesome,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Coach Calora',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: -0.1,
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFA3E635),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                isRo
                                    ? 'Activ · răspuns instant'
                                    : 'Active · instant reply',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white.withValues(alpha: 0.55),
                                  letterSpacing: -0.05,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Quote/tip in Instrument Serif
                  Text.rich(
                    TextSpan(
                      style: GoogleFonts.instrumentSerif(
                        fontSize: 22,
                        color: Colors.white,
                        height: 1.25,
                        letterSpacing: -0.2,
                      ),
                      children: isRo
                          ? const [
                              TextSpan(text: '„Astăzi ai nevoie de '),
                              TextSpan(
                                text: 'mai multe proteine',
                                style: TextStyle(fontStyle: FontStyle.italic),
                              ),
                              TextSpan(
                                  text:
                                      '. Încearcă un iaurt grecesc cu nuci?"'),
                            ]
                          : const [
                              TextSpan(text: '„You need '),
                              TextSpan(
                                text: 'more protein',
                                style: TextStyle(fontStyle: FontStyle.italic),
                              ),
                              TextSpan(
                                  text:
                                      ' today. Try greek yogurt with nuts?"'),
                            ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Suggestion chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: suggestions
                        .map((q) => GestureDetector(
                              onTap: () => _sendMessage(q),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 7),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.18),
                                  ),
                                ),
                                child: Text(
                                  q,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.white,
                                    letterSpacing: -0.1,
                                  ),
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  // Inline "ask anything" input
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            isRo
                                ? 'Întreabă orice despre nutriție...'
                                : 'Ask anything about nutrition...',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                        Icon(
                          Icons.mic,
                          size: 16,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Empty state with suggestions ──

  // ignore: unused_element
  Widget _buildEmptyState(ThemeData theme, bool isDark) {
    final l10n = AppLocalizations.of(context);
    final suggestions = _suggestions(l10n);
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  CupertinoIcons.chat_bubble_2_fill,
                  size: 36,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.aiCoachEmptyTitle,
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.aiCoachEmptySubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),

              // Suggestion chips
              ...List.generate(suggestions.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _SuggestionChip(
                    text: suggestions[index],
                    isDark: isDark,
                    onTap: () => _sendMessage(suggestions[index]),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // ── Messages list ──

  // ignore: unused_element
  Widget _buildMessagesList(ThemeData theme, bool isDark) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      itemCount: _messages.length + (_isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _messages.length && _isLoading) {
          return _buildTypingIndicator(theme, isDark);
        }
        final msg = _messages[index];
        return _MessageBubble(
          message: msg,
          isDark: isDark,
        );
      },
    );
  }

  // ── Typing indicator ──

  Widget _buildTypingIndicator(ThemeData theme, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              CupertinoIcons.sparkles,
              size: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                return TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 600 + (i * 200)),
                  builder: (context, value, child) {
                    return Padding(
                      padding: EdgeInsets.only(right: i < 2 ? 4 : 0),
                      child: Opacity(
                        opacity: 0.3 + (0.7 * value),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // ── Input area ──

  // ignore: unused_element
  Widget _buildInputArea(ThemeData theme, bool isDark) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom > 0
            ? 12
            : MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _textController,
                focusNode: _focusNode,
                maxLines: 4,
                minLines: 1,
                textInputAction: TextInputAction.send,
                onSubmitted: _isLoading ? null : _sendMessage,
                style: TextStyle(
                  fontSize: 16,
                  color: theme.colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context).aiCoachHint,
                  hintStyle: TextStyle(
                    fontSize: 16,
                    color:
                        theme.colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: _isLoading
                ? null
                : () => _sendMessage(_textController.text),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: _isLoading ? null : AppColors.accentGradient,
                color: _isLoading
                    ? (isDark ? AppColors.darkSurface : AppColors.lightSurface)
                    : null,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                CupertinoIcons.arrow_up,
                size: 20,
                color: _isLoading
                    ? theme.colorScheme.onSurface.withValues(alpha: 0.3)
                    : Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Premium gate ──

  // ignore: unused_element
  Widget _buildPremiumGate(ThemeData theme, bool isDark) {
    return Positioned.fill(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            color: (isDark ? Colors.black : Colors.white)
                .withValues(alpha: 0.6),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      CupertinoIcons.lock_fill,
                      size: 28,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context).aiCoachPremiumTitle,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 24,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context).aiCoachPremiumSubtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      Haptics.light();
                      context.push('/paywall');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        AppLocalizations.of(context).aiCoachPremiumCTA,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Message bubble widget ──

class _MessageBubble extends StatelessWidget {
  final _ChatMessage message;
  final bool isDark;

  const _MessageBubble({
    required this.message,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (message.isUser) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const SizedBox(width: 48),
            Flexible(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(4),
                  ),
                ),
                child: Text(
                  message.text,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    // AI message
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI label
          Padding(
            padding: const EdgeInsets.only(left: 36, bottom: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.psychology,
                  size: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 2),
                Text(
                  'AI Coach',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color:
                        theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  CupertinoIcons.sparkles,
                  size: 14,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkSurface
                        : AppColors.lightSurface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(4),
                      topRight: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 15,
                      color: theme.colorScheme.onSurface,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Suggestion chip ──

class _SuggestionChip extends StatelessWidget {
  final String text;
  final bool isDark;
  final VoidCallback onTap;

  const _SuggestionChip({
    required this.text,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.accent.withValues(alpha: 0.1)
              : AppColors.accentSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.accent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.chat_bubble_text,
              size: 18,
              color: AppColors.accent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            Icon(
              CupertinoIcons.arrow_right,
              size: 16,
              color: AppColors.accent.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}
