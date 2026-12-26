import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/info_panel.dart';
import '../widgets/localized_copy.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/screen_header.dart';

/// Permanent account deletion. The password is asked for again to confirm.
class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  final _password = TextEditingController();
  bool _understood = false;
  bool _deleting = false;
  bool _showPassword = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  bool get _canDelete =>
      _understood && _password.text.isNotEmpty && !_deleting;

  Future<void> _delete() async {
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final auth = context.read<AuthProvider>();
    final done = localizedCopy(
      context,
      'Your account has been deleted.',
      'آپ کا اکاؤنٹ حذف کر دیا گیا ہے۔',
    );
    final wrongPassword = localizedCopy(
      context,
      'That password is not correct.',
      'یہ پاس ورڈ درست نہیں۔',
    );
    final failed = AppLocalizations.of(context)!.somethingWentWrong;

    setState(() => _deleting = true);
    try {
      await auth.deleteAccount(password: _password.text);
      messenger.showSnackBar(SnackBar(content: Text(done)));
      router.go(Routes.welcome);
    } on AuthException {
      if (!mounted) return;
      setState(() => _deleting = false);
      messenger.showSnackBar(SnackBar(content: Text(wrongPassword)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _deleting = false);
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: NaseehaAppBar(
        title: Text(localizedCopy(context, 'Delete account', 'اکاؤنٹ حذف کریں')),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
              children: [
                ScreenHeader(
                  icon: Icons.delete_outline,
                  title: localizedCopy(
                    context,
                    'Delete my account',
                    'میرا اکاؤنٹ حذف کریں',
                  ),
                  subtitle: localizedCopy(
                    context,
                    'This cannot be undone.',
                    'یہ عمل واپس نہیں ہو سکتا۔',
                  ),
                ),
                const SizedBox(height: 22),
                InfoPanel(
                  icon: Icons.info_outline,
                  title: localizedCopy(
                    context,
                    'What will be deleted',
                    'کیا کچھ حذف ہوگا',
                  ),
                  message: localizedCopy(
                    context,
                    'Your login, profile, readiness answers, daily check-ins, course progress and any chats saved in the app will be permanently removed.',
                    'آپ کا لاگ اِن، پروفائل، تیاری کے جائزے کے جوابات، روزانہ حال احوال، کورس کی پیش رفت اور ایپ میں محفوظ کوئی بھی گفتگو ہمیشہ کے لیے ہٹا دی جائے گی۔',
                  ),
                  child: Text(
                    localizedCopy(
                      context,
                      'Messages sent in the AI chat window are handled by our chat provider and are not covered by this deletion.',
                      'اے آئی چیٹ ونڈو میں بھیجے گئے پیغامات چیٹ فراہم کنندہ کے پاس ہوتے ہیں اور اس حذف میں شامل نہیں۔',
                    ),
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                  ),
                ),
                const SizedBox(height: 18),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _understood,
                  onChanged: _deleting
                      ? null
                      : (value) => setState(() => _understood = value ?? false),
                  title: Text(
                    localizedCopy(
                      context,
                      'I understand that my account and data will be permanently deleted.',
                      'میں سمجھتا/سمجھتی ہوں کہ میرا اکاؤنٹ اور ڈیٹا ہمیشہ کے لیے حذف ہو جائے گا۔',
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _password,
                  enabled: !_deleting,
                  obscureText: !_showPassword,
                  autocorrect: false,
                  enableSuggestions: false,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: localizedCopy(
                      context,
                      'Enter your password to confirm',
                      'تصدیق کے لیے اپنا پاس ورڈ لکھیں',
                    ),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      onPressed: () =>
                          setState(() => _showPassword = !_showPassword),
                      icon: Icon(
                        _showPassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _canDelete ? _delete : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: colors.error,
                      foregroundColor: colors.onError,
                    ),
                    child: _deleting
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(
                            localizedCopy(
                              context,
                              'Delete my account permanently',
                              'میرا اکاؤنٹ ہمیشہ کے لیے حذف کریں',
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    onPressed: _deleting ? null : () => context.pop(),
                    child: Text(strings.back),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}