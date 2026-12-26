import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/admin_access.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final language = context.watch<LanguageProvider>();
    final theme = context.watch<ThemeProvider>();
    final auth = context.watch<AuthProvider>();
    final colors = Theme.of(context).colorScheme;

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
            message: localizedCopy(
              context,
              'Your readiness answers, check-ins and course progress are saved to your own account and are not visible to other app users. You can delete your account and data at any time.',
              'آپ کے جائزے کے جوابات، حال احوال اور کورس کی پیش رفت آپ کے اپنے اکاؤنٹ میں محفوظ ہیں اور ایپ کے دوسرے صارفین کو نظر نہیں آتے۔ آپ جب چاہیں اپنا اکاؤنٹ اور ڈیٹا حذف کر سکتے ہیں۔',
            ),
          ),
          const SizedBox(height: 16),
          if (isAdminUser(auth.user)) ...[
            OutlinedButton.icon(
              onPressed: () => context.push(Routes.admin),
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: Text(strings.admin),
            ),
            const SizedBox(height: 8),
          ],
          OutlinedButton.icon(
            onPressed: () async {
              try {
                await context.read<AuthProvider>().signOut();
              } on AuthException catch (error) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(error.message)));
                }
              }
            },
            icon: const Icon(Icons.logout),
            label: Text(strings.signOut),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => context.push(Routes.deleteAccount),
            style: TextButton.styleFrom(foregroundColor: colors.error),
            icon: const Icon(Icons.delete_outline),
            label: Text(
              localizedCopy(
                context,
                'Delete my account',
                'میرا اکاؤنٹ حذف کریں',
              ),
            ),
          ),
        ],
      ),
    );
  }
}