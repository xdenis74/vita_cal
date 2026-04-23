import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/core/utils/haptics.dart';

/// Claude Design "Adaugă alimente" sheet — shown when tapping camera FAB.
///
/// Shows a primary AI-powered "Scanează mâncarea" tile (crown blue gradient)
/// plus a 2×2 grid of secondary logging options.
class AddFoodSheet extends StatelessWidget {
  const AddFoodSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.4),
      builder: (_) => const AddFoodSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';

    return Container(
      decoration: BoxDecoration(
        color: p.card2,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 40,
            offset: const Offset(0, -10),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 6, bottom: 14),
            decoration: BoxDecoration(
              color: p.ink1.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
            child: Column(
              children: [
                Text(
                  isRo ? 'Adaugă alimente' : 'Add food',
                  style: GoogleFonts.instrumentSerif(
                    fontSize: 30,
                    color: p.ink1,
                    height: 1.1,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isRo ? 'Alege cum vrei să loghezi' : 'Choose how to log',
                  style: TextStyle(
                    fontSize: 13,
                    color: p.ink3,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Primary option — Crown Blue gradient
          _PrimaryTile(
            isRo: isRo,
            onTap: () {
              Navigator.of(context).pop();
              Haptics.medium();
              context.push('/camera');
            },
          ),

          const SizedBox(height: 10),

          // 2×2 grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _GridTile(
                        icon: CupertinoIcons.barcode,
                        tone: p.peach,
                        label: isRo ? 'Cod de bare' : 'Barcode',
                        sub: isRo
                            ? 'Scanează codul produsului'
                            : 'Scan product barcode',
                        onTap: () {
                          Navigator.of(context).pop();
                          Haptics.light();
                          context.push('/barcode-scanner');
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _GridTile(
                        icon: CupertinoIcons.tag,
                        tone: p.sand,
                        label: isRo
                            ? 'Etichetă nutrițională'
                            : 'Nutrition label',
                        sub: isRo
                            ? 'Fotografiază eticheta'
                            : 'Photograph the label',
                        onTap: () {
                          Navigator.of(context).pop();
                          Haptics.light();
                          context.push('/camera', extra: {'mode': 'label'});
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _GridTile(
                        icon: CupertinoIcons.pencil,
                        tone: p.mint,
                        label: isRo ? 'Adaugă manual' : 'Add manually',
                        sub: isRo
                            ? 'Introdu valorile nutriționale'
                            : 'Enter nutrition values',
                        onTap: () {
                          Navigator.of(context).pop();
                          Haptics.light();
                          context.push('/manual-entry');
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _GridTile(
                        icon: CupertinoIcons.mic_fill,
                        tone: p.blush,
                        label: isRo ? 'Voice Logging' : 'Voice Logging',
                        sub: isRo
                            ? 'Descrie ce ai mâncat cu vocea'
                            : 'Describe your meal with voice',
                        onTap: () {
                          Navigator.of(context).pop();
                          Haptics.light();
                          context.push('/voice-log');
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _GridTile(
                        icon: CupertinoIcons.cube_box,
                        tone: p.sky,
                        label: isRo ? 'Scanează frigiderul' : 'Scan fridge',
                        sub: isRo
                            ? 'Descoperă rețete din ingrediente'
                            : 'Discover recipes from ingredients',
                        onTap: () {
                          Navigator.of(context).pop();
                          Haptics.light();
                          context.push('/camera', extra: {'mode': 'fridge'});
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryTile extends StatelessWidget {
  final bool isRo;
  final VoidCallback onTap;
  const _PrimaryTile({required this.isRo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary800, AppColors.primary],
            ),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary800.withValues(alpha: 0.30),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              // Camera icon with live dot
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      CupertinoIcons.camera_fill,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                  Positioned(
                    top: -3,
                    right: -3,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: const Color(0xFFA3E635),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary800,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'AI POWERED',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.2,
                        color: Colors.white.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isRo ? 'Scanează mâncarea' : 'Scan food',
                      style: GoogleFonts.instrumentSerif(
                        fontSize: 22,
                        color: Colors.white,
                        height: 1.1,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isRo
                          ? 'Detectare automată cu AI'
                          : 'Automatic AI detection',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.75),
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                CupertinoIcons.chevron_right,
                size: 18,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GridTile extends StatelessWidget {
  final IconData icon;
  final PastelTone tone;
  final String label;
  final String sub;
  final VoidCallback onTap;

  const _GridTile({
    required this.icon,
    required this.tone,
    required this.label,
    required this.sub,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        constraints: const BoxConstraints(minHeight: 112),
        decoration: BoxDecoration(
          color: p.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: p.line2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: tone.base,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 18, color: tone.deep),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: p.ink1,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              sub,
              style: TextStyle(
                fontSize: 11,
                color: p.ink3,
                height: 1.35,
                letterSpacing: -0.1,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
