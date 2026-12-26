import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/checkin_model.dart';
import '../providers/checkin_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';
import '../widgets/screen_header.dart';
import '../widgets/state_blocks.dart';

/// A short private reflection, saved once per day.
class DailyCheckInScreen extends StatefulWidget {
  const DailyCheckInScreen({super.key});

  @override
  State<DailyCheckInScreen> createState() => _DailyCheckInScreenState();
}

class _DailyCheckInScreenState extends State<DailyCheckInScreen> {
  static const _levelEn = [
    'Far apart',
    'A little distant',
    'Okay',
    'Close',
    'Very close',
  ];
  static const _levelUr = ['دوری', 'کچھ فاصلہ', 'ٹھیک', 'قریب', 'بہت قریب'];

  final _gratitude = TextEditingController();
  final _positive = TextEditingController();
  final _concern = TextEditingController();
  final _improvement = TextEditingController();
  double _level = 3;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  Future<void> _init() async {
    if (!mounted) return;
    final provider = context.read<CheckInProvider>();
    await provider.load(force: true);
    if (!mounted) return;
    final today = provider.today;
    if (today != null) {
      setState(() {
        _level = (today.connectionLevel ?? 3).toDouble();
        _gratitude.text = today.gratitude;
        _positive.text = today.positive;
        _concern.text = today.concern;
        _improvement.text = today.improvement;
      });
    }
  }

  @override
  void dispose() {
    _gratitude.dispose();
    _positive.dispose();
    _concern.dispose();
    _improvement.dispose();
    super.dispose();
  }

  String _levelLabel(BuildContext context, int level) =>
      localizedCopy(context, _levelEn[level - 1], _levelUr[level - 1]);

  Future<void> _save() async {
    final ok = await context.read<CheckInProvider>().save(
      level: _level.round(),
      gratitude: _gratitude.text.trim(),
      positive: _positive.text.trim(),
      concern: _concern.text.trim(),
      improvement: _improvement.text.trim(),
    );
    if (!mounted) return;
    final message = ok
        ? localizedCopy(context, 'Check-in saved.', 'حال احوال محفوظ ہو گیا۔')
        : AppLocalizations.of(context)!.somethingWentWrong;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final checkIns = context.watch<CheckInProvider>();
    final level = _level.round();

    final children = <Widget>[
      ScreenHeader(
        icon: Icons.wb_sunny_outlined,
        title: localizedCopy(context, 'Daily check-in', 'روزانہ حال احوال'),
        subtitle: localizedCopy(
          context,
          'A quiet moment to reflect, saved privately.',
          'غور و فکر کا ایک پُرسکون لمحہ، نجی طور پر محفوظ۔',
        ),
      ),
      const SizedBox(height: 22),
    ];

    if (checkIns.isLoading && !checkIns.hasLoaded) {
      children.add(const LoadingBlock());
    } else if (checkIns.hasError && !checkIns.hasLoaded) {
      children.add(ErrorBlock(onRetry: _init));
    } else {
      if (checkIns.streak > 0) {
        children
          ..add(
            Text(
              localizedCopy(
                context,
                '${checkIns.streak}-day streak',
                '${checkIns.streak} دن مسلسل',
              ),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          )
          ..add(const SizedBox(height: 14));
      }
      children.addAll([
        InfoPanel(
          icon: Icons.lock_outline,
          title: localizedCopy(context, 'Private to you', 'صرف آپ کے لیے'),
          message: localizedCopy(
            context,
            'Your notes are saved to your own account. Other app users cannot see them.',
            'آپ کے نوٹس آپ کے اپنے اکاؤنٹ میں محفوظ ہوتے ہیں۔ ایپ کے دوسرے صارفین انہیں نہیں دیکھ سکتے۔',
          ),
        ),
        const SizedBox(height: 18),
        Text(
          localizedCopy(
            context,
            'How close do you feel today?',
            'آج آپ خود کو کتنا قریب محسوس کرتے ہیں؟',
          ),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Slider(
          value: _level,
          min: 1,
          max: 5,
          divisions: 4,
          label: _levelLabel(context, level),
          onChanged: (value) => setState(() => _level = value),
        ),
        Center(
          child: Text(
            _levelLabel(context, level),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: 18),
        _NoteField(
          controller: _gratitude,
          label: localizedCopy(
            context,
            'Something I am grateful for',
            'کوئی بات جس کے لیے شکر گزار ہوں',
          ),
        ),
        _NoteField(
          controller: _positive,
          label: localizedCopy(
            context,
            'Something that went well',
            'آج کی کوئی اچھی بات',
          ),
        ),
        _NoteField(
          controller: _concern,
          label: localizedCopy(
            context,
            'Something that worried me',
            'کوئی بات جس نے پریشان کیا',
          ),
        ),
        _NoteField(
          controller: _improvement,
          label: localizedCopy(
            context,
            'One thing I would like to improve',
            'ایک چیز جسے بہتر بنانا چاہتا ہوں',
          ),
        ),
        const SizedBox(height: 6),
        PrimaryButton(
          label: checkIns.today == null
              ? localizedCopy(context, 'Save check-in', 'حال احوال محفوظ کریں')
              : localizedCopy(
                  context,
                  'Update today’s check-in',
                  'آج کا حال احوال اپ ڈیٹ کریں',
                ),
          isLoading: checkIns.isSaving,
          onPressed: _save,
        ),
      ]);

      final history = checkIns.recent.take(7).toList();
      if (history.isNotEmpty) {
        children
          ..add(const SizedBox(height: 28))
          ..add(
            Text(
              localizedCopy(context, 'Recent check-ins', 'حالیہ حال احوال'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          )
          ..add(const SizedBox(height: 12));
        for (final entry in history) {
          children
            ..add(_HistoryCard(entry: entry, levelLabel: _levelLabel))
            ..add(const SizedBox(height: 10));
        }
      }

      children
        ..add(const SizedBox(height: 18))
        ..add(
          SafetyBanner(
            message: strings.emergencyTitle,
            onTap: () => context.push(Routes.emergency),
          ),
        );
    }

    return Scaffold(
      appBar: NaseehaAppBar(
        title: Text(localizedCopy(context, 'Daily check-in', 'روزانہ حال احوال')),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _NoteField extends StatelessWidget {
  const _NoteField({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        minLines: 2,
        maxLines: 4,
        maxLength: 500,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(labelText: label, alignLabelWithHint: true),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.entry, required this.levelLabel});

  final CheckInModel entry;
  final String Function(BuildContext, int) levelLabel;

  @override
  Widget build(BuildContext context) {
    final date = DateTime.tryParse(entry.date);
    final title = date == null
        ? entry.date
        : DateFormat('d MMM yyyy').format(date);
    final level = entry.connectionLevel;
    final notes = <MapEntry<String, String>>[
      MapEntry(
        localizedCopy(context, 'Grateful for', 'شکر گزاری'),
        entry.gratitude,
      ),
      MapEntry(
        localizedCopy(context, 'Went well', 'اچھی بات'),
        entry.positive,
      ),
      MapEntry(
        localizedCopy(context, 'Worried about', 'پریشانی'),
        entry.concern,
      ),
      MapEntry(
        localizedCopy(context, 'To improve', 'بہتری'),
        entry.improvement,
      ),
    ].where((n) => n.value.isNotEmpty).toList();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(title),
        subtitle: level == null ? null : Text(levelLabel(context, level)),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: notes.isEmpty
            ? [
                Text(
                  localizedCopy(context, 'No notes.', 'کوئی نوٹ نہیں۔'),
                ),
              ]
            : [
                for (final note in notes) ...[
                  Text(
                    note.key,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    note.value,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
      ),
    );
  }
}