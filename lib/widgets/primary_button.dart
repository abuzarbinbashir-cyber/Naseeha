import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../config/theme.dart';

class PrimaryButton extends StatefulWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final hasCallback = widget.onPressed != null;
    final canTap = hasCallback && !widget.isLoading;
    final showActiveStyle = hasCallback || widget.isLoading;

    final startColor = colors.primary;
    final endColor = Color.lerp(
      colors.primary,
      isDark ? const Color(0xFF2E7D5E) : const Color(0xFF0C3A1E),
      isDark ? 0.3 : 0.45,
    )!;

    final textColor = showActiveStyle ? colors.onPrimary : palette.inkMuted;
    final textStyle = (isUrdu
            ? NaseehaTheme.urduBody(
                context,
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                color: textColor,
                height: 1.5,
              )
            : theme.textTheme.labelLarge?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: textColor,
                letterSpacing: 0.1,
                height: 1.25,
              )) ??
        TextStyle(color: textColor, fontWeight: FontWeight.w600);

    return Semantics(
      button: true,
      enabled: canTap,
      label: widget.label,
      child: AnimatedScale(
        scale: (_pressed && canTap) ? 0.985 : 1,
        duration: NaseehaTheme.motionFast,
        curve: NaseehaTheme.easeCalm,
        child: AnimatedContainer(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 54),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
            gradient: showActiveStyle
                ? LinearGradient(
                    begin: AlignmentDirectional.topStart,
                    end: AlignmentDirectional.bottomEnd,
                    colors: [startColor, endColor],
                  )
                : null,
            color: showActiveStyle ? null : palette.surfaceMuted,
            border: Border.all(
              color: showActiveStyle
                  ? colors.primary.withValues(alpha: isDark ? 0.25 : 0.12)
                  : palette.border,
              width: 1,
            ),
            boxShadow: showActiveStyle && !_pressed
                ? [
                    BoxShadow(
                      color: colors.primary.withValues(
                        alpha: isDark ? 0.18 : 0.22,
                      ),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                      spreadRadius: -6,
                    ),
                  ]
                : const [],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
              splashColor: colors.onPrimary.withValues(alpha: 0.14),
              highlightColor: colors.onPrimary.withValues(alpha: 0.08),
              onHighlightChanged: _setPressed,
              onTap: canTap
                  ? () {
                      HapticFeedback.lightImpact();
                      widget.onPressed?.call();
                    }
                  : null,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: isUrdu ? 12 : 14,
                ),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: NaseehaTheme.motionFast,
                    switchInCurve: NaseehaTheme.easeCalm,
                    switchOutCurve: NaseehaTheme.easeCalm,
                    child: widget.isLoading
                        ? SizedBox(
                            key: const ValueKey('loading'),
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.3,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                colors.onPrimary,
                              ),
                            ),
                          )
                        : Text(
                            widget.label,
                            key: ValueKey('label_${widget.label}'),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textStyle,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
