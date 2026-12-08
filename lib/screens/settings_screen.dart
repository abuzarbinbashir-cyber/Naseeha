import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final language = context.watch<LanguageProvider>();
    final theme = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.settings)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  title: Text(strings.language),
                  leading: const Icon(Icons.language),
                  trailing: DropdownButton<String>(
                    value: language.locale.languageCode,
                    items: [
                      DropdownMenuItem(value: 'ur', child: Text(strings.urdu)),
                      DropdownMenuItem(
                        value: 'en',
                        child: Text(strings.english),
                      ),
                    ],
                    onChanged: (value) async {
                      if (value == null) return;
                      try {
                        await language.setLanguage(value);
                      } catch (error) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                error is AuthException
                                    ? error.message
                                    : error.toString(),
                              ),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ),
                ListTile(
                  title: Text(strings.themeMode),
                  leading: const Icon(Icons.brightness_6_outlined),
                  trailing: DropdownButton<ThemeMode>(
                    value: theme.themeMode,
                    items: [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text(strings.systemTheme),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text(strings.lightMode),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text(strings.darkMode),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) theme.setThemeMode(mode);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          InfoPanel(
            icon: Icons.privacy_tip_outlined,
            title: strings.privacySettings,
            message: strings.adminPending,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => context.push(Routes.admin),
            icon: const Icon(Icons.admin_panel_settings_outlined),
            label: Text(strings.admin),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () async {
              try {
                await context.read<AuthProvider>().signOut();
              } on AuthException catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(error.message)));
                }
              }
            },
            icon: const Icon(Icons.logout),
            label: Text(strings.signOut),
          ),
        ],
      ),
    );
  }
}
