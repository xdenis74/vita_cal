import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final sources = [
      _SourceData(
        category: l10n.sourcesCategoryCalories,
        title: 'Mifflin-St Jeor Equation',
        description: l10n.sourcesCaloriesDesc,
        citation:
            'Mifflin MD, et al. A new predictive equation for resting energy expenditure in healthy individuals. Am J Clin Nutr. 1990;51(2):241-7.',
        url: 'https://pubmed.ncbi.nlm.nih.gov/2305711/',
        urlLabel: 'PubMed PMID 2305711',
      ),
      _SourceData(
        category: l10n.sourcesCategoryMacros,
        title: 'Acceptable Macronutrient Distribution Ranges (AMDR)',
        description: l10n.sourcesMacrosDesc,
        citation:
            'Institute of Medicine. Dietary Reference Intakes for Energy, Carbohydrate, Fiber, Fat, Fatty Acids, Cholesterol, Protein, and Amino Acids. National Academies Press, 2005.',
        url: 'https://www.ncbi.nlm.nih.gov/books/NBK56068/',
        urlLabel: 'NIH / NCBI Bookshelf NBK56068',
      ),
      _SourceData(
        category: l10n.sourcesCategoryBmi,
        title: 'WHO BMI Classification',
        description: l10n.sourcesBmiDesc,
        citation:
            'World Health Organization. A healthy lifestyle — WHO recommendations. Geneva: WHO, 2010.',
        url: 'https://www.who.int/europe/news-room/fact-sheets/item/a-healthy-lifestyle---who-recommendations',
        urlLabel: 'who.int',
      ),
      _SourceData(
        category: l10n.sourcesCategoryLongevity,
        title: l10n.sourcesLongevityTitle,
        description: l10n.sourcesLongevityDesc,
        citation: null,
        url: null,
        urlLabel: null,
      ),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => context.pop(),
          child: Icon(CupertinoIcons.chevron_back, color: theme.colorScheme.onSurface),
        ),
        title: Text(
          l10n.sourcesTitle,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: sources.length,
        itemBuilder: (context, index) => _SourceCard(
          source: sources[index],
          isDark: isDark,
          theme: theme,
        ),
      ),
    );
  }
}

class _SourceData {
  const _SourceData({
    required this.category,
    required this.title,
    required this.description,
    required this.citation,
    required this.url,
    required this.urlLabel,
  });

  final String category;
  final String title;
  final String description;
  final String? citation;
  final String? url;
  final String? urlLabel;
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({
    required this.source,
    required this.isDark,
    required this.theme,
  });

  final _SourceData source;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.black.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            source.category,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            source.title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            source.description,
            style: TextStyle(
              fontSize: 13,
              color: theme.textTheme.bodySmall?.color,
              height: 1.5,
            ),
          ),
          if (source.citation != null) ...[
            const SizedBox(height: 10),
            Text(
              source.citation!,
              style: TextStyle(
                fontSize: 11,
                fontStyle: FontStyle.italic,
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
                height: 1.5,
              ),
            ),
          ],
          if (source.url != null) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () =>
                  launchUrl(Uri.parse(source.url!), mode: LaunchMode.externalApplication),
              child: Text(
                source.urlLabel!,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: theme.colorScheme.primary.withValues(alpha: 0.4),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
