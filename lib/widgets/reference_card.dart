import 'package:material_ui/material_ui.dart';

import '../config/theme.dart';

/// Shared Qur’an / Hadith reference callout used by Article and Lesson screens.
class ReferenceCard extends StatelessWidget {
  const ReferenceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
    this.isGold = false,
  });

  final IconData icon;
  final String title;
  final String text;
  final bool isGold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final accent = isGold ? palette.gold : colors.primary;
    final badgeBg = isGold ? palette.goldSoft : palette.sageSoft;

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.6,
          )
        : theme.textTheme.titleSmall?.copyWith(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
          );

    final bodyStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.82,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkSecondary,
            height: 1.6,
          );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: palette.surfaceElevated,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: accent.withValues(alpha: isDark ? 0.28 : 0.18),
            width: 1,
          ),
          boxShadow: NaseehaTheme.softShadow(context),
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 3.5,
                color: accent.withValues(alpha: isDark ? 0.72 : 0.65),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 14, 16, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: badgeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: accent.withValues(alpha: isDark ? 0.3 : 0.18),
                        width: 1,
                      ),
                    ),
                    child: Icon(icon, size: 20, color: accent),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: titleStyle),
                        const SizedBox(height: 4),
                        SelectableText(text, style: bodyStyle),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
