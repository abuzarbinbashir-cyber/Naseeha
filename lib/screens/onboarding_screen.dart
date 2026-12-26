import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/language_selector.dart';
import '../widgets/localized_copy.dart';
import '../widgets/primary_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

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
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 2.0,
          )
        : theme.textTheme.displaySmall?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
          );

    final secondaryBtnTextStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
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
                    Color(0xFF0E1D23),
                    Color(0xFF0B1220),
                  ]
                : const [
                    Color(0xFFFBF8F1),
                    Color(0xFFF3F6F1),
                    Color(0xFFF8F2E5),
                  ],
          ),
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              top: -70,
              end: -80,
              child: Opacity(
                opacity: isDark ? 0.45 : 0.6,
                child: GeometricMotif(
                  size: 250,
                  color: isDark ? palette.gold : colors.primary,
                ),
              ),
            ),
            PositionedDirectional(
              bottom: -90,
              start: -90,
              child: Opacity(
                opacity: isDark ? 0.35 : 0.45,
                child: GeometricMotif(
                  size: 240,
                  color: isDark ? colors.primary : colors.secondary,
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: palette.surfaceElevated.withValues(
                              alpha: isDark ? 0.8 : 0.88,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: palette.border,
                              width: 1,
                            ),
                            boxShadow: NaseehaTheme.softShadow(context),
                          ),
                          child: const LanguageSelector(),
                        )
                            .animate()
                            .fadeIn(
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            )
                            .slideY(
                              begin: -0.08,
                              end: 0,
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            ),
                        const SizedBox(height: 28),
                        // Calm circular medallion framing the Naseeha motif.
                        Container(
                          width: 122,
                          height: 122,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: palette.surfaceElevated,
                            border: Border.all(
                              color: palette.gold.withValues(
                                alpha: isDark ? 0.32 : 0.28,
                              ),
                              width: 1.2,
                            ),
                            boxShadow: NaseehaTheme.softShadow(
                              context,
                              strong: true,
                            ),
                          ),
                          child: Center(
                                                        child: NaseehaTheme.reduceMotion(context)
                                ? GeometricMotif(
                                    size: 98,
                                    color: colors.primary,
                                  )
                                : GeometricMotif(
                                    size: 98,
                                    color: colors.primary,
                                  )
                                    .animate(
                                      onPlay: (controller) =>
                                          controller.repeat(reverse: true),
                                    )
                                    .scale(
                                      begin: const Offset(0.96, 0.96),
                                      end: const Offset(1.03, 1.03),
                                      duration: const Duration(
                                        milliseconds: 2800,
                                      ),
                                      curve: NaseehaTheme.easeGentle,
                                    ),

                          ),
                        )
                            .animate(delay: const Duration(milliseconds: 80))
                            .fadeIn(
                              duration: const Duration(milliseconds: 420),
                              curve: NaseehaTheme.easeCalm,
                            )
                            .scale(
                              begin: const Offset(0.9, 0.9),
                              end: const Offset(1.0, 1.0),
                              duration: const Duration(milliseconds: 460),
                              curve: NaseehaTheme.easeCalm,
                            ),
                        const SizedBox(height: 14),
                        Text(
                          strings.appTitle,
                          textAlign: TextAlign.center,
                          style: titleStyle,
                        )
                            .animate(delay: const Duration(milliseconds: 140))
                            .fadeIn(
                              duration: const Duration(milliseconds: 400),
                              curve: NaseehaTheme.easeCalm,
                            )
                            .slideY(
                              begin: 0.08,
                              end: 0,
                              duration: const Duration(milliseconds: 400),
                              curve: NaseehaTheme.easeCalm,
                            ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 28,
                              height: 1,
                              color: palette.gold.withValues(alpha: 0.5),
                            ),
                            const SizedBox(width: 7),
                            Transform.rotate(
                              angle: 0.785398,
                              child: Container(
                                width: 5.5,
                                height: 5.5,
                                decoration: BoxDecoration(
                                  color: palette.gold.withValues(alpha: 0.78),
                                  borderRadius: BorderRadius.circular(1.2),
                                ),
                              ),
                            ),
                            const SizedBox(width: 7),
                            Container(
                              width: 28,
                              height: 1,
                              color: palette.gold.withValues(alpha: 0.5),
                            ),
                          ],
                        )
                            .animate(delay: const Duration(milliseconds: 190))
                            .fadeIn(
                              duration: const Duration(milliseconds: 380),
                              curve: NaseehaTheme.easeCalm,
                            ),
                        const SizedBox(height: 24),
                        InfoPanel(
                          icon: Icons.spa_outlined,
                          title: strings.welcomeTitle,
                          message: localizedCopy(
                            context,
                            'A calm, private space for thoughtful guidance and a more peaceful family life.',
                            'سوچ سمجھ کر رہنمائی اور پُرسکون خاندانی زندگی کے لیے ایک نجی اور پُرسکون جگہ۔',
                          ),
                        ),
                        const SizedBox(height: 22),
                        PrimaryButton(
                          label: strings.continueLabel,
                          onPressed: () => context.push(Routes.signup),
                        )
                            .animate(delay: const Duration(milliseconds: 260))
                            .fadeIn(
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            )
                            .slideY(
                              begin: 0.06,
                              end: 0,
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () => context.push(Routes.login),
                            style: TextButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                              backgroundColor: palette.surfaceElevated.withValues(
                                alpha: isDark ? 0.55 : 0.72,
                              ),
                              foregroundColor: palette.inkPrimary,
                              side: BorderSide(
                                color: palette.borderStrong,
                                width: 1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  NaseehaTheme.radiusMd,
                                ),
                              ),
                              textStyle: secondaryBtnTextStyle,
                            ),
                            child: Text(
                              strings.signIn,
                              style: secondaryBtnTextStyle,
                            ),
                          ),
                        )
                            .animate(delay: const Duration(milliseconds: 320))
                            .fadeIn(
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            )
                            .slideY(
                              begin: 0.06,
                              end: 0,
                              duration: const Duration(milliseconds: 360),
                              curve: NaseehaTheme.easeCalm,
                            ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
