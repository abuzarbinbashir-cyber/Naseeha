import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/article_model.dart';
import '../widgets/localized_copy.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';

/// Reads one article. Text size can be changed with the A- and A+ buttons.
class ArticleReaderScreen extends StatefulWidget {
  const ArticleReaderScreen({super.key, required this.article});

  final ArticleModel? article;

  @override
  State<ArticleReaderScreen> createState() => _ArticleReaderScreenState();
}

class _ArticleReaderScreenState extends State<ArticleReaderScreen> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final article = widget.article;

    if (article == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.articles)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizedCopy(
                    context,
                    'Please open the article from the list.',
                    'براہِ کرم فہرست سے مضمون کھولیں۔',
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: strings.back,
                  onPressed: () => context.go(Routes.articles),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final languageCode = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final baseScale = MediaQuery.textScalerOf(context).scale(1.0);
    final summary = article.summary(languageCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.articles),
        actions: [
          IconButton(
            tooltip: localizedCopy(context, 'Smaller text', 'چھوٹا متن'),
            onPressed: _scale > 0.9
                ? () => setState(() => _scale -= 0.15)
                : null,
            icon: const Icon(Icons.text_decrease),
          ),
          IconButton(
            tooltip: localizedCopy(context, 'Larger text', 'بڑا متن'),
            onPressed: _scale < 1.6
                ? () => setState(() => _scale += 0.15)
                : null,
            icon: const Icon(Icons.text_increase),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(baseScale * _scale)),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
                children: [
                  if (article.category.isNotEmpty)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Chip(label: Text(article.category)),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    article.title(languageCode),
                    style: theme.textTheme.headlineSmall?.copyWith(height: 1.5),
                  ),
                  if (summary.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      summary,
                      style: theme.textTheme.titleMedium?.copyWith(
                        height: 1.7,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  for (final paragraph in article.paragraphs(languageCode)) ...[
                    SelectableText(
                      paragraph,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 1.9),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (article.quranReference.isNotEmpty)
                    _ReferenceCard(
                      icon: Icons.menu_book,
                      title: localizedCopy(
                        context,
                        'Qur’an reference',
                        'قرآنی حوالہ',
                      ),
                      text: article.quranReference,
                    ),
                  if (article.hadithReference.isNotEmpty)
                    _ReferenceCard(
                      icon: Icons.auto_stories_outlined,
                      title: localizedCopy(
                        context,
                        'Hadith reference',
                        'حدیث کا حوالہ',
                      ),
                      text: article.hadithReference,
                    ),
                  const SizedBox(height: 8),
                  SafetyBanner(message: strings.safetyNote),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReferenceCard extends StatelessWidget {
  const _ReferenceCard({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
          title: Text(title),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: SelectableText(text),
          ),
        ),
      ),
    );
  }
}