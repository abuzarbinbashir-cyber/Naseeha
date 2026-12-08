import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.admin)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoPanel(
            icon: Icons.admin_panel_settings_outlined,
            title: strings.admin,
            message: strings.adminPending,
          ),
          const SizedBox(height: 16),
          for (final section in [
            strings.articles,
            strings.assessment,
            strings.course,
            strings.community,
          ])
            Card(
              child: ListTile(
                enabled: false,
                leading: const Icon(Icons.lock_outline),
                title: Text(section),
                subtitle: Text(strings.notConfigured),
              ),
            ),
        ],
      ),
    );
  }
}
