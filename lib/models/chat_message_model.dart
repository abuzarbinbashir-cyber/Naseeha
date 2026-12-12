class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.role,
    required this.text,
    required this.createdAt,
    this.safetyFlag = false,
  });

  final String id;
  final String role; // 'user' or 'assistant'
  final String text;
  final DateTime createdAt;
  final bool safetyFlag;

  bool get isUser => role == 'user';

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String,
      role: map['role'] as String,
      text: (map['message'] as String?) ?? '',
      createdAt:
          DateTime.tryParse((map['created_at'] as String?) ?? '')?.toLocal() ??
          DateTime.now(),
      safetyFlag: map['safety_flag'] == true,
    );
  }
}

class ChatSessionSummary {
  const ChatSessionSummary({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.crisisFlag,
  });

  final String id;
  final String title;
  final DateTime createdAt;
  final bool crisisFlag;

  factory ChatSessionSummary.fromMap(Map<String, dynamic> map) {
    return ChatSessionSummary(
      id: map['id'] as String,
      title: ((map['title'] as String?) ?? '').trim(),
      createdAt:
          DateTime.tryParse((map['created_at'] as String?) ?? '')?.toLocal() ??
          DateTime.now(),
      crisisFlag: map['crisis_flag'] == true,
    );
  }
}

/// What the secure function sends back.
class ChatReply {
  const ChatReply({
    required this.sessionId,
    required this.reply,
    required this.safetyCategory,
  });

  final String sessionId;
  final String reply;

  /// null, or one of: self_harm, abuse_violence, coercion
  final String? safetyCategory;
}