import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/course_model.dart';
import '../providers/course_provider.dart';
import '../widgets/geometric_motif.dart';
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
    final palette = NaseehaTheme.palette(context);
    final reduceMotion = NaseehaTheme.reduceMotion(context);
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
      const SizedBox(height: 20),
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

      children
        ..add(
          _CourseProgressCard(
            done: done,
            total: total,
            next: next,
            reduceMotion: reduceMotion,
          ),
        )
        ..add(const SizedBox(height: 22));

      for (var i = 0; i < course.lessons.length; i++) {
        final lesson = course.lessons[i];
        children
          ..add(
            _LessonTile(
              lesson: lesson,
              completed: course.isCompleted(lesson.id),
              isNext: next?.id == lesson.id,
              languageCode: languageCode,
              index: i,
              reduceMotion: reduceMotion,
            ),
          )
          ..add(const SizedBox(height: 11));
      }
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
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _CourseProgressCard extends StatelessWidget {
  const _CourseProgressCard({
    required this.done,
    required this.total,
    required this.next,
    this.reduceMotion = false,
  });

  final int done;
  final int total;
  final LessonModel? next;
  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final progress = total == 0 ? 0.0 : (done / total).clamp(0.0, 1.0);

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
          );

    final blessingStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15.2,
            fontWeight: FontWeight.w500,
            color: palette.inkPrimary,
            height: 1.85,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            color: palette.inkPrimary,
            height: 1.6,
          );

    Widget card = Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [palette.cardGradientStart, palette.cardGradientEnd],
        ),
        border: Border.all(
          color: palette.border.withValues(alpha: isDark ? 0.9 : 0.95),
          width: 1,
        ),
        boxShadow: NaseehaTheme.softShadow(context, strong: true),
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -36,
            top: -36,
            child: GeometricMotif(
              size: 146,
              color: isDark ? palette.gold : colors.primary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        localizedCopy(
                          context,
                          '$done of $total days completed',
                          '$total میں سے $done دن مکمل',
                        ),
                        style: titleStyle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: palette.sageSoft,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: colors.primary.withValues(
                            alpha: isDark ? 0.3 : 0.16,
                          ),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        '$done/$total',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: reduceMotion ? progress : 0,
                      end: progress,
                    ),
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 520),
                    curve: NaseehaTheme.easeCalm,
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      minHeight: 8,
                      backgroundColor: palette.surfaceMuted,
                      color: colors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                if (next != null)
                  PrimaryButton(
                    label: done == 0
                        ? localizedCopy(
                            context,
                            'Start Day 1',
                            'پہلا دن شروع کریں',
                          )
                        : localizedCopy(
                            context,
                            'Continue with Day ${next!.orderNumber}',
                            'دن ${next!.orderNumber} جاری رکھیں',
                          ),
                    onPressed: () => context.push(Routes.lesson, extra: next),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: palette.goldSoft.withValues(
                        alpha: isDark ? 0.5 : 0.65,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: palette.gold.withValues(
                          alpha: isDark ? 0.32 : 0.24,
                        ),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.verified_outlined,
                            color: palette.gold,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            localizedCopy(
                              context,
                              'You have completed all the days. May Allah bless your efforts.',
                              'آپ نے تمام دن مکمل کر لیے ہیں۔ اللہ آپ کی کوششوں میں برکت دے۔',
                            ),
                            style: blessingStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    if (reduceMotion) return card;

    return card
        .animate(delay: const Duration(milliseconds: 60))
        .fadeIn(
          duration: const Duration(milliseconds: 360),
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.04,
          end: 0,
          duration: const Duration(milliseconds: 360),
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _LessonTile extends StatefulWidget {
  const _LessonTile({
    required this.lesson,
    required this.completed,
    required this.isNext,
    required this.languageCode,
    required this.index,
    this.reduceMotion = false,
  });

  final LessonModel lesson;
  final bool completed;
  final bool isNext;
  final String languageCode;
  final int index;
  final bool reduceMotion;

  @override
  State<_LessonTile> createState() => _LessonTileState();
}

class _LessonTileState extends State<_LessonTile> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = widget.languageCode == 'ur';
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final lesson = widget.lesson;

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16,
            fontWeight: widget.isNext ? FontWeight.w700 : FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.68,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontSize: 15.5,
            fontWeight: widget.isNext ? FontWeight.w700 : FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.4,
          );

    final subtitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: widget.completed ? colors.primary : palette.inkMuted,
            height: 1.5,
          )
        : theme.textTheme.bodySmall?.copyWith(
            fontSize: 12.8,
            fontWeight: FontWeight.w500,
            color: widget.completed ? colors.primary : palette.inkMuted,
          );

    Widget tile = AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: palette.surfaceElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.isNext
                ? palette.gold.withValues(alpha: isDark ? 0.6 : 0.58)
                : widget.completed
                ? colors.primary.withValues(alpha: isDark ? 0.34 : 0.22)
                : palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
            width: widget.isNext ? 1.4 : 1,
          ),
          boxShadow: NaseehaTheme.softShadow(context),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            splashColor: colors.primary.withValues(alpha: 0.08),
            highlightColor: colors.primary.withValues(alpha: 0.04),
            onHighlightChanged: _setPressed,
            onTap: () {
              HapticFeedback.selectionClick();
              context.push(Routes.lesson, extra: lesson);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: widget.completed
                          ? colors.primary
                          : widget.isNext
                          ? palette.goldSoft
                          : palette.sageSoft,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: widget.completed
                            ? colors.primary
                            : widget.isNext
                            ? palette.gold.withValues(
                                alpha: isDark ? 0.45 : 0.38,
                              )
                            : colors.primary.withValues(
                                alpha: isDark ? 0.26 : 0.14,
                              ),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: widget.completed
                          ? Icon(
                              Icons.check_rounded,
                              size: 22,
                              color: colors.onPrimary,
                            )
                          : Text(
                              '${lesson.orderNumber}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: widget.isNext
                                    ? palette.gold
                                    : colors.primary,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lesson.title(widget.languageCode), style: titleStyle),
                        const SizedBox(height: 2),
                        Text(
                          localizedCopy(
                            context,
                            'Day ${lesson.orderNumber}',
                            'دن ${lesson.orderNumber}',
                          ),
                          style: subtitleStyle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    isRtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    size: 22,
                    color: widget.isNext ? palette.gold : palette.inkMuted,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.reduceMotion) return tile;

    return tile
        .animate(
          delay: Duration(milliseconds: 32 * widget.index.clamp(0, 8)),
        )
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
