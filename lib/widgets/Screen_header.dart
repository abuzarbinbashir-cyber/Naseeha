import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import 'geometric_motif.dart';

/// Soft green header card used at the top of feature screens.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final bgStart = isDark ? const Color(0xFF132A24) : palette.sageSoft;
    final bgEnd = isDark ? palette.surfaceElevated : palette.surfaceTinted;
    final borderColor = colors.primary.withValues(alpha: isDark ? 0.24 : 0.12);

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.headlineSmall?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          );

    final subtitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.8,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.85,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            color: palette.inkSecondary,
            height: 1.58,
          );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusLg),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [bgStart, bgEnd],
        ),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -34,
            top: -38,
            child: GeometricMotif(
              size: 164,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          // Whispered decorative glow anchored behind the icon badge.
          PositionedDirectional(
            start: -28,
            top: -28,
            child: IgnorePointer(
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      colors.primary.withValues(alpha: isDark ? 0.14 : 0.08),
                      colors.primary.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: palette.surfaceElevated.withValues(
                          alpha: isDark ? 0.72 : 0.88,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: colors.primary.withValues(
                            alpha: isDark ? 0.28 : 0.14,
                          ),
                          width: 1,
                        ),
                      ),
                      child: Icon(icon, size: 24, color: colors.primary),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 30,
                      height: 2.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: palette.gold.withValues(alpha: isDark ? 0.65 : 0.55),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(title, style: titleStyle),
                const SizedBox(height: 8),
                Text(subtitle, style: subtitleStyle),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: 340),
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.035,
          end: 0,
          duration: const Duration(milliseconds: 340),
          curve: NaseehaTheme.easeCalm,
        );
  }
}
