import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/subscription_provider.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  final bool showCloseButton;

  const PaywallScreen({super.key, this.showCloseButton = true});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen>
    with TickerProviderStateMixin {
  bool _isAnnual = true;
  bool _isLoading = false;
  bool _showCloseButton = false;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  // Stagger controllers for feature items
  late AnimationController _staggerController;
  late List<Animation<double>> _featureFadeAnimations;
  late List<Animation<Offset>> _featureSlideAnimations;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    // Stagger animation for 6 feature items
    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _featureFadeAnimations = List.generate(6, (i) {
      final start = (i * 0.1).clamp(0.0, 1.0);
      final end = (start + 0.4).clamp(0.0, 1.0);
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end, curve: Curves.easeOut),
        ),
      );
    });

    _featureSlideAnimations = List.generate(6, (i) {
      final start = (i * 0.1).clamp(0.0, 1.0);
      final end = (start + 0.4).clamp(0.0, 1.0);
      return Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        ),
      );
    });

    _fadeController.forward();
    _slideController.forward();
    _staggerController.forward();

    // Show close button after 2-second delay
    if (widget.showCloseButton) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() => _showCloseButton = true);
        }
      });
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  Future<void> _handleSubscribe() async {
    setState(() => _isLoading = true);
    Haptics.medium();

    try {
      final sub = ref.read(subscriptionProvider).valueOrNull;
      if (sub == null) {
        setState(() => _isLoading = false);
        return;
      }

      final package = _isAnnual ? sub.annualPackage : sub.monthlyPackage;
      if (package == null) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).paywallStoreSoon),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.accent,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        return;
      }

      final success =
          await ref.read(subscriptionProvider.notifier).purchasePackage(package);

      if (!mounted) return;
      setState(() => _isLoading = false);

      if (success) {
        Haptics.success();
        Navigator.of(context).pop(true);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handleRestore() async {
    Haptics.light();
    setState(() => _isLoading = true);

    try {
      final success =
          await ref.read(subscriptionProvider.notifier).restorePurchases();
      if (!mounted) return;

      if (success) {
        Haptics.success();
        Navigator.of(context).pop(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).paywallNoPurchaseFound,
              style: const TextStyle(fontSize: 14),
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.destructive,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).paywallRestoreError,
            style: const TextStyle(fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.destructive,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sub = ref.watch(subscriptionProvider).valueOrNull;

    final annualPrice =
        sub?.annualPackage?.storeProduct.priceString ?? '\$49.99';
    final monthlyPrice =
        sub?.monthlyPackage?.storeProduct.priceString ?? '\$9.99';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Stack(
        children: [
          // Main scrollable content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),

                      // ── Hero Section ──
                      _buildHeroSection(l10n),
                      const SizedBox(height: 32),

                      // ── Feature List ──
                      _buildFeatureList(l10n),
                      const SizedBox(height: 20),

                      // ── Social Proof ──
                      _buildSocialProof(l10n),
                      const SizedBox(height: 28),

                      // ── Pricing Cards (horizontal) ──
                      _buildPricingCards(l10n, annualPrice, monthlyPrice),
                      const SizedBox(height: 24),

                      // ── CTA Button ──
                      _buildCTAButton(l10n),
                      const SizedBox(height: 8),

                      // ── CTA Sub-text ──
                      Text(
                        _isAnnual
                            ? l10n.paywallAnnualDisclaimer(annualPrice)
                            : l10n.paywallMonthlyDisclaimer(monthlyPrice),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.darkTextTertiary,
                          letterSpacing: -0.1,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // ── Footer Links ──
                      _buildFooterLinks(l10n),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Close button — appears after 2-second delay
          if (widget.showCloseButton)
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              right: 16,
              child: AnimatedOpacity(
                opacity: _showCloseButton ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: IgnorePointer(
                  ignoring: !_showCloseButton,
                  child: GestureDetector(
                    onTap: () {
                      Haptics.light();
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.darkCard.withValues(alpha: 0.8),
                      ),
                      child: const Icon(
                        CupertinoIcons.xmark,
                        size: 18,
                        color: AppColors.darkTextSecondary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Hero Section
  // ═══════════════════════════════════════════════════════════════
  Widget _buildHeroSection(AppLocalizations l10n) {
    return Column(
      children: [
        // Gradient circle icon
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primary500,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.3),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            CupertinoIcons.flame_fill,
            size: 36,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),

        // Headline
        Text(
          l10n.paywallTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.instrumentSerif(
            fontSize: 34,
            color: AppColors.darkText,
            letterSpacing: -0.5,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 10),

        // Subtitle
        Text(
          l10n.paywallSubtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.darkTextTertiary,
            letterSpacing: -0.2,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Feature List (staggered animation)
  // ═══════════════════════════════════════════════════════════════
  Widget _buildFeatureList(AppLocalizations l10n) {
    final features = [
      l10n.paywallFeatureScans,
      l10n.paywallFeatureCoach,
      l10n.paywallFeatureWorkout,
      l10n.paywallFeatureRecipes,
      l10n.paywallFeatureExport,
      l10n.paywallFeatureBadge,
    ];

    return Column(
      children: List.generate(features.length, (i) {
        return AnimatedBuilder(
          animation: _staggerController,
          builder: (context, child) {
            return FadeTransition(
              opacity: _featureFadeAnimations[i],
              child: SlideTransition(
                position: _featureSlideAnimations[i],
                child: child,
              ),
            );
          },
          child: SizedBox(
            height: 40,
            child: Row(
              children: [
                Icon(
                  CupertinoIcons.checkmark_alt,
                  size: 20,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 14),
                Text(
                  features[i],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.darkText,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Social Proof
  // ═══════════════════════════════════════════════════════════════
  Widget _buildSocialProof(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          5,
          (index) => const Padding(
            padding: EdgeInsets.symmetric(horizontal: 1),
            child: Icon(
              CupertinoIcons.star_fill,
              size: 14,
              color: Color(0xFFFFD700),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          l10n.paywallAppStoreRating,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkTextTertiary,
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Pricing Cards (horizontal row)
  // ═══════════════════════════════════════════════════════════════
  Widget _buildPricingCards(
      AppLocalizations l10n, String annualPrice, String monthlyPrice) {
    return Row(
      children: [
        // Annual card — recommended
        Expanded(
          child: _buildPricingCard(
            isSelected: _isAnnual,
            isRecommended: true,
            title: l10n.paywallAnnual,
            price: annualPrice,
            billingNote: l10n.paywallAnnualPrice(annualPrice),
            onTap: () {
              Haptics.selection();
              setState(() => _isAnnual = true);
            },
          ),
        ),
        const SizedBox(width: 12),

        // Monthly card
        Expanded(
          child: _buildPricingCard(
            isSelected: !_isAnnual,
            isRecommended: false,
            title: l10n.paywallMonthly,
            price: monthlyPrice,
            billingNote: l10n.paywallMonthlyPrice(monthlyPrice),
            onTap: () {
              Haptics.selection();
              setState(() => _isAnnual = false);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPricingCard({
    required bool isSelected,
    required bool isRecommended,
    required String title,
    required String price,
    required String billingNote,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isRecommended
                ? AppColors.primary
                : AppColors.darkDivider,
            width: isRecommended ? 2 : 1,
          ),
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.08)
              : AppColors.darkCard.withValues(alpha: 0.5),
        ),
        child: Stack(
          children: [
            // Badge for recommended
            if (isRecommended)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Transform.translate(
                    offset: const Offset(0, -10),
                    child: Container(
                      height: 20,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context).paywallBestValue,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Card content
            Padding(
              padding: EdgeInsets.only(
                top: isRecommended ? 16 : 12,
                bottom: 12,
                left: 12,
                right: 12,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColors.darkText
                          : AppColors.darkTextSecondary,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    price,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? AppColors.darkText
                          : AppColors.darkTextSecondary,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    billingNote,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.darkTextTertiary,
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

  // ═══════════════════════════════════════════════════════════════
  // CTA Button
  // ═══════════════════════════════════════════════════════════════
  Widget _buildCTAButton(AppLocalizations l10n) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleSubscribe,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: _isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(
                  l10n.paywallStartFreeTrial,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Footer Links
  // ═══════════════════════════════════════════════════════════════
  Widget _buildFooterLinks(AppLocalizations l10n) {
    const linkStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: Color(0xFF007AFF),
      letterSpacing: -0.1,
    );

    const separatorStyle = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: AppColors.darkTextTertiary,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: _isLoading ? null : _handleRestore,
          child: Text(l10n.paywallRestorePurchase, style: linkStyle),
        ),
        const Text('  ·  ', style: separatorStyle),
        GestureDetector(
          onTap: () => launchUrl(
            Uri.parse(
                'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/'),
            mode: LaunchMode.externalApplication,
          ),
          child: Text(l10n.paywallTerms, style: linkStyle),
        ),
        const Text('  ·  ', style: separatorStyle),
        GestureDetector(
          onTap: () => context.push('/privacy-policy'),
          child: Text(l10n.paywallPrivacy, style: linkStyle),
        ),
      ],
    );
  }
}
