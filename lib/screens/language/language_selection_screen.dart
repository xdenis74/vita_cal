import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/locale_provider.dart';

class LanguageSelectionScreen extends ConsumerStatefulWidget {
  final bool isFromSettings;
  const LanguageSelectionScreen({super.key, this.isFromSettings = false});

  @override
  ConsumerState<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState
    extends ConsumerState<LanguageSelectionScreen> {
  String? _selected;

  static const _languages = [
    _Lang('ro', 'Română', 'RO'),
    _Lang('en', 'English', 'EN'),
    _Lang('es', 'Español', 'ES'),
    _Lang('de', 'Deutsch', 'DE'),
    _Lang('fr', 'Français', 'FR'),
    _Lang('it', 'Italiano', 'IT'),
    _Lang('pt', 'Português', 'PT'),
    _Lang('nl', 'Nederlands', 'NL'),
    _Lang('pl', 'Polski', 'PL'),
    _Lang('tr', 'Türkçe', 'TR'),
    _Lang('ru', 'Русский', 'RU'),
    _Lang('zh', '中文', 'ZH'),
    _Lang('ja', '日本語', 'JA'),
    _Lang('ko', '한국어', 'KO'),
    _Lang('ar', 'العربية', 'AR'),
    _Lang('hi', 'हिन्दी', 'HI'),
  ];

  @override
  void initState() {
    super.initState();
    final locale = ref.read(localeProvider).valueOrNull;
    if (locale != null) _selected = locale.languageCode;
  }

  Future<void> _selectLanguage(String code) async {
    Haptics.selection();
    setState(() => _selected = code);

    // When coming from settings, apply the language immediately
    if (widget.isFromSettings) {
      await ref.read(localeProvider.notifier).setLocale(Locale(code));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasSelection = _selected != null;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── Back button (settings only) ──
            if (widget.isFromSettings)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 4, top: 4),
                  child: IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(
                      CupertinoIcons.back,
                      size: 22,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),

            // ── Header ──
            Padding(
              padding: EdgeInsets.fromLTRB(
                24,
                widget.isFromSettings ? 8 : 60,
                24,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.languageSelectionTitle,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.2,
                      color: isDark ? Colors.white : Colors.black,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.languageSelectionSubtitle,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.5)
                          : Colors.black.withValues(alpha: 0.45),
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── Language list ──
            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _languages.length,
                itemBuilder: (context, index) {
                  final lang = _languages[index];
                  final isSelected = _selected == lang.code;
                  final isLast = index == _languages.length - 1;

                  return GestureDetector(
                    onTap: () => _selectLanguage(lang.code),
                    behavior: HitTestBehavior.opaque,
                    child: Column(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              // Flag code
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected
                                      ? AppColors.accent
                                      : (isDark
                                            ? Colors.white.withValues(
                                                alpha: 0.1,
                                              )
                                            : Colors.black.withValues(
                                                alpha: 0.06,
                                              )),
                                ),
                                child: Center(
                                  child: Text(
                                    lang.flag,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                      color: isSelected
                                          ? Colors.white
                                          : (isDark
                                                ? Colors.white70
                                                : Colors.black54),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              // Language name
                              Expanded(
                                child: Text(
                                  lang.nativeName,
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    letterSpacing: -0.3,
                                    color: isDark ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                              // Checkmark
                              AnimatedOpacity(
                                opacity: isSelected ? 1.0 : 0.0,
                                duration: const Duration(milliseconds: 200),
                                child: const Icon(
                                  CupertinoIcons.checkmark_circle_fill,
                                  color: AppColors.accent,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Separator
                        if (!isLast)
                          Padding(
                            padding: const EdgeInsets.only(left: 52),
                            child: Divider(
                              height: 1,
                              thickness: 0.5,
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.1)
                                  : Colors.black.withValues(alpha: 0.08),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ── Continue button (only for initial setup, not settings) ──
            if (!widget.isFromSettings)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: AnimatedOpacity(
                    opacity: hasSelection ? 1.0 : 0.4,
                    duration: const Duration(milliseconds: 200),
                    child: ElevatedButton(
                      onPressed: hasSelection
                          ? () async {
                              Haptics.light();
                              await ref
                                  .read(localeProvider.notifier)
                                  .setLocale(Locale(_selected!));
                              if (!context.mounted) return;
                              context.go('/auth');
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: AppColors.accent.withValues(
                          alpha: 0.3,
                        ),
                        disabledForegroundColor: Colors.white.withValues(
                          alpha: 0.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        l10n.languageSelectionContinue,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                        ),
                      ),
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

class _Lang {
  final String code;
  final String nativeName;
  final String flag;
  const _Lang(this.code, this.nativeName, this.flag);
}
