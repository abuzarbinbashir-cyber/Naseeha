import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';

class NaseehaAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NaseehaAppBar({super.key, required this.title});

  final Widget title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final strings = AppLocalizations.of(context)!;

    final titleTextStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: palette.inkPrimary,
            height: 1.5,
          )
        : theme.textTheme.titleLarge?.copyWith(
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          );

    return AppBar(
      backgroundColor: palette.cream,
      foregroundColor: palette.inkPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      titleSpacing: NavigationToolbar.kMiddleSpacing,
      shape: Border(
        bottom: BorderSide(
          color: palette.border.withValues(alpha: isDark ? 0.72 : 0.8),
          width: 1,
        ),
      ),
      title: DefaultTextStyle.merge(
        style: titleTextStyle ?? const TextStyle(),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        child: title,
      ),
      actions: [
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 12),
          child: Center(
            child: Tooltip(
              message: strings.home,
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
                  onTap: () => context.go(Routes.home),
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(
                      Icons.home_outlined,
                      size: 21,
                      color: colors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
