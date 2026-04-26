import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profilePrivacyPolicy),
        leading: IconButton(
          tooltip: AppLocalizations.of(context).commonBack,
          icon: const Icon(CupertinoIcons.back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.privacyPolicyTitle,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.privacyLastUpdated,
              style: TextStyle(
                fontSize: 13,
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
            const SizedBox(height: 24),
            _section(
              theme,
              l10n.privacySection1Title,
              l10n.privacySection1Body,
            ),
            _section(
              theme,
              l10n.privacySection2Title,
              l10n.privacySection2Body,
            ),
            _section(
              theme,
              l10n.privacySection3Title,
              l10n.privacySection3Body,
            ),
            _section(
              theme,
              l10n.privacySection4Title,
              l10n.privacySection4Body,
            ),
            _section(
              theme,
              l10n.privacySection5Title,
              l10n.privacySection5Body,
            ),
            _section(
              theme,
              l10n.privacySection6Title,
              l10n.privacySection6Body,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                l10n.privacyContact,
                style: TextStyle(
                  fontSize: 13,
                  color: theme.colorScheme.onSurface,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _section(ThemeData theme, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.onSurface,
              height: 1.6,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }
}
