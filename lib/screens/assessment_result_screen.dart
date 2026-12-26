import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/question_model.dart';
import '../providers/assessment_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';
import '../widgets/screen_header.dart';

class ReadinessResultScreen extends StatelessWidget {
  const ReadinessResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final assessment = context.watch<AssessmentProvider>();
    final languageCode = Localizations.localeOf(context).languageCode;
    final palette = NaseehaTheme.palette(context);
    final reduceMotion = NaseehaTheme.reduceMotion(context);

    // Group the answered questions by category, keeping the original order.
    final groups = <String, List<QuestionModel>>{};
    for (final question in assessment.questions) {
      if (assessment.answerFor(question.id) != null) {
        groups.putIfAbsent(question.category, () => []).add(question);
      }
    }

    final entries = groups.entries.toList();

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(
        title: Text(
          localizedCopy(context, 'Reflection summary', 'غور و فکر کا خلاصہ'),
        ),
      ),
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
                  icon: Icons.summarize_outlined,
                  title: localizedCopy(
                    context,
                    'Your reflection',
                    'آپ کا غور و فکر',
                  ),
                  subtitle: localizedCopy(
                    context,
                    'Your answers by topic, with questions to talk about together.',
                    'موضوع کے لحاظ سے آپ کے جوابات، اور مل کر بات کرنے کے سوالات۔',
                  ),
                ),
                const SizedBox(height: 20),
                if (entries.isEmpty) ...[
                  InfoPanel(
                    icon: Icons.inbox_outlined,
                    title: localizedCopy(
                      context,
                      'No answers yet',
                      'ابھی کوئی جواب نہیں',
                    ),
                    message: localizedCopy(
                      context,
                      'Answer a few questions and your summary will appear here.',
                      'چند سوالات کے جواب دیں تو آپ کا خلاصہ یہاں نظر آئے گا۔',
                    ),
                  ),
                ] else ...[
                  InfoPanel(
                    icon: Icons.lightbulb_outline_rounded,
                    title: localizedCopy(
                      context,
                      'A conversation starter',
                      'گفتگو کا ایک آغاز',
                    ),
                    message: localizedCopy(
                      context,
                      'This is not a score and it does not decide anyone’s suitability. Open each topic to see your answers and questions you can talk through with your partner, family or a trusted counselor.',
                      'یہ کوئی اسکور نہیں اور یہ کسی کی موزونیت کا فیصلہ نہیں کرتا۔ ہر موضوع کھول کر اپنے جوابات اور وہ سوالات دیکھیں جن پر آپ اپنے ساتھی، خاندان یا کسی قابلِ اعتماد مشیر سے بات کر سکتے ہیں۔',
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (var i = 0; i < entries.length; i++) ...[
                    _buildCategoryItem(
                      title: QuestionCategory.label(
                        entries[i].key,
                        languageCode,
                      ),
                      questions: entries[i].value,
                      assessment: assessment,
                      languageCode: languageCode,
                      index: i,
                      reduceMotion: reduceMotion,
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
                const SizedBox(height: 10),
                SafetyBanner(message: strings.safetyNote),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: strings.back,
                  onPressed: () => context.go(Routes.nikahReadiness),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem({
    required String title,
    required List<QuestionModel> questions,
    required AssessmentProvider assessment,
    required String languageCode,
    required int index,
    required bool reduceMotion,
  }) {
    final card = _CategoryCard(
      title: title,
      questions: questions,
      assessment: assessment,
      languageCode: languageCode,
      index: index,
    );

    if (reduceMotion) return card;

    return card
        .animate(delay: Duration(milliseconds: 50 * index.clamp(0, 7)))
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.035,
          end: 0,
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.title,
    required this.questions,
    required this.assessment,
    required this.languageCode,
    required this.index,
  });

  final String title;
  final List<QuestionModel> questions;
  final AssessmentProvider assessment;
  final String languageCode;
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = languageCode == 'ur';
    final count = questions.length;

    // Cycle calm architectural brand tones across topic accordions.
    final (badgeBg, accentColor, badgeIcon) = switch (index % 3) {
      0 => (palette.sageSoft, colors.primary, Icons.balance_outlined),
      1 => (palette.navySoft, colors.secondary, Icons.layers_outlined),
      _ => (palette.goldSoft, palette.gold, Icons.forum_outlined),
    };

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleMedium?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
          );

    final countStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 12.8,
            fontWeight: FontWeight.w600,
            color: accentColor,
            height: 1.5,
          )
        : theme.textTheme.labelSmall?.copyWith(
            fontSize: 12,
            color: accentColor,
            fontWeight: FontWeight.w600,
          );

    return Container(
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
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(18, 2, 18, 20),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          iconColor: accentColor,
          collapsedIconColor: palette.inkMuted,
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: accentColor.withValues(alpha: isDark ? 0.28 : 0.16),
                width: 1,
              ),
            ),
            child: Icon(badgeIcon, size: 22, color: accentColor),
          ),
          title: Text(title, style: titleStyle),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: badgeBg.withValues(alpha: isDark ? 0.72 : 0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  localizedCopy(
                    context,
                    '$count answered',
                    '$count کے جواب دیے',
                  ),
                  style: countStyle,
                ),
              ),
            ),
          ),
          children: [
            Divider(color: palette.border, height: 22),
            for (var i = 0; i < questions.length; i++) ...[
              if (i > 0) Divider(color: palette.border, height: 28),
              _AnswerEntry(
                question: questions[i],
                answerLabel:
                    questions[i]
                        .optionById(assessment.answerFor(questions[i].id))
                        ?.label(languageCode) ??
                    '',
                languageCode: languageCode,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AnswerEntry extends StatelessWidget {
  const _AnswerEntry({
    required this.question,
    required this.answerLabel,
    required this.languageCode,
  });

  final QuestionModel question;
  final String answerLabel;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = languageCode == 'ur';
    final followUp = question.followUp(languageCode);

    final questionStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.75,
          )
        : theme.textTheme.titleSmall?.copyWith(
            fontSize: 15,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
            height: 1.5,
          );

    final answerStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 1.7,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w600,
            height: 1.5,
          );

    final followUpStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.2,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.82,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkSecondary,
            height: 1.58,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question.text(languageCode), style: questionStyle),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: palette.sageSoft.withValues(alpha: isDark ? 0.65 : 0.72),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: colors.primary.withValues(alpha: isDark ? 0.28 : 0.16),
              width: 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.check_circle_outline_rounded,
                  size: 18,
                  color: colors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(answerLabel, style: answerStyle),
              ),
            ],
          ),
        ),
        if (followUp.isNotEmpty) ...[
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: palette.goldSoft.withValues(alpha: isDark ? 0.42 : 0.55),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: palette.gold.withValues(alpha: isDark ? 0.24 : 0.18),
                width: 1,
              ),
            ),
            child: Stack(
              children: [
                PositionedDirectional(
                  start: 0,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 3.5,
                    color: palette.gold.withValues(alpha: isDark ? 0.7 : 0.62),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(15, 11, 13, 11),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          Icons.forum_outlined,
                          size: 17,
                          color: palette.gold,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${localizedCopy(context, 'Talk about it', 'بات چیت کے لیے')}: $followUp',
                          style: followUpStyle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
