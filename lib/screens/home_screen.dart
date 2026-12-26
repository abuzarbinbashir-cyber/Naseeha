import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';
import '../widgets/safety_banner.dart';

enum _TileTone { green, navy, gold }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final strings = AppLocalizations.of(context)!;

    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding = screenWidth > 760 ? (screenWidth - 720) / 2 : 20.0;

    final appBarTitleStyle = isUrdu
        ? NaseehaTheme.urduDisplay(
            context,
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 1.7,
          )
        : theme.textTheme.titleLarge?.copyWith(
            fontSize: 20,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          );

    final safetyNoteStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: palette.inkMuted,
            height: 1.75,
          )
        : theme.textTheme.bodySmall?.copyWith(
            color: palette.inkMuted,
            height: 1.5,
          );

    final signOutStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: palette.danger,
            height: 1.5,
          )
        : theme.textTheme.labelLarge?.copyWith(
            color: palette.danger,
            fontWeight: FontWeight.w600,
          );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: palette.cream,
        foregroundColor: palette.inkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 18,
        shape: Border(
          bottom: BorderSide(
            color: palette.border.withValues(alpha: isDark ? 0.72 : 0.8),
            width: 1,
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: palette.sageSoft,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: colors.primary.withValues(alpha: isDark ? 0.28 : 0.16),
                  width: 1,
                ),
              ),
              child: Center(
                child: GeometricMotif(
                  size: 26,
                  color: colors.primary,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                strings.appTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: appBarTitleStyle,
              ),
            ),
          ],
        ),
        actions: [
          _AppBarIconButton(
            tooltip: strings.profile,
            icon: Icons.person_outline_rounded,
            onPressed: () => context.push(Routes.profile),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: _AppBarIconButton(
              tooltip: strings.settings,
              icon: Icons.settings_outlined,
              onPressed: () => context.push(Routes.settings),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            16,
            horizontalPadding,
            34,
          ),
          children: [
            _WelcomeCard(
              title: strings.welcomeTitle,
              subtitle: localizedCopy(
                context,
                'Small, thoughtful steps toward a more peaceful home.',
                'پُرسکون گھر کی طرف چھوٹے، سوچے سمجھے قدم۔',
              ),
            ),
            const SizedBox(height: 16),
            SafetyBanner(
              message: strings.emergencyTitle,
              onTap: () => context.push(Routes.emergency),
            )
                .animate(delay: const Duration(milliseconds: 80))
                .slideY(
                  begin: 0.04,
                  end: 0,
                  duration: NaseehaTheme.motionBase,
                  curve: NaseehaTheme.easeCalm,
                ),
            const SizedBox(height: 26),
            _SectionLabel(
              title: localizedCopy(
                context,
                'Your guidance space',
                'آپ کی رہنمائی',
              ),
              subtitle: localizedCopy(
                context,
                'Explore at your own pace',
                'اپنی رفتار سے دیکھیں',
              ),
            ),
            const SizedBox(height: 14),

            // 1) Qur'an: first in the list (featured)
            _FeatureTile(
              icon: Icons.menu_book_rounded,
              title: localizedCopy(context, 'Qur’an', 'قرآنِ پاک'),
              subtitle: localizedCopy(
                context,
                'Full Qur’an and Para 1 to 30',
                'مکمل قرآن اور پارہ ۱ تا ۳۰',
              ),
              tone: _TileTone.green,
              featured: true,
              index: 0,
              onTap: () => context.push(Routes.quran),
            ),
            const SizedBox(height: 12),

            // 2) Read before marriage (featured)
            _FeatureTile(
              icon: Icons.local_library_outlined,
              title: localizedCopy(
                context,
                'Read before marriage',
                'شادی سے پہلے پڑھیں',
              ),
              subtitle: localizedCopy(
                context,
                'Books to prepare for married life',
                'ازدواجی زندگی کی تیاری کے لیے کتابیں',
              ),
              tone: _TileTone.navy,
              featured: true,
              index: 1,
              onTap: () => context.push(Routes.readBeforeMarriage),
            ),
            const SizedBox(height: 11),

            _FeatureTile(
              icon: Icons.balance_outlined,
              title: localizedCopy(context, 'Nikah readiness', 'نکاح کی تیاری'),
              subtitle: strings.openAssessment,
              tone: _TileTone.green,
              index: 2,
              onTap: () => context.go(Routes.nikahReadiness),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.article_outlined,
              title: strings.articles,
              subtitle: strings.openArticles,
              tone: _TileTone.navy,
              index: 3,
              onTap: () => context.go(Routes.articles),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.calendar_month_outlined,
              title: strings.course,
              subtitle: localizedCopy(
                context,
                'A 30-day learning journey',
                '۳۰ دن کا سیکھنے کا سفر',
              ),
              tone: _TileTone.gold,
              index: 4,
              onTap: () => context.push(Routes.course),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: strings.chat,
              subtitle: strings.openChat,
              tone: _TileTone.green,
              index: 5,
              onTap: () => context.go(Routes.chat),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.wb_sunny_outlined,
              title: localizedCopy(
                context,
                'Daily couple check-in',
                'روزانہ حال احوال',
              ),
              subtitle: localizedCopy(
                context,
                'A quiet moment to reflect',
                'غور و فکر کا ایک پُرسکون لمحہ',
              ),
              tone: _TileTone.gold,
              index: 6,
              onTap: () => context.push(Routes.checkIn),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.phonelink_erase_outlined,
              title: localizedCopy(
                context,
                'Mindful screen time',
                'اسکرین کا باشعور استعمال',
              ),
              subtitle: localizedCopy(
                context,
                'Take a gentle digital pause',
                'ڈیجیٹل دنیا سے نرم وقفہ لیں',
              ),
              tone: _TileTone.navy,
              index: 7,
              onTap: () => context.push(Routes.socialDetox),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.groups_2_outlined,
              title: strings.community,
              subtitle: localizedCopy(
                context,
                'A respectful shared space',
                'احترام پر مبنی مشترکہ جگہ',
              ),
              tone: _TileTone.green,
              index: 8,
              onTap: () => context.push(Routes.community),
            ),
            const SizedBox(height: 11),
            _FeatureTile(
              icon: Icons.person_outline_rounded,
              title: strings.profile,
              subtitle: localizedCopy(
                context,
                'Your profile and privacy',
                'آپ کا پروفائل اور رازداری',
              ),
              tone: _TileTone.navy,
              index: 9,
              onTap: () => context.push(Routes.profile),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: palette.surfaceMuted.withValues(
                  alpha: isDark ? 0.65 : 0.78,
                ),
                borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
                border: Border.all(
                  color: palette.border,
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.shield_outlined,
                      size: 18,
                      color: palette.inkMuted,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      strings.safetyNote,
                      style: safetyNoteStyle,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: palette.danger,
                backgroundColor: palette.surfaceElevated.withValues(
                  alpha: isDark ? 0.55 : 0.85,
                ),
                side: BorderSide(
                  color: palette.danger.withValues(alpha: isDark ? 0.34 : 0.24),
                  width: 1,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
                ),
              ),
              onPressed: () async {
                try {
                  await context.read<AuthProvider>().signOut();
                } on AuthException catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(error.message)));
                  }
                }
              },
              icon: const Icon(Icons.logout_rounded, size: 20),
              label: Text(strings.signOut, style: signOutStyle),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;

    return Center(
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: palette.surfaceElevated,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: palette.border.withValues(alpha: isDark ? 0.9 : 0.95),
              width: 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(
                icon,
                size: 20.5,
                color: colors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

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
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: warmCream,
            height: 2.0,
          )
        : theme.textTheme.headlineSmall?.copyWith(
            fontSize: 22,
            color: warmCream,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            height: 1.3,
          );

    final subtitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: warmCream.withValues(alpha: 0.9),
            height: 1.85,
          )
        : theme.textTheme.bodyLarge?.copyWith(
            color: warmCream.withValues(alpha: 0.9),
            height: 1.55,
          );

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [startColor, midColor, endColor],
        ),
        border: Border.all(
          color: isDark
              ? palette.gold.withValues(alpha: 0.22)
              : Colors.white.withValues(alpha: 0.14),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0E2B20).withValues(
              alpha: isDark ? 0.45 : 0.24,
            ),
            blurRadius: 28,
            offset: const Offset(0, 14),
            spreadRadius: -10,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Large antique-gold architectural rosette at the trailing corner.
          PositionedDirectional(
            end: -42,
            top: -40,
            child: Opacity(
              opacity: isDark ? 0.95 : 1.0,
              child: GeometricMotif(
                size: 204,
                color: Color.lerp(palette.gold, Colors.white, 0.35),
              ),
            ),
          ),
          // Whispered secondary motif balancing the opposite lower edge.
          PositionedDirectional(
            start: -48,
            bottom: -54,
            child: Opacity(
              opacity: 0.45,
              child: const GeometricMotif(
                size: 132,
                color: Colors.white,
              ),
            ),
          ),
          // Soft ambient light behind the top badge.
          PositionedDirectional(
            start: -30,
            top: -30,
            child: IgnorePointer(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      Colors.white.withValues(alpha: isDark ? 0.08 : 0.12),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.spa_outlined,
                        color: warmCream,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 34,
                      height: 2,
                      decoration: BoxDecoration(
                        color: palette.gold.withValues(alpha: 0.78),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(title, style: titleStyle),
                const SizedBox(height: 8),
                Text(subtitle, style: subtitleStyle),
              ],
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          duration: const Duration(milliseconds: 420),
          curve: NaseehaTheme.easeCalm,
        )
        .slideY(
          begin: 0.04,
          end: 0,
          duration: const Duration(milliseconds: 420),
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.6,
          )
        : theme.textTheme.titleLarge?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          );

    final subtitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.8,
            fontWeight: FontWeight.w400,
            color: palette.inkMuted,
            height: 1.6,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: palette.inkMuted,
          );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 4,
          height: isUrdu ? 42 : 36,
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: titleStyle),
              const SizedBox(height: 2),
              Text(subtitle, style: subtitleStyle),
            ],
          ),
        ),
      ],
    )
        .animate(delay: const Duration(milliseconds: 110))
        .fadeIn(
          duration: NaseehaTheme.motionBase,
          curve: NaseehaTheme.easeCalm,
        );
  }
}

class _FeatureTile extends StatefulWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.index,
    this.tone = _TileTone.green,
    this.featured = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final int index;
  final _TileTone tone;
  final bool featured;

  @override
  State<_FeatureTile> createState() => _FeatureTileState();
}

class _FeatureTileState extends State<_FeatureTile> {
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
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    final (badgeBg, iconColor, borderAccent) = switch (widget.tone) {
      _TileTone.green => (
          palette.sageSoft,
          colors.primary,
          colors.primary,
        ),
      _TileTone.navy => (
          palette.navySoft,
          colors.secondary,
          colors.secondary,
        ),
      _TileTone.gold => (
          palette.goldSoft,
          palette.gold,
          palette.gold,
        ),
    };

    final titleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: widget.featured ? 17 : 15.8,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.6,
          )
        : theme.textTheme.titleMedium?.copyWith(
            fontSize: widget.featured ? 16.5 : 15.5,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w600,
            height: 1.32,
          );

    final subtitleStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: palette.inkMuted,
            height: 1.6,
          )
        : theme.textTheme.bodySmall?.copyWith(
            fontSize: 13.2,
            color: palette.inkMuted,
            height: 1.4,
          );

    final cardGradient = widget.featured
        ? LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [
              Color.lerp(palette.surfaceElevated, badgeBg, isDark ? 0.36 : 0.45)!,
              palette.surfaceElevated,
            ],
          )
        : null;

    return AnimatedScale(
      scale: _pressed ? 0.985 : 1.0,
      duration: NaseehaTheme.motionFast,
      curve: NaseehaTheme.easeCalm,
      child: Container(
        decoration: BoxDecoration(
          color: widget.featured ? null : palette.surfaceElevated,
          gradient: cardGradient,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: widget.featured
                ? borderAccent.withValues(alpha: isDark ? 0.3 : 0.2)
                : palette.border.withValues(alpha: isDark ? 0.88 : 0.94),
            width: 1,
          ),
          boxShadow: NaseehaTheme.softShadow(
            context,
            strong: widget.featured,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              widget.onTap();
            },
            onHighlightChanged: _setPressed,
            borderRadius: BorderRadius.circular(20),
            splashColor: iconColor.withValues(alpha: 0.08),
            highlightColor: iconColor.withValues(alpha: 0.04),
            child: Stack(
              children: [
                if (widget.featured)
                  PositionedDirectional(
                    end: -34,
                    top: -32,
                    child: GeometricMotif(
                      size: 112,
                      color: borderAccent,
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: widget.featured ? 17 : 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: widget.featured ? 50 : 46,
                        height: widget.featured ? 50 : 46,
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(
                            widget.featured ? 15 : 14,
                          ),
                          border: Border.all(
                            color: iconColor.withValues(
                              alpha: isDark ? 0.26 : 0.14,
                            ),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          widget.icon,
                          size: widget.featured ? 24 : 22,
                          color: iconColor,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: titleStyle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.subtitle,
                              style: subtitleStyle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: widget.featured
                              ? palette.surfaceElevated.withValues(
                                  alpha: isDark ? 0.72 : 0.9,
                                )
                              : palette.surfaceMuted,
                          borderRadius: BorderRadius.circular(10),
                          border: widget.featured
                              ? Border.all(
                                  color: palette.border,
                                  width: 1,
                                )
                              : null,
                        ),
                        child: Icon(
                          isRtl
                              ? Icons.chevron_left_rounded
                              : Icons.chevron_right_rounded,
                          size: 20,
                          color: widget.featured ? iconColor : palette.inkSecondary,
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
    )
        .animate(
          delay: Duration(milliseconds: 120 + 38 * widget.index.clamp(0, 7)),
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
