import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/providers/locale_provider.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/services/notification_service.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _textOpacity;
  late final Animation<double> _loaderOpacity;

  late final AnimationController _fadeOutController;
  late final Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Logo: scale from 0.6 to 1.0 with spring-like overshoot
    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    // Logo: fade in fast
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    // Text: fade in after logo settles
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 0.85, curve: Curves.easeOut),
      ),
    );

    // Loading indicator: fade in after text
    _loaderOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.75, 1.0, curve: Curves.easeOut),
      ),
    );

    // Fade-out before navigation
    _fadeOutController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeOutController, curve: Curves.easeOutCubic),
    );

    _controller.forward();

    // Navigate after animation
    Future.delayed(const Duration(milliseconds: 2200), () async {
      if (!mounted) return;
      final hasLocale = await ref.read(hasSelectedLocaleProvider.future);
      if (!mounted) return;

      String route;
      if (!hasLocale) {
        route = '/language';
      } else {
        final authRepo = ref.read(authRepositoryProvider);
        if (authRepo.isAuthenticated) {
          try {
            final profile = await ref
                .read(profileRepositoryProvider)
                .getProfile(authRepo.userId!);
            if (!mounted) return;
            route = profile != null ? '/home' : '/onboarding';
          } catch (_) {
            if (!mounted) return;
            route = '/home';
          }
        } else {
          route = '/onboarding';
        }
      }

      // Only schedule if user already granted permission via our custom screen.
      final hasNotifPermission = await NotificationService.hasPermission();
      if (hasNotifPermission) {
        final locale = await ref.read(localeProvider.future);
        await NotificationService.scheduleSmartNotifications(
          enabled: true,
          isRo: locale.languageCode == 'ro',
        );
      }

      if (!mounted) return;
      await _fadeOutController.forward();
      if (!mounted) return;
      context.go(route);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _fadeOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1D2E), // Dark Crown Blue
      body: AnimatedBuilder(
        animation: Listenable.merge([_controller, _fadeOutController]),
        builder: (context, _) {
          return Opacity(
            opacity: _fadeOut.value,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo — scale + fade in with spring
                  Opacity(
                    opacity: _logoOpacity.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accent.withValues(alpha: 0.4),
                              blurRadius: 40,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.asset(
                            'assets/images/logo.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // App name — fade in after logo
                  Opacity(
                    opacity: _textOpacity.value,
                    child: const Text(
                      'Calora Ai',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Subtle loading indicator
                  Opacity(
                    opacity: _loaderOpacity.value,
                    child: const SizedBox(
                      width: 20,
                      height: 20,
                      child: CupertinoActivityIndicator(
                        color: AppColors.primary300,
                        radius: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
