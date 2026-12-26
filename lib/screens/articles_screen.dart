import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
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
    final palette = NaseehaTheme.palette(context);
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final reduceMotion = NaseehaTheme.reduceMotion(context);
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
      const SizedBox(height: 20),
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
        Widget filterBar = SizedBox(
          height: isUrdu ? 50 : 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: _CategoryChip(
                  label: localizedCopy(context, 'All', 'سب'),
                  selected: articles.selectedCategory == null,
                  onTap: () => articles.selectCategory(null),
                ),
              ),
              for (final category in articles.categories)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: _CategoryChip(
                    label: category,
                    selected: articles.selectedCategory == category,
                    onTap: () => articles.selectCategory(category),
                  ),
                ),
            ],
          ),
        );

        if (!reduceMotion) {
          filterBar = filterBar
              .animate(delay: const Duration(milliseconds: 50))
              .fadeIn(
                duration: NaseehaTheme.motionBase,
                curve: NaseehaTheme.easeCalm,
              );
        }

        children
          ..add(filterBar)
          ..add(const SizedBox(height: 18));
      }

      final visible = articles.visible;
      for (var i = 0; i < visible.length; i++) {
        children
          ..add(
            _ArticleCard(
              article: visible[i],
              index: i,
              reduceMotion: reduceMotion,
            ),
          )
          ..add(const SizedBox(height: 12));
      }
    }

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(title: Text(strings.articles)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final textStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? colors.onPrimary : palette.inkSecondary,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(
            fontSize: 13.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? colors.onPrimary : palette.inkSecondary,
          );

    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: NaseehaTheme.motionFast,
        curve: NaseehaTheme.easeCalm,
        decoration: BoxDecoration(
          color: selected ? colors.primary : palette.surfaceElevated,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected
                ? colors.primary
                : palette.border.withValues(alpha: isDark ? 0.9 : 0.95),
            width: 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: colors.primary.withValues(
                      alpha: isDark ? 0.28 : 0.16,
                    ),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                    spreadRadius: -3,
                  ),
                ]
              : null,
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Center(
                child: Text(label, style: textStyle),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatefulWidget {
  const _ArticleCard({
    required this.article,
    required this.index,
    this.reduceMotion = false,
  });

  final ArticleModel article;
  final int index;
  final bool reduceMotion;

  @override
  State<_ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<_ArticleCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final languageCode = Localizations.localeOf(context).languageCode;
    final isUrdu = languageCode == 'ur';
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final article = widget.article;
    final summary = article.summary(languageCode);

    // Cycle calm brand accents softly across cards.
    final (badgeBg, accentColor) = switch (widget.index % 3) {
      0 => (palette.sageSoft, colors.primary),
      1 => (palette.navySoft, colors.secondary),
      _ => (palette.goldSoft, palette.gold),
    };

    final categoryStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 12.6,
            fontWeight: FontWeight.w600,
            color: accentColor,
            height: 1.45,
          )
        : theme.textTheme.labelMedium?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: accentColor,
          );

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.72,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.45,
            letterSpacing: -0.15,
          );

    final summaryStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.3,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.82,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkSecondary,
            height: 1.58,
          );

    Widget card = AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [palette.cardGradientStart, palette.cardGradientEnd],
          ),
          border: Border.all(
            color: palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
            width: 1,
          ),
          boxShadow: NaseehaTheme.softShadow(context),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            splashColor: colors.primary.withValues(alpha: 0.08),
            highlightColor: colors.primary.withValues(alpha: 0.04),
            onHighlightChanged: _setPressed,
            onTap: () {
              HapticFeedback.selectionClick();
              context.push(Routes.articleDetail, extra: article);
            },
            child: Stack(
              children: [
                PositionedDirectional(
                  start: 0,
                  top: 18,
                  bottom: 18,
                  child: Container(
                    width: 3.5,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadiusDirectional.only(
                        topEnd: Radius.circular(4),
                        bottomEnd: Radius.circular(4),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accentColor.withValues(alpha: 0.82),
                          palette.gold.withValues(alpha: 0.45),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 16, 18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (article.category.isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: badgeBg.withValues(
                                    alpha: isDark ? 0.72 : 0.82,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: accentColor.withValues(
                                      alpha: isDark ? 0.25 : 0.14,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  article.category,
                                  style: categoryStyle,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                            Text(
                              article.title(languageCode),
                              style: titleStyle,
                            ),
                            if (summary.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text(
                                summary,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: summaryStyle,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: palette.surfaceMuted,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: palette.border, width: 1),
                        ),
                        child: Icon(
                          isRtl
                              ? Icons.chevron_left_rounded
                              : Icons.chevron_right_rounded,
                          size: 20,
                          color: palette.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.reduceMotion) return card;

    return card
        .animate(
          delay: Duration(milliseconds: 42 * widget.index.clamp(0, 7)),
        )
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.04,
          end: 0,
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}
