import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/admin_config.dart';
import '../services/admin_service.dart';

/// A form built from the table's field list. Used for both Add and Edit.
class AdminEditScreen extends StatefulWidget {
  const AdminEditScreen({super.key, required this.args});

  final AdminEditArgs args;

  @override
  State<AdminEditScreen> createState() => _AdminEditScreenState();
}

class _AdminEditScreenState extends State<AdminEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _service = AdminService();
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, Object?> _values = {};
  bool _saving = false;

  AdminTableConfig get _config => widget.args.config;
  Map<String, dynamic>? get _row => widget.args.row;
  bool get _isNew => _row == null;

  @override
  void initState() {
    super.initState();
    for (final field in _config.fields) {
      final initial = _row?[field.key] ?? field.defaultValue;
      switch (field.type) {
        case AdminFieldType.boolean:
          _values[field.key] = initial == true;
        case AdminFieldType.choice:
          _values[field.key] =
              initial ?? (field.choices.isNotEmpty ? field.choices.first : null);
        case AdminFieldType.text:
        case AdminFieldType.multiline:
        case AdminFieldType.integer:
          _controllers[field.key] = TextEditingController(
            text: initial?.toString() ?? '',
          );
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Map<String, dynamic> _collect() {
    final out = <String, dynamic>{};
    for (final field in _config.fields) {
      switch (field.type) {
        case AdminFieldType.boolean:
        case AdminFieldType.choice:
          out[field.key] = _values[field.key];
        case AdminFieldType.integer:
          final text = _controllers[field.key]!.text.trim();
          out[field.key] = text.isEmpty ? null : int.tryParse(text);
        case AdminFieldType.text:
        case AdminFieldType.multiline:
          final text = _controllers[field.key]!.text.trim();
          out[field.key] = text.isEmpty ? null : text;
      }
    }
    return out;
  }

  void _show(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      final values = _collect();
      if (_isNew) {
        await _service.insert(_config, values);
      } else {
        await _service.update(_config, _row!['id'] as Object, values);
      }
      if (mounted) context.pop(true);
    } on PostgrestException catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        _show('Could not save: ${error.message}');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        _show('Could not save. Please try again.');
      }
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete this item?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    setState(() => _saving = true);
    try {
      await _service.delete(_config, _row!['id'] as Object);
      if (mounted) context.pop(true);
    } on PostgrestException catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        _show('Could not delete: ${error.message}');
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        _show('Could not delete. Please try again.');
      }
    }
  }

  Widget _buildField(AdminField field) {
    final label = field.required ? '${field.label} *' : field.label;
    switch (field.type) {
      case AdminFieldType.boolean:
        return SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(field.label),
          value: _values[field.key] == true,
          onChanged: _saving
              ? null
              : (value) => setState(() => _values[field.key] = value),
        );
      case AdminFieldType.choice:
        return DropdownButtonFormField<String>(
          initialValue: _values[field.key] as String?,
          decoration: InputDecoration(labelText: label, helperText: field.hint),
          items: [
            for (final choice in field.choices)
              DropdownMenuItem(value: choice, child: Text(choice)),
          ],
          onChanged: _saving
              ? null
              : (value) => setState(() => _values[field.key] = value),
        );
      case AdminFieldType.integer:
        return TextFormField(
          controller: _controllers[field.key],
          enabled: !_saving,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: label, helperText: field.hint),
          validator: (value) {
            final text = value?.trim() ?? '';
            if (text.isEmpty) return field.required ? 'Required' : null;
            return int.tryParse(text) == null ? 'Enter a whole number' : null;
          },
        );
      case AdminFieldType.text:
      case AdminFieldType.multiline:
        final multiline = field.type == AdminFieldType.multiline;
        return TextFormField(
          controller: _controllers[field.key],
          enabled: !_saving,
          minLines: multiline ? field.lines : 1,
          maxLines: multiline ? field.lines + 10 : 1,
          keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
          textDirection: field.rtl ? TextDirection.rtl : null,
          decoration: InputDecoration(
            labelText: label,
            helperText: field.hint,
            alignLabelWithHint: multiline,
          ),
          validator: (value) => field.required && (value?.trim().isEmpty ?? true)
              ? 'Required'
              : null,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? 'Add: ${_config.title}' : 'Edit: ${_config.title}'),
        actions: [
          if (!_isNew && _config.canDelete)
            IconButton(
              tooltip: 'Delete',
              onPressed: _saving ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                children: [
                  for (final field in _config.fields) ...[
                    _buildField(field),
                    const SizedBox(height: 14),
                  ],
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _saving ? null : _save,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      child: _saving
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Save'),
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