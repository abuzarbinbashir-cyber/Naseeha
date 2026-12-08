import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.chat)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            InfoPanel(
              icon: Icons.chat_bubble_outline,
              title: strings.chat,
              message: strings.chatPending,
            ),
            const SizedBox(height: 16),
            SafetyBanner(message: strings.safetyNote),
            const SizedBox(height: 16),
            PrimaryButton(
              label: strings.emergency,
              onPressed: () => context.push(Routes.emergency),
            ),
            const SizedBox(height: 12),
            TextField(
              enabled: false,
              decoration: InputDecoration(
                hintText: strings.chatPending,
                suffixIcon: const Icon(Icons.lock_outline),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
