import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/providers/providers.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen>
    with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _emailFocused = false;
  bool _passwordFocused = false;
  bool _acceptedTerms = false;

  late final AnimationController _entranceController;
  late final Animation<double> _entranceOpacity;
  late final Animation<Offset> _entranceSlide;

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      setState(() => _emailFocused = _emailFocusNode.hasFocus);
    });
    _passwordFocusNode.addListener(() {
      setState(() => _passwordFocused = _passwordFocusNode.hasFocus);
    });

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _entranceOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );
    _entranceSlide =
        Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutCubic,
      ),
    );
    _entranceController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _entranceController.dispose();
    super.dispose();
  }

  Future<void> _navigateAfterAuth() async {
    final userId = ref.read(authRepositoryProvider).userId;
    if (userId == null) return;

    // If there's a pending onboarding profile (user went through onboarding
    // before creating an account), save it now with the real userId.
    final pendingProfile = ref.read(pendingOnboardingProfileProvider);
    if (pendingProfile != null) {
      final profile = Profile(
        id: userId,
        name: pendingProfile.name,
        age: pendingProfile.age,
        weight: pendingProfile.weight,
        height: pendingProfile.height,
        sex: pendingProfile.sex,
        goal: pendingProfile.goal,
        activityLevel: pendingProfile.activityLevel,
        dailyCalorieTarget: pendingProfile.dailyCalorieTarget,
        proteinTarget: pendingProfile.proteinTarget,
        carbsTarget: pendingProfile.carbsTarget,
        fatTarget: pendingProfile.fatTarget,
        dietaryPreference: pendingProfile.dietaryPreference,
        waterGoalGlasses: pendingProfile.waterGoalGlasses,
        mealsPerDay: pendingProfile.mealsPerDay,
        bio: pendingProfile.bio,
        longevityScore: pendingProfile.longevityScore,
      );
      await ref.read(profileProvider.notifier).saveProfile(profile);
      ref.read(pendingOnboardingProfileProvider.notifier).state = null;
      if (!mounted) return;
      context.go('/notification-ask');
      return;
    }

    // Regular login — check if profile exists
    final profile =
        await ref.read(profileRepositoryProvider).getProfile(userId);

    if (!mounted) return;

    if (profile != null) {
      context.go('/home');
    } else {
      context.go('/onboarding');
    }
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Haptics.medium();

    setState(() => _isLoading = true);

    try {
      final authRepo = ref.read(authRepositoryProvider);
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (_isLogin) {
        await authRepo.signIn(email: email, password: password);
      } else {
        await authRepo.signUp(email: email, password: password);
      }

      if (!mounted) return;
      await _navigateAfterAuth();
    } catch (e) {
      if (!mounted) return;
      _showError(e.toString());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _signInWithApple() async {
    Haptics.medium();
    setState(() => _isLoading = true);
    try {
      final result = await ref.read(authRepositoryProvider).signInWithApple();
      if (!mounted) return;
      // Store Apple-provided name so onboarding can pre-fill it
      // (Apple only returns name on the very first sign-in)
      if (result.appleName != null) {
        ref.read(appleProvidedNameProvider.notifier).state = result.appleName;
      }
      await _navigateAfterAuth();
    } catch (e) {
      if (!mounted) return;
      final msg = e.toString();
      // Only silence genuine user cancellation
      if (msg.contains('AuthorizationErrorCode.canceled') ||
          msg.contains('cancelled by user')) {
        return;
      }
      _showError(msg);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    Haptics.medium();
    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).signInWithGoogle();
      if (!mounted) return;
      await _navigateAfterAuth();
    } catch (e) {
      if (!mounted) return;
      final msg = e.toString();
      // Only silence genuine user cancellation
      if (msg.contains('cancelled by user')) {
        return;
      }
      _showError(msg);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    Haptics.error();
    final l10n = AppLocalizations.of(context);
    // Clean up raw exception messages for user-friendly display
    String userMessage = message;
    if (message.contains('Invalid login credentials')) {
      userMessage = l10n.authErrorInvalidCredentials;
    } else if (message.contains('User already registered')) {
      userMessage = l10n.authErrorEmailExists;
    } else if (message.contains('Email not confirmed')) {
      userMessage = l10n.authErrorEmailNotConfirmed;
    } else if (message.contains('network') ||
        message.contains('SocketException')) {
      userMessage = l10n.authErrorNetwork;
    } else if (message.contains('Exception:')) {
      userMessage = message.replaceAll('Exception:', '').trim();
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(userMessage),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    // Adaptive colors
    final secondaryTextColor =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final inputFillColor =
        isDark ? const Color(0xFF1C1C1E) : const Color(0xFFF2F2F7);
    final inputBorderColor =
        isDark ? const Color(0xFF38383A) : const Color(0xFFE5E5EA);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _entranceOpacity,
            child: SlideTransition(
              position: _entranceSlide,
              child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── App Logo (Claude Design: Crown Blue gradient square 92pt) ──
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF5A6080),
                          Color(0xFF4C516C),
                          Color(0xFF3D4158),
                        ],
                        stops: [0.0, 0.55, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF4C516C).withValues(alpha: 0.35),
                          blurRadius: 40,
                          offset: const Offset(0, 16),
                        ),
                      ],
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ── Title — Instrument Serif ──
                  Text(
                    'Calora AI',
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 42,
                      color: theme.colorScheme.onSurface,
                      height: 1.0,
                      letterSpacing: -0.6,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // ── Tagline — serif italic editorial ──
                  Text(
                    l10n.authTagline,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: secondaryTextColor,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ── Sign in with Apple (iOS only) ──
                  if (Platform.isIOS)
                    _SocialSignInButton(
                      onPressed: _isLoading ? null : _signInWithApple,
                      icon: Icon(
                        Icons.apple,
                        size: 22,
                        color: isDark ? Colors.black : Colors.white,
                      ),
                      label: l10n.authSignInWithApple,
                      backgroundColor:
                          isDark ? Colors.white : const Color(0xFF000000),
                      textColor: isDark ? Colors.black : Colors.white,
                      shadow: isDark
                          ? BoxShadow(
                              color: Colors.white.withValues(alpha: 0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            )
                          : null,
                    ),

                  if (Platform.isIOS) const SizedBox(height: 12),

                  // ── Sign in with Google ──
                  _SocialSignInButton(
                    onPressed: _isLoading ? null : _signInWithGoogle,
                    icon: SvgPicture.asset(
                      'assets/images/google_logo.svg',
                      width: 20,
                      height: 20,
                    ),
                    label: l10n.authSignInWithGoogle,
                    backgroundColor:
                        isDark ? const Color(0xFF131314) : const Color(0xFFFFFFFF),
                    textColor:
                        isDark ? const Color(0xFFE3E3E3) : const Color(0xFF1F1F1F),
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF8E918F)
                          : const Color(0xFF747775),
                      width: 1,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ── Divider ──
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 0.5,
                          color: isDark
                              ? AppColors.darkDivider
                              : AppColors.lightDivider,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          l10n.authOrDivider,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: secondaryTextColor,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 0.5,
                          color: isDark
                              ? AppColors.darkDivider
                              : AppColors.lightDivider,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // ── Email field ──
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: _emailFocused
                          ? [
                              BoxShadow(
                                color:
                                    AppColors.accent.withValues(alpha: 0.15),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ]
                          : [],
                    ),
                    child: TextFormField(
                    controller: _emailController,
                    focusNode: _emailFocusNode,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    textInputAction: TextInputAction.next,
                    style: TextStyle(
                      fontSize: 17,
                      letterSpacing: -0.4,
                      color: theme.colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.authEmailLabel,
                      hintStyle: TextStyle(
                        color: secondaryTextColor.withValues(alpha: 0.7),
                        fontSize: 16,
                        letterSpacing: -0.3,
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 12),
                        child: Icon(
                          CupertinoIcons.mail,
                          size: 20,
                          color: secondaryTextColor,
                        ),
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      filled: true,
                      fillColor: inputFillColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: inputBorderColor,
                          width: 0.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: inputBorderColor,
                          width: 0.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.accent.withValues(alpha: 0.6),
                          width: 1.5,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.destructive.withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.destructive.withValues(alpha: 0.7),
                          width: 1.5,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.authEmailHint;
                      }
                      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                          .hasMatch(value.trim())) {
                        return l10n.authEmailInvalid;
                      }
                      return null;
                    },
                  ),
                  ),
                  const SizedBox(height: 14),

                  // ── Password field ──
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: _passwordFocused
                          ? [
                              BoxShadow(
                                color:
                                    AppColors.accent.withValues(alpha: 0.15),
                                blurRadius: 16,
                                spreadRadius: 1,
                              ),
                            ]
                          : [],
                    ),
                    child: TextFormField(
                    controller: _passwordController,
                    focusNode: _passwordFocusNode,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    style: TextStyle(
                      fontSize: 17,
                      letterSpacing: -0.4,
                      color: theme.colorScheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.authPasswordLabel,
                      hintStyle: TextStyle(
                        color: secondaryTextColor.withValues(alpha: 0.7),
                        fontSize: 16,
                        letterSpacing: -0.3,
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.only(left: 16, right: 12),
                        child: Icon(
                          CupertinoIcons.lock,
                          size: 20,
                          color: secondaryTextColor,
                        ),
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: IconButton(
                          tooltip: _obscurePassword
                              ? l10n.commonPasswordShow
                              : l10n.commonPasswordHide,
                          icon: Icon(
                            _obscurePassword
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                            size: 20,
                            color: secondaryTextColor,
                          ),
                          onPressed: () {
                            Haptics.light();
                            setState(
                                () => _obscurePassword = !_obscurePassword);
                          },
                        ),
                      ),
                      filled: true,
                      fillColor: inputFillColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: inputBorderColor,
                          width: 0.5,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: inputBorderColor,
                          width: 0.5,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.accent.withValues(alpha: 0.6),
                          width: 1.5,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.destructive.withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: AppColors.destructive.withValues(alpha: 0.7),
                          width: 1.5,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return l10n.authPasswordHint;
                      }
                      if (value.length < 8) {
                        return l10n.authPasswordMinLength;
                      }
                      if (_isLogin) return null;
                      // Sign up: enforce complexity
                      if (!RegExp(r'[A-Z]').hasMatch(value)) {
                        return l10n.authPasswordNeedsUppercase;
                      }
                      if (!RegExp(r'[0-9]').hasMatch(value)) {
                        return l10n.authPasswordNeedsNumber;
                      }
                      if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=]')
                          .hasMatch(value)) {
                        return l10n.authPasswordNeedsSpecial;
                      }
                      return null;
                    },
                  ),
                  ),
                  const SizedBox(height: 28),

                  // ── Submit button ──
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: _isLoading
                            ? LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(0xFF4C516D)
                                      .withValues(alpha: 0.6),
                                  const Color(0xFF7E82B2)
                                      .withValues(alpha: 0.6),
                                ],
                              )
                            : const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF4C516D),
                                  Color(0xFF7E82B2),
                                ],
                              ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: _isLoading
                            ? null
                            : [
                                BoxShadow(
                                  color: const Color(0xFF4C516D)
                                      .withValues(alpha: 0.3),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                      ),
                      child: MaterialButton(
                        onPressed: (_isLoading || (!_isLogin && !_acceptedTerms))
                            ? null
                            : _submit,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        splashColor: Colors.white.withValues(alpha: 0.15),
                        highlightColor: Colors.white.withValues(alpha: 0.05),
                        elevation: 0,
                        child: _isLoading
                            ? const CupertinoActivityIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                _isLogin ? l10n.authSignIn : l10n.authSignUp,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  letterSpacing: -0.3,
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Terms checkbox (sign-up only) ──
                  if (!_isLogin) ...[
                    GestureDetector(
                      onTap: _isLoading
                          ? null
                          : () => setState(
                                () => _acceptedTerms = !_acceptedTerms,
                              ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: _acceptedTerms,
                            onChanged: _isLoading
                                ? null
                                : (v) => setState(
                                      () => _acceptedTerms = v ?? false,
                                    ),
                            activeColor: AppColors.accent,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => context.push('/terms'),
                              child: Text.rich(
                                TextSpan(
                                  text: l10n.authAcceptTerms,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: secondaryTextColor,
                                    letterSpacing: -0.1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],

                  // ── Toggle login/signup ──
                  TextButton(
                    onPressed: _isLoading
                        ? null
                        : () {
                            Haptics.light();
                            setState(() => _isLogin = !_isLogin);
                          },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    child: Text(
                      _isLogin ? l10n.authNoAccount : l10n.authHasAccount,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.accent,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),

                  // ── Privacy & Terms ──
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      l10n.authLegalNotice,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: secondaryTextColor.withValues(alpha: 0.7),
                        letterSpacing: -0.1,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────
// Social Sign-In Button
// ─────────────────────────────────────────────────

class _SocialSignInButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Widget icon;
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final BoxBorder? border;
  final BoxShadow? shadow;

  const _SocialSignInButton({
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.border,
    this.shadow,
  });

  @override
  State<_SocialSignInButton> createState() => _SocialSignInButtonState();
}

class _SocialSignInButtonState extends State<_SocialSignInButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 200),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.965).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) => _scaleController.forward();
  void _onTapUp(TapUpDetails _) {
    _scaleController.reverse();
    widget.onPressed?.call();
  }

  void _onTapCancel() => _scaleController.reverse();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onPressed != null ? _onTapDown : null,
      onTapUp: widget.onPressed != null ? _onTapUp : null,
      onTapCancel: widget.onPressed != null ? _onTapCancel : null,
      child: ScaleTransition(
        scale: _scale,
        child: SizedBox(
          width: double.infinity,
          height: 54,
          child: Material(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(14),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: widget.border,
                boxShadow: widget.shadow != null ? [widget.shadow!] : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  widget.icon,
                  const SizedBox(width: 12),
                  Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: widget.textColor,
                      letterSpacing: -0.3,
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
