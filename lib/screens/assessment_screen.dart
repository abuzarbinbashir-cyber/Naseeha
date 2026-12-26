import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/safety_banner.dart';

class AssessmentScreen extends StatelessWidget {
  const AssessmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.assessment)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoPanel(
            icon: Icons.fact_check_outlined,
            title: strings.assessment,
            message: strings.assessmentPending,
            child: Text(strings.scholarPlaceholder),
          ),
          const SizedBox(height: 16),
          SafetyBanner(message: strings.safetyNote),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: () => context.go(Routes.home),
            icon: const Icon(Icons.arrow_back),
            label: Text(strings.back),
          ),
        ],
      ),
    );
  }
}