import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../widgets/reference_card.dart';

import '../config/routes.dart';
import '../config/theme.dart';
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;
    final lesson = this.lesson;

    if (lesson == null) {
      return Scaffold(
        backgroundColor: palette.cream,
        appBar: NaseehaAppBar(title: Text(strings.course)),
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
                      icon: Icons.auto_stories_outlined,
                      title: strings.course,
                      message: localizedCopy(
                        context,
                        'Please open the lesson from the course.',
                        'براہِ کرم کورس سے سبق کھولیں۔',
                      ),
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      label: strings.back,
                      onPressed: () => context.go(Routes.home),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final course = context.watch<CourseProvider>();
    final languageCode = Localizations.localeOf(context).languageCode;
    final isUrdu = languageCode == 'ur';
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final done = course.isCompleted(lesson.id);
    final next = course.lessonAfter(lesson);
    final paragraphs = lesson.paragraphs(languageCode);
    final practical = lesson.practicalAction(languageCode);
    final total = course.totalCount;
    final dayProgress = total > 0
        ? (lesson.orderNumber / total).clamp(0.0, 1.0)
        : 0.0;

    final paragraphStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.5,
            fontWeight: FontWeight.w400,
            color: palette.inkPrimary,
            height: 2.0,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            fontSize: 16.5,
            color: palette.inkPrimary,
            height: 1.85,
          );

    final nextBtnStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
          );

    Widget actionsBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () =>
                context.pushReplacement(Routes.lesson, extra: next),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: palette.inkPrimary,
              backgroundColor: palette.surfaceElevated.withValues(
                alpha: isDark ? 0.55 : 0.85,
              ),
              side: BorderSide(color: palette.borderStrong, width: 1.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    localizedCopy(
                      context,
                      'Next: Day ${next.orderNumber}',
                      'اگلا: دن ${next.orderNumber}',
                    ),
                    style: nextBtnStyle,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  isRtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  size: 20,
                  color: palette.inkPrimary,
                ),
              ],
            ),
          ),
        ],
      ],
    );

    if (!reduceMotion) {
      actionsBlock = actionsBlock
          .animate(delay: const Duration(milliseconds: 110))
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

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(title: Text(strings.course)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 38),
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
                if (total > 0) ...[
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: reduceMotion ? dayProgress : 0,
                        end: dayProgress,
                      ),
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 420),
                      curve: NaseehaTheme.easeCalm,
                      builder: (context, value, _) => LinearProgressIndicator(
                        value: value,
                        minHeight: 5,
                        backgroundColor: palette.surfaceMuted,
                        color: done ? colors.primary : palette.gold,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                for (final paragraph in paragraphs) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: SelectableText(
                      paragraph,
                      style: paragraphStyle,
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                if (practical.isNotEmpty) ...[
                  _PracticalStepCard(
                    title: localizedCopy(
                      context,
                      'Today’s practical step',
                      'آج کا عملی قدم',
                    ),
                    message: practical,
                  ),
                  const SizedBox(height: 18),
                ],
                if (lesson.quranReference.isNotEmpty)
                  ReferenceCard(
                    icon: Icons.menu_book_rounded,
                    title: localizedCopy(
                      context,
                      'Qur’an reference',
                      'قرآنی حوالہ',
                    ),
                    text: lesson.quranReference,
                    isGold: false,
                  ),
                if (lesson.hadithReference.isNotEmpty)
                  ReferenceCard(
                    icon: Icons.auto_stories_outlined,
                    title: localizedCopy(
                      context,
                      'Hadith reference',
                      'حدیث کا حوالہ',
                    ),
                    text: lesson.hadithReference,
                    isGold: true,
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
                  const SizedBox(height: 18),
                ],
                const SizedBox(height: 6),
                actionsBlock,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PracticalStepCard extends StatelessWidget {
  const _PracticalStepCard({
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.62,
          )
        : theme.textTheme.titleSmall?.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
          );

    final bodyStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: palette.inkSecondary,
            height: 1.85,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkSecondary,
            height: 1.62,
          );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: palette.goldSoft.withValues(alpha: isDark ? 0.42 : 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: palette.gold.withValues(alpha: isDark ? 0.3 : 0.24),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 4,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.primary,
                    palette.gold.withValues(alpha: 0.78),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: palette.surfaceElevated.withValues(
                      alpha: isDark ? 0.72 : 0.9,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: palette.gold.withValues(
                        alpha: isDark ? 0.34 : 0.25,
                      ),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.task_alt_rounded,
                    size: 20,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: titleStyle),
                      const SizedBox(height: 6),
                      Text(message, style: bodyStyle),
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

