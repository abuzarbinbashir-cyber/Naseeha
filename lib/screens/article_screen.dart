import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/article_model.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';
import '../widgets/reference_card.dart';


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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;
    final article = widget.article;

    final appBarTitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 17.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.55,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
          );

    if (article == null) {
      return Scaffold(
        backgroundColor: palette.cream,
        appBar: AppBar(
          backgroundColor: palette.cream,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(strings.articles, style: appBarTitleStyle),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Divider(height: 1, thickness: 1, color: palette.border),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InfoPanel(
                      icon: Icons.menu_book_outlined,
                      title: strings.articles,
                      message: localizedCopy(
                        context,
                        'Please open the article from the list.',
                        'براہِ کرم فہرست سے مضمون کھولیں۔',
                      ),
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      label: strings.back,
                      onPressed: () => context.go(Routes.articles),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final languageCode = Localizations.localeOf(context).languageCode;
    final baseScale = MediaQuery.textScalerOf(context).scale(1.0);
    final summary = article.summary(languageCode);
    final paragraphs = article.paragraphs(languageCode);

    final categoryStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: colors.secondary,
            height: 1.5,
          )
        : theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: colors.secondary,
          );

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.78,
          )
        : theme.textTheme.headlineSmall?.copyWith(
            fontSize: 23,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.38,
            letterSpacing: -0.3,
          );

    final summaryStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: colors.primary,
            height: 1.88,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontSize: 16.5,
            fontWeight: FontWeight.w500,
            color: colors.primary,
            height: 1.65,
          );

    final paragraphStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.5,
            fontWeight: FontWeight.w400,
            color: palette.inkPrimary,
            height: 2.0,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            fontSize: 16.5,
            color: palette.inkPrimary,
            height: 1.85,
          );

    Widget header = Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [palette.cardGradientStart, palette.cardGradientEnd],
        ),
        border: Border.all(
          color: palette.border.withValues(alpha: isDark ? 0.9 : 0.95),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -40,
            top: -40,
            child: GeometricMotif(
              size: 158,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (article.category.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: palette.navySoft,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: colors.secondary.withValues(
                          alpha: isDark ? 0.28 : 0.16,
                        ),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: palette.gold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            article.category,
                            style: categoryStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                Text(
                  article.title(languageCode),
                  style: titleStyle,
                ),
                if (summary.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: palette.sageSoft.withValues(
                        alpha: isDark ? 0.56 : 0.65,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Stack(
                      children: [
                        PositionedDirectional(
                          start: 0,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: 3.5,
                            color: colors.primary.withValues(alpha: 0.78),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            16,
                            12,
                            14,
                            12,
                          ),
                          child: Text(summary, style: summaryStyle),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    if (!reduceMotion) {
      header = header
          .animate()
          .fadeIn(
            duration: const Duration(milliseconds: 340),
            curve: NaseehaTheme.easeCalm,
          )
          .slideY(
            begin: 0.03,
            end: 0,
            duration: const Duration(milliseconds: 340),
            curve: NaseehaTheme.easeCalm,
          );
    }

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: AppBar(
        backgroundColor: palette.cream,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(strings.articles, style: appBarTitleStyle),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: palette.surfaceElevated,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: palette.border, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: localizedCopy(
                      context,
                      'Smaller text',
                      'چھوٹا متن',
                    ),
                    constraints: const BoxConstraints.tightFor(
                      width: 40,
                      height: 38,
                    ),
                    padding: EdgeInsets.zero,
                    iconSize: 19,
                    color: palette.inkPrimary,
                    disabledColor: palette.inkMuted.withValues(alpha: 0.45),
                    onPressed: _scale > 0.9
                        ? () => setState(() => _scale -= 0.15)
                        : null,
                    icon: const Icon(Icons.text_decrease_rounded),
                  ),
                  Container(width: 1, height: 18, color: palette.border),
                  IconButton(
                    tooltip: localizedCopy(
                      context,
                      'Larger text',
                      'بڑا متن',
                    ),
                    constraints: const BoxConstraints.tightFor(
                      width: 40,
                      height: 38,
                    ),
                    padding: EdgeInsets.zero,
                    iconSize: 19,
                    color: palette.inkPrimary,
                    disabledColor: palette.inkMuted.withValues(alpha: 0.45),
                    onPressed: _scale < 1.6
                        ? () => setState(() => _scale += 0.15)
                        : null,
                    icon: const Icon(Icons.text_increase_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: palette.border),
        ),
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
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 38),
                children: [
                  header,
                  const SizedBox(height: 24),
                  for (final paragraph in paragraphs) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: SelectableText(
                        paragraph,
                        style: paragraphStyle,
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  if (article.quranReference.isNotEmpty ||
                      article.hadithReference.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 34,
                            height: 1,
                            color: palette.gold.withValues(alpha: 0.42),
                          ),
                          const SizedBox(width: 8),
                          Transform.rotate(
                            angle: 0.785398,
                            child: Container(
                              width: 5.5,
                              height: 5.5,
                              decoration: BoxDecoration(
                                color: palette.gold.withValues(alpha: 0.75),
                                borderRadius: BorderRadius.circular(1.2),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 34,
                            height: 1,
                            color: palette.gold.withValues(alpha: 0.42),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  if (article.quranReference.isNotEmpty)
                    ReferenceCard(
                      icon: Icons.menu_book_rounded,
                      title: localizedCopy(
                        context,
                        'Qur’an reference',
                        'قرآنی حوالہ',
                      ),
                      text: article.quranReference,
                      isGold: false,
                    ),
                  if (article.hadithReference.isNotEmpty)
                    ReferenceCard(
                      icon: Icons.auto_stories_outlined,
                      title: localizedCopy(
                        context,
                        'Hadith reference',
                        'حدیث کا حوالہ',
                      ),
                      text: article.hadithReference,
                      isGold: true,
                    ),
                  const SizedBox(height: 10),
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