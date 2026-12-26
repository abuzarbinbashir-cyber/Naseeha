import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/screen_header.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    final name = (user?.userMetadata?['full_name'] as String?)?.trim();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.profile)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                ScreenHeader(
                  icon: Icons.person_outline,
                  title: (name == null || name.isEmpty) ? strings.profile : name,
                  subtitle: user?.email ?? '',
                ),
                const SizedBox(height: 22),
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    leading: Icon(Icons.settings_outlined, color: colors.primary),
                    title: Text(strings.settings),
                    subtitle: Text(
                      localizedCopy(
                        context,
                        'Language and appearance',
                        'زبان اور ظاہری شکل',
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(Routes.settings),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    leading: Icon(
                      Icons.health_and_safety_outlined,
                      color: colors.primary,
                    ),
                    title: Text(strings.emergency),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(Routes.emergency),
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 6,
                    ),
                    leading: Icon(Icons.delete_outline, color: colors.error),
                    title: Text(
                      localizedCopy(
                        context,
                        'Delete my account',
                        'میرا اکاؤنٹ حذف کریں',
                      ),
                      style: TextStyle(color: colors.error),
                    ),
                    subtitle: Text(
                      localizedCopy(
                        context,
                        'Permanently remove your account and data',
                        'اپنا اکاؤنٹ اور ڈیٹا ہمیشہ کے لیے ہٹائیں',
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(Routes.deleteAccount),
                  ),
                ),
                const SizedBox(height: 22),
                OutlinedButton.icon(
                  onPressed: () async {
                    try {
                      await context.read<AuthProvider>().signOut();
                    } on AuthException catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(error.message)),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.logout),
                  label: Text(strings.signOut),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}