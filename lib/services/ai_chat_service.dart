import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/chat_message_model.dart';

/// A problem with a code the screen can turn into a friendly message.
/// Codes: rate_limited, too_long, empty, session_not_found, unauthorized,
/// ai_unavailable, network
class ChatException implements Exception {
  const ChatException(this.code);
  final String code;

  @override
  String toString() => 'ChatException($code)';
}

class AiChatService {
  AiChatService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  /// Name of the Supabase Edge Function that talks to the AI.
  static const functionName = 'naseeha-chat';

  final SupabaseClient _client;

  String? get currentUserId => _client.auth.currentUser?.id;
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  String get _requiredUserId {
    final id = currentUserId;
    if (id == null) throw const ChatException('unauthorized');
    return id;
  }

  Future<ChatReply> sendMessage({
    required String message,
    required String languageCode,
    String? sessionId,
  }) async {
    try {
      final response = await _client.functions
          .invoke(
            functionName,
            body: {
              'message': message,
              'session_id': sessionId,
              'language': languageCode,
            },
          )
          .timeout(const Duration(seconds: 70));

      final data = response.data;
      if (data is! Map) throw const ChatException('ai_unavailable');
      final reply = data['reply'];
      final newSessionId = data['session_id'];
      if (reply is! String || newSessionId is! String) {
        throw const ChatException('ai_unavailable');
      }
      final safety = data['safety'];
      return ChatReply(
        sessionId: newSessionId,
        reply: reply,
        safetyCategory: safety is Map ? safety['category'] as String? : null,
      );
    } on ChatException {
      rethrow;
    } on FunctionException catch (error) {
      throw ChatException(_codeFor(error));
    } on TimeoutException {
      throw const ChatException('network');
    } catch (_) {
      throw const ChatException('network');
    }
  }

  String _codeFor(FunctionException error) {
    final details = error.details;
    final code = details is Map ? details['error'] : null;
    if (error.status == 429) return 'rate_limited';
    if (error.status == 404) return 'session_not_found';
    if (error.status == 401) return 'unauthorized';
    if (error.status == 400 && code is String) return code;
    return 'ai_unavailable';
  }

  Future<List<ChatSessionSummary>> fetchSessions({int limit = 30}) async {
    final rows = await _client
        .from('chat_sessions')
        .select('id, title, created_at, crisis_flag')
        .eq('user_id', _requiredUserId)
        .order('created_at', ascending: false)
        .limit(limit);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(ChatSessionSummary.fromMap).toList();
  }

  Future<List<ChatMessage>> fetchMessages(String sessionId) async {
    final rows = await _client
        .from('chat_messages')
        .select()
        .eq('session_id', sessionId)
        .eq('user_id', _requiredUserId)
        .order('created_at', ascending: true);
    return List<Map<String, dynamic>>.from(rows)
        .map(ChatMessage.fromMap)
        .where((m) => m.role == 'user' || m.role == 'assistant')
        .toList();
  }

  Future<void> deleteSession(String sessionId) async {
    await _client
        .from('chat_sessions')
        .delete()
        .eq('id', sessionId)
        .eq('user_id', _requiredUserId);
  }
}