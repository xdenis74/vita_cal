import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/haptics.dart';
import '../l10n/app_localizations.dart';
import '../providers/providers.dart';
import '../providers/subscription_provider.dart';
import 'achievement_popup.dart';
import 'add_food_sheet.dart';
import 'offline_banner.dart';

class ShellScreen extends ConsumerWidget {
  final Widget child;

  const ShellScreen({super.key, required this.child});

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/recipes')) return 1;
    if (location.startsWith('/wellness')) return 2;
    if (location.startsWith('/profile')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = _currentIndex(context);
    final location = GoRouterState.of(context).uri.path;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final popupKey = ref.watch(achievementPopupProvider);
    final unreadCount = ref.watch(unreadActivityCountProvider).valueOrNull ?? 0;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              const OfflineBanner(),
              Expanded(child: child),
            ],
          ),
          if (popupKey != null)
            AchievementPopup(
              achievementKey: popupKey,
              onDismiss: () =>
                  ref.read(achievementPopupProvider.notifier).state = null,
            ),
        ],
      ),
      extendBody: true,
      floatingActionButton: location == '/recipes/add' ? null : _CameraFAB(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _GlassBottomBar(
        currentIndex: index,
        isDark: isDark,
        unreadActivityCount: unreadCount,
        onTap: (i) {
          Haptics.light();
          switch (i) {
            case 0:
              context.go('/home');
            case 1:
              context.go('/recipes');
            case 2:
              context.go('/wellness');
            case 3:
              context.go('/profile');
          }
        },
      ),
    );
  }
}

class _CameraFAB extends ConsumerStatefulWidget {
  @override
  ConsumerState<_CameraFAB> createState() => _CameraFABState();
}

class _CameraFABState extends ConsumerState<_CameraFAB>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(
      begin: 0.20,
      end: 0.45,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final subAsync = ref.watch(subscriptionProvider);
    final sub = subAsync.valueOrNull;
    final isPremium = sub?.isPremium ?? false;
    final scansRemaining = sub?.scansRemaining ?? 2;
    final maxFreeScans = sub?.maxFreeScans ?? 2;
    final scansUsed = sub?.scansToday ?? 0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedBuilder(
          animation: _glowAnimation,
          builder: (context, child) {
            return Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF5A6080),
                    Color(0xFF4C516C),
                    Color(0xFF3D4158),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(
                      0xFF4C516C,
                    ).withValues(alpha: _glowAnimation.value),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: child,
            );
          },
          child: FloatingActionButton(
            heroTag: 'camera_fab',
            onPressed: () {
              Haptics.medium();
              AddFoodSheet.show(context);
            },
            elevation: 0,
            highlightElevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            child: const Icon(CupertinoIcons.camera_fill, size: 26),
          ),
        ),

        // Scan counter badge for free users
        if (!isPremium)
          Positioned(
            top: -4,
            right: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: scansRemaining > 0
                    ? AppColors.accent
                    : AppColors.destructive,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                '$scansUsed/$maxFreeScans',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _GlassBottomBar extends StatelessWidget {
  final int currentIndex;
  final bool isDark;
  final int unreadActivityCount;
  final ValueChanged<int> onTap;

  const _GlassBottomBar({
    required this.currentIndex,
    required this.isDark,
    required this.unreadActivityCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? Colors.black.withValues(alpha: 0.75)
                : Colors.white.withValues(alpha: 0.85),
            border: Border(
              top: BorderSide(
                color: isDark
                    ? AppColors.darkDivider.withValues(alpha: 0.5)
                    : AppColors.lightDivider.withValues(alpha: 0.5),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 56,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: CupertinoIcons.house_fill,
                    label: AppLocalizations.of(context).navHome,
                    isSelected: currentIndex == 0,
                    onTap: () => onTap(0),
                  ),
                  _NavItem(
                    icon: CupertinoIcons.book_fill,
                    label: AppLocalizations.of(context).navRecipes,
                    isSelected: currentIndex == 1,
                    onTap: () => onTap(1),
                  ),
                  const SizedBox(width: 64), // Space for FAB
                  _NavItem(
                    icon: CupertinoIcons.heart_fill,
                    label: AppLocalizations.of(context).navWellness,
                    isSelected: currentIndex == 2,
                    onTap: () => onTap(2),
                  ),
                  _NavItem(
                    icon: CupertinoIcons.person_fill,
                    label: AppLocalizations.of(context).navProfile,
                    isSelected: currentIndex == 3,
                    onTap: () => onTap(3),
                    showBadge: unreadActivityCount > 0,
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

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showBadge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.showBadge = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? AppColors.accent
        : Theme.of(context).textTheme.bodySmall?.color ?? Colors.grey;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.85, end: isSelected ? 1.05 : 0.92),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          builder: (context, scale, child) {
            return Transform.scale(scale: scale, child: child);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    decoration: isSelected
                        ? BoxDecoration(
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accent.withValues(alpha: 0.35),
                                blurRadius: 12,
                                spreadRadius: 1,
                              ),
                            ],
                          )
                        : null,
                    child: Icon(icon, size: 22, color: color),
                  ),
                  if (showBadge)
                    Positioned(
                      top: -3,
                      right: -5,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.destructive,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: color,
                  letterSpacing: 0.1,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                width: isSelected ? 4 : 0,
                height: isSelected ? 4 : 0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? AppColors.accent : Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
