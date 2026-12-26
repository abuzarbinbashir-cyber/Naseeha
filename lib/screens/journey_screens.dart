import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';

class NikahReadinessScreen extends StatelessWidget {
  const NikahReadinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return _JourneyScaffold(
      title: strings.assessment,
      icon: Icons.balance_outlined,
      subtitle: localizedCopy(
        context,
        'A private space to reflect on the conversations that matter to you.',
        'اہم گفتگوؤں پر غور کرنے کے لیے ایک نجی جگہ۔',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _JourneyStat(
            label: '50',
            captionEn: 'reflection prompts',
            captionUr: 'غور و فکر کے سوالات',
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
              'Your answers are not a score or a verdict. The assessment will be available when reviewed questions and secure storage are configured.',
              'آپ کے جوابات کوئی نمبر یا فیصلہ نہیں۔ جائزہ شدہ سوالات اور محفوظ ڈیٹا کی ترتیب کے بعد یہ جائزہ دستیاب ہوگا۔',
            ),
          ),
          const SizedBox(height: 18),
          SafetyBanner(message: strings.safetyNote),
          const SizedBox(height: 22),
          PrimaryButton(
            label: strings.continueLabel,
            onPressed: () => context.push('/assessment/question'),
          ),
        ],
      ),
    );
  }
}

class AssessmentQuestionScreen extends StatefulWidget {
  const AssessmentQuestionScreen({super.key});

  @override
  State<AssessmentQuestionScreen> createState() =>
      _AssessmentQuestionScreenState();
}

class _AssessmentQuestionScreenState extends State<AssessmentQuestionScreen> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final prompt = localizedCopy(
      context,
      'Which areas would you like to reflect on together?',
      'آپ کن معاملات پر مل کر غور کرنا چاہیں گے؟',
    );
    final choices = [
      localizedCopy(context, 'Communication', 'گفتگو'),
      localizedCopy(context, 'Family expectations', 'خاندانی توقعات'),
      localizedCopy(context, 'Finances', 'مالی معاملات'),
      localizedCopy(context, 'Personal boundaries', 'ذاتی حدود'),
    ];
    return _JourneyScaffold(
      title: strings.assessment,
      icon: Icons.format_list_numbered,
      subtitle: localizedCopy(
        context,
        'Question preview · Answers are not saved',
        'سوال کا پیش منظر · جوابات محفوظ نہیں ہوتے',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(value: 0.02, minHeight: 8),
          ),
          const SizedBox(height: 12),
          Text(
            localizedCopy(context, 'Question 1 of 50', 'سوال ۱ از ۵۰'),
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Text(
                prompt,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          const SizedBox(height: 14),
          for (var index = 0; index < choices.length; index++) ...[
            _ChoiceTile(
              label: choices[index],
              selected: _selected == index,
              onTap: () => setState(() => _selected = index),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 12),
          PrimaryButton(
            label: localizedCopy(
              context,
              'Continue preview',
              'پیش منظر جاری رکھیں',
            ),
            onPressed: _selected == null
                ? null
                : () => context.push('/assessment/result'),
          ),
          const SizedBox(height: 10),
          TextButton(onPressed: () => context.pop(), child: Text(strings.back)),
        ],
      ),
    );
  }
}

class AssessmentResultScreen extends StatelessWidget {
  const AssessmentResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _JourneyScaffold(
      title: localizedCopy(context, 'Reflection summary', 'غور و فکر کا خلاصہ'),
      icon: Icons.summarize_outlined,
      subtitle: localizedCopy(
        context,
        'Preview only · no answers were saved',
        'صرف پیش منظر · کوئی جواب محفوظ نہیں ہوا',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _JourneyStat(
            label: '—',
            captionEn: 'No readiness score',
            captionUr: 'تیاری کا کوئی اسکور نہیں',
          ),
          const SizedBox(height: 18),
          InfoPanel(
            icon: Icons.lightbulb_outline,
            title: localizedCopy(
              context,
              'A conversation starter',
              'گفتگو کا ایک آغاز',
            ),
            message: localizedCopy(
              context,
              'This space will offer a private summary after approved questions and scoring guidance are supplied. It will not make a decision about anyone’s suitability.',
              'منظور شدہ سوالات اور اسکورنگ رہنمائی ملنے کے بعد یہاں نجی خلاصہ ہوگا۔ یہ کسی کی موزونیت کا فیصلہ نہیں کرے گا۔',
            ),
          ),
        ],
      ),
    );
  }
}

class ArticleDetailScreen extends StatelessWidget {
  const ArticleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return _JourneyScaffold(
      title: strings.articles,
      icon: Icons.menu_book_outlined,
      subtitle: localizedCopy(context, 'Article preview', 'مضمون کا پیش منظر'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _JourneyStat(
            label: 'N',
            captionEn: 'Naseeha library',
            captionUr: 'نصیحت لائبریری',
          ),
          const SizedBox(height: 18),
          InfoPanel(
            icon: Icons.fact_check_outlined,
            title: localizedCopy(
              context,
              'Reviewed content only',
              'صرف جائزہ شدہ مواد',
            ),
            message: strings.scholarPlaceholder,
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: null,
            icon: const Icon(Icons.bookmark_border),
            label: Text(strings.savedReading),
          ),
        ],
      ),
    );
  }
}

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return _JourneyScaffold(
      title: strings.course,
      icon: Icons.calendar_month_outlined,
      subtitle: localizedCopy(
        context,
        'A 30-day learning journey',
        '۳۰ دن کا سیکھنے کا سفر',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _JourneyStat(
            label: '30',
            captionEn: 'days · content pending review',
            captionUr: 'دن · مواد کا جائزہ باقی',
          ),
          const SizedBox(height: 18),
          InfoPanel(
            icon: Icons.pending_outlined,
            title: localizedCopy(
              context,
              'Course coming soon',
              'کورس جلد دستیاب ہوگا',
            ),
            message: localizedCopy(
              context,
              'Lessons will be added after the course outline and scholar-approved material are supplied.',
              'کورس کا خاکہ اور علماء سے منظور شدہ مواد ملنے پر اسباق شامل ہوں گے۔',
            ),
          ),
          const SizedBox(height: 12),
          for (var day = 1; day <= 3; day++)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('$day')),
                title: Text(localizedCopy(context, 'Day $day', 'دن $day')),
                subtitle: Text(strings.notConfigured),
                trailing: const Icon(Icons.lock_outline),
                enabled: false,
              ),
            ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => context.push('/lesson'),
            child: Text(
              localizedCopy(
                context,
                'Preview lesson screen',
                'سبق کا پیش منظر دیکھیں',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return _JourneyScaffold(
      title: strings.course,
      icon: Icons.auto_stories_outlined,
      subtitle: localizedCopy(context, 'Lesson preview', 'سبق کا پیش منظر'),
      child: InfoPanel(
        icon: Icons.pending_outlined,
        title: localizedCopy(
          context,
          'Lesson content pending',
          'سبق کا مواد دستیاب نہیں',
        ),
        message: strings.scholarPlaceholder,
      ),
    );
  }
}

class CoupleCheckInScreen extends StatefulWidget {
  const CoupleCheckInScreen({super.key});

  @override
  State<CoupleCheckInScreen> createState() => _CoupleCheckInScreenState();
}

class _CoupleCheckInScreenState extends State<CoupleCheckInScreen> {
  double _connection = 3;

  @override
  Widget build(BuildContext context) {
    return _JourneyScaffold(
      title: localizedCopy(context, 'Daily check-in', 'روزانہ حال احوال'),
      icon: Icons.wb_sunny_outlined,
      subtitle: localizedCopy(
        context,
        'Private reflection · not saved',
        'نجی غور و فکر · محفوظ نہیں',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoPanel(
            icon: Icons.forum_outlined,
            title: localizedCopy(
              context,
              'How connected do you feel today?',
              'آج آپ خود کو کتنا قریب محسوس کرتے ہیں؟',
            ),
            message: localizedCopy(
              context,
              'Use this moment to pause and notice how you feel.',
              'ایک لمحہ رک کر اپنے احساسات پر غور کریں۔',
            ),
          ),
          const SizedBox(height: 18),
          Slider(
            value: _connection,
            min: 1,
            max: 5,
            divisions: 4,
            label: '${_connection.round()} / 5',
            onChanged: (value) => setState(() => _connection = value),
          ),
          Text(
            localizedCopy(
              context,
              'This reflection stays on this screen only.',
              'یہ غور و فکر صرف اسی اسکرین تک محدود ہے۔',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class SocialDetoxScreen extends StatefulWidget {
  const SocialDetoxScreen({super.key});

  @override
  State<SocialDetoxScreen> createState() => _SocialDetoxScreenState();
}

class _SocialDetoxScreenState extends State<SocialDetoxScreen> {
  bool _isPaused = false;

  @override
  Widget build(BuildContext context) {
    return _JourneyScaffold(
      title: localizedCopy(
        context,
        'Mindful screen time',
        'اسکرین کا باشعور استعمال',
      ),
      icon: Icons.phonelink_erase_outlined,
      subtitle: localizedCopy(
        context,
        'A gentle digital pause',
        'ڈیجیٹل دنیا سے ایک نرم وقفہ',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _JourneyStat(
            label: '00:00',
            captionEn: 'Session preview · not tracked',
            captionUr: 'سیشن کا پیش منظر · ٹریک نہیں ہوتا',
          ),
          const SizedBox(height: 18),
          InfoPanel(
            icon: Icons.self_improvement_outlined,
            title: localizedCopy(
              context,
              'Choose a moment offline',
              'آف لائن وقت منتخب کریں',
            ),
            message: localizedCopy(
              context,
              'Take a short pause from scrolling and return to what matters to you.',
              'اسکرولنگ سے مختصر وقفہ لیں اور اپنی اہم ترجیحات کی طرف لوٹیں۔',
            ),
          ),
          const SizedBox(height: 18),
          PrimaryButton(
            label: _isPaused
                ? localizedCopy(context, 'Pause started', 'وقفہ شروع ہوگیا')
                : localizedCopy(
                    context,
                    'Start a quiet moment',
                    'پُرسکون وقت شروع کریں',
                  ),
            onPressed: _isPaused
                ? null
                : () => setState(() => _isPaused = true),
          ),
          const SizedBox(height: 10),
          Text(
            localizedCopy(
              context,
              'No activity or screen-time data is collected.',
              'سرگرمی یا اسکرین ٹائم کا ڈیٹا جمع نہیں ہوتا۔',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return _JourneyScaffold(
      title: strings.community,
      icon: Icons.groups_2_outlined,
      subtitle: localizedCopy(
        context,
        'A respectful, private community space',
        'احترام اور رازداری پر مبنی کمیونٹی',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoPanel(
            icon: Icons.shield_outlined,
            title: localizedCopy(
              context,
              'Community guidelines',
              'کمیونٹی کے اصول',
            ),
            message: localizedCopy(
              context,
              'Community participation is not enabled. Privacy, moderation, reporting, and safety workflows must be reviewed before launch.',
              'کمیونٹی میں شرکت فعال نہیں۔ آغاز سے پہلے رازداری، نگرانی، رپورٹنگ اور حفاظتی طریقہ کار کا جائزہ ضروری ہے۔',
            ),
          ),
          const SizedBox(height: 18),
          const _RuleTile(
            icon: Icons.visibility_off_outlined,
            textEn: 'Keep personal stories private',
            textUr: 'ذاتی کہانیوں کو نجی رکھیں',
          ),
          const _RuleTile(
            icon: Icons.volunteer_activism_outlined,
            textEn: 'Respond with care and respect',
            textUr: 'نرمی اور احترام سے جواب دیں',
          ),
          const _RuleTile(
            icon: Icons.flag_outlined,
            textEn: 'Report harmful or unsafe content',
            textUr: 'نقصان دہ یا غیر محفوظ مواد کی رپورٹ کریں',
          ),
          const SizedBox(height: 8),
          Text(strings.safetyNote),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final user = context.watch<AuthProvider?>()?.user;
    return _JourneyScaffold(
      title: strings.profile,
      icon: Icons.person_outline,
      subtitle: localizedCopy(
        context,
        'Your profile and preferences',
        'آپ کا پروفائل اور ترجیحات',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text(
                user?.userMetadata?['full_name'] as String? ?? strings.profile,
              ),
              subtitle: Text(user?.email ?? ''),
            ),
          ),
          const SizedBox(height: 14),
          _RuleTile(
            icon: Icons.bookmark_border,
            textEn: strings.savedReading,
            textUr: strings.savedReading,
          ),
          _RuleTile(
            icon: Icons.privacy_tip_outlined,
            textEn: strings.privacySettings,
            textUr: strings.privacySettings,
          ),
          const SizedBox(height: 14),
          InfoPanel(
            icon: Icons.delete_outline,
            title: localizedCopy(
              context,
              'Account deletion',
              'اکاؤنٹ حذف کرنا',
            ),
            message: localizedCopy(
              context,
              'Deletion will be available after a verified server-side deletion workflow is configured.',
              'تصدیق شدہ سرور سائیڈ حذف کرنے کا طریقہ ترتیب دینے کے بعد یہ سہولت دستیاب ہوگی۔',
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyScaffold extends StatelessWidget {
  const _JourneyScaffold({
    required this.title,
    required this.icon,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final IconData icon;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(title)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          children: [
            _JourneyHeader(icon: icon, title: title, subtitle: subtitle),
            const SizedBox(height: 22),
            child,
          ],
        ),
      ),
    );
  }
}

class _JourneyHeader extends StatelessWidget {
  const _JourneyHeader({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          const PositionedDirectional(
            end: -24,
            top: -30,
            child: GeometricMotif(size: 132),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: colors.primary),
              const SizedBox(height: 14),
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ],
      ),
    );
  }
}

class _JourneyStat extends StatelessWidget {
  const _JourneyStat({
    required this.label,
    required this.captionEn,
    required this.captionUr,
  });

  final String label;
  final String captionEn;
  final String captionUr;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Row(
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                localizedCopy(context, captionEn, captionUr),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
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
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: selected ? colors.primary.withValues(alpha: 0.1) : null,
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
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
                Expanded(child: Text(label)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RuleTile extends StatelessWidget {
  const _RuleTile({
    required this.icon,
    required this.textEn,
    required this.textUr,
  });

  final IconData icon;
  final String textEn;
  final String textUr;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(localizedCopy(context, textEn, textUr)),
      ),
    );
  }
}
