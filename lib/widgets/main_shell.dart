import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import 'localized_copy.dart';

/// Wraps the five main tabs and shows one shared bottom navigation bar.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    // Hide the bar while the keyboard is open so it does not float above it.
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    final items = <_NavItem>[
      _NavItem(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        label: strings.home,
      ),
      _NavItem(
        icon: Icons.checklist_outlined,
        selectedIcon: Icons.checklist_rounded,
        label: strings.assessment,
      ),
      _NavItem(
        icon: Icons.auto_stories_outlined,
        selectedIcon: Icons.auto_stories_rounded,
        label: localizedCopy(context, 'Hadith', 'حدیث'),
      ),
      _NavItem(
        icon: Icons.menu_book_outlined,
        selectedIcon: Icons.menu_book_rounded,
        label: strings.articles,
      ),
      _NavItem(
        icon: Icons.chat_bubble_outline_rounded,
        selectedIcon: Icons.chat_bubble_rounded,
        label: strings.chat,
      ),
    ];

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: keyboardOpen
          ? null
          : _CalmBottomNavBar(
              currentIndex: navigationShell.currentIndex,
              items: items,
              onTap: (index) {
                if (index != navigationShell.currentIndex) {
                  HapticFeedback.selectionClick();
                }
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
            ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _CalmBottomNavBar extends StatelessWidget {
  const _CalmBottomNavBar({
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  final int currentIndex;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.surfaceElevated,
        border: Border(
          top: BorderSide(
            color: palette.border.withValues(alpha: isDark ? 0.85 : 0.9),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: palette.shadowColor.withValues(alpha: isDark ? 0.28 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, -6),
            spreadRadius: -4,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: isUrdu ? 74 : 68,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = index == currentIndex;
                final activeColor = colors.primary;
                final inactiveColor = palette.inkMuted;

                final labelStyle = isUrdu
                    ? NaseehaTheme.urduBody(
                        context,
                        fontSize: 11.5,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? activeColor : inactiveColor,
                        height: 1.45,
                      )
                    : theme.textTheme.labelSmall?.copyWith(
                        fontSize: 11.2,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected ? activeColor : inactiveColor,
                        letterSpacing: 0,
                        height: 1.2,
                      );

                return Expanded(
                  child: Semantics(
                    button: true,
                    selected: isSelected,
                    label: item.label,
                    child: InkResponse(
                      onTap: () => onTap(index),
                      radius: 34,
                      highlightShape: BoxShape.rectangle,
                      splashColor: activeColor.withValues(alpha: 0.08),
                      highlightColor: Colors.transparent,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          // Delicate top accent indicator bar for the active tab.
                          AnimatedContainer(
                            duration: NaseehaTheme.motionBase,
                            curve: NaseehaTheme.easeCalm,
                            width: isSelected ? 26 : 0,
                            height: 2.5,
                            decoration: BoxDecoration(
                              color: isSelected ? activeColor : Colors.transparent,
                              borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(3),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8, bottom: 4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedContainer(
                                  duration: NaseehaTheme.motionBase,
                                  curve: NaseehaTheme.easeCalm,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSelected ? 16 : 12,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? activeColor.withValues(
                                            alpha: isDark ? 0.18 : 0.11,
                                          )
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: AnimatedScale(
                                    scale: isSelected ? 1.06 : 1.0,
                                    duration: NaseehaTheme.motionFast,
                                    curve: NaseehaTheme.easeCalm,
                                    child: Icon(
                                      isSelected ? item.selectedIcon : item.icon,
                                      size: 22,
                                      color: isSelected ? activeColor : inactiveColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Flexible(
                                  child: Text(
                                    item.label,
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                    style: labelStyle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
