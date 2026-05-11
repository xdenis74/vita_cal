import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/calorie_calculator.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/providers/providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with TickerProviderStateMixin {
  // ── Step 0: Goal  ── Step 1: Name + Sex
  // ── Step 2: Age (wheel)
  // ── Step 3: Height (wheel)
  // ── Step 4: Weight (wheel)
  // ── Step 5: Activity
  // ── Step 6: Results / CTA
  static const _totalSteps = 7;

  final _pageController = PageController();
  int _currentPage = 0;
  bool _isSaving = false;

  // Step 0
  Goal? _goal;

  // Step 1
  final _nameController = TextEditingController();
  Sex _sex = Sex.masculin;

  // Step 2 — Age
  int _age = 25;
  static const _ageMin = 12;
  static const _ageMax = 100;
  late final FixedExtentScrollController _ageScrollCtrl;

  // Step 3 — Height
  int _heightCm = 170;
  static const _heightMin = 100;
  static const _heightMax = 250;
  late final FixedExtentScrollController _heightScrollCtrl;

  // Step 4 — Weight
  double _weightKg = 70.0;
  static const _weightMin = 30.0;
  static const _weightMax = 250.0;
  static const _weightStep = 0.5;
  late final FixedExtentScrollController _weightScrollCtrl;

  // Step 5 — Activity
  ActivityLevel? _activityLevel;

  // Stagger animations
  late AnimationController _staggerController;
  late AnimationController _resultsStaggerController;

  @override
  void initState() {
    super.initState();

    _ageScrollCtrl =
        FixedExtentScrollController(initialItem: _age - _ageMin);
    _heightScrollCtrl =
        FixedExtentScrollController(initialItem: _heightCm - _heightMin);
    _weightScrollCtrl = FixedExtentScrollController(
      initialItem: ((_weightKg - _weightMin) / _weightStep).round(),
    );

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
    _resultsStaggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    // If the user signed in with Apple and Apple provided their name,
    // pre-fill it and skip past the name step — Apple's guidelines (G4)
    // forbid asking users to re-enter information already supplied by Apple.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appleName = ref.read(appleProvidedNameProvider);
      if (appleName != null && appleName.isNotEmpty) {
        _nameController.text = appleName;
        // Clear the stored name so it isn't re-used on next onboarding
        ref.read(appleProvidedNameProvider.notifier).state = null;
        // Jump to step 2 (Age) — name is already known from Apple
        _pageController.jumpToPage(2);
        setState(() => _currentPage = 2);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _ageScrollCtrl.dispose();
    _heightScrollCtrl.dispose();
    _weightScrollCtrl.dispose();
    _staggerController.dispose();
    _resultsStaggerController.dispose();
    super.dispose();
  }

  // ─── Keyboard dismissal ──────────────────────────

  void _dismissKeyboard() {
    FocusScope.of(context).unfocus();
  }

  // ─── Navigation ──────────────────────────────────

  void _nextPage() {
    _dismissKeyboard();
    Haptics.light();
    if (_currentPage < _totalSteps - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _previousPage() {
    _dismissKeyboard();
    Haptics.light();
    if (_currentPage > 0) {
      _pageController.animateToPage(
        _currentPage - 1,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    }
  }

  // ─── Computed values ─────────────────────────────

  int get _calculatedCalories => CalorieCalculator.dailyCalories(
        weight: _weightKg,
        height: _heightCm.toDouble(),
        age: _age,
        sex: _sex,
        activityLevel: _activityLevel ?? ActivityLevel.moderatActiv,
        goal: _goal ?? Goal.mentin,
      );

  MacroTargets get _macroTargets =>
      CalorieCalculator.macroTargets(_goal ?? Goal.mentin);

  double get _calculatedBmi =>
      CalorieCalculator.bmi(weight: _weightKg, height: _heightCm.toDouble());

  bool get _isStep1Valid => _nameController.text.trim().isNotEmpty;

  // ─── Save & finish ──────────────────────────────

  Future<void> _finishOnboarding() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    Haptics.success();

    final userId = ref.read(currentUserIdProvider);

    final calories = _calculatedCalories;
    final macros = _macroTargets;

    final profile = Profile(
      id: userId ?? '',
      name: _nameController.text.trim(),
      age: _age,
      weight: _weightKg,
      height: _heightCm.toDouble(),
      sex: _sex,
      goal: _goal ?? Goal.mentin,
      activityLevel: _activityLevel ?? ActivityLevel.moderatActiv,
      dailyCalorieTarget: calories,
      proteinTarget: macros.proteinGrams(calories),
      carbsTarget: macros.carbsGrams(calories),
      fatTarget: macros.fatGrams(calories),
      dietaryPreference: 'none',
      waterGoalGlasses: 8,
      mealsPerDay: 3,
      bio: '',
      longevityScore: 50,
    );

    if (userId != null) {
      // Already logged in — save directly and move on
      await ref.read(profileProvider.notifier).saveProfile(profile);
      if (!mounted) return;
      context.go('/notification-ask');
    } else {
      // Not logged in — store profile for later, go create account
      ref.read(pendingOnboardingProfileProvider.notifier).state = profile;
      if (!mounted) return;
      context.go('/auth');
    }

    if (mounted) setState(() => _isSaving = false);
  }

  // ─── Build ──────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _dismissKeyboard,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // ── Top bar: back arrow + progress dots ──
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    // Back arrow (hidden on step 0)
                    SizedBox(
                      width: 40,
                      child: _currentPage > 0
                          ? GestureDetector(
                              onTap: _previousPage,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  CupertinoIcons.back,
                                  size: 20,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                            )
                          : null,
                    ),
                    const Spacer(),
                    // Progress dots
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(_totalSteps, (i) {
                        final isActive = i <= _currentPage;
                        final isCurrent = i == _currentPage;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutCubic,
                          width: isCurrent ? 28 : 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.accent
                                : AppColors.accent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // ── Pages ──
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (page) {
                    _dismissKeyboard();
                    setState(() => _currentPage = page);
                    if (page == 1) {
                      _staggerController.forward(from: 0);
                    } else if (page == _totalSteps - 1) {
                      _resultsStaggerController.forward(from: 0);
                    }
                  },
                  children: [
                    _buildGoalStep(),       // 0
                    _buildNameSexStep(),    // 1
                    _buildAgeStep(),        // 2
                    _buildHeightStep(),     // 3
                    _buildWeightStep(),     // 4
                    _buildActivityStep(),   // 5
                    _buildResultsStep(),    // 6
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════
  // STEP 0: Alege obiectivul
  // ════════════════════════════════════════════════

  Widget _buildGoalStep() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    final goals = <(Goal, IconData, String, String)>[
      (
        Goal.slabesc,
        Icons.local_fire_department,
        l10n.onboardingGoalSlabireTitle,
        l10n.onboardingGoalSlabireDesc,
      ),
      (
        Goal.masa,
        Icons.fitness_center,
        l10n.onboardingGoalMasaTitle,
        l10n.onboardingGoalMasaDesc,
      ),
      (
        Goal.mentin,
        Icons.bolt,
        l10n.onboardingGoalMentinTitle,
        l10n.onboardingGoalMentinDesc,
      ),
    ];

    return _StaggeredPage(
      controller: _staggerController,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            _staggeredItem(
              index: 0,
              child: Text(
                l10n.onboardingGoalStepTitle,
                style: GoogleFonts.instrumentSerif(
                  fontSize: 38,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.6,
                  height: 1.05,
                ),
              ),
            ),
            const SizedBox(height: 6),
            _staggeredItem(
              index: 1,
              child: Text(
                l10n.onboardingGoalStepSubtitle,
                style: TextStyle(
                  fontSize: 16,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(height: 32),
            ...List.generate(goals.length, (index) {
              final (goal, iconData, title, desc) = goals[index];
              final isSelected = _goal == goal;

              return _staggeredItem(
                index: index + 2,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: () {
                      Haptics.selection();
                      setState(() => _goal = goal);
                    },
                    child: AnimatedScale(
                      scale: isSelected ? 1.02 : 1.0,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.accent.withValues(alpha: 0.06)
                              : theme.cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accent
                                : theme.dividerColor,
                            width: isSelected ? 2.5 : 1,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: AppColors.accent
                                        .withValues(alpha: 0.15),
                                    blurRadius: 20,
                                    spreadRadius: 0,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : null,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              iconData,
                              size: 36,
                              color: isSelected
                                  ? AppColors.accent
                                  : theme.colorScheme.onSurface
                                      .withValues(alpha: 0.5),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w600,
                                      color: isSelected
                                          ? AppColors.accent
                                          : theme.colorScheme.onSurface,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    desc,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color:
                                          theme.textTheme.bodySmall?.color,
                                      letterSpacing: -0.2,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                CupertinoIcons.checkmark_circle_fill,
                                color: AppColors.accent,
                                size: 24,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            _staggeredItem(
              index: 5,
              child: _ContinueButton(
                onPressed: _goal != null ? _nextPage : null,
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════
  // STEP 1: Nume + Sex
  // ════════════════════════════════════════════════

  Widget _buildNameSexStep() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildStaggeredField(
            index: 0,
            child: Text(
              l10n.onboardingAboutYouTitle,
              style: GoogleFonts.instrumentSerif(
                fontSize: 38,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.6,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 6),
          _buildStaggeredField(
            index: 0,
            child: Text(
              l10n.onboardingPersonalizeDesc,
              style: TextStyle(
                fontSize: 15,
                color: theme.textTheme.bodySmall?.color,
                letterSpacing: -0.2,
              ),
            ),
          ),
          const SizedBox(height: 32),

          // ── Name ──
          _buildStaggeredField(
            index: 1,
            child: TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.onboardingFirstName,
                hintText: l10n.onboardingFirstNameHint,
              ),
              textCapitalization: TextCapitalization.words,
              style: TextStyle(
                fontSize: 17,
                letterSpacing: -0.4,
                color: theme.colorScheme.onSurface,
              ),
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _dismissKeyboard(),
            ),
          ),
          const SizedBox(height: 24),

          // ── Sex ──
          _buildStaggeredField(
            index: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.onboardingSex,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: theme.textTheme.bodySmall?.color,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoSlidingSegmentedControl<Sex>(
                    groupValue: _sex,
                    backgroundColor: theme.brightness == Brightness.dark
                        ? AppColors.darkSurface
                        : AppColors.lightSurface,
                    thumbColor: AppColors.accent,
                    children: {
                      Sex.masculin: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Text(
                          l10n.onboardingSexMale,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _sex == Sex.masculin
                                ? Colors.white
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                      Sex.feminin: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Text(
                          l10n.onboardingSexFemale,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _sex == Sex.feminin
                                ? Colors.white
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    },
                    onValueChanged: (v) {
                      if (v != null) {
                        Haptics.selection();
                        setState(() => _sex = v);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),

          _ContinueButton(
            onPressed: _isStep1Valid ? _nextPage : null,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════
  // STEP 2: Vârstă (wheel)
  // ════════════════════════════════════════════════

  Widget _buildAgeStep() {
    final l10n = AppLocalizations.of(context);
    final itemCount = _ageMax - _ageMin + 1;

    return _buildWheelStep(
      title: l10n.onboardingAge,
      subtitle: l10n.onboardingAgeSubtitle,
      displayText: '$_age',
      unit: l10n.onboardingAgeSuffix,
      itemCount: itemCount,
      controller: _ageScrollCtrl,
      onSelectedItemChanged: (i) {
        Haptics.selection();
        setState(() => _age = _ageMin + i);
      },
      itemBuilder: (i) => '${_ageMin + i}',
    );
  }

  // ════════════════════════════════════════════════
  // STEP 3: Înălțime (wheel)
  // ════════════════════════════════════════════════

  Widget _buildHeightStep() {
    final l10n = AppLocalizations.of(context);
    final itemCount = _heightMax - _heightMin + 1;

    return _buildWheelStep(
      title: l10n.onboardingHeightTitle,
      subtitle: l10n.onboardingHeightSubtitle,
      displayText: '$_heightCm',
      unit: 'cm',
      itemCount: itemCount,
      controller: _heightScrollCtrl,
      onSelectedItemChanged: (i) {
        Haptics.selection();
        setState(() => _heightCm = _heightMin + i);
      },
      itemBuilder: (i) => '${_heightMin + i}',
    );
  }

  // ════════════════════════════════════════════════
  // STEP 4: Greutate (wheel)
  // ════════════════════════════════════════════════

  Widget _buildWeightStep() {
    final l10n = AppLocalizations.of(context);
    final totalItems =
        ((_weightMax - _weightMin) / _weightStep).round() + 1; // 441

    String formatWeight(double w) =>
        w % 1 == 0 ? '${w.toInt()}' : w.toStringAsFixed(1);

    return _buildWheelStep(
      title: l10n.onboardingWeightTitle,
      subtitle: l10n.onboardingWeightSubtitle,
      displayText: formatWeight(_weightKg),
      unit: 'kg',
      itemCount: totalItems,
      controller: _weightScrollCtrl,
      onSelectedItemChanged: (i) {
        Haptics.selection();
        setState(() => _weightKg = _weightMin + i * _weightStep);
      },
      itemBuilder: (i) {
        final w = _weightMin + i * _weightStep;
        return formatWeight(w);
      },
    );
  }

  // ─── Shared wheel step layout ─────────────────

  Widget _buildWheelStep({
    required String title,
    required String subtitle,
    required String displayText,
    required String unit,
    required int itemCount,
    required FixedExtentScrollController controller,
    required void Function(int) onSelectedItemChanged,
    required String Function(int) itemBuilder,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bgColor = theme.scaffoldBackgroundColor;

    return Column(
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.instrumentSerif(
                  fontSize: 38,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.6,
                  height: 1.05,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 15,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),

        const Spacer(),

        // Big animated number
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 120),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.15),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: Text(
            displayText,
            key: ValueKey(displayText),
            style: GoogleFonts.instrumentSerif(
              fontSize: 88,
              color: AppColors.accent,
              height: 1.0,
              letterSpacing: -3,
            ),
          ),
        ),
        Text(
          unit,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: theme.textTheme.bodySmall?.color,
            letterSpacing: -0.3,
          ),
        ),

        const SizedBox(height: 16),

        // Drum-roll picker
        SizedBox(
          height: 200,
          child: Stack(
            children: [
              CupertinoPicker(
                scrollController: controller,
                itemExtent: 50,
                selectionOverlay: const SizedBox.shrink(),
                onSelectedItemChanged: onSelectedItemChanged,
                children: List.generate(
                  itemCount,
                  (i) => Center(
                    child: Text(
                      itemBuilder(i),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.onSurface
                            .withValues(alpha: 0.55),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),
              ),
              // Gradient fade top
              IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [
                        bgColor,
                        bgColor.withValues(alpha: 0),
                      ],
                    ),
                  ),
                ),
              ),
              // Gradient fade bottom
              IgnorePointer(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          bgColor,
                          bgColor.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Selection band
              IgnorePointer(
                child: Center(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: AppColors.accent.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                        bottom: BorderSide(
                          color: AppColors.accent.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                      color: AppColors.accent.withValues(alpha: isDark ? 0.08 : 0.04),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const Spacer(),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _ContinueButton(onPressed: _nextPage),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  // ════════════════════════════════════════════════
  // STEP 5: Nivel de activitate
  // ════════════════════════════════════════════════

  Widget _buildActivityStep() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    final activityLevels = <(ActivityLevel, IconData, String, String)>[
      (
        ActivityLevel.sedentar,
        CalorieCalculator.activityIcon(ActivityLevel.sedentar),
        l10n.activityLabel(ActivityLevel.sedentar),
        l10n.activityDesc(ActivityLevel.sedentar),
      ),
      (
        ActivityLevel.usorActiv,
        CalorieCalculator.activityIcon(ActivityLevel.usorActiv),
        l10n.activityLabel(ActivityLevel.usorActiv),
        l10n.activityDesc(ActivityLevel.usorActiv),
      ),
      (
        ActivityLevel.moderatActiv,
        CalorieCalculator.activityIcon(ActivityLevel.moderatActiv),
        l10n.activityLabel(ActivityLevel.moderatActiv),
        l10n.activityDesc(ActivityLevel.moderatActiv),
      ),
      (
        ActivityLevel.foarteActiv,
        CalorieCalculator.activityIcon(ActivityLevel.foarteActiv),
        l10n.activityLabel(ActivityLevel.foarteActiv),
        l10n.activityDesc(ActivityLevel.foarteActiv),
      ),
      (
        ActivityLevel.atlet,
        CalorieCalculator.activityIcon(ActivityLevel.atlet),
        l10n.activityLabel(ActivityLevel.atlet),
        l10n.activityDesc(ActivityLevel.atlet),
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            l10n.onboardingActivityTitle,
            style: GoogleFonts.instrumentSerif(
              fontSize: 38,
              color: theme.colorScheme.onSurface,
              letterSpacing: -0.6,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.onboardingActivityLevelLabel,
            style: TextStyle(
              fontSize: 15,
              color: theme.textTheme.bodySmall?.color,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 24),
          ...List.generate(activityLevels.length, (index) {
            final (level, icon, title, subtitle) = activityLevels[index];
            final isSelected = _activityLevel == level;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () {
                  Haptics.selection();
                  setState(() => _activityLevel = level);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.accent.withValues(alpha: 0.06)
                        : theme.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.accent
                          : theme.dividerColor,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        size: 24,
                        color: isSelected
                            ? AppColors.accent
                            : theme.colorScheme.onSurface
                                .withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? AppColors.accent
                                    : theme.colorScheme.onSurface,
                                letterSpacing: -0.3,
                              ),
                            ),
                            Text(
                              subtitle,
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.textTheme.bodySmall?.color,
                                letterSpacing: -0.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          CupertinoIcons.checkmark_circle_fill,
                          color: AppColors.accent,
                          size: 22,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          _ContinueButton(
            onPressed: _activityLevel != null ? _nextPage : null,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════
  // STEP 6: Planul tău e gata!
  // ════════════════════════════════════════════════

  Widget _buildResultsStep() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final calories = _calculatedCalories;
    final macros = _macroTargets;
    final proteinG = macros.proteinGrams(calories);
    final carbsG = macros.carbsGrams(calories);
    final fatG = macros.fatGrams(calories);
    final bmi = _calculatedBmi;
    final bmiCat = CalorieCalculator.bmiCategory(bmi);
    final bmiLabel = l10n.bmiCategoryLabel(bmiCat);

    final userId = ref.read(currentUserIdProvider);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          _resultsStaggerItem(
            index: 0,
            child: Text(
              l10n.onboardingPlanReady,
              textAlign: TextAlign.center,
              style: GoogleFonts.instrumentSerif(
                fontSize: 38,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.6,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 6),
          _resultsStaggerItem(
            index: 0,
            child: Text(
              l10n.onboardingPlanSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: theme.textTheme.bodySmall?.color,
                letterSpacing: -0.3,
              ),
            ),
          ),
          const SizedBox(height: 36),

          // ── Calorie target ──
          _resultsStaggerItem(
            index: 1,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.accent.withValues(alpha: 0.08),
                    AppColors.accentLight.withValues(alpha: 0.04),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.accent.withValues(alpha: 0.15),
                ),
              ),
              child: Column(
                children: [
                  TweenAnimationBuilder<int>(
                    tween: IntTween(begin: 0, end: calories),
                    duration: const Duration(milliseconds: 1800),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) {
                      return Text(
                        '$value',
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w700,
                          color: AppColors.accent,
                          letterSpacing: -4,
                          height: 1.0,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.onboardingKcalPerDay,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: theme.textTheme.bodySmall?.color,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // ── Macros breakdown ──
          _resultsStaggerItem(
            index: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.onboardingDailyMacros,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _MacroRow(
                    label: l10n.onboardingProtein,
                    grams: proteinG,
                    color: AppColors.protein,
                    delay: 0,
                  ),
                  const SizedBox(height: 12),
                  _MacroRow(
                    label: l10n.onboardingCarbs,
                    grams: carbsG,
                    color: AppColors.carbs,
                    delay: 1,
                  ),
                  const SizedBox(height: 12),
                  _MacroRow(
                    label: l10n.onboardingFat,
                    grams: fatG,
                    color: AppColors.fat,
                    delay: 2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // ── BMI + Longevity row ──
          _resultsStaggerItem(
            index: 3,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          CalorieCalculator.bmiIcon(bmi),
                          size: 28,
                          color: _bmiColor(bmi),
                        ),
                        const SizedBox(height: 8),
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: bmi),
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOut,
                          builder: (context, value, _) {
                            return Text(
                              value.toStringAsFixed(1),
                              style: GoogleFonts.instrumentSerif(
                                fontSize: 32,
                                color: _bmiColor(bmi),
                                letterSpacing: -0.5,
                                height: 1.0,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'BMI',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: theme.textTheme.bodySmall?.color,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          bmiLabel,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _bmiColor(bmi),
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.eco,
                          size: 28,
                          color: AppColors.healthGreen,
                        ),
                        const SizedBox(height: 8),
                        TweenAnimationBuilder<int>(
                          tween: IntTween(begin: 0, end: 50),
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOut,
                          builder: (context, value, _) {
                            return Text(
                              '$value',
                              style: GoogleFonts.instrumentSerif(
                                fontSize: 32,
                                color: AppColors.healthGreen,
                                letterSpacing: -0.5,
                                height: 1.0,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.onboardingLongevityScore,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: theme.textTheme.bodySmall?.color,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.onboardingStartingPoint,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.healthGreen,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Motivational message ──
          _resultsStaggerItem(
            index: 4,
            child: Text(
              l10n.onboardingMotivation,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontStyle: FontStyle.italic,
                color: AppColors.accent,
                letterSpacing: -0.2,
              ),
            ),
          ),
          const SizedBox(height: 28),

          // ── CTA button ──
          _resultsStaggerItem(
            index: 5,
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _finishOnboarding,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          minimumSize: const Size(double.infinity, 56),
                        ),
                        child: _isSaving
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                userId != null
                                    ? l10n.onboardingStartNow
                                    : (isRo
                                        ? 'Creează cont gratuit'
                                        : 'Create free account'),
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                      ),
                    ),
                  ),
                  if (userId == null) ...[
                    const SizedBox(height: 8),
                    Text(
                      isRo ? 'Durează 30 de secunde' : 'Takes 30 seconds',
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.textTheme.bodySmall?.color,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.planCitationsHeading,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                _citationLink(
                  context,
                  l10n.planCitationCalories,
                  'https://pubmed.ncbi.nlm.nih.gov/2305711/',
                  theme,
                ),
                _citationLink(
                  context,
                  l10n.planCitationMacros,
                  'https://www.ncbi.nlm.nih.gov/books/NBK56068/',
                  theme,
                ),
                _citationLink(
                  context,
                  l10n.planCitationBmi,
                  'https://www.who.int/europe/news-room/fact-sheets/item/a-healthy-lifestyle---who-recommendations',
                  theme,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.planCitationLongevityDisclaimer,
                  style: TextStyle(
                    fontSize: 10,
                    color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.4),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => context.push('/sources'),
                  child: Text(
                    l10n.planCitationViewAll,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.primary.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _citationLink(BuildContext context, String label, String url, ThemeData theme) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 3),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
            decoration: TextDecoration.underline,
            decorationColor: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }

  // ─── Animation helpers ───────────────────────────

  Widget _buildStaggeredField({required int index, required Widget child}) {
    final begin = (index * 0.12).clamp(0.0, 1.0);
    final end = (begin + 0.4).clamp(0.0, 1.0);
    final curved = CurvedAnimation(
      parent: _staggerController,
      curve: Interval(begin, end, curve: Curves.easeOut),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (context, _) {
        return Opacity(
          opacity: curved.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - curved.value)),
            child: child,
          ),
        );
      },
    );
  }

  Widget _staggeredItem({required int index, required Widget child}) {
    final begin = (index * 0.12).clamp(0.0, 1.0);
    final end = (begin + 0.35).clamp(0.0, 1.0);
    final curved = CurvedAnimation(
      parent: _staggerController,
      curve: Interval(begin, end, curve: Curves.easeOut),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (context, _) {
        return Opacity(
          opacity: curved.value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - curved.value)),
            child: child,
          ),
        );
      },
    );
  }

  Widget _resultsStaggerItem({required int index, required Widget child}) {
    final begin = (index * 0.12).clamp(0.0, 1.0);
    final end = (begin + 0.35).clamp(0.0, 1.0);
    final curved = CurvedAnimation(
      parent: _resultsStaggerController,
      curve: Interval(begin, end, curve: Curves.easeOut),
    );
    return AnimatedBuilder(
      animation: curved,
      builder: (context, _) {
        return Opacity(
          opacity: curved.value,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - curved.value)),
            child: child,
          ),
        );
      },
    );
  }

  Color _bmiColor(double bmi) {
    if (bmi < 18.5) return AppColors.healthYellow;
    if (bmi < 25.0) return AppColors.healthGreen;
    if (bmi < 30.0) return AppColors.healthOrange;
    return AppColors.destructive;
  }
}

// ════════════════════════════════════════════════════
// Reusable widgets
// ════════════════════════════════════════════════════

class _ContinueButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const _ContinueButton({this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isEnabled ? 1.0 : 0.45,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: isEnabled ? AppColors.accentGradient : null,
            color: isEnabled ? null : AppColors.accent.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(14),
            boxShadow: isEnabled
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              minimumSize: const Size(double.infinity, 54),
            ),
            child: Text(
              AppLocalizations.of(context).onboardingContinue,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MacroRow extends StatelessWidget {
  final String label;
  final int grams;
  final Color color;
  final int delay;

  const _MacroRow({
    required this.label,
    required this.grams,
    required this.color,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurface,
              letterSpacing: -0.2,
            ),
          ),
        ),
        TweenAnimationBuilder<int>(
          tween: IntTween(begin: 0, end: grams),
          duration: Duration(milliseconds: 1000 + (delay * 200)),
          curve: Curves.easeOut,
          builder: (context, value, _) {
            return Text(
              '${value}g',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: color,
                letterSpacing: -0.3,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _StaggeredPage extends StatelessWidget {
  final AnimationController controller;
  final Widget child;

  const _StaggeredPage({
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => child;
}
