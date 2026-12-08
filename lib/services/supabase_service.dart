import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  SupabaseService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<List<Map<String, dynamic>>> fetchActiveQuestions() async {
    final rows = await _client.from('questions').select().eq('is_active', true);
    return List<Map<String, dynamic>>.from(rows);
  }

  Future<void> saveChatMessage({
    required String sessionId,
    required String text,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw StateError('A signed-in user is required to save a chat message.');
    }

    await _client.from('chat_messages').insert({
      'session_id': sessionId,
      'user_id': userId,
      'role': 'user',
      'message': text,
    });
  }
}
