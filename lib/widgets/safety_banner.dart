import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';

class SafetyBanner extends StatelessWidget {
  const SafetyBanner({super.key, required this.message, this.onTap});

  final String message;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final accent = palette.danger;
    final containerBg = palette.dangerSoft;
    final borderColor = accent.withValues(alpha: isDark ? 0.34 : 0.22);
    final iconBg = accent.withValues(alpha: isDark ? 0.18 : 0.1);
    final inkColor = theme.colorScheme.onErrorContainer;

    final messageStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
            color: inkColor,
            height: 1.78,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: inkColor,
            fontWeight: FontWeight.w500,
            height: 1.55,
          );

    return Semantics(
      button: onTap != null,
      child: Container(
        decoration: BoxDecoration(
          color: containerBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: palette.shadowColor.withValues(alpha: isDark ? 0.18 : 0.035),
              blurRadius: 14,
              offset: const Offset(0, 6),
              spreadRadius: -4,
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            splashColor: accent.withValues(alpha: 0.1),
            highlightColor: accent.withValues(alpha: 0.05),
            child: Stack(
              children: [
                PositionedDirectional(
                  start: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 4,
                    color: accent.withValues(alpha: isDark ? 0.72 : 0.6),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 16, 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: iconBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.health_and_safety_outlined,
                          size: 22,
                          color: accent,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(message, style: messageStyle),
                      ),
                      if (onTap != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          isRtl
                              ? Icons.chevron_left_rounded
                              : Icons.chevron_right_rounded,
                          size: 22,
                          color: accent.withValues(alpha: 0.8),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(
          duration: const Duration(milliseconds: 280),
          curve: NaseehaTheme.easeCalm,
        );
  }
}
