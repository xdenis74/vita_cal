import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  static const _sources = [
    _Source(
      category: 'Calorii & Metabolism',
      categoryEn: 'Calories & Metabolism',
      title: 'Mifflin-St Jeor Equation',
      description: 'Ecuația standard pentru calculul ratei metabolice bazale (RMB), utilizată de Calora Ai pentru estimarea necesarului caloric zilnic.',
      descriptionEn: 'Standard equation for calculating Basal Metabolic Rate (BMR), used by Calora Ai to estimate daily caloric needs.',
      citation: 'Mifflin MD, et al. A new predictive equation for resting energy expenditure in healthy individuals. Am J Clin Nutr. 1990;51(2):241-7.',
      url: 'https://pubmed.ncbi.nlm.nih.gov/2305711/',
      urlLabel: 'PubMed PMID 2305711',
    ),
    _Source(
      category: 'Macronutrienți',
      categoryEn: 'Macronutrients',
      title: 'Acceptable Macronutrient Distribution Ranges (AMDR)',
      description: 'Intervalele AMDR stabilite de Institute of Medicine, utilizate pentru calculul țintelor de proteine, carbohidrați și grăsimi.',
      descriptionEn: 'AMDR ranges established by the Institute of Medicine, used to calculate protein, carbohydrate, and fat targets.',
      citation: 'Institute of Medicine. Dietary Reference Intakes for Energy, Carbohydrate, Fiber, Fat, Fatty Acids, Cholesterol, Protein, and Amino Acids. National Academies Press, 2005.',
      url: 'https://www.ncbi.nlm.nih.gov/books/NBK56068/',
      urlLabel: 'NIH / NCBI Bookshelf NBK56068',
    ),
    _Source(
      category: 'Indicele de Masă Corporală',
      categoryEn: 'Body Mass Index',
      title: 'WHO BMI Classification',
      description: 'Clasificarea IMC utilizată de Organizația Mondială a Sănătății pentru categoriile subponderal, normal, supraponderal și obezitate.',
      descriptionEn: 'BMI classification used by the World Health Organization for underweight, normal, overweight, and obesity categories.',
      citation: 'World Health Organization. A healthy lifestyle — WHO recommendations. Geneva: WHO, 2010.',
      url: 'https://www.who.int/europe/news-room/fact-sheets/item/a-healthy-lifestyle---who-recommendations',
      urlLabel: 'who.int',
    ),
    _Source(
      category: 'Scor de Longevitate',
      categoryEn: 'Longevity Score',
      title: 'Disclaimer — Indicator estimativ',
      description: 'Scorul de longevitate afișat în Calora Ai este un indicator estimativ calculat pe baza IMC, activității fizice și obiectivelor nutriționale. Nu reprezintă un diagnostic medical și nu înlocuiește consultul unui medic specialist.',
      descriptionEn: 'The longevity score displayed in Calora Ai is an estimative indicator based on BMI, physical activity, and nutritional goals. It does not represent a medical diagnosis and does not replace consultation with a physician.',
      citation: null,
      url: null,
      urlLabel: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRo = l10n.localeName == 'ro';
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => context.pop(),
          child: Icon(
            CupertinoIcons.chevron_back,
            color: theme.colorScheme.onSurface,
          ),
        ),
        title: Text(
          isRo ? 'Surse științifice' : 'Scientific Sources',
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
        itemCount: _sources.length,
        itemBuilder: (context, index) {
          final source = _sources[index];
          return _SourceCard(
            source: source,
            isRo: isRo == true,
            isDark: isDark,
            theme: theme,
          );
        },
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({
    required this.source,
    required this.isRo,
    required this.isDark,
    required this.theme,
  });

  final _Source source;
  final bool isRo;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isRo ? source.category : source.categoryEn,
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
            isRo ? source.description : source.descriptionEn,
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
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
                height: 1.5,
              ),
            ),
          ],
          if (source.url != null) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () => launchUrl(Uri.parse(source.url!), mode: LaunchMode.externalApplication),
              child: Text(
                source.urlLabel!,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: theme.colorScheme.primary.withOpacity(0.4),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Source {
  const _Source({
    required this.category,
    required this.categoryEn,
    required this.title,
    required this.description,
    required this.descriptionEn,
    required this.citation,
    required this.url,
    required this.urlLabel,
  });

  final String category;
  final String categoryEn;
  final String title;
  final String description;
  final String descriptionEn;
  final String? citation;
  final String? url;
  final String? urlLabel;
}
