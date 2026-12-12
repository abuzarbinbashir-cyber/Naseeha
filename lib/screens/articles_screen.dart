import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/article_model.dart';
import '../providers/article_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/screen_header.dart';
import '../widgets/state_blocks.dart';

class ArticlesScreen extends StatefulWidget {
  const ArticlesScreen({super.key});

  @override
  State<ArticlesScreen> createState() => _ArticlesScreenState();
}

class _ArticlesScreenState extends State<ArticlesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ArticleProvider>().load(force: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final articles = context.watch<ArticleProvider>();

    final children = <Widget>[
      ScreenHeader(
        icon: Icons.menu_book_outlined,
        title: strings.articles,
        subtitle: localizedCopy(
          context,
          'Reviewed reading for family life.',
          'خاندانی زندگی کے لیے جائزہ شدہ مطالعہ۔',
        ),
      ),
      const SizedBox(height: 22),
    ];

    if (articles.isLoading && !articles.hasLoaded) {
      children.add(const LoadingBlock());
    } else if (articles.hasError && !articles.hasLoaded) {
      children.add(ErrorBlock(onRetry: () => articles.load(force: true)));
    } else if (articles.all.isEmpty) {
      children.add(
        InfoPanel(
          icon: Icons.pending_outlined,
          title: localizedCopy(
            context,
            'Articles coming soon',
            'مضامین جلد دستیاب ہوں گے',
          ),
          message: strings.articlesPending,
          child: Text(strings.scholarPlaceholder),
        ),
      );
    } else {
      if (articles.categories.length > 1) {
        children
          ..add(
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(localizedCopy(context, 'All', 'سب')),
                      selected: articles.selectedCategory == null,
                      onSelected: (_) => articles.selectCategory(null),
                    ),
                  ),
                  for (final category in articles.categories)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: articles.selectedCategory == category,
                        onSelected: (_) => articles.selectCategory(category),
                      ),
                    ),
                ],
              ),
            ),
          )
          ..add(const SizedBox(height: 16));
      }
      for (final article in articles.visible) {
        children
          ..add(_ArticleCard(article: article))
          ..add(const SizedBox(height: 10));
      }
    }

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.articles)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          children: children,
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final summary = article.summary(languageCode);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(Routes.articleDetail, extra: article),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (article.category.isNotEmpty) ...[
                Text(
                  article.category,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 6),
              ],
              Text(
                article.title(languageCode),
                style: theme.textTheme.titleMedium?.copyWith(height: 1.5),
              ),
              if (summary.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  summary,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}