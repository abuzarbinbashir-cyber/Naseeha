import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';

class NaseehaAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NaseehaAppBar({super.key, required this.title});

  final Widget title;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppBar(
      title: title,
      actions: [
        IconButton(
          tooltip: strings.home,
          onPressed: () => context.go(Routes.home),
          icon: const Icon(Icons.home_outlined),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
