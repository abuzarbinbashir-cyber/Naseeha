import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import 'geometric_motif.dart';
import 'info_panel.dart';
import 'localized_copy.dart';
import 'primary_button.dart';

/// Centered spinner shown while a list is loading.
class LoadingBlock extends StatelessWidget {
  const LoadingBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 52),
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: palette.surfaceElevated,
            shape: BoxShape.circle,
            border: Border.all(color: palette.border, width: 1),
            boxShadow: NaseehaTheme.softShadow(context),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
                            NaseehaTheme.reduceMotion(context)
                  ? GeometricMotif(
                      size: 56,
                      color: palette.gold,
                    )
                  : GeometricMotif(
                      size: 56,
                      color: palette.gold,
                    )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .scale(
                        begin: const Offset(0.92, 0.92),
                        end: const Offset(1.06, 1.06),
                        duration: const Duration(milliseconds: 1400),
                        curve: NaseehaTheme.easeGentle,
                      ),

              SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  strokeCap: StrokeCap.round,
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ).animate().fadeIn(
              duration: NaseehaTheme.motionBase,
              curve: NaseehaTheme.easeCalm,
            ),
      ),
    );
  }
}

/// Friendly error message with a "Try again" button.
class ErrorBlock extends StatelessWidget {
  const ErrorBlock({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoPanel(
          icon: Icons.cloud_off_outlined,
          title: strings.somethingWentWrong,
          message: localizedCopy(
            context,
            'We could not load this. Please check your connection and try again.',
            'یہ لوڈ نہیں ہو سکا۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
          ),
        ),
        const SizedBox(height: 18),
        PrimaryButton(
          label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
          onPressed: onRetry,
        )
            .animate(delay: const Duration(milliseconds: 90))
            .fadeIn(
              duration: NaseehaTheme.motionBase,
              curve: NaseehaTheme.easeCalm,
            )
            .slideY(
              begin: 0.04,
              end: 0,
              duration: NaseehaTheme.motionBase,
              curve: NaseehaTheme.easeCalm,
            ),
      ],
    );
  }
}
