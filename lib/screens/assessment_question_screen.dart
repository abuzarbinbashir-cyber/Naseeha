import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/question_model.dart';
import '../providers/assessment_provider.dart';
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
    final strings = AppLocalizations.of(context)!;
    final assessment = context.watch<AssessmentProvider>();
    final question = assessment.currentQuestion;

    if (question == null || !assessment.hasAssessment) {
      return Scaffold(
        appBar: NaseehaAppBar(title: Text(strings.assessment)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizedCopy(
                    context,
                    'Please open the reflection from the start.',
                    'براہِ کرم جائزہ شروع سے کھولیں۔',
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: strings.back,
                  onPressed: () => context.go(Routes.nikahReadiness),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final languageCode = Localizations.localeOf(context).languageCode;
    final selected = assessment.answerFor(question.id);
    final number = assessment.currentIndex + 1;
    final total = assessment.total;
    final why = question.why(languageCode);

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.assessment)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: number / total,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  localizedCopy(
                    context,
                    'Question $number of $total',
                    'سوال $number از $total',
                  ),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Chip(
                    label: Text(
                      QuestionCategory.label(question.category, languageCode),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Text(
                      question.text(languageCode),
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(height: 1.6),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final option in question.options) ...[
                  _ChoiceTile(
                    label: option.label(languageCode),
                    selected: selected == option.id,
                    onTap: assessment.isSaving
                        ? null
                        : () => _choose(context, assessment, option.id),
                  ),
                  const SizedBox(height: 10),
                ],
                if (why.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: ExpansionTile(
                      shape: const Border(),
                      collapsedShape: const Border(),
                      leading: Icon(
                        Icons.lightbulb_outline,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(
                        localizedCopy(
                          context,
                          'Why this question matters',
                          'یہ سوال کیوں اہم ہے',
                        ),
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      expandedCrossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          why,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(height: 1.6),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 18),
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
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        if (assessment.isFirst) {
                          context.pop();
                        } else {
                          assessment.back();
                        }
                      },
                      child: Text(strings.back),
                    ),
                    if (selected == null)
                      TextButton(
                        onPressed: assessment.isSaving
                            ? null
                            : () => _goNext(context, assessment),
                        child: Text(
                          localizedCopy(
                            context,
                            'Skip for now',
                            'فی الحال چھوڑیں',
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: selected ? colors.primary.withValues(alpha: 0.1) : null,
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: selected ? colors.primary : colors.outline,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(height: 1.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}