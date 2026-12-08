import 'package:flutter/material.dart';

import '../services/library_service.dart';
import '../widgets/book_section_body.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class ReadBeforeMarriageScreen extends StatelessWidget {
  const ReadBeforeMarriageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final title = localizedCopy(
      context,
      'Read before marriage',
      'شادی سے پہلے پڑھیں',
    );
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(title)),
      body: SafeArea(
        child: BookSectionBody(
          section: LibraryService.readBeforeMarriageSection,
          icon: Icons.local_library_outlined,
          title: title,
          subtitle: localizedCopy(
            context,
            'Books to help you prepare for married life.',
            'ازدواجی زندگی کی تیاری کے لیے کتابیں۔',
          ),
          emptyTitle: localizedCopy(
            context,
            'Books coming soon',
            'کتابیں جلد دستیاب ہوں گی',
          ),
          emptyMessage: localizedCopy(
            context,
            'Books will appear here once they have been added and reviewed.',
            'کتابیں شامل اور جائزہ مکمل ہونے کے بعد یہاں نظر آئیں گی۔',
          ),
        ),
      ),
    );
  }
}