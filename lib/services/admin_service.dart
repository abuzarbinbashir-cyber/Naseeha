import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/admin_config.dart';

/// Reads and writes rows for the Admin panel. The database (Row Level
/// Security) only allows these changes for accounts marked as admin.
class AdminService {
  AdminService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<List<Map<String, dynamic>>> fetchRows(AdminTableConfig config) async {
    var query = _client.from(config.table).select();
    for (final entry in config.filter.entries) {
      query = query.eq(entry.key, entry.value);
    }
    final rows = await query.order(config.orderBy, ascending: config.ascending);
    return List<Map<String, dynamic>>.from(rows);
  }

  Future<int> countRows(AdminTableConfig config) async {
    var query = _client.from(config.table).select('id');
    for (final entry in config.filter.entries) {
      query = query.eq(entry.key, entry.value);
    }
    final rows = await query;
    return List<Map<String, dynamic>>.from(rows).length;
  }

  Future<int> countPendingArticles() async {
    final rows = await _client
        .from('articles')
        .select('id')
        .neq('scholar_review_status', 'approved');
    return List<Map<String, dynamic>>.from(rows).length;
  }

  Future<void> insert(AdminTableConfig config, Map<String, dynamic> values) async {
    await _client.from(config.table).insert({...config.createDefaults, ...values});
  }

  Future<void> update(
    AdminTableConfig config,
    Object id,
    Map<String, dynamic> values,
  ) async {
    await _client.from(config.table).update(values).eq('id', id);
  }

  Future<void> delete(AdminTableConfig config, Object id) async {
    await _client.from(config.table).delete().eq('id', id);
  }
}