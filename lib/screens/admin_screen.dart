import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/admin_config.dart';
import '../services/admin_service.dart';
import '../widgets/info_panel.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/screen_header.dart';

/// Admin dashboard. Only accounts marked as admin can open it.
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _service = AdminService();
  final Map<String, int> _counts = {};
  int? _pendingArticles;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _key(AdminTableConfig config) => config.title;

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final counts = <String, int>{};
      for (final config in AdminConfigs.all) {
        counts[_key(config)] = await _service.countRows(config);
      }
      final pending = await _service.countPendingArticles();
      if (!mounted) return;
      setState(() {
        _counts
          ..clear()
          ..addAll(counts);
        _pendingArticles = pending;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: NaseehaAppBar(title: Text(strings.admin)),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
            children: [
              ScreenHeader(
                icon: Icons.admin_panel_settings_outlined,
                title: strings.admin,
                subtitle:
                    'Manage the app’s content. Changes are saved straight to the database.',
              ),
              const SizedBox(height: 22),
              if (_error != null) ...[
                InfoPanel(
                  icon: Icons.error_outline,
                  title: 'Could not load the panel',
                  message:
                      'Make sure this account is marked as admin, then pull down to try again.\n\n$_error',
                ),
                const SizedBox(height: 16),
              ],
              for (final config in AdminConfigs.all) ...[
                Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    leading: Icon(config.icon, color: theme.colorScheme.primary),
                    title: Text(config.title),
                    subtitle: Text(
                      config.table == 'articles' &&
                              (_pendingArticles ?? 0) > 0
                          ? '${config.description}\n$_pendingArticles waiting for review'
                          : config.description,
                    ),
                    isThreeLine: true,
                    trailing: _loading && _counts.isEmpty
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${_counts[_key(config)] ?? '-'}',
                                style: theme.textTheme.titleMedium,
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                    onTap: () async {
                      await context.push(Routes.adminTable, extra: config);
                      if (mounted) _load();
                    },
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}