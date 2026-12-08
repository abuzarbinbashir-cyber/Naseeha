import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class ArticlesScreen extends StatelessWidget {
  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.articles)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoPanel(
            icon: Icons.menu_book_outlined,
            title: strings.articles,
            message: strings.articlesPending,
            child: Text(strings.scholarPlaceholder),
          ),
          const SizedBox(height: 18),
          for (var index = 0; index < 3; index++) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primary
                      .withValues(alpha: 0.1),
                  child: Icon(
                    Icons.auto_stories_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                title: Text(
                  localizedCopy(
                    context,
                    'Reviewed article title pending',
                    'جائزہ شدہ مضمون کا عنوان دستیاب نہیں',
                  ),
                ),
                subtitle: Text(strings.notConfigured),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.articleDetail),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}