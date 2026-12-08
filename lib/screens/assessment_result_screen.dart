import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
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

    // Group the answered questions by category, keeping the original order.
    final groups = <String, List<QuestionModel>>{};
    for (final question in assessment.questions) {
      if (assessment.answerFor(question.id) != null) {
        groups.putIfAbsent(question.category, () => []).add(question);
      }
    }

    return Scaffold(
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
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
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
                const SizedBox(height: 22),
                if (groups.isEmpty) ...[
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
                    icon: Icons.lightbulb_outline,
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
                  for (final entry in groups.entries) ...[
                    _CategoryCard(
                      title: QuestionCategory.label(entry.key, languageCode),
                      questions: entry.value,
                      assessment: assessment,
                      languageCode: languageCode,
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
                const SizedBox(height: 12),
                SafetyBanner(message: strings.safetyNote),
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
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.title,
    required this.questions,
    required this.assessment,
    required this.languageCode,
  });

  final String title;
  final List<QuestionModel> questions;
  final AssessmentProvider assessment;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final count = questions.length;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          localizedCopy(
            context,
            '$count answered',
            '$count کے جواب دیے',
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < questions.length; i++) ...[
            if (i > 0) const Divider(height: 28),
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
    final followUp = question.followUp(languageCode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.text(languageCode),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          answerLabel,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.primary,
            height: 1.6,
          ),
        ),
        if (followUp.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            '${localizedCopy(context, 'Talk about it', 'بات چیت کے لیے')}: $followUp',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
        ],
      ],
    );
  }
}