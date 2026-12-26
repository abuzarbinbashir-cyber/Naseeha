import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/library_book_model.dart';
import '../providers/library_provider.dart';
import 'info_panel.dart';
import 'localized_copy.dart';
import 'primary_button.dart';
import 'screen_header.dart';

/// The body of a book list screen (used by Hadith and Read before marriage).
/// Loads the books of one [section] and shows them by name.
class BookSectionBody extends StatefulWidget {
  const BookSectionBody({
    super.key,
    required this.section,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.emptyTitle,
    required this.emptyMessage,
  });

  final String section;
  final IconData icon;
  final String title;
  final String subtitle;
  final String emptyTitle;
  final String emptyMessage;

  @override
  State<BookSectionBody> createState() => _BookSectionBodyState();
}

class _BookSectionBodyState extends State<BookSectionBody> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<LibraryProvider>().loadBooks(widget.section, force: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final library = context.watch<LibraryProvider>();
    final section = widget.section;
    final books = library.booksFor(section);

    final children = <Widget>[
      ScreenHeader(
        icon: widget.icon,
        title: widget.title,
        subtitle: widget.subtitle,
      ),
      const SizedBox(height: 20),
    ];

    if (library.isLoading(section) && !library.hasLoaded(section)) {
      for (var i = 0; i < 4; i++) {
        children
          ..add(const _BookSkeletonCard())
          ..add(const SizedBox(height: 12));
      }
    } else if (library.hasError(section) && !library.hasLoaded(section)) {
      children.addAll([
        InfoPanel(
          icon: Icons.cloud_off_outlined,
          title: strings.somethingWentWrong,
          message: localizedCopy(
            context,
            'We could not load this list. Please check your connection and try again.',
            'یہ فہرست لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
          onPressed: () => library.loadBooks(section, force: true),
        ),
      ]);
    } else if (books.isEmpty) {
      children.add(
        InfoPanel(
          icon: Icons.pending_outlined,
          title: widget.emptyTitle,
          message: widget.emptyMessage,
        ),
      );
    } else {
      for (var i = 0; i < books.length; i++) {
        children
          ..add(
            _BookCard(
              book: books[i],
              icon: widget.icon,
              index: i,
            ),
          )
          ..add(const SizedBox(height: 12));
      }
    }

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
      children: children,
    );
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.book,
    required this.icon,
    required this.index,
  });

  final LibraryBook book;
  final IconData icon;
  final int index;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final isUrdu = languageCode == 'ur';
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final author = book.author(languageCode);

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleMedium?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
            height: 1.4,
          );

    final authorStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: palette.inkMuted,
            height: 1.6,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkMuted,
            height: 1.4,
          );

    final card = Container(
      decoration: BoxDecoration(
        color: palette.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: palette.border.withValues(alpha: isDark ? 0.88 : 0.92),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push(Routes.bookDetail, extra: book),
          borderRadius: BorderRadius.circular(20),
          splashColor: colors.primary.withValues(alpha: 0.08),
          highlightColor: colors.primary.withValues(alpha: 0.04),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _Cover(url: book.hasCover ? book.coverUrl : null, icon: icon),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title(languageCode),
                        style: titleStyle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (author.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          author,
                          style: authorStyle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: palette.surfaceMuted,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isRtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    size: 20,
                    color: palette.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (reduceMotion) return card;

    return card
        .animate(delay: Duration(milliseconds: 45 * index.clamp(0, 8)))
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.05,
          end: 0,
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.url, required this.icon});

  final String? url;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget fallback() => DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [
                palette.sageSoft,
                palette.navySoft.withValues(alpha: isDark ? 0.9 : 0.7),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Subtle clothbound book spine detail aligned to reading start.
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 5,
                  color: colors.primary.withValues(alpha: isDark ? 0.45 : 0.28),
                ),
              ),
              Center(
                child: Icon(icon, size: 22, color: colors.primary),
              ),
            ],
          ),
        );

    return Container(
      width: 56,
      height: 76,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: palette.border.withValues(alpha: 0.9),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: palette.shadowColor.withValues(alpha: isDark ? 0.28 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: -2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: url == null
            ? fallback()
            : CachedNetworkImage(
                imageUrl: url!,
                fit: BoxFit.cover,
                placeholder: (_, _) => fallback(),
                errorWidget: (_, _, _) => fallback(),
              ),
      ),
    );
  }
}

class _BookSkeletonCard extends StatelessWidget {
  const _BookSkeletonCard();

  @override
  Widget build(BuildContext context) {
    final palette = NaseehaTheme.palette(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final bone = palette.surfaceMuted;
    final shimmerColor = isDark
        ? palette.border.withValues(alpha: 0.7)
        : palette.surfaceElevated.withValues(alpha: 0.9);

    final skeleton = Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.surfaceElevated,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.border, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 76,
            decoration: BoxDecoration(
              color: bone,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 15,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: bone,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 13,
                  width: 150,
                  decoration: BoxDecoration(
                    color: bone,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: bone,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );

    if (reduceMotion) return skeleton;

    return skeleton
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(
          duration: const Duration(milliseconds: 1300),
          color: shimmerColor,
        );
  }
}
