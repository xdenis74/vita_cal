import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/core/utils/calorie_calculator.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/models/weight_log.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/providers/theme_provider.dart';
import 'package:vita_cal/services/revenue_cat_service.dart';

String _localizedGoalLabel(AppLocalizations l10n, Goal goal) {
  switch (goal) {
    case Goal.slabesc:
      return l10n.goalLoseWeight;
    case Goal.mentin:
      return l10n.goalMaintain;
    case Goal.masa:
      return l10n.goalMuscle;
    case Goal.remodelare:
      return l10n.goalRemodel;
    case Goal.longevitate:
      return l10n.goalLongevity;
    case Goal.performanta:
      return l10n.goalPerformance;
  }
}

String _localizedGoalDescription(AppLocalizations l10n, Goal goal) {
  switch (goal) {
    case Goal.slabesc:
      return l10n.goalDescSlabesc;
    case Goal.mentin:
      return l10n.goalDescMentin;
    case Goal.masa:
      return l10n.goalDescMasa;
    case Goal.remodelare:
      return l10n.goalDescRemodelare;
    case Goal.longevitate:
      return l10n.goalDescLongevitate;
    case Goal.performanta:
      return l10n.goalDescPerformanta;
  }
}

List<String> _localizedGoalTips(AppLocalizations l10n, Goal goal) {
  switch (goal) {
    case Goal.slabesc:
      return [l10n.goalTipSlabesc1, l10n.goalTipSlabesc2, l10n.goalTipSlabesc3];
    case Goal.mentin:
      return [l10n.goalTipMentin1, l10n.goalTipMentin2, l10n.goalTipMentin3];
    case Goal.masa:
      return [l10n.goalTipMasa1, l10n.goalTipMasa2, l10n.goalTipMasa3];
    case Goal.remodelare:
      return [
        l10n.goalTipRemodelare1,
        l10n.goalTipRemodelare2,
        l10n.goalTipRemodelare3,
      ];
    case Goal.longevitate:
      return [
        l10n.goalTipLongevitate1,
        l10n.goalTipLongevitate2,
        l10n.goalTipLongevitate3,
      ];
    case Goal.performanta:
      return [
        l10n.goalTipPerformanta1,
        l10n.goalTipPerformanta2,
        l10n.goalTipPerformanta3,
      ];
  }
}

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final activeDaysAsync = ref.watch(activeDaysProvider);
    final totalMealsAsync = ref.watch(totalMealsLoggedProvider);
    final averageCaloriesAsync = ref.watch(averageCaloriesProvider);
    final weightLogsAsync = ref.watch(weightLogsProvider);
    final todayCalories = ref.watch(todayCaloriesProvider);

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // 1. Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: profileAsync.when(
                data: (profile) => _HeaderSection(profile: profile),
                loading: () => const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CupertinoActivityIndicator(radius: 14),
                  ),
                ),
                error: (_, _) => const SizedBox(height: 60),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // 1.5 BMI Card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: profileAsync.when(
                data: (profile) => profile != null
                    ? _BmiSection(
                        weight: profile.weight,
                        height: profile.height,
                      )
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // 1.6 Longevity Age Card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: profileAsync.when(
                data: (profile) => profile != null
                    ? _LongevityAgeCard(profile: profile)
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          // 1.7 Social Stats
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: profileAsync.when(
                data: (profile) => profile != null
                    ? _SocialSection(profile: profile)
                    : const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // 2. Stats Cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _StatsGrid(
                profileAsync: profileAsync,
                activeDaysAsync: activeDaysAsync,
                totalMealsAsync: totalMealsAsync,
                averageCaloriesAsync: averageCaloriesAsync,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // 3. Achievement Badges
          SliverToBoxAdapter(
            child: _AchievementBadgesSection(
              profileAsync: profileAsync,
              totalMealsAsync: totalMealsAsync,
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // 4. Weight Chart
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _WeightChartSection(
                weightLogsAsync: weightLogsAsync,
                ref: ref,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // 5. Calorie Chart
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _CalorieChartSection(todayCalories: todayCalories),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // 6. Settings
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _SettingsSection(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 1.7 Social Section
// ═══════════════════════════════════════════════

class _SocialSection extends StatelessWidget {
  final Profile profile;
  const _SocialSection({required this.profile});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _SocialStat(
                  value: '${profile.followersCount}',
                  label: l10n.socialFollowers,
                  onTap: () => context.push('/followers/${profile.id}'),
                ),
              ),
              Container(
                width: 1,
                height: 36,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.08),
              ),
              Expanded(
                child: _SocialStat(
                  value: '${profile.followingCount}',
                  label: l10n.socialFollowing,
                  onTap: () => context.push('/following/${profile.id}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton.icon(
              onPressed: () {
                Haptics.light();
                context.push('/search-users');
              },
              icon: const Icon(CupertinoIcons.search, size: 16),
              label: Text(
                l10n.socialSearchUsers,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accent,
                side: const BorderSide(color: AppColors.accent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialStat extends StatelessWidget {
  final String value;
  final String label;
  final VoidCallback onTap;

  const _SocialStat({
    required this.value,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Haptics.light();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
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
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 1. Header
// ═══════════════════════════════════════════════

// Provider for local avatar path
final _avatarPathProvider = StateProvider<String?>((ref) => null);

class _HeaderSection extends ConsumerStatefulWidget {
  final dynamic profile;

  const _HeaderSection({required this.profile});

  @override
  ConsumerState<_HeaderSection> createState() => _HeaderSectionState();
}

class _HeaderSectionState extends ConsumerState<_HeaderSection> {
  @override
  void initState() {
    super.initState();
    _loadAvatar();
  }

  Future<void> _loadAvatar() async {
    final prefs = await SharedPreferences.getInstance();
    final localPath = prefs.getString('avatar_path');
    if (localPath != null && File(localPath).existsSync()) {
      if (mounted) ref.read(_avatarPathProvider.notifier).state = localPath;
      return;
    }
    // No local avatar — try downloading from Supabase
    final p = widget.profile as Profile?;
    if (p?.avatarUrl != null && p!.avatarUrl!.isNotEmpty) {
      try {
        final response = await HttpClient().getUrl(Uri.parse(p.avatarUrl!));
        final httpResponse = await response.close();
        final dir = await getApplicationDocumentsDirectory();
        final savedPath = '${dir.path}/avatar.jpg';
        final file = File(savedPath);
        final bytes = <int>[];
        await for (final chunk in httpResponse) {
          bytes.addAll(chunk);
        }
        await file.writeAsBytes(bytes);
        await prefs.setString('avatar_path', savedPath);
        if (mounted) ref.read(_avatarPathProvider.notifier).state = savedPath;
      } catch (e) {
        if (kDebugMode) debugPrint('Avatar save error: $e');
      }
    }
  }

  Future<void> _pickAvatar() async {
    Haptics.light();
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (image == null) return;

    try {
      // Save locally
      final dir = await getApplicationDocumentsDirectory();
      final savedPath = '${dir.path}/avatar.jpg';
      // Evict old cached image before overwriting
      final oldFile = File(savedPath);
      if (oldFile.existsSync()) {
        imageCache.evict(FileImage(oldFile));
      }
      await File(image.path).copy(savedPath);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('avatar_path', savedPath);
      // Force rebuild by toggling state (same path won't trigger rebuild)
      ref.read(_avatarPathProvider.notifier).state = null;
      ref.read(_avatarPathProvider.notifier).state = savedPath;

      // Upload to Supabase Storage for cross-device sync
      final supabase = Supabase.instance.client;
      final userId = supabase.auth.currentUser?.id;
      if (userId != null) {
        final bytes = await File(savedPath).readAsBytes();
        final storagePath = '$userId/avatar.jpg';
        await supabase.storage
            .from('avatars')
            .uploadBinary(
              storagePath,
              bytes,
              fileOptions: FileOptions(upsert: true, contentType: 'image/jpeg'),
            );
        final publicUrl = supabase.storage
            .from('avatars')
            .getPublicUrl(storagePath);
        // Save URL to profile
        final p = widget.profile as Profile;
        final updated = p.copyWith(avatarUrl: publicUrl);
        await ref.read(profileProvider.notifier).updateProfile(updated);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  void _showEditNameDialog() {
    final p = widget.profile as Profile;
    final controller = TextEditingController(text: p.name);
    final l10n = AppLocalizations.of(context);
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(l10n.profileChangeName),
        content: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: CupertinoTextField(
            controller: controller,
            placeholder: l10n.profileYourName,
            autofocus: true,
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.commonCancel),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                final updated = p.copyWith(name: name);
                await ref.read(profileProvider.notifier).updateProfile(updated);
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: Text(l10n.commonSave),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final theme = Theme.of(context);
    if (profile == null) return const SizedBox.shrink();

    final goalLabel = _localizedGoalLabel(
      AppLocalizations.of(context),
      profile.goal,
    );
    final goalIcon = CalorieCalculator.goalIcon(profile.goal);
    final avatarPath = ref.watch(_avatarPathProvider);
    final hasLocalAvatar = avatarPath != null && File(avatarPath).existsSync();
    final remoteUrl = profile.avatarUrl;
    final hasRemoteAvatar =
        !hasLocalAvatar && remoteUrl != null && remoteUrl.isNotEmpty;
    ImageProvider? avatarImage;
    if (hasLocalAvatar) {
      avatarImage = FileImage(File(avatarPath));
    } else if (hasRemoteAvatar) {
      avatarImage = NetworkImage(remoteUrl);
    }

    return Center(
      child: Column(
        children: [
          GestureDetector(
            onTap: _pickAvatar,
            child: Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: avatarImage == null
                        ? AppColors.accentGradient
                        : null,
                    shape: BoxShape.circle,
                    image: avatarImage != null
                        ? DecorationImage(image: avatarImage, fit: BoxFit.cover)
                        : null,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: avatarImage == null
                      ? Center(
                          child: Text(
                            profile.name.isNotEmpty
                                ? profile.name[0].toUpperCase()
                                : 'V',
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        )
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: AppColors.accentDark,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.scaffoldBackgroundColor,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      CupertinoIcons.camera_fill,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: _showEditNameDialog,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  profile.name,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.8,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  CupertinoIcons.pencil,
                  size: 18,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(goalIcon, size: 16, color: theme.textTheme.bodySmall?.color),
              const SizedBox(width: 4),
              Text(
                goalLabel,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 1.5 BMI Section
// ═══════════════════════════════════════════════

class _BmiSection extends StatelessWidget {
  final double weight;
  final double height;

  const _BmiSection({required this.weight, required this.height});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final bmi = CalorieCalculator.bmi(weight: weight, height: height);
    if (bmi <= 0) return const SizedBox.shrink();

    final category = CalorieCalculator.bmiCategory(bmi);
    final bmiIconData = CalorieCalculator.bmiIcon(bmi);
    final categoryLabel = l10n.bmiCategoryLabel(category);

    // Position on the bar: BMI range 15-40 mapped to 0-1
    final barPosition = ((bmi - 15) / 25).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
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
                l10n.profileBmi,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.2,
                ),
              ),
              const Spacer(),
              Text(
                l10n.profileBmiSubtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.textTheme.bodySmall?.color,
                  letterSpacing: -0.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: bmi),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => Text(
                  value.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -1.5,
                    height: 1.0,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(bmiIconData, size: 18, color: _bmiColor(category)),
                    const SizedBox(width: 4),
                    Text(
                      categoryLabel,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _bmiColor(category),
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Gradient bar
          LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF64B5F6), // underweight - blue
                          Color(0xFF4CAF50), // normal - green
                          Color(0xFFFFC107), // overweight - yellow
                          Color(0xFFFF7043), // obese - orange
                        ],
                        stops: [0.0, 0.35, 0.6, 1.0],
                      ),
                    ),
                  ),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: barPosition),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => Positioned(
                      left: (constraints.maxWidth * value) - 6,
                      top: -4,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _bmiColor(category),
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: _bmiColor(category).withValues(alpha: 0.3),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          // Labels under bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '18.5',
                style: TextStyle(
                  fontSize: 10,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
              Text(
                '25',
                style: TextStyle(
                  fontSize: 10,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
              Text(
                '30',
                style: TextStyle(
                  fontSize: 10,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _bmiColor(String category) {
    switch (category) {
      case 'underweight':
        return const Color(0xFF64B5F6);
      case 'normal':
        return const Color(0xFF4CAF50);
      case 'overweight':
        return const Color(0xFFFFC107);
      case 'obese':
        return const Color(0xFFFF7043);
      default:
        return AppColors.accent;
    }
  }
}

// ═══════════════════════════════════════════════
// 1.6 Longevity Age Card
// ═══════════════════════════════════════════════

class _LongevityAgeCard extends StatelessWidget {
  final dynamic profile;

  const _LongevityAgeCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    String motivation;
    if (profile.longevityScore >= 70) {
      motivation = l10n.homeLongevityMotivationHigh;
    } else if (profile.longevityScore >= 40) {
      motivation = l10n.homeLongevityMotivationMedium;
    } else {
      motivation = l10n.homeLongevityMotivationLow;
    }

    return GestureDetector(
      onTap: () => context.go('/wellness'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppColors.accentGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.biotech, size: 16, color: Colors.white70),
                const SizedBox(width: 6),
                Text(
                  l10n.homeLongevityScore,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${profile.longevityScore}/100',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${l10n.homeLongevityScore}: ${profile.longevityScore}/100',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              motivation,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withValues(alpha: 0.7),
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 2. Stats Cards
// ═══════════════════════════════════════════════

class _StatsGrid extends StatelessWidget {
  final AsyncValue profileAsync;
  final AsyncValue<int> activeDaysAsync;
  final AsyncValue<int> totalMealsAsync;
  final AsyncValue<double> averageCaloriesAsync;

  const _StatsGrid({
    required this.profileAsync,
    required this.activeDaysAsync,
    required this.totalMealsAsync,
    required this.averageCaloriesAsync,
  });

  @override
  Widget build(BuildContext context) {
    final streakValue = profileAsync.when<String>(
      data: (p) => p != null ? '${p.currentStreak}' : '0',
      loading: () => '...',
      error: (_, _) => '0',
    );
    final activeDaysValue = activeDaysAsync.when<String>(
      data: (d) => '$d',
      loading: () => '...',
      error: (_, _) => '0',
    );
    final totalMealsValue = totalMealsAsync.when<String>(
      data: (m) => '$m',
      loading: () => '...',
      error: (_, _) => '0',
    );
    final avgCaloriesValue = averageCaloriesAsync.when<String>(
      data: (a) => '${a.toInt()}',
      loading: () => '...',
      error: (_, _) => '0',
    );

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department,
                value: streakValue,
                label: AppLocalizations.of(context).wellnessScoreStreak,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.calendar_today,
                value: activeDaysValue,
                label: AppLocalizations.of(context).profileActiveDays,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.restaurant,
                value: totalMealsValue,
                label: AppLocalizations.of(context).profileMealsLogged,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.bolt,
                value: avgCaloriesValue,
                label: AppLocalizations.of(context).profileAverageCalories,
                unit: 'kcal',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final String? unit;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    this.unit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: AppColors.accent),
          const SizedBox(height: 8),
          Text(
            unit != null ? '$value $unit' : value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: theme.colorScheme.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: theme.textTheme.bodySmall?.color,
              letterSpacing: -0.1,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 3. Achievement Badges
// ═══════════════════════════════════════════════

class _AchievementBadgesSection extends ConsumerWidget {
  final AsyncValue profileAsync;
  final AsyncValue<int> totalMealsAsync;

  const _AchievementBadgesSection({
    required this.profileAsync,
    required this.totalMealsAsync,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final streak = profileAsync.when<int>(
      data: (p) => p?.currentStreak ?? 0,
      loading: () => 0,
      error: (_, _) => 0,
    );
    final totalMeals = totalMealsAsync.when<int>(
      data: (m) => m,
      loading: () => 0,
      error: (_, _) => 0,
    );

    final bmiValue = profileAsync.when<double>(
      data: (p) => p != null
          ? CalorieCalculator.bmi(weight: p.weight, height: p.height)
          : 0,
      loading: () => 0,
      error: (_, _) => 0,
    );
    final hasHealthyBmi = bmiValue >= 18.5 && bmiValue < 25.0;

    // Read Supabase-backed unlocked achievements
    final unlockedSet =
        ref.watch(unlockedAchievementsProvider).valueOrNull ?? {};

    final l10n = AppLocalizations.of(context);
    final badges = <_Badge>[
      _Badge(
        icon: Icons.eco,
        label: l10n.achievementFirstMeal,
        unlocked: totalMeals >= 1 || unlockedSet.contains('first_meal'),
      ),
      _Badge(
        icon: Icons.local_fire_department,
        label: l10n.achievementStreak7,
        unlocked: streak >= 7 || unlockedSet.contains('streak_7'),
      ),
      _Badge(
        icon: Icons.fitness_center,
        label: l10n.achievementStreak30,
        unlocked: streak >= 30 || unlockedSet.contains('streak_30'),
      ),
      _Badge(
        icon: Icons.psychology,
        label: l10n.achievementMeals100,
        unlocked: totalMeals >= 100 || unlockedSet.contains('meals_100'),
      ),
      _Badge(
        icon: Icons.restaurant_menu,
        label: l10n.achievementFirstRecipe,
        unlocked: unlockedSet.contains('first_recipe'),
      ),
      _Badge(
        icon: Icons.people,
        label: l10n.achievementFirstFollow,
        unlocked: unlockedSet.contains('first_follow'),
      ),
      _Badge(
        icon: Icons.favorite,
        label: l10n.achievementWellnessComplete,
        unlocked: unlockedSet.contains('wellness_complete'),
      ),
      _Badge(
        icon: Icons.track_changes,
        label: l10n.achievementWeightGoal,
        unlocked: unlockedSet.contains('weight_goal'),
      ),
      _Badge(icon: Icons.monitor_heart, label: 'BMI', unlocked: hasHealthyBmi),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            l10n.profileAchievements,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: badges.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => _BadgeCard(badge: badges[index]),
          ),
        ),
      ],
    );
  }
}

class _Badge {
  final IconData icon;
  final String label;
  final bool unlocked;

  const _Badge({
    required this.icon,
    required this.label,
    required this.unlocked,
  });
}

class _BadgeCard extends StatelessWidget {
  final _Badge badge;

  const _BadgeCard({required this.badge});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Opacity(
      opacity: badge.unlocked ? 1.0 : 0.3,
      child: Container(
        width: 90,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(20),
          border: badge.unlocked
              ? Border.all(
                  color: AppColors.accent.withValues(alpha: 0.4),
                  width: 1.5,
                )
              : null,
          boxShadow: badge.unlocked
              ? [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.15),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(badge.icon, size: 28, color: AppColors.accent),
            const SizedBox(height: 6),
            Flexible(
              child: Text(
                badge.label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurface,
                  letterSpacing: -0.1,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 4. Weight Chart
// ═══════════════════════════════════════════════

class _WeightChartSection extends StatelessWidget {
  final AsyncValue<List<WeightLog>> weightLogsAsync;
  final WidgetRef ref;

  const _WeightChartSection({required this.weightLogsAsync, required this.ref});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).profileYourWeight,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),
        weightLogsAsync.when(
          data: (logs) {
            if (logs.isEmpty) return _WeightEmptyState(ref: ref);
            final displayLogs = logs.length > 7
                ? logs.sublist(logs.length - 7)
                : logs;
            return Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightCard,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 16,
                              offset: const Offset(0, 2),
                            ),
                          ],
                  ),
                  child: SizedBox(
                    height: 200,
                    child: _WeightLineChart(logs: displayLogs),
                  ),
                ),
                const SizedBox(height: 12),
                _AddWeightButton(ref: ref),
              ],
            );
          },
          loading: () => const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CupertinoActivityIndicator(radius: 14),
            ),
          ),
          error: (_, _) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _WeightEmptyState extends StatelessWidget {
  final WidgetRef ref;

  const _WeightEmptyState({required this.ref});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        children: [
          const Icon(
            CupertinoIcons.chart_bar,
            size: 40,
            color: AppColors.accent,
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).profileNoRecordYet,
            style: TextStyle(
              fontSize: 14,
              color: theme.textTheme.bodySmall?.color,
            ),
          ),
          const SizedBox(height: 16),
          _AddWeightButton(ref: ref),
        ],
      ),
    );
  }
}

class _AddWeightButton extends StatelessWidget {
  final WidgetRef ref;

  const _AddWeightButton({required this.ref});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {
          Haptics.light();
          _showAddWeightDialog(context, ref);
        },
        icon: const Icon(CupertinoIcons.add, size: 18),
        label: Text(AppLocalizations.of(context).profileAddWeight),
      ),
    );
  }
}

void _showAddWeightDialog(BuildContext context, WidgetRef ref) {
  final controller = TextEditingController();
  final l10n = AppLocalizations.of(context);

  showCupertinoDialog(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      title: Text(l10n.profileAddWeight),
      content: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: CupertinoTextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          placeholder: l10n.profileWeightKgPlaceholder,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 17),
          autofocus: true,
        ),
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(ctx),
          child: Text(l10n.commonCancel),
        ),
        CupertinoDialogAction(
          onPressed: () async {
            // Support comma as decimal separator (Romanian locale)
            final input = controller.text.trim().replaceAll(',', '.');
            final weight = double.tryParse(input);
            if (weight == null || weight <= 0 || weight > 500) return;
            final userId = ref.read(currentUserIdProvider);
            if (userId == null) return;

            try {
              await ref
                  .read(weightRepositoryProvider)
                  .addWeightLog(userId, weight);
              ref.invalidate(weightLogsProvider);

              // Update profile weight and recalculate calorie/macro targets
              final profile = ref.read(profileProvider).valueOrNull;
              if (profile != null) {
                final newCalories = CalorieCalculator.dailyCalories(
                  weight: weight,
                  height: profile.height,
                  age: profile.age,
                  sex: profile.sex,
                  activityLevel: profile.activityLevel,
                  goal: profile.goal,
                );
                final newMacros = CalorieCalculator.macroTargets(profile.goal);
                final updated = profile.copyWith(
                  weight: weight,
                  dailyCalorieTarget: newCalories,
                  proteinTarget: newMacros.proteinGrams(newCalories),
                  carbsTarget: newMacros.carbsGrams(newCalories),
                  fatTarget: newMacros.fatGrams(newCalories),
                );
                await ref.read(profileProvider.notifier).updateProfile(updated);
              }

              if (ctx.mounted) Navigator.pop(ctx);
            } catch (e) {
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.weightErrorSave),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            }
          },
          child: Text(l10n.profileSave),
        ),
      ],
    ),
  );
}

class _WeightLineChart extends StatelessWidget {
  final List<WeightLog> logs;

  const _WeightLineChart({required this.logs});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('d/M');

    final spots = logs.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.weight);
    }).toList();

    final weights = logs.map((l) => l.weight).toList();
    final minW = weights.reduce((a, b) => a < b ? a : b);
    final maxW = weights.reduce((a, b) => a > b ? a : b);
    final range = maxW - minW;
    final padding = range < 1 ? 2.0 : range * 0.2;

    return LineChart(
      LineChartData(
        minY: minW - padding,
        maxY: maxW + padding,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: range < 1 ? 1 : (range / 4).ceilToDouble(),
          getDrawingHorizontalLine: (value) => FlLine(
            color: theme.dividerColor.withValues(alpha: 0.3),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) => Text(
                '${value.toInt()}',
                style: TextStyle(
                  fontSize: 11,
                  color: theme.textTheme.bodySmall?.color,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= logs.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    dateFormat.format(logs[index].loggedAt),
                    style: TextStyle(
                      fontSize: 10,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: AppColors.accent,
            barWidth: 2.5,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: 4,
                color: AppColors.accent,
                strokeWidth: 2,
                strokeColor: Colors.white,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.accent.withValues(alpha: 0.08),
            ),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                return LineTooltipItem(
                  '${spot.y.toStringAsFixed(1)} kg',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// 5. Calorie Chart
// ═══════════════════════════════════════════════

class _CalorieChartSection extends StatelessWidget {
  final int todayCalories;

  const _CalorieChartSection({required this.todayCalories});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).languageCode;
    final dateFormat = DateFormat('E', locale);
    final now = DateTime.now();

    final barGroups = List.generate(7, (i) {
      final isToday = i == 6;
      final value = isToday ? todayCalories.toDouble() : 0.0;
      return BarChartGroupData(
        x: i,
        barRods: [
          BarChartRodData(
            toY: value,
            color: isToday
                ? AppColors.accent
                : AppColors.accent.withValues(alpha: 0.15),
            width: 20,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
        ],
      );
    });

    final dayLabels = List.generate(7, (i) {
      final day = now.subtract(Duration(days: 6 - i));
      final formatted = dateFormat.format(day);
      return formatted.length >= 2
          ? formatted.substring(0, 2).toUpperCase()
          : formatted.toUpperCase();
    });

    final maxY = todayCalories > 0 ? (todayCalories * 1.3) : 2500.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).profileWeeklyCalories,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: maxY,
                barGroups: barGroups,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxY / 4,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: theme.dividerColor.withValues(alpha: 0.3),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}',
                        style: TextStyle(
                          fontSize: 10,
                          color: theme.textTheme.bodySmall?.color,
                        ),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= dayLabels.length) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            dayLabels[index],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: theme.textTheme.bodySmall?.color,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '${rod.toY.toInt()} kcal',
                        const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════
// 6. Settings
// ═══════════════════════════════════════════════

class _SettingsSection extends ConsumerWidget {
  void _showEditGoalSheet(
    BuildContext context,
    WidgetRef ref,
    Profile profile,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return _GoalSelectionSheet(profile: profile);
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final profile = ref.watch(profileProvider).valueOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).profileSettings,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Column(
            children: [
              _SettingsTile(
                icon: CupertinoIcons.flag_fill,
                label: AppLocalizations.of(context).profileGoalLabel,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (profile != null)
                      Text(
                        _localizedGoalLabel(
                          AppLocalizations.of(context),
                          profile.goal,
                        ),
                        style: TextStyle(
                          fontSize: 14,
                          color: theme.textTheme.bodySmall?.color,
                        ),
                      ),
                    const SizedBox(width: 6),
                    Icon(
                      CupertinoIcons.chevron_right,
                      size: 16,
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ],
                ),
                onTap: profile != null
                    ? () => _showEditGoalSheet(context, ref, profile)
                    : null,
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.moon_fill,
                label: AppLocalizations.of(context).profileDarkMode,
                trailing: CupertinoSlidingSegmentedControl<ThemeMode>(
                  groupValue:
                      ref.watch(themeModeProvider).valueOrNull ??
                      ThemeMode.system,
                  thumbColor: AppColors.accent,
                  children: {
                    ThemeMode.system: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        'Auto',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              (ref.watch(themeModeProvider).valueOrNull ??
                                      ThemeMode.system) ==
                                  ThemeMode.system
                              ? Colors.white
                              : theme.textTheme.bodySmall?.color,
                        ),
                      ),
                    ),
                    ThemeMode.light: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        CupertinoIcons.sun_max_fill,
                        size: 16,
                        color:
                            (ref.watch(themeModeProvider).valueOrNull ??
                                    ThemeMode.system) ==
                                ThemeMode.light
                            ? Colors.white
                            : theme.textTheme.bodySmall?.color,
                      ),
                    ),
                    ThemeMode.dark: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        CupertinoIcons.moon_fill,
                        size: 16,
                        color:
                            (ref.watch(themeModeProvider).valueOrNull ??
                                    ThemeMode.system) ==
                                ThemeMode.dark
                            ? Colors.white
                            : theme.textTheme.bodySmall?.color,
                      ),
                    ),
                  },
                  onValueChanged: (mode) {
                    if (mode != null) {
                      Haptics.selection();
                      ref.read(themeModeProvider.notifier).setThemeMode(mode);
                    }
                  },
                ),
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.bell_fill,
                label: AppLocalizations.of(context).profileNotifications,
                trailing: Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: theme.textTheme.bodySmall?.color,
                ),
                onTap: () => context.push('/notification-settings'),
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.arrow_right_arrow_left,
                label: AppLocalizations.of(context).profileUnits,
                trailing: Text(
                  'Metric',
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.textTheme.bodySmall?.color,
                  ),
                ),
                showDivider: true,
              ),
              _SettingsTile(
                icon: Icons.language,
                label: AppLocalizations.of(context).profileLanguage,
                trailing: Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: theme.textTheme.bodySmall?.color,
                ),
                onTap: () => context.push('/language-settings'),
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.doc_text,
                label: AppLocalizations.of(context).profilePrivacyPolicy,
                trailing: Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: theme.textTheme.bodySmall?.color,
                ),
                onTap: () => context.push('/privacy-policy'),
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.creditcard_fill,
                label: Localizations.localeOf(context).languageCode == 'ro'
                    ? 'Gestionează Abonamentul'
                    : 'Manage Subscription',
                trailing: Icon(
                  CupertinoIcons.chevron_right,
                  size: 16,
                  color: theme.textTheme.bodySmall?.color,
                ),
                onTap: () async {
                  Haptics.light();
                  await RevenueCatService.presentCustomerCenter();
                },
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.square_arrow_right,
                iconColor: AppColors.destructive,
                label: AppLocalizations.of(context).profileSignOut,
                labelColor: AppColors.destructive,
                onTap: () async {
                  Haptics.medium();
                  await ref.read(authRepositoryProvider).signOut();
                  if (context.mounted) context.go('/auth');
                },
                showDivider: true,
              ),
              _SettingsTile(
                icon: CupertinoIcons.trash,
                iconColor: AppColors.destructive,
                label: AppLocalizations.of(context).profileDeleteAccount,
                labelColor: AppColors.destructive,
                onTap: () => _showDeleteAccountDialog(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void _showDeleteAccountDialog(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context);
  showCupertinoDialog(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      title: Text(l10n.profileDeleteAccountTitle),
      content: Text(l10n.profileDeleteAccountConfirm),
      actions: [
        CupertinoDialogAction(
          child: Text(l10n.commonCancel),
          onPressed: () => Navigator.of(ctx).pop(),
        ),
        CupertinoDialogAction(
          isDestructiveAction: true,
          child: Text(l10n.profileDeleteAccountAction),
          onPressed: () async {
            Navigator.of(ctx).pop();
            try {
              await ref.read(authRepositoryProvider).deleteAccount();
              if (context.mounted) context.go('/auth');
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }
            }
          },
        ),
      ],
    ),
  );
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final String label;
  final Color? labelColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showDivider;

  const _SettingsTile({
    required this.icon,
    this.iconColor,
    required this.label,
    this.labelColor,
    this.trailing,
    this.onTap,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        ListTile(
          leading: Icon(icon, size: 22, color: iconColor ?? AppColors.accent),
          title: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: labelColor ?? theme.colorScheme.onSurface,
              letterSpacing: -0.3,
            ),
          ),
          trailing: trailing,
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 2,
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 56),
            child: Divider(
              height: 1,
              color: theme.dividerColor.withValues(alpha: 0.5),
            ),
          ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════
// Goal Selection Bottom Sheet (2-step flow)
// ═══════════════════════════════════════════════

class _GoalSelectionSheet extends ConsumerStatefulWidget {
  final Profile profile;
  const _GoalSelectionSheet({required this.profile});

  @override
  ConsumerState<_GoalSelectionSheet> createState() =>
      _GoalSelectionSheetState();
}

class _GoalSelectionSheetState extends ConsumerState<_GoalSelectionSheet> {
  Goal? _selectedGoal;
  bool _showConfirmation = false;
  double? _targetWeight;
  final _targetWeightController = TextEditingController();

  @override
  void dispose() {
    _targetWeightController.dispose();
    super.dispose();
  }

  /// Estimate months to reach target weight based on weekly deficit/surplus
  String _estimateTime(
    AppLocalizations l10n,
    Goal goal,
    double currentWeight,
    double targetWeight,
  ) {
    final diff = (targetWeight - currentWeight).abs();
    if (diff < 0.5) return l10n.profileAlreadyThere;

    double kgPerWeek;
    switch (goal) {
      case Goal.slabesc:
        kgPerWeek = 0.5; // ~500 kcal deficit = ~0.5 kg/week
      case Goal.masa:
        kgPerWeek = 0.25; // muscle gain is slower
      case Goal.performanta:
        kgPerWeek = 0.3;
      case Goal.remodelare:
        kgPerWeek = 0.2; // body recomp is slowest
      default:
        return '';
    }

    final weeks = diff / kgPerWeek;
    final months = (weeks / 4.3).ceil();
    if (months <= 1) return l10n.profileEstimateMonth;
    return l10n.profileEstimateMonths(months);
  }

  bool get _goalNeedsTargetWeight =>
      _selectedGoal == Goal.slabesc ||
      _selectedGoal == Goal.masa ||
      _selectedGoal == Goal.performanta ||
      _selectedGoal == Goal.remodelare;

  @override
  void initState() {
    super.initState();
    _selectedGoal = widget.profile.goal;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? Colors.white : Colors.black;
    final subtextColor = isDark ? Colors.white60 : Colors.black54;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: _showConfirmation
                ? _buildConfirmation(isDark, textColor, subtextColor)
                : _buildGoalList(isDark, textColor, subtextColor),
          ),
        ),
      ),
    );
  }

  Widget _buildGoalList(bool isDark, Color textColor, Color subtextColor) {
    final l10n = AppLocalizations.of(context);
    return Column(
      key: const ValueKey('list'),
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l10n.profileGoalQuestion,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: textColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.profilePlanRecalculate,
          style: TextStyle(fontSize: 14, color: subtextColor),
        ),
        const SizedBox(height: 20),
        ...Goal.values.map((goal) {
          final isSelected = _selectedGoal == goal;
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                Haptics.selection();
                setState(() {
                  _selectedGoal = goal;
                  _showConfirmation = true;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.accent.withValues(alpha: 0.15)
                            : (isDark
                                  ? Colors.white.withValues(alpha: 0.06)
                                  : Colors.black.withValues(alpha: 0.04)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        CalorieCalculator.goalIcon(goal),
                        size: 22,
                        color: isSelected
                            ? AppColors.accent
                            : (isDark ? Colors.white54 : Colors.black45),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _localizedGoalLabel(l10n, goal),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_localizedGoalDescription(l10n, goal).split('.').first}.',
                            style: TextStyle(fontSize: 13, color: subtextColor),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Icon(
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
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildConfirmation(bool isDark, Color textColor, Color subtextColor) {
    final l10n = AppLocalizations.of(context);
    final goal = _selectedGoal!;
    final calories = CalorieCalculator.dailyCalories(
      weight: widget.profile.weight,
      height: widget.profile.height,
      age: widget.profile.age,
      sex: widget.profile.sex,
      activityLevel: widget.profile.activityLevel,
      goal: goal,
    );
    final macros = CalorieCalculator.macroTargets(goal);
    final tips = _localizedGoalTips(l10n, goal);
    final needsTarget = _goalNeedsTargetWeight;
    final estimate = (_targetWeight != null && needsTarget)
        ? _estimateTime(l10n, goal, widget.profile.weight, _targetWeight!)
        : null;

    return Column(
      key: const ValueKey('confirm'),
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.grey.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: IconButton(
              onPressed: () => setState(() => _showConfirmation = false),
              icon: Icon(CupertinoIcons.back, size: 22, color: textColor),
            ),
          ),
        ),
        Icon(
          CalorieCalculator.goalIcon(goal),
          size: 40,
          color: AppColors.accent,
        ),
        const SizedBox(height: 10),
        Text(
          _localizedGoalLabel(l10n, goal),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            color: textColor,
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            _localizedGoalDescription(l10n, goal),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: subtextColor, height: 1.4),
          ),
        ),
        // Target weight input for relevant goals
        if (needsTarget) ...[
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.black.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    l10n.profileCurrentWeight(
                      widget.profile.weight.toStringAsFixed(1),
                    ),
                    style: TextStyle(fontSize: 14, color: subtextColor),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: CupertinoTextField(
                          controller: _targetWeightController,
                          placeholder: l10n.profileTargetWeight,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.08)
                                : Colors.black.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          style: TextStyle(fontSize: 16, color: textColor),
                          onChanged: (val) {
                            setState(() {
                              _targetWeight = double.tryParse(val);
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  if (estimate != null && estimate.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.calendar,
                            size: 16,
                            color: AppColors.accent,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l10n.profileEstimateLabel(estimate),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.black.withValues(alpha: 0.03),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  l10n.profileNewPlan,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: subtextColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$calories',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent,
                    letterSpacing: -1,
                  ),
                ),
                Text(
                  l10n.profileKcalPerDay,
                  style: TextStyle(fontSize: 14, color: subtextColor),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _MacroChip(
                      'P',
                      '${macros.proteinGrams(calories)}g',
                      AppColors.accent,
                    ),
                    _MacroChip(
                      'C',
                      '${macros.carbsGrams(calories)}g',
                      AppColors.carbs,
                    ),
                    _MacroChip(
                      'G',
                      '${macros.fatGrams(calories)}g',
                      AppColors.fat,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.profileTips,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              ...tips.map(
                (tip) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.checkmark_seal_fill,
                        size: 16,
                        color: AppColors.accent,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          tip,
                          style: TextStyle(fontSize: 14, color: subtextColor),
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () async {
                Haptics.medium();
                final updated = widget.profile.copyWith(
                  goal: goal,
                  dailyCalorieTarget: calories,
                  proteinTarget: macros.proteinGrams(calories),
                  carbsTarget: macros.carbsGrams(calories),
                  fatTarget: macros.fatGrams(calories),
                );
                await ref.read(profileProvider.notifier).updateProfile(updated);
                if (mounted) Navigator.pop(context);
              },
              child: Text(l10n.profileConfirmGoal),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _MacroChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MacroChip(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
