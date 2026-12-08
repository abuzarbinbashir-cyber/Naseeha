import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/safety_banner.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.emergency)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            InfoPanel(
              icon: Icons.health_and_safety_outlined,
              title: strings.emergencyTitle,
              message: strings.emergencyBody,
            ),
            const SizedBox(height: 16),
            SafetyBanner(message: strings.safetyNote),
            const SizedBox(height: 16),
            Text(
              strings.scholarPlaceholder,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
