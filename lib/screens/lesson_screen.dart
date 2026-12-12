import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/course_model.dart';
import '../providers/course_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_header.dart';

/// One day of the course.
class LessonDetailScreen extends StatelessWidget {
  const LessonDetailScreen({super.key, required this.lesson});

  final LessonModel? lesson;

  Future<void> _toggle(BuildContext context, LessonModel lesson) async {
    final ok = await context.read<CourseProvider>().toggleCompleted(lesson.id);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.somethingWentWrong),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final lesson = this.lesson;

    if (lesson == null) {
      return Scaffold(
        appBar: NaseehaAppBar(title: Text(strings.course)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizedCopy(
                    context,
                    'Please open the lesson from the course.',
                    'براہِ کرم کورس سے سبق کھولیں۔',
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: strings.back,
                  onPressed: () => context.go(Routes.home),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final course = context.watch<CourseProvider>();
    final languageCode = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final done = course.isCompleted(lesson.id);
    final next = course.lessonAfter(lesson);
    final paragraphs = lesson.paragraphs(languageCode);
    final practical = lesson.practicalAction(languageCode);

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.course)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                ScreenHeader(
                  icon: Icons.auto_stories_outlined,
                  title: lesson.title(languageCode),
                  subtitle: localizedCopy(
                    context,
                    'Day ${lesson.orderNumber} of ${course.totalCount}',
                    'دن ${lesson.orderNumber} از ${course.totalCount}',
                  ),
                ),
                const SizedBox(height: 22),
                for (final paragraph in paragraphs) ...[
                  SelectableText(
                    paragraph,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.9),
                  ),
                  const SizedBox(height: 16),
                ],
                if (practical.isNotEmpty) ...[
                  InfoPanel(
                    icon: Icons.task_alt_outlined,
                    title: localizedCopy(
                      context,
                      'Today’s practical step',
                      'آج کا عملی قدم',
                    ),
                    message: practical,
                  ),
                  const SizedBox(height: 16),
                ],
                if (lesson.quranReference.isNotEmpty)
                  _Reference(
                    icon: Icons.menu_book,
                    title: localizedCopy(
                      context,
                      'Qur’an reference',
                      'قرآنی حوالہ',
                    ),
                    text: lesson.quranReference,
                  ),
                if (lesson.hadithReference.isNotEmpty)
                  _Reference(
                    icon: Icons.auto_stories_outlined,
                    title: localizedCopy(
                      context,
                      'Hadith reference',
                      'حدیث کا حوالہ',
                    ),
                    text: lesson.hadithReference,
                  ),
                if (paragraphs.isEmpty) ...[
                  InfoPanel(
                    icon: Icons.pending_outlined,
                    title: localizedCopy(
                      context,
                      'Full lesson coming soon',
                      'مکمل سبق جلد دستیاب ہوگا',
                    ),
                    message: strings.scholarPlaceholder,
                  ),
                  const SizedBox(height: 16),
                ],
                PrimaryButton(
                  label: done
                      ? localizedCopy(
                          context,
                          'Completed. Tap to undo',
                          'مکمل۔ واپس کرنے کے لیے دبائیں',
                        )
                      : localizedCopy(
                          context,
                          'Mark this day as done',
                          'اس دن کو مکمل کریں',
                        ),
                  isLoading: course.isSaving,
                  onPressed: () => _toggle(context, lesson),
                ),
                if (next != null) ...[
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () =>
                        context.pushReplacement(Routes.lesson, extra: next),
                    child: Text(
                      localizedCopy(
                        context,
                        'Next: Day ${next.orderNumber}',
                        'اگلا: دن ${next.orderNumber}',
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Reference extends StatelessWidget {
  const _Reference({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
          title: Text(title),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: SelectableText(text),
          ),
        ),
      ),
    );
  }
}