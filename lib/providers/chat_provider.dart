import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/chat_message_model.dart';
import '../services/ai_chat_service.dart';

class ChatProvider extends ChangeNotifier {
  ChatProvider(this._service) {
    _authSubscription = _service.authStateChanges.listen((state) {
      if (state.event == AuthChangeEvent.signedOut) {
        _reset();
        _notify();
      }
    });
  }

  final AiChatService _service;
  late final StreamSubscription<AuthState> _authSubscription;

  List<ChatMessage> _messages = [];
  List<ChatSessionSummary> _sessions = [];
  String? _sessionId;
  String? _loadedForUser;
  bool _loading = false;
  bool _sending = false;
  bool _safetyActive = false;
  bool _disposed = false;

  List<ChatMessage> get messages => _messages;
  List<ChatSessionSummary> get sessions => _sessions;
  String? get sessionId => _sessionId;
  bool get isLoading => _loading;
  bool get isSending => _sending;
  bool get hasLoaded => _loadedForUser != null;

  /// True after a reply that detected a safety concern. The screen then shows
  /// the "Get help now" button.
  bool get safetyActive => _safetyActive;

  /// Loads past chats and re-opens the most recent one.
  Future<void> load({bool force = false}) async {
    final userId = _service.currentUserId;
    if (userId == null) return;
    if (_loadedForUser != null && _loadedForUser != userId) _reset();
    if (!force && _loadedForUser == userId) return;
    if (_loading) return;

    _loading = true;
    _notify();
    try {
      final sessions = await _service.fetchSessions();
      _sessions = sessions;
      if (_sessionId == null && sessions.isNotEmpty) {
        _sessionId = sessions.first.id;
        _messages = await _service.fetchMessages(_sessionId!);
      }
      _loadedForUser = userId;
    } catch (_) {
      // Leave the chat empty; the user can still start a new conversation.
      _loadedForUser = userId;
    } finally {
      _loading = false;
      _notify();
    }
  }

  Future<void> refreshSessions() async {
    try {
      _sessions = await _service.fetchSessions();
      _notify();
    } catch (_) {}
  }

  void startNewChat() {
    if (_sending) return;
    _sessionId = null;
    _messages = [];
    _safetyActive = false;
    _notify();
  }

  Future<void> openSession(String sessionId) async {
    if (_sending) return;
    _loading = true;
    _notify();
    try {
      _messages = await _service.fetchMessages(sessionId);
      _sessionId = sessionId;
      _safetyActive = false;
    } catch (_) {
      // keep the current chat
    } finally {
      _loading = false;
      _notify();
    }
  }

  Future<bool> deleteSession(String sessionId) async {
    try {
      await _service.deleteSession(sessionId);
      _sessions = _sessions.where((s) => s.id != sessionId).toList();
      if (_sessionId == sessionId) {
        _sessionId = null;
        _messages = [];
        _safetyActive = false;
      }
      _notify();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Sends a message. Returns null on success, or an error code
  /// (see ChatException) so the screen can show a friendly message.
  Future<String?> send(String text, String languageCode) async {
    final message = text.trim();
    if (message.isEmpty || _sending) return null;

    final local = ChatMessage(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      role: 'user',
      text: message,
      createdAt: DateTime.now(),
    );
    _messages = [..._messages, local];
    _sending = true;
    _notify();

    try {
      final reply = await _service.sendMessage(
        message: message,
        languageCode: languageCode,
        sessionId: _sessionId,
      );
      final isNewSession = _sessionId != reply.sessionId;
      _sessionId = reply.sessionId;
      _messages = [
        ..._messages,
        ChatMessage(
          id: 'ai-${DateTime.now().microsecondsSinceEpoch}',
          role: 'assistant',
          text: reply.reply,
          createdAt: DateTime.now(),
          safetyFlag: reply.safetyCategory != null,
        ),
      ];
      _safetyActive = reply.safetyCategory != null;
      if (isNewSession) {
        _sessions = [
          ChatSessionSummary(
            id: reply.sessionId,
            title: message.length > 60 ? message.substring(0, 60) : message,
            createdAt: DateTime.now(),
            crisisFlag: reply.safetyCategory != null,
          ),
          ..._sessions,
        ];
      }
      return null;
    } on ChatException catch (error) {
      _messages = _messages.where((m) => m.id != local.id).toList();
      if (error.code == 'session_not_found') {
        _sessionId = null;
        _messages = [];
      }
      return error.code;
    } catch (_) {
      _messages = _messages.where((m) => m.id != local.id).toList();
      return 'network';
    } finally {
      _sending = false;
      _notify();
    }
  }

  void _reset() {
    _messages = [];
    _sessions = [];
    _sessionId = null;
    _loadedForUser = null;
    _loading = false;
    _sending = false;
    _safetyActive = false;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _authSubscription.cancel();
    super.dispose();
  }
}