import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/article_model.dart';

class ArticleService {
  ArticleService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  /// Only articles a scholar has approved are returned.
  Future<List<ArticleModel>> fetchApproved() async {
    final rows = await _client
        .from('articles')
        .select()
        .eq('scholar_review_status', 'approved')
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(ArticleModel.fromMap).toList();
  }
}