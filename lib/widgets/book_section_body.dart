import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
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
      const SizedBox(height: 22),
    ];

    if (library.isLoading(section) && !library.hasLoaded(section)) {
      children.add(
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
      );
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
      for (final book in books) {
        children
          ..add(_BookCard(book: book, icon: widget.icon))
          ..add(const SizedBox(height: 10));
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
      children: children,
    );
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({required this.book, required this.icon});

  final LibraryBook book;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final author = book.author(languageCode);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(Routes.bookDetail, extra: book),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _Cover(url: book.hasCover ? book.coverUrl : null, icon: icon),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title(languageCode),
                      style: theme.textTheme.titleMedium?.copyWith(height: 1.5),
                    ),
                    if (author.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(author, style: theme.textTheme.bodyMedium),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cover extends StatelessWidget {
  const _Cover({required this.url, required this.icon});

  final String? url;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    Widget fallback() => Container(
      color: colors.primary.withValues(alpha: 0.1),
      child: Icon(icon, color: colors.primary),
    );
    return SizedBox(
      width: 52,
      height: 70,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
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