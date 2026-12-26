import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/library_book_model.dart';
import '../utils/open_link.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';

class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key, required this.book});

  final LibraryBook? book;

  @override
  Widget build(BuildContext context) {
    final palette = NaseehaTheme.palette(context);
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;
    final book = this.book;

    if (book == null) {
      return Scaffold(
        backgroundColor: palette.cream,
        appBar: NaseehaAppBar(
          title: Text(localizedCopy(context, 'Book', 'کتاب')),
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
                      title: localizedCopy(context, 'Book', 'کتاب'),
                      message: localizedCopy(
                        context,
                        'Please open the book from the list.',
                        'براہِ کرم فہرست سے کتاب کھولیں۔',
                      ),
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      label: strings.back,
                      onPressed: () => context.go(Routes.home),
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
    final description = book.description(languageCode);
    final author = book.author(languageCode);

    Widget heroCard = _BookHeroCard(
      title: book.title(languageCode),
      author: author,
      coverUrl: book.hasCover ? book.coverUrl : null,
      languageCode: languageCode,
    );

    Widget ctaButton = PrimaryButton(
      label: book.hasFile
          ? localizedCopy(context, 'Read now', 'ابھی پڑھیں')
          : localizedCopy(context, 'Coming soon', 'جلد دستیاب'),
      onPressed: book.hasFile
          ? () => openExternalLink(context, book.fileUrl)
          : null,
    );

    if (!reduceMotion) {
      heroCard = heroCard
          .animate()
          .fadeIn(
            duration: const Duration(milliseconds: 360),
            curve: NaseehaTheme.easeCalm,
          )
          .slideY(
            begin: 0.035,
            end: 0,
            duration: const Duration(milliseconds: 360),
            curve: NaseehaTheme.easeCalm,
          );

      ctaButton = ctaButton
          .animate(delay: const Duration(milliseconds: 140))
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

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(
        title: Text(localizedCopy(context, 'Book', 'کتاب')),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
              children: [
                heroCard,
                const SizedBox(height: 20),
                if (description.isNotEmpty) ...[
                  InfoPanel(
                    icon: Icons.info_outline_rounded,
                    title: localizedCopy(
                      context,
                      'About this book',
                      'اس کتاب کے بارے میں',
                    ),
                    message: description,
                  ),
                  const SizedBox(height: 20),
                ],
                // Delicate antique-gold rule grounding the primary action.
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 28,
                        height: 1,
                        color: palette.gold.withValues(alpha: 0.4),
                      ),
                      const SizedBox(width: 7),
                      Transform.rotate(
                        angle: 0.785398,
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: palette.gold.withValues(alpha: 0.72),
                            borderRadius: BorderRadius.circular(1.2),
                          ),
                        ),
                      ),
                      const SizedBox(width: 7),
                      Container(
                        width: 28,
                        height: 1,
                        color: palette.gold.withValues(alpha: 0.4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                ctaButton,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BookHeroCard extends StatelessWidget {
  const _BookHeroCard({
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.languageCode,
  });

  final String title;
  final String author;
  final String? coverUrl;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = languageCode == 'ur';

    final bgStart = isDark ? const Color(0xFF132A24) : palette.sageSoft;
    final bgEnd = isDark ? palette.surfaceElevated : palette.surfaceTinted;

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 19.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.72,
          )
        : theme.textTheme.headlineSmall?.copyWith(
            fontSize: 20,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.25,
            height: 1.35,
          );

    final authorStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
            color: colors.secondary,
            height: 1.65,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: colors.secondary,
            fontWeight: FontWeight.w500,
            height: 1.45,
          );

    Widget fallbackCover() => DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                isDark ? const Color(0xFF173D2D) : const Color(0xFF14532D),
                isDark ? const Color(0xFF14283D) : const Color(0xFF1E3A54),
              ],
            ),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 7,
                  color: Colors.black.withValues(alpha: 0.16),
                ),
              ),
              PositionedDirectional(
                end: -18,
                top: -18,
                child: GeometricMotif(
                  size: 72,
                  color: Color.lerp(palette.gold, Colors.white, 0.3),
                ),
              ),
              const Center(
                child: Icon(
                  Icons.menu_book_outlined,
                  size: 30,
                  color: Color(0xFFFBF8F1),
                ),
              ),
            ],
          ),
        );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [bgStart, bgEnd],
        ),
        border: Border.all(
          color: colors.primary.withValues(alpha: isDark ? 0.24 : 0.14),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context, strong: true),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -42,
            top: -42,
            child: GeometricMotif(
              size: 180,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 84,
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: palette.gold.withValues(alpha: isDark ? 0.36 : 0.3),
                      width: 1.1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: palette.shadowColor.withValues(
                          alpha: isDark ? 0.42 : 0.16,
                        ),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                        spreadRadius: -4,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: coverUrl == null
                        ? fallbackCover()
                        : CachedNetworkImage(
                            imageUrl: coverUrl!,
                            fit: BoxFit.cover,
                            placeholder: (_, _) => fallbackCover(),
                            errorWidget: (_, _, _) => fallbackCover(),
                          ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 30,
                          height: 2.5,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: palette.gold.withValues(
                              alpha: isDark ? 0.72 : 0.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(title, style: titleStyle),
                        if (author.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: palette.surfaceElevated.withValues(
                                alpha: isDark ? 0.68 : 0.85,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: palette.border,
                                width: 1,
                              ),
                            ),
                            child: Text(author, style: authorStyle),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
