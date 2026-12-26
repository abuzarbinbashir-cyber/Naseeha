import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/geometric_motif.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final strings = AppLocalizations.of(context)!;

    final titleStyle = isUrdu
        ? NaseehaTheme.urduDisplay(
            context,
            fontSize: 34,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 2.0,
          )
        : theme.textTheme.displaySmall?.copyWith(
            fontSize: 30,
            color: colors.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          );

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: isDark
                ? const [
                    Color(0xFF0B1220),
                    Color(0xFF0F2024),
                    Color(0xFF0B1220),
                  ]
                : const [
                    Color(0xFFF9F5EB),
                    Color(0xFFEEF4EE),
                    Color(0xFFF6F0E2),
                  ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Soft atmospheric geometric accents in opposite corners.
            PositionedDirectional(
              top: -90,
              end: -90,
              child: Opacity(
                opacity: isDark ? 0.55 : 0.65,
                child: GeometricMotif(
                  size: 300,
                  color: isDark ? palette.gold : colors.primary,
                ),
              ),
            ),
            PositionedDirectional(
              bottom: -100,
              start: -100,
              child: Opacity(
                opacity: isDark ? 0.45 : 0.55,
                child: GeometricMotif(
                  size: 280,
                  color: isDark ? colors.primary : palette.navySoft,
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Concentric breathing emblem containing the 8-point star motif.
                    SizedBox(
                      width: 210,
                      height: 210,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                                                    Builder(
                            builder: (context) {
                              final ring = Container(
                                width: 204,
                                height: 204,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: palette.gold.withValues(
                                      alpha: isDark ? 0.18 : 0.22,
                                    ),
                                    width: 1,
                                  ),
                                  gradient: RadialGradient(
                                    colors: [
                                      colors.primary.withValues(
                                        alpha: isDark ? 0.16 : 0.08,
                                      ),
                                      colors.primary.withValues(alpha: 0),
                                    ],
                                  ),
                                ),
                              );
                              return NaseehaTheme.reduceMotion(context)
                                  ? ring
                                  : ring
                                      .animate(
                                        onPlay: (controller) =>
                                            controller.repeat(reverse: true),
                                      )
                                      .scale(
                                        begin: const Offset(0.95, 0.95),
                                        end: const Offset(1.04, 1.04),
                                        duration: const Duration(
                                          milliseconds: 2600,
                                        ),
                                        curve: NaseehaTheme.easeGentle,
                                      );
                            },
                          ),

                          Container(
                            width: 148,
                            height: 148,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: palette.surfaceElevated.withValues(
                                alpha: isDark ? 0.85 : 0.92,
                              ),
                              border: Border.all(
                                color: palette.borderStrong.withValues(
                                  alpha: isDark ? 0.7 : 0.65,
                                ),
                                width: 1,
                              ),
                              boxShadow: NaseehaTheme.softShadow(
                                context,
                                strong: true,
                              ),
                            ),
                            child: Center(
                              child: NaseehaTheme.reduceMotion(context)
                                  ? GeometricMotif(
                                      size: 118,
                                      color: colors.primary,
                                    )
                                  : GeometricMotif(
                                      size: 118,
                                      color: colors.primary,
                                    )
                                      .animate(
                                        onPlay: (controller) =>
                                            controller.repeat(),
                                      )
                                      .rotate(
                                        begin: 0,
                                        end: 1,
                                        duration: const Duration(seconds: 40),
                                      ),
                            ),
                          )
                              .animate()
                              .fadeIn(
                                duration: const Duration(milliseconds: 520),
                                curve: NaseehaTheme.easeCalm,
                              )
                              .scale(
                                begin: const Offset(0.88, 0.88),
                                end: const Offset(1.0, 1.0),
                                duration: const Duration(milliseconds: 640),
                                curve: NaseehaTheme.easeCalm,
                              ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      strings.appTitle,
                      textAlign: TextAlign.center,
                      style: titleStyle,
                    )
                        .animate(delay: const Duration(milliseconds: 160))
                        .fadeIn(
                          duration: const Duration(milliseconds: 480),
                          curve: NaseehaTheme.easeCalm,
                        )
                        .slideY(
                          begin: 0.14,
                          end: 0,
                          duration: const Duration(milliseconds: 480),
                          curve: NaseehaTheme.easeCalm,
                        ),
                    const SizedBox(height: 10),
                    // Subtle antique-gold geometric divider rule.
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 34,
                          height: 1,
                          color: palette.gold.withValues(alpha: 0.5),
                        ),
                        const SizedBox(width: 8),
                        Transform.rotate(
                          angle: 0.785398,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: palette.gold.withValues(alpha: 0.78),
                              borderRadius: BorderRadius.circular(1.5),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 34,
                          height: 1,
                          color: palette.gold.withValues(alpha: 0.5),
                        ),
                      ],
                    )
                        .animate(delay: const Duration(milliseconds: 280))
                        .fadeIn(
                          duration: const Duration(milliseconds: 420),
                          curve: NaseehaTheme.easeCalm,
                        )
                        .scaleX(
                          begin: 0.4,
                          end: 1.0,
                          duration: const Duration(milliseconds: 460),
                          curve: NaseehaTheme.easeCalm,
                        ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: 112,
                      child: LinearProgressIndicator(
                        minHeight: 3.5,
                        borderRadius: BorderRadius.circular(8),
                        backgroundColor: palette.border.withValues(
                          alpha: isDark ? 0.75 : 0.85,
                        ),
                        color: colors.primary,
                      ),
                    )
                        .animate(delay: const Duration(milliseconds: 360))
                        .fadeIn(
                          duration: const Duration(milliseconds: 400),
                          curve: NaseehaTheme.easeCalm,
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
