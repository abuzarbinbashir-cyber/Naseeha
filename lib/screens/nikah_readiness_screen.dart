import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/assessment_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';
import '../widgets/screen_header.dart';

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
      builder: (dialogContext) => AlertDialog(
        title: Text(
          localizedCopy(dialogContext, 'Start again?', 'دوبارہ شروع کریں؟'),
        ),
        content: Text(
          localizedCopy(
            dialogContext,
            'Your earlier answers stay saved, but you will begin a new reflection.',
            'آپ کے پچھلے جوابات محفوظ رہیں گے، لیکن آپ نئے سرے سے آغاز کریں گے۔',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppLocalizations.of(dialogContext)!.back),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              localizedCopy(dialogContext, 'Start again', 'دوبارہ شروع کریں'),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) await _begin(retake: true);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final assessment = context.watch<AssessmentProvider>();
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.assessment)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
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
            const SizedBox(height: 22),
            ..._content(context, assessment),
          ],
        ),
      ),
    );
  }

  List<Widget> _content(BuildContext context, AssessmentProvider assessment) {
    final strings = AppLocalizations.of(context)!;

    if (assessment.isLoading && !assessment.hasLoaded) {
      return const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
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

    return [
      _CountCard(
        count: '$total',
        caption: localizedCopy(
          context,
          'reflection prompts',
          'غور و فکر کے سوالات',
        ),
      ),
      const SizedBox(height: 18),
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
      const SizedBox(height: 18),
      SafetyBanner(message: strings.safetyNote),
      const SizedBox(height: 22),
      if (assessment.isCompleted) ...[
        PrimaryButton(
          label: localizedCopy(
            context,
            'View my summary',
            'میرا خلاصہ دیکھیں',
          ),
          onPressed: () => context.push(Routes.assessmentResult),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: _starting ? null : _confirmRetake,
          child: Text(
            localizedCopy(context, 'Start again', 'دوبارہ شروع کریں'),
          ),
        ),
      ] else ...[
        if (answered > 0) ...[
          Text(
            localizedCopy(
              context,
              '$answered of $total answered',
              '$total میں سے $answered کے جوابات محفوظ ہیں',
            ),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 10),
        ],
        PrimaryButton(
          label: answered > 0
              ? strings.continueLabel
              : localizedCopy(context, 'Begin', 'آغاز کریں'),
          isLoading: _starting,
          onPressed: () => _begin(),
        ),
      ],
    ];
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({required this.count, required this.caption});

  final String count;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Row(
          children: [
            Text(
              count,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                caption,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}