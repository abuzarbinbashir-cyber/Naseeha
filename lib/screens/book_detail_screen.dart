import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/library_book_model.dart';
import '../utils/open_link.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_header.dart';

class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({super.key, required this.book});

  final LibraryBook? book;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final book = this.book;

    if (book == null) {
      return Scaffold(
        appBar: NaseehaAppBar(title: Text(localizedCopy(context, 'Book', 'کتاب'))),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizedCopy(
                    context,
                    'Please open the book from the list.',
                    'براہِ کرم فہرست سے کتاب کھولیں۔',
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: strings.back,
                  onPressed: () => context.go(Routes.home),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final languageCode = Localizations.localeOf(context).languageCode;
    final description = book.description(languageCode);
    final author = book.author(languageCode);

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(localizedCopy(context, 'Book', 'کتاب'))),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                ScreenHeader(
                  icon: Icons.menu_book_outlined,
                  title: book.title(languageCode),
                  subtitle: author,
                ),
                const SizedBox(height: 22),
                if (description.isNotEmpty) ...[
                  InfoPanel(
                    icon: Icons.info_outline,
                    title: localizedCopy(
                      context,
                      'About this book',
                      'اس کتاب کے بارے میں',
                    ),
                    message: description,
                  ),
                  const SizedBox(height: 18),
                ],
                PrimaryButton(
                  label: book.hasFile
                      ? localizedCopy(context, 'Read now', 'ابھی پڑھیں')
                      : localizedCopy(context, 'Coming soon', 'جلد دستیاب'),
                  onPressed: book.hasFile
                      ? () => openExternalLink(context, book.fileUrl)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}