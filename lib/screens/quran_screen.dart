import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../models/quran_item_model.dart';
import '../providers/library_provider.dart';
import '../utils/open_link.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/screen_header.dart';
import '../widgets/state_blocks.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<LibraryProvider>().loadQuran(force: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final reduceMotion = NaseehaTheme.reduceMotion(context);
    final strings = AppLocalizations.of(context)!;
    final library = context.watch<LibraryProvider>();
    const key = LibraryProvider.quranKey;

    QuranItem? full;
    final paras = <QuranItem>[];
    for (final item in library.quranItems) {
      if (item.isFull) {
        full ??= item;
      } else {
        paras.add(item);
      }
    }

    final children = <Widget>[
      ScreenHeader(
        icon: Icons.menu_book_rounded,
        title: localizedCopy(context, 'Qur’an', 'قرآنِ پاک'),
        subtitle: localizedCopy(
          context,
          'Read the full Qur’an, or one para at a time.',
          'پورا قرآن پڑھیں، یا ایک ایک پارہ۔',
        ),
      ),
      const SizedBox(height: 20),
    ];

    if (library.isLoading(key) && !library.hasLoaded(key)) {
      children.add(const LoadingBlock());
    } else if (library.hasError(key) && !library.hasLoaded(key)) {
      children.addAll([
        InfoPanel(
          icon: Icons.cloud_off_outlined,
          title: strings.somethingWentWrong,
          message: localizedCopy(
            context,
            'We could not load the list. Please check your connection and try again.',
            'فہرست لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
          onPressed: () => library.loadQuran(force: true),
        ),
      ]);
    } else if (full == null && paras.isEmpty) {
      children.add(
        InfoPanel(
          icon: Icons.pending_outlined,
          title: localizedCopy(
            context,
            'Coming soon',
            'جلد دستیاب ہوگا',
          ),
          message: localizedCopy(
            context,
            'The Qur’an list is not available yet.',
            'قرآن کی فہرست ابھی دستیاب نہیں۔',
          ),
        ),
      );
    } else {
      if (full != null) {
        children
          ..add(_FullQuranCard(item: full, reduceMotion: reduceMotion))
          ..add(const SizedBox(height: 26));
      }
      if (paras.isNotEmpty) {
        final headingStyle = isUrdu
            ? NaseehaTheme.urduBody(
                context,
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: palette.inkPrimary,
                height: 1.65,
              )
            : theme.textTheme.titleLarge?.copyWith(
                color: palette.inkPrimary,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              );

        Widget sectionHeading = Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 4,
              height: isUrdu ? 28 : 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.primary,
                    palette.gold.withValues(alpha: 0.72),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              localizedCopy(context, 'Para 1 to 30', 'پارہ ۱ تا ۳۰'),
              style: headingStyle,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 1,
                             decoration: BoxDecoration(
               gradient: LinearGradient(
                 begin: AlignmentDirectional.centerStart,
                 end: AlignmentDirectional.centerEnd,
                 colors: [
                   palette.gold.withValues(alpha: isDark ? 0.35 : 0.4),
                   palette.border.withValues(alpha: 0),
                 ],
               ),
             ),

              ),
            ),
          ],
        );

        if (!reduceMotion) {
          sectionHeading = sectionHeading
              .animate(delay: const Duration(milliseconds: 90))
              .fadeIn(
                duration: NaseehaTheme.motionBase,
                curve: NaseehaTheme.easeCalm,
              );
        }

        children
          ..add(sectionHeading)
          ..add(const SizedBox(height: 14));

        for (var i = 0; i < paras.length; i++) {
          children
            ..add(
              _ParaTile(
                item: paras[i],
                index: i,
                reduceMotion: reduceMotion,
              ),
            )
            ..add(const SizedBox(height: 11));
        }
      }
    }

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(
        title: Text(localizedCopy(context, 'Qur’an', 'قرآنِ پاک')),
      ),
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

class _FullQuranCard extends StatefulWidget {
  const _FullQuranCard({
    required this.item,
    this.reduceMotion = false,
  });

  final QuranItem item;
  final bool reduceMotion;

  @override
  State<_FullQuranCard> createState() => _FullQuranCardState();
}

class _FullQuranCardState extends State<_FullQuranCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final item = widget.item;

    const warmCream = Color(0xFFFBF8F1);
    final startColor = isDark
        ? const Color(0xFF143C2B)
        : const Color(0xFF14532D);
    final midColor = isDark
        ? const Color(0xFF122C2D)
        : const Color(0xFF124032);
    final endColor = isDark
        ? const Color(0xFF132238)
        : const Color(0xFF183147);

    final titleStyle = isUrdu
        ? NaseehaTheme.urduDisplay(
            context,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: warmCream,
            height: 2.0,
          )
        : theme.textTheme.titleLarge?.copyWith(
            fontSize: 20,
            color: warmCream,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            height: 1.3,
          );

    final arabicStyle = NaseehaTheme.arabicScript(
      context,
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: warmCream.withValues(alpha: 0.9),
      height: 2.0,
    );

    Widget card = AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [startColor, midColor, endColor],
          ),
          border: Border.all(
            color: isDark
                ? palette.gold.withValues(alpha: 0.24)
                : Colors.white.withValues(alpha: 0.16),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0E2B20).withValues(
                alpha: isDark ? 0.45 : 0.24,
              ),
              blurRadius: 26,
              offset: const Offset(0, 12),
              spreadRadius: -10,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              openExternalLink(context, item.fileUrl);
            },
            onHighlightChanged: _setPressed,
            borderRadius: BorderRadius.circular(24),
            splashColor: Colors.white.withValues(alpha: 0.12),
            highlightColor: Colors.white.withValues(alpha: 0.06),
            child: Stack(
              children: [
                PositionedDirectional(
                  end: -42,
                  top: -40,
                  child: GeometricMotif(
                    size: 188,
                    color: Color.lerp(palette.gold, Colors.white, 0.35),
                  ),
                ),
                PositionedDirectional(
                  start: -46,
                  bottom: -52,
                  child: const Opacity(
                    opacity: 0.4,
                    child: GeometricMotif(
                      size: 120,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: palette.gold.withValues(alpha: 0.42),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.menu_book_rounded,
                          color: warmCream,
                          size: 29,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localizedCopy(
                                context,
                                'Full Qur’an',
                                'مکمل قرآنِ پاک',
                              ),
                              style: titleStyle,
                            ),
                            if (item.nameAr.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                item.nameAr,
                                style: arabicStyle,
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: item.hasFile ? 0.14 : 0.08,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: item.hasFile ? 0.24 : 0.12,
                            ),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          item.hasFile
                              ? Icons.open_in_new_rounded
                              : Icons.hourglass_empty_rounded,
                          size: 20,
                          color: warmCream.withValues(
                            alpha: item.hasFile ? 1.0 : 0.72,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.reduceMotion) return card;

    return card
        .animate(delay: const Duration(milliseconds: 60))
        .fadeIn(
          duration: const Duration(milliseconds: 380),
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.04,
          end: 0,
          duration: const Duration(milliseconds: 380),
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _ParaTile extends StatefulWidget {
  const _ParaTile({
    required this.item,
    required this.index,
    this.reduceMotion = false,
  });

  final QuranItem item;
  final int index;
  final bool reduceMotion;

  @override
  State<_ParaTile> createState() => _ParaTileState();
}

class _ParaTileState extends State<_ParaTile> {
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
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final item = widget.item;
    final number = item.paraNumber ?? 0;
    final pureArabicSubtitle = isUrdu || item.nameEn.isEmpty;
    final subtitle = pureArabicSubtitle
        ? item.nameAr
        : '${item.nameEn} ·${item.nameAr}';

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 16.2,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.65,
          )
        : theme.textTheme.titleMedium?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
            height: 1.35,
          );

    final subtitleStyle = pureArabicSubtitle
        ? NaseehaTheme.arabicScript(
            context,
            fontSize: 15.5,
            fontWeight: FontWeight.w400,
            color: palette.inkMuted,
            height: 1.85,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            fontSize: 14,
            color: palette.inkMuted,
            height: 1.65,
          );

    Widget tile = AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: Container(
        decoration: BoxDecoration(
          color: palette.surfaceElevated,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
            width: 1,
          ),
          boxShadow: NaseehaTheme.softShadow(context),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              openExternalLink(context, item.fileUrl);
            },
            onHighlightChanged: _setPressed,
            borderRadius: BorderRadius.circular(20),
            splashColor: colors.primary.withValues(alpha: 0.08),
            highlightColor: colors.primary.withValues(alpha: 0.04),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  _ParaBadge(number: number),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizedCopy(
                            context,
                            'Para $number',
                            'پارہ $number',
                          ),
                          style: titleStyle,
                        ),
                        if (subtitle.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: subtitleStyle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: item.hasFile
                          ? palette.sageSoft
                          : palette.surfaceMuted,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: item.hasFile
                            ? colors.primary.withValues(
                                alpha: isDark ? 0.28 : 0.14,
                              )
                            : palette.border,
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      item.hasFile
                          ? Icons.open_in_new_rounded
                          : Icons.hourglass_empty_rounded,
                      size: 18,
                      color: item.hasFile ? colors.primary : palette.inkMuted,
                    ),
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
          delay: Duration(milliseconds: 36 * widget.index.clamp(0, 8)),
        )
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.04,
          end: 0,
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}

/// Calm geometric medallion framing each Para number cleanly.
class _ParaBadge extends StatelessWidget {
  const _ParaBadge({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: 0.785398,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: palette.sageSoft.withValues(alpha: isDark ? 0.8 : 0.9),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: palette.gold.withValues(alpha: isDark ? 0.42 : 0.36),
                  width: 1,
                ),
              ),
            ),
          ),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: palette.surfaceElevated.withValues(
                alpha: isDark ? 0.78 : 0.86,
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: colors.primary.withValues(alpha: isDark ? 0.35 : 0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Text(
                '$number',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontSize: 14.5,
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
