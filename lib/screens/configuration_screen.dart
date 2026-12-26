import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/language_selector.dart';

class ConfigurationScreen extends StatelessWidget {
  const ConfigurationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LanguageSelector(),
                  InfoPanel(
                    icon: Icons.cloud_outlined,
                    title: strings.configurationTitle,
                    message: strings.configurationBody,
                    child: Text(
                      strings.notConfigured,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
