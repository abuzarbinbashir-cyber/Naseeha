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
import '../widgets/state_blocks.dart';

/// The 30-day course: progress at the top, then the list of days.
class CourseHomeScreen extends StatefulWidget {
  const CourseHomeScreen({super.key});

  @override
  State<CourseHomeScreen> createState() => _CourseHomeScreenState();
}

class _CourseHomeScreenState extends State<CourseHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<CourseProvider>().load(force: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final course = context.watch<CourseProvider>();
    final languageCode = Localizations.localeOf(context).languageCode;
    final data = course.course;

    final children = <Widget>[
      ScreenHeader(
        icon: Icons.calendar_month_outlined,
        title: data?.title(languageCode) ?? strings.course,
        subtitle: data?.description(languageCode).isNotEmpty == true
            ? data!.description(languageCode)
            : localizedCopy(
                context,
                'A 30-day learning journey',
                '۳۰ دن کا سیکھنے کا سفر',
              ),
      ),
      const SizedBox(height: 22),
    ];

    if (course.isLoading && !course.hasLoaded) {
      children.add(const LoadingBlock());
    } else if (course.hasError && !course.hasLoaded) {
      children.add(ErrorBlock(onRetry: () => course.load(force: true)));
    } else if (data == null || course.lessons.isEmpty) {
      children.add(
        InfoPanel(
          icon: Icons.pending_outlined,
          title: localizedCopy(
            context,
            'Course coming soon',
            'کورس جلد دستیاب ہوگا',
          ),
          message: localizedCopy(
            context,
            'Lessons will appear here once they are added.',
            'اسباق شامل ہونے کے بعد یہاں نظر آئیں گے۔',
          ),
        ),
      );
    } else {
      final done = course.completedCount;
      final total = course.totalCount;
      final next = course.nextLesson;
      children.addAll([
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizedCopy(
                    context,
                    '$done of $total days completed',
                    '$total میں سے $done دن مکمل',
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : done / total,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 18),
                if (next != null)
                  PrimaryButton(
                    label: done == 0
                        ? localizedCopy(context, 'Start Day 1', 'پہلا دن شروع کریں')
                        : localizedCopy(
                            context,
                            'Continue with Day ${next.orderNumber}',
                            'دن ${next.orderNumber} جاری رکھیں',
                          ),
                    onPressed: () => context.push(Routes.lesson, extra: next),
                  )
                else
                  Text(
                    localizedCopy(
                      context,
                      'You have completed all the days. May Allah bless your efforts.',
                      'آپ نے تمام دن مکمل کر لیے ہیں۔ اللہ آپ کی کوششوں میں برکت دے۔',
                    ),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
      ]);
      for (final lesson in course.lessons) {
        children
          ..add(
            _LessonTile(
              lesson: lesson,
              completed: course.isCompleted(lesson.id),
              languageCode: languageCode,
            ),
          )
          ..add(const SizedBox(height: 10));
      }
    }

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.course)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
          children: children,
        ),
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({
    required this.lesson,
    required this.completed,
    required this.languageCode,
  });

  final LessonModel lesson;
  final bool completed;
  final String languageCode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: completed
              ? colors.primary
              : colors.primary.withValues(alpha: 0.1),
          foregroundColor: completed ? colors.onPrimary : colors.primary,
          child: completed
              ? const Icon(Icons.check)
              : Text('${lesson.orderNumber}'),
        ),
        title: Text(lesson.title(languageCode)),
        subtitle: Text(
          localizedCopy(
            context,
            'Day ${lesson.orderNumber}',
            'دن ${lesson.orderNumber}',
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(Routes.lesson, extra: lesson),
      ),
    );
  }
}