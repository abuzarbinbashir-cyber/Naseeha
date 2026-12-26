import 'package:material_ui/material_ui.dart';

import '../config/theme.dart';
import '../services/library_service.dart';
import '../widgets/book_section_body.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final title = localizedCopy(context, 'Hadith', 'حدیث');

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(title: Text(title)),
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: isDark
                  ? const [
                      Color(0xFF0B1220),
                      Color(0xFF0E1D23),
                      Color(0xFF0B1220),
                    ]
                  : const [
                      Color(0xFFFBF8F1),
                      Color(0xFFF3F6F1),
                      Color(0xFFF9F5EB),
                    ],
            ),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                bottom: -90,
                start: -90,
                child: Opacity(
                  opacity: isDark ? 0.3 : 0.42,
                  child: GeometricMotif(
                    size: 240,
                    color: isDark ? palette.gold : colors.primary,
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
