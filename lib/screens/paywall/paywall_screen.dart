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

  late AnimationController _entranceCtrl;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();

    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOutCubic),
    );

    _entranceCtrl.forward();

    if (widget.showCloseButton) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) setState(() => _showCloseButton = true);
      });
    }
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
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
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        return;
      }

      final success = await ref
          .read(subscriptionProvider.notifier)
          .purchasePackage(package);

      if (!mounted) return;
      setState(() => _isLoading = false);
      if (success) {
        Haptics.success();
        context.go('/home');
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
      final success = await ref
          .read(subscriptionProvider.notifier)
          .restorePurchases();
      if (!mounted) return;
      if (success) {
        Haptics.success();
        context.go('/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).paywallNoPurchaseFound,
              style: const TextStyle(fontSize: 14),
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.destructive,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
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
      backgroundColor: const Color(0xFF0C0C12),
      body: Stack(
        children: [
          // ── Ambient glow at top ──
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 380,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.1,
                  colors: [
                    AppColors.primary500.withValues(alpha: 0.28),
                    AppColors.primary300.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // ── Main scrollable content ──
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: SlideTransition(
                position: _slideAnim,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 56),
                      _buildHero(l10n),
                      const SizedBox(height: 28),
                      _buildFeatureGrid(l10n),
                      const SizedBox(height: 28),
                      _buildPricingToggle(l10n, annualPrice, monthlyPrice),
                      const SizedBox(height: 24),
                      _buildCTA(l10n, annualPrice, monthlyPrice),
                      const SizedBox(height: 20),
                      _buildFooter(l10n),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ── Close button (appears after 2s) ──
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
                      context.go('/home');
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.10),
                      ),
                      child: const Icon(
                        CupertinoIcons.xmark,
                        size: 14,
                        color: Colors.white60,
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
  // Hero
  // ═══════════════════════════════════════════════════════════════
  Widget _buildHero(AppLocalizations l10n) {
    return Column(
      children: [
        // Icon with coral glow
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary400, AppColors.primary700],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary400.withValues(alpha: 0.55),
                blurRadius: 36,
                spreadRadius: 4,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            CupertinoIcons.star_fill,
            size: 34,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 18),

        // "CALORA PRO" badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.primary300.withValues(alpha: 0.45),
            ),
            color: AppColors.primary.withValues(alpha: 0.18),
          ),
          child: Text(
            'CALORA PRO',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.primary200,
              letterSpacing: 1.8,
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Title
        Text(
          l10n.paywallTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.instrumentSerif(
            fontSize: 34,
            color: Colors.white,
            letterSpacing: -0.5,
            height: 1.1,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 10),

        // Subtitle
        Text(
          l10n.paywallSubtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: Colors.white54,
            letterSpacing: -0.2,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 16),

        // Stars + rating
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(
              5,
              (i) => const Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.5),
                child: Icon(
                  CupertinoIcons.star_fill,
                  size: 13,
                  color: Color(0xFFFFD700),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              l10n.paywallAppStoreRating,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.white38,
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Feature Grid (2 × 3)
  // ═══════════════════════════════════════════════════════════════
  Widget _buildFeatureGrid(AppLocalizations l10n) {
    final features = [
      (CupertinoIcons.camera_viewfinder, AppColors.primary400, l10n.paywallFeatureScans),
      (CupertinoIcons.person_fill, AppColors.lavender, l10n.paywallFeatureCoach),
      (CupertinoIcons.flame_fill, AppColors.warmOrange, l10n.paywallFeatureWorkout),
      (CupertinoIcons.book_fill, AppColors.teal, l10n.paywallFeatureRecipes),
      (CupertinoIcons.chart_bar_fill, AppColors.goldenYellow, l10n.paywallFeatureExport),
      (CupertinoIcons.rosette, AppColors.softPink, l10n.paywallFeatureBadge),
    ];

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 2.9,
      children: features.map((f) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.07),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: f.$2.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(f.$1, size: 15, color: f.$2),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  f.$3,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                    letterSpacing: -0.1,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Pricing Toggle
  // ═══════════════════════════════════════════════════════════════
  Widget _buildPricingToggle(
    AppLocalizations l10n,
    String annualPrice,
    String monthlyPrice,
  ) {
    return Column(
      children: [
        // Pill toggle
        Container(
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white.withValues(alpha: 0.06),
          ),
          child: Row(
            children: [
              // Annual tab
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Haptics.selection();
                    setState(() => _isAnnual = true);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: _isAnnual
                          ? const LinearGradient(
                              colors: [AppColors.primary400, AppColors.primary700],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      boxShadow: _isAnnual
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.35),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.paywallAnnual,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: _isAnnual ? Colors.white : Colors.white38,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _isAnnual
                                ? Colors.white.withValues(alpha: 0.25)
                                : Colors.white.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '−70%',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: _isAnnual ? Colors.white : Colors.white38,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Monthly tab
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Haptics.selection();
                    setState(() => _isAnnual = false);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: !_isAnnual
                          ? Colors.white.withValues(alpha: 0.10)
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        l10n.paywallMonthly,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: !_isAnnual ? Colors.white : Colors.white38,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Price display
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (child, anim) =>
              FadeTransition(opacity: anim, child: child),
          child: Column(
            key: ValueKey(_isAnnual),
            children: [
              Text(
                _isAnnual ? annualPrice : monthlyPrice,
                style: GoogleFonts.instrumentSerif(
                  fontSize: 44,
                  color: Colors.white,
                  letterSpacing: -1.5,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _isAnnual
                    ? l10n.paywallAnnualPrice(annualPrice)
                    : l10n.paywallMonthlyPrice(monthlyPrice),
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white38,
                  letterSpacing: -0.1,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // CTA Button
  // ═══════════════════════════════════════════════════════════════
  Widget _buildCTA(
    AppLocalizations l10n,
    String annualPrice,
    String monthlyPrice,
  ) {
    return Column(
      children: [
        GestureDetector(
          onTap: _isLoading ? null : _handleSubscribe,
          child: Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary400, AppColors.primary700],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.45),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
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
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.paywallStartFreeTrial,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          CupertinoIcons.arrow_right,
                          size: 16,
                          color: Colors.white,
                        ),
                      ],
                    ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        Text(
          _isAnnual
              ? l10n.paywallAnnualDisclaimer(annualPrice)
              : l10n.paywallMonthlyDisclaimer(monthlyPrice),
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white24,
            letterSpacing: -0.1,
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // Footer
  // ═══════════════════════════════════════════════════════════════
  Widget _buildFooter(AppLocalizations l10n) {
    const linkStyle = TextStyle(
      fontSize: 13,
      color: Colors.white38,
      letterSpacing: -0.1,
    );
    const sepStyle = TextStyle(fontSize: 13, color: Colors.white12);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: _isLoading ? null : _handleRestore,
          child: Text(l10n.paywallRestorePurchase, style: linkStyle),
        ),
        const Text('  ·  ', style: sepStyle),
        GestureDetector(
          onTap: () => launchUrl(
            Uri.parse(
              'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/',
            ),
            mode: LaunchMode.externalApplication,
          ),
          child: Text(l10n.paywallTerms, style: linkStyle),
        ),
        const Text('  ·  ', style: sepStyle),
        GestureDetector(
          onTap: () => context.push('/privacy-policy'),
          child: Text(l10n.paywallPrivacy, style: linkStyle),
        ),
      ],
    );
  }
}
