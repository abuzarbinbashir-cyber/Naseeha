import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/question_model.dart';
import '../providers/assessment_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';

class ReadinessQuestionScreen extends StatelessWidget {
  const ReadinessQuestionScreen({super.key});

  void _showError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.somethingWentWrong),
      ),
    );
  }

  Future<void> _choose(
    BuildContext context,
    AssessmentProvider assessment,
    String optionId,
  ) async {
    final saved = await assessment.answer(optionId);
    if (!saved && context.mounted) _showError(context);
  }

  Future<void> _goNext(
    BuildContext context,
    AssessmentProvider assessment,
  ) async {
    if (!assessment.isLast) {
      assessment.next();
      return;
    }
    try {
      await assessment.finish();
      if (context.mounted) context.pushReplacement(Routes.assessmentResult);
    } catch (_) {
      if (context.mounted) _showError(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;
    final assessment = context.watch<AssessmentProvider>();
    final question = assessment.currentQuestion;

    if (question == null || !assessment.hasAssessment) {
      return Scaffold(
        backgroundColor: palette.cream,
        appBar: NaseehaAppBar(title: Text(strings.assessment)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InfoPanel(
                      icon: Icons.balance_outlined,
                      title: strings.assessment,
                      message: localizedCopy(
                        context,
                        'Please open the reflection from the start.',
                        'براہِ کرم جائزہ شروع سے کھولیں۔',
                      ),
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      label: strings.back,
                      onPressed: () => context.go(Routes.nikahReadiness),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final languageCode = Localizations.localeOf(context).languageCode;
    final isUrdu = languageCode == 'ur';
    final selected = assessment.answerFor(question.id);
    final number = assessment.currentIndex + 1;
    final total = assessment.total;
    final progress = (number / total).clamp(0.0, 1.0);
    final why = question.why(languageCode);

    final progressLabelStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.8,
            fontWeight: FontWeight.w600,
            color: palette.inkSecondary,
            height: 1.55,
          )
        : theme.textTheme.labelLarge?.copyWith(
            color: palette.inkSecondary,
            fontWeight: FontWeight.w600,
          );

    final categoryStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: colors.secondary,
            height: 1.5,
          )
        : theme.textTheme.labelMedium?.copyWith(
            color: colors.secondary,
            fontWeight: FontWeight.w600,
          );

    final questionStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.85,
          )
        : theme.textTheme.titleLarge?.copyWith(
            fontSize: 19.5,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            height: 1.5,
            letterSpacing: -0.2,
          );

    final whyTitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.6,
          )
        : theme.textTheme.titleSmall?.copyWith(
            fontSize: 14.5,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
          );

    final whyBodyStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.6,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.85,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkSecondary,
            height: 1.6,
          );

    final footerBtnStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600);

    final questionStage = Column(
      key: ValueKey<String>(question.id),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: palette.navySoft,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: colors.secondary.withValues(alpha: isDark ? 0.28 : 0.16),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: palette.gold,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    QuestionCategory.label(question.category, languageCode),
                    style: categoryStyle,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Elevated prompt card with subtle geometric watermark and start bar.
        Container(
          clipBehavior: Clip.antiAlias,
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
            boxShadow: NaseehaTheme.softShadow(context, strong: true),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                end: -38,
                top: -38,
                child: GeometricMotif(
                  size: 138,
                  color: isDark ? palette.gold : colors.primary,
                ),
              ),
              PositionedDirectional(
                start: 0,
                top: 22,
                bottom: 22,
                child: Container(
                  width: 4,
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
                        palette.gold.withValues(alpha: 0.72),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 22, 24),
                child: Text(
                  question.text(languageCode),
                  style: questionStyle,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        for (var i = 0; i < question.options.length; i++) ...[
          _buildOption(
            option: question.options[i],
            languageCode: languageCode,
            selected: selected == question.options[i].id,
            disabled: assessment.isSaving,
            index: i,
            reduceMotion: reduceMotion,
            onTap: assessment.isSaving
                ? null
                : () => _choose(context, assessment, question.options[i].id),
          ),
          const SizedBox(height: 11),
        ],
        if (why.isNotEmpty) ...[
          const SizedBox(height: 6),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: palette.surfaceElevated,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
                width: 1,
              ),
              boxShadow: NaseehaTheme.softShadow(context),
            ),
            child: Theme(
              data: theme.copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                childrenPadding: const EdgeInsetsDirectional.fromSTEB(
                  18,
                  0,
                  18,
                  18,
                ),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                iconColor: palette.gold,
                collapsedIconColor: palette.inkMuted,
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: palette.goldSoft,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: palette.gold.withValues(alpha: isDark ? 0.3 : 0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.lightbulb_outline_rounded,
                    size: 20,
                    color: palette.gold,
                  ),
                ),
                title: Text(
                  localizedCopy(
                    context,
                    'Why this question matters',
                    'یہ سوال کیوں اہم ہے',
                  ),
                  style: whyTitleStyle,
                ),
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: palette.goldSoft.withValues(
                        alpha: isDark ? 0.45 : 0.55,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(why, style: whyBodyStyle),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(title: Text(strings.assessment)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 34),
              children: [
                // Calm progress header card.
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: palette.surfaceElevated,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: palette.border, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedCopy(
                          context,
                          'Question $number of $total',
                          'سوال $number از $total',
                        ),
                        style: progressLabelStyle,
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween<double>(
                            begin: reduceMotion ? progress : 0,
                            end: progress,
                          ),
                          duration: reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 380),
                          curve: NaseehaTheme.easeCalm,
                          builder: (context, value, _) =>
                              LinearProgressIndicator(
                                value: value,
                                minHeight: 8,
                                backgroundColor: palette.surfaceMuted,
                                color: colors.primary,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                if (reduceMotion)
                  questionStage
                else
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    switchInCurve: NaseehaTheme.easeCalm,
                    switchOutCurve: Curves.easeInCubic,
                    layoutBuilder: (currentChild, previousChildren) => Stack(
                      alignment: AlignmentDirectional.topCenter,
                      children: [
                        ...previousChildren,
                        ?currentChild,
                      ],
                    ),
                    transitionBuilder: (child, animation) {
                      final slide = Tween<Offset>(
                        begin: Offset(isRtl ? -0.035 : 0.035, 0),
                        end: Offset.zero,
                      ).animate(animation);
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: slide,
                          child: child,
                        ),
                      );
                    },
                    child: questionStage,
                  ),
                const SizedBox(height: 22),
                PrimaryButton(
                  label: assessment.isLast
                      ? localizedCopy(
                          context,
                          'See my summary',
                          'میرا خلاصہ دیکھیں',
                        )
                      : strings.continueLabel,
                  isLoading: assessment.isSaving,
                  onPressed: selected == null
                      ? null
                      : () => _goNext(context, assessment),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: TextButton.icon(
                        onPressed: () {
                          if (assessment.isFirst) {
                            context.pop();
                          } else {
                            assessment.back();
                          }
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: palette.inkSecondary,
                          backgroundColor: palette.surfaceElevated.withValues(
                            alpha: isDark ? 0.55 : 0.8,
                          ),
                          side: BorderSide(color: palette.border, width: 1),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              NaseehaTheme.radiusSm,
                            ),
                          ),
                        ),
                        icon: Icon(
                          isRtl
                              ? Icons.chevron_right_rounded
                              : Icons.chevron_left_rounded,
                          size: 20,
                        ),
                        label: Text(
                          strings.back,
                          style: footerBtnStyle?.copyWith(
                            color: palette.inkSecondary,
                          ),
                        ),
                      ),
                    ),
                    if (selected == null) ...[
                      const SizedBox(width: 12),
                      Flexible(
                        child: TextButton(
                          onPressed: assessment.isSaving
                              ? null
                              : () => _goNext(context, assessment),
                          style: TextButton.styleFrom(
                            foregroundColor: palette.inkMuted,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                NaseehaTheme.radiusSm,
                              ),
                            ),
                          ),
                          child: Text(
                            localizedCopy(
                              context,
                              'Skip for now',
                              'فی الحال چھوڑیں',
                            ),
                            style: footerBtnStyle?.copyWith(
                              color: palette.inkMuted,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOption({
    required dynamic option,
    required String languageCode,
    required bool selected,
    required bool disabled,
    required int index,
    required bool reduceMotion,
    required VoidCallback? onTap,
  }) {
    final tile = _ChoiceTile(
      label: option.label(languageCode) as String,
      selected: selected,
      disabled: disabled,
      onTap: onTap,
    );

    if (reduceMotion) return tile;

    return tile
        .animate(delay: Duration(milliseconds: 35 * index.clamp(0, 6)))
        .fadeIn(
          duration: const Duration(milliseconds: 260),
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.03,
          end: 0,
          duration: const Duration(milliseconds: 260),
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _ChoiceTile extends StatefulWidget {
  const _ChoiceTile({
    required this.label,
    required this.selected,
    required this.onTap,
    this.disabled = false,
  });

  final String label;
  final bool selected;
  final bool disabled;
  final VoidCallback? onTap;

  @override
  State<_ChoiceTile> createState() => _ChoiceTileState();
}

class _ChoiceTileState extends State<_ChoiceTile> {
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
    final canTap = widget.onTap != null && !widget.disabled;

    final selectedBg = Color.lerp(
      palette.surfaceElevated,
      palette.sageSoft,
      isDark ? 0.65 : 0.72,
    )!;

    final labelStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15.5,
            fontWeight: widget.selected ? FontWeight.w700 : FontWeight.w400,
            color: widget.selected ? palette.inkPrimary : palette.inkSecondary,
            height: 1.75,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            color: widget.selected ? palette.inkPrimary : palette.inkSecondary,
            fontWeight: widget.selected ? FontWeight.w600 : FontWeight.w400,
            height: 1.5,
          );

    return AnimatedScale(
      scale: (_pressed && canTap) ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: AnimatedContainer(
        duration: NaseehaTheme.motionBase,
        curve: NaseehaTheme.easeCalm,
        decoration: BoxDecoration(
          color: widget.selected ? selectedBg : palette.surfaceElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.selected
                ? colors.primary.withValues(alpha: isDark ? 0.75 : 0.65)
                : palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
            width: widget.selected ? 1.5 : 1,
          ),
          boxShadow: widget.selected
              ? [
                  BoxShadow(
                    color: colors.primary.withValues(
                      alpha: isDark ? 0.16 : 0.1,
                    ),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                    spreadRadius: -4,
                  ),
                ]
              : NaseehaTheme.softShadow(context),
        ),
        clipBehavior: Clip.antiAlias,
        child: Semantics(
          button: true,
          selected: widget.selected,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              splashColor: colors.primary.withValues(alpha: 0.08),
              highlightColor: colors.primary.withValues(alpha: 0.04),
              onHighlightChanged: canTap ? _setPressed : null,
              onTap: canTap
                  ? () {
                      HapticFeedback.selectionClick();
                      widget.onTap?.call();
                    }
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    // Animated custom circular radio indicator.
                    AnimatedContainer(
                      duration: NaseehaTheme.motionFast,
                      curve: NaseehaTheme.easeCalm,
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.selected
                            ? colors.primary.withValues(alpha: 0.14)
                            : Colors.transparent,
                        border: Border.all(
                          color: widget.selected
                              ? colors.primary
                              : palette.borderStrong,
                          width: widget.selected ? 2 : 1.5,
                        ),
                      ),
                      child: Center(
                        child: AnimatedScale(
                          scale: widget.selected ? 1.0 : 0.0,
                          duration: NaseehaTheme.motionFast,
                          curve: NaseehaTheme.easeCalm,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(widget.label, style: labelStyle),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
