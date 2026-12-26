import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import 'geometric_motif.dart';

class InfoPanel extends StatelessWidget {
  const InfoPanel({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.child,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleLarge?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
          );

    final messageStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.85,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            color: palette.inkSecondary,
            height: 1.6,
          );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusLg),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [palette.cardGradientStart, palette.cardGradientEnd],
        ),
        border: Border.all(
          color: palette.border.withValues(alpha: isDark ? 0.9 : 0.95),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          PositionedDirectional(
            end: -36,
            top: -36,
            child: GeometricMotif(
              size: 144,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          // Subtle directional accent bar aligned to reading start (flips for RTL).
          PositionedDirectional(
            start: 0,
            top: 22,
            bottom: 22,
            child: Container(
              width: 3.5,
              decoration: BoxDecoration(
                borderRadius: const BorderRadiusDirectional.only(
                  topEnd: Radius.circular(4),
                  bottomEnd: Radius.circular(4),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.primary,
                    palette.gold.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 22, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: palette.sageSoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: colors.primary.withValues(alpha: isDark ? 0.25 : 0.14),
                      width: 1,
                    ),
                  ),
                  child: Icon(icon, size: 24, color: colors.primary),
                ),
                const SizedBox(height: 16),
                Text(title, style: titleStyle),
                const SizedBox(height: 8),
                Text(message, style: messageStyle),
                if (child != null) ...[
                  const SizedBox(height: 18),
                  child!,
                ],
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.03,
          end: 0,
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}
