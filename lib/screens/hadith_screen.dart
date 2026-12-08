import 'package:flutter/material.dart';

import '../services/library_service.dart';
import '../widgets/book_section_body.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final title = localizedCopy(context, 'Hadith', 'حدیث');
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(title)),
      body: SafeArea(
        child: BookSectionBody(
          section: LibraryService.hadithSection,
          icon: Icons.auto_stories_outlined,
          title: title,
          subtitle: localizedCopy(
            context,
            'Hadith books, listed by name.',
            'احادیث کی کتابیں، نام کے ساتھ۔',
          ),
          emptyTitle: localizedCopy(
            context,
            'Books coming soon',
            'کتابیں جلد دستیاب ہوں گی',
          ),
          emptyMessage: localizedCopy(
            context,
            'Hadith books will appear here once they have been added and reviewed.',
            'احادیث کی کتابیں شامل اور جائزہ مکمل ہونے کے بعد یہاں نظر آئیں گی۔',
          ),
        ),
      ),
    );
  }
}