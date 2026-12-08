import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/language_selector.dart';
import '../widgets/primary_button.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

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
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const LanguageSelector(),
                    const GeometricMotif(size: 92),
                    Text(
                      strings.appTitle,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 22),
                    InfoPanel(
                      icon: Icons.spa_outlined,
                      title: strings.welcomeTitle,
                      message: localizedCopy(
                        context,
                        'A calm, private space for thoughtful guidance and a more peaceful family life.',
                        'سوچ سمجھ کر رہنمائی اور پُرسکون خاندانی زندگی کے لیے ایک نجی اور پُرسکون جگہ۔',
                      ),
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      label: strings.continueLabel,
                      onPressed: () => context.push(Routes.signup),
                    ),
                    TextButton(
                      onPressed: () => context.push(Routes.login),
                      child: Text(strings.signIn),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
