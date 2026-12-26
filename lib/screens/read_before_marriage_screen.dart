import 'package:material_ui/material_ui.dart';

import '../config/theme.dart';
import '../services/library_service.dart';
import '../widgets/book_section_body.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class ReadBeforeMarriageScreen extends StatelessWidget {
  const ReadBeforeMarriageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final title = localizedCopy(
      context,
      'Read before marriage',
      'شادی سے پہلے پڑھیں',
    );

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
                      Color(0xFF101E30),
                      Color(0xFF0B1220),
                    ]
                  : const [
                      Color(0xFFFBF8F1),
                      Color(0xFFF1F4F8),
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
                  opacity: isDark ? 0.32 : 0.44,
                  child: GeometricMotif(
                    size: 240,
                    color: isDark ? palette.gold : colors.secondary,
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
