import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../providers/assessment_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';
import '../widgets/screen_header.dart';
import '../widgets/state_blocks.dart';

class ReadinessIntroScreen extends StatefulWidget {
  const ReadinessIntroScreen({super.key});

  @override
  State<ReadinessIntroScreen> createState() => _ReadinessIntroScreenState();
}

class _ReadinessIntroScreenState extends State<ReadinessIntroScreen> {
  bool _starting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<AssessmentProvider>().load(force: true);
    });
  }

  Future<void> _begin({bool retake = false}) async {
    final assessment = context.read<AssessmentProvider>();
    setState(() => _starting = true);
    try {
      if (retake) {
        await assessment.retake();
      } else {
        await assessment.start();
      }
      if (mounted) context.push(Routes.assessmentQuestion);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.somethingWentWrong),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<void> _confirmRetake() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        final colors = theme.colorScheme;
        final palette = NaseehaTheme.palette(dialogContext);
        final isUrdu =
            Localizations.localeOf(dialogContext).languageCode == 'ur';

        final titleStyle = isUrdu
            ? NaseehaTheme.urduBody(
                dialogContext,
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: palette.inkPrimary,
                height: 1.65,
              )
            : theme.textTheme.titleLarge?.copyWith(
                color: palette.inkPrimary,
                fontWeight: FontWeight.w700,
              );

        final bodyStyle = isUrdu
            ? NaseehaTheme.urduBody(
                dialogContext,
                fontSize: 14.8,
                fontWeight: FontWeight.w400,
                color: palette.inkSecondary,
                height: 1.85,
              )
            : theme.textTheme.bodyMedium?.copyWith(
                color: palette.inkSecondary,
                height: 1.58,
              );

        final actionTextStyle = isUrdu
            ? NaseehaTheme.urduBody(
                dialogContext,
                fontSize: 14.2,
                fontWeight: FontWeight.w600,
                height: 1.45,
              )
            : theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600);

        return AlertDialog(
          backgroundColor: palette.surfaceElevated,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NaseehaTheme.radiusXl),
            side: BorderSide(color: palette.border, width: 1),
          ),
          icon: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: palette.sageSoft,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: colors.primary.withValues(alpha: 0.18),
                width: 1,
              ),
            ),
            child: Icon(
              Icons.restart_alt_rounded,
              color: colors.primary,
              size: 24,
            ),
          ),
          title: Text(
            localizedCopy(dialogContext, 'Start again?', 'دوبارہ شروع کریں؟'),
            textAlign: TextAlign.center,
            style: titleStyle,
          ),
          content: Text(
            localizedCopy(
              dialogContext,
              'Your earlier answers stay saved, but you will begin a new reflection.',
              'آپ کے پچھلے جوابات محفوظ رہیں گے، لیکن آپ نئے سرے سے آغاز کریں گے۔',
            ),
            textAlign: TextAlign.center,
            style: bodyStyle,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actionsPadding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              style: TextButton.styleFrom(
                foregroundColor: palette.inkSecondary,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(NaseehaTheme.radiusSm),
                ),
              ),
              child: Text(
                AppLocalizations.of(dialogContext)!.back,
                style: actionTextStyle?.copyWith(color: palette.inkSecondary),
              ),
            ),
            const SizedBox(width: 6),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 46),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(NaseehaTheme.radiusSm),
                ),
              ),
              child: Text(
                localizedCopy(dialogContext, 'Start again', 'دوبارہ شروع کریں'),
                style: actionTextStyle?.copyWith(color: colors.onPrimary),
              ),
            ),
          ],
        );
      },
    );
    if (confirmed == true) await _begin(retake: true);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final assessment = context.watch<AssessmentProvider>();
    final palette = NaseehaTheme.palette(context);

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
                ScreenHeader(
                  icon: Icons.balance_outlined,
                  title: strings.assessment,
                  subtitle: localizedCopy(
                    context,
                    'A private space to reflect on the conversations that matter to you.',
                    'اہم گفتگوؤں پر غور کرنے کے لیے ایک نجی جگہ۔',
                  ),
                ),
                const SizedBox(height: 20),
                ..._content(context, assessment),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _content(BuildContext context, AssessmentProvider assessment) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;

    if (assessment.isLoading && !assessment.hasLoaded) {
      return const [LoadingBlock()];
    }

    if (assessment.error != null && !assessment.hasLoaded) {
      return [
        InfoPanel(
          icon: Icons.cloud_off_outlined,
          title: strings.somethingWentWrong,
          message: localizedCopy(
            context,
            'We could not load the reflection. Please check your connection and try again.',
            'جائزہ لوڈ نہیں ہو سکا۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
          onPressed: () => assessment.load(force: true),
        ),
      ];
    }

    if (assessment.questions.isEmpty) {
      return [
        InfoPanel(
          icon: Icons.pending_outlined,
          title: localizedCopy(
            context,
            'Questions are not ready yet',
            'سوالات ابھی تیار نہیں',
          ),
          message: strings.assessmentPending,
        ),
      ];
    }

    final total = assessment.total;
    final answered = assessment.answeredCount;

    final progressLabelStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.8,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 1.55,
          )
        : theme.textTheme.labelLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w600,
          );

    final secondaryActionStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: _starting ? palette.inkMuted : palette.inkPrimary,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(
            color: _starting ? palette.inkMuted : palette.inkPrimary,
            fontWeight: FontWeight.w600,
          );

    Widget countCard = _CountCard(
      count: '$total',
      caption: localizedCopy(
        context,
        'reflection prompts',
        'غور و فکر کے سوالات',
      ),
      answered: answered > 0 ? answered : null,
      total: answered > 0 ? total : null,
      reduceMotion: reduceMotion,
    );

    if (!reduceMotion) {
      countCard = countCard
          .animate(delay: const Duration(milliseconds: 70))
          .fadeIn(
            duration: NaseehaTheme.motionBase,
            curve: NaseehaTheme.easeCalm,
          )
          .slideY(
            begin: 0.04,
            end: 0,
            duration: NaseehaTheme.motionBase,
            curve: NaseehaTheme.easeCalm,
          );
    }

    Widget ctaBlock;
    if (assessment.isCompleted) {
      ctaBlock = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            label: localizedCopy(
              context,
              'View my summary',
              'میرا خلاصہ دیکھیں',
            ),
            onPressed: () => context.push(Routes.assessmentResult),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _starting ? null : _confirmRetake,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: palette.inkPrimary,
              disabledForegroundColor: palette.inkMuted,
              backgroundColor: palette.surfaceElevated.withValues(
                alpha: isDark ? 0.55 : 0.85,
              ),
              side: BorderSide(color: palette.borderStrong, width: 1.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
              ),
            ),
            child: Text(
              localizedCopy(context, 'Start again', 'دوبارہ شروع کریں'),
              style: secondaryActionStyle,
            ),
          ),
        ],
      );
    } else {
      ctaBlock = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (answered > 0) ...[
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: palette.sageSoft,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: colors.primary.withValues(alpha: isDark ? 0.28 : 0.16),
                    width: 1,
                  ),
                ),
                child: Text(
                  localizedCopy(
                    context,
                    '$answered of $total answered',
                    '$total میں سے $answered کے جوابات محفوظ ہیں',
                  ),
                  textAlign: TextAlign.center,
                  style: progressLabelStyle,
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          PrimaryButton(
            label: answered > 0
                ? strings.continueLabel
                : localizedCopy(context, 'Begin', 'آغاز کریں'),
            isLoading: _starting,
            onPressed: () => _begin(),
          ),
        ],
      );
    }

    if (!reduceMotion) {
      ctaBlock = ctaBlock
          .animate(delay: const Duration(milliseconds: 140))
          .fadeIn(
            duration: NaseehaTheme.motionBase,
            curve: NaseehaTheme.easeCalm,
          )
          .slideY(
            begin: 0.04,
            end: 0,
            duration: NaseehaTheme.motionBase,
            curve: NaseehaTheme.easeCalm,
          );
    }

    return [
      countCard,
      const SizedBox(height: 16),
      InfoPanel(
        icon: Icons.verified_user_outlined,
        title: localizedCopy(
          context,
          'Your pace, your privacy',
          'آپ کی رفتار، آپ کی رازداری',
        ),
        message: localizedCopy(
          context,
          'There is no score and no verdict. Your answers are saved to your own account so you can pause and come back, and they are meant to help you start good conversations.',
          'نہ کوئی اسکور ہے نہ کوئی فیصلہ۔ آپ کے جوابات آپ کے اپنے اکاؤنٹ میں محفوظ ہوتے ہیں تاکہ آپ رک کر واپس آ سکیں، اور ان کا مقصد اچھی گفتگو کا آغاز ہے۔',
        ),
      ),
      const SizedBox(height: 16),
      SafetyBanner(message: strings.safetyNote),
      const SizedBox(height: 22),
      ctaBlock,
    ];
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.count,
    required this.caption,
    this.answered,
    this.total,
    this.reduceMotion = false,
  });

  final String count;
  final String caption;
  final int? answered;
  final int? total;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final hasProgress = answered != null && total != null && total! > 0;
    final progressValue =
        hasProgress ? (answered! / total!).clamp(0.0, 1.0) : 0.0;

    final captionStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.5,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleMedium?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
          );

    return Container(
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
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -34,
            top: -34,
            child: GeometricMotif(
              size: 122,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: palette.sageSoft,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: colors.primary.withValues(
                        alpha: isDark ? 0.3 : 0.16,
                      ),
                      width: 1.1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      count,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontSize: 26,
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(caption, style: captionStyle),
                      if (hasProgress) ...[
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: reduceMotion ? progressValue : 0,
                              end: progressValue,
                            ),
                            duration: reduceMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 520),
                            curve: NaseehaTheme.easeCalm,
                            builder: (context, value, _) =>
                                LinearProgressIndicator(
                                  value: value,
                                  minHeight: 6,
                                  backgroundColor: palette.surfaceMuted,
                                  color: colors.primary,
                                ),
                          ),
                        ),
                      ] else ...[
                        const SizedBox(height: 8),
                        Container(
                          width: 34,
                          height: 2.5,
                          decoration: BoxDecoration(
                            color: palette.gold.withValues(
                              alpha: isDark ? 0.65 : 0.55,
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
