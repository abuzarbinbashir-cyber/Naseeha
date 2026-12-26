import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../config/routes.dart';
import '../models/admin_config.dart';
import '../services/admin_service.dart';
import '../widgets/info_panel.dart';
import '../widgets/state_blocks.dart';

/// The list of rows for one table, with Add and Edit.
class AdminTableScreen extends StatefulWidget {
  const AdminTableScreen({super.key, required this.config});

  final AdminTableConfig config;

  @override
  State<AdminTableScreen> createState() => _AdminTableScreenState();
}

class _AdminTableScreenState extends State<AdminTableScreen> {
  final _service = AdminService();
  List<Map<String, dynamic>> _rows = [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final rows = await _service.fetchRows(widget.config);
      if (!mounted) return;
      setState(() {
        _rows = rows;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  Future<void> _open([Map<String, dynamic>? row]) async {
    final changed = await context.push<bool>(
      Routes.adminEdit,
      extra: AdminEditArgs(widget.config, row),
    );
    if (changed == true && mounted) _load();
  }

  String _subtitle(Map<String, dynamic> row) {
    final parts = <String>[];
    for (final key in widget.config.subtitleKeys) {
      final value = row[key];
      if (value != null && value.toString().isNotEmpty) {
        parts.add(value.toString());
      }
    }
    if (row['is_published'] == false) parts.add('Hidden');
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final config = widget.config;
    final theme = Theme.of(context);

    Widget body;
    if (_loading && _rows.isEmpty) {
      body = ListView(children: const [LoadingBlock()]);
    } else if (_failed) {
      body = ListView(
        padding: const EdgeInsets.all(20),
        children: [ErrorBlock(onRetry: _load)],
      );
    } else if (_rows.isEmpty) {
      body = ListView(
        padding: const EdgeInsets.all(20),
        children: [
          InfoPanel(
            icon: Icons.inbox_outlined,
            title: 'Nothing here yet',
            message: config.canCreate
                ? 'Tap Add to create the first one.'
                : 'There are no rows to edit yet.',
          ),
        ],
      );
    } else {
      body = ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        itemCount: _rows.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final row = _rows[index];
          final subtitle = _subtitle(row);
          return Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 6,
              ),
              title: Text('${row[config.titleKey] ?? '(no title)'}'),
              subtitle: subtitle.isEmpty ? null : Text(subtitle),
              trailing: Icon(Icons.edit_outlined, color: theme.colorScheme.primary),
              onTap: () => _open(row),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(config.title),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: config.canCreate
          ? FloatingActionButton.extended(
              onPressed: () => _open(),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            )
          : null,
      body: SafeArea(
        child: RefreshIndicator(onRefresh: _load, child: body),
      ),
    );
  }
}