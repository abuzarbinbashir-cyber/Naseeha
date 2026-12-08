
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/question_model.dart';

class AssessmentRecord {
  const AssessmentRecord({required this.id, required this.isCompleted});

  final String id;
  final bool isCompleted;
}

class AssessmentService {
  AssessmentService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  static const assessmentType = 'nikah_readiness';

  final SupabaseClient _client;

  String? get currentUserId => _client.auth.currentUser?.id;
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  String get _requiredUserId {
    final id = currentUserId;
    if (id == null) {
      throw StateError('A signed-in user is required for the assessment.');
    }
    return id;
  }

  Future<List<QuestionModel>> fetchQuestions() async {
    final rows = await _client
        .from('questions')
        .select()
        .eq('is_active', true)
        .order('sort_order', ascending: true);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(QuestionModel.fromMap).toList();
  }

  /// The user's most recent readiness assessment, or null if they never began.
  Future<AssessmentRecord?> fetchLatestAssessment() async {
    final row = await _client
        .from('assessments')
        .select('id, status')
        .eq('user_id', _requiredUserId)
        .eq('assessment_type', assessmentType)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    if (row == null) return null;
    return AssessmentRecord(
      id: row['id'] as String,
      isCompleted: row['status'] == 'completed',
    );
  }

  Future<AssessmentRecord> createAssessment() async {
    final row = await _client
        .from('assessments')
        .insert({
          'user_id': _requiredUserId,
          'assessment_type': assessmentType,
          'status': 'in_progress',
        })
        .select('id, status')
        .single();
    return AssessmentRecord(
      id: row['id'] as String,
      isCompleted: row['status'] == 'completed',
    );
  }

  /// Map of question id -> chosen option id for one assessment.
  Future<Map<String, String>> fetchAnswers(String assessmentId) async {
    final rows = await _client
        .from('assessment_answers')
        .select('question_id, answer')
        .eq('assessment_id', assessmentId)
        .eq('user_id', _requiredUserId);

    final answers = <String, String>{};
    for (final row in List<Map<String, dynamic>>.from(rows)) {
      final answer = row['answer'] as String?;
      if (answer != null && answer.isNotEmpty) {
        answers[row['question_id'] as String] = answer;
      }
    }
    return answers;
  }

  Future<void> saveAnswer({
    required String assessmentId,
    required String questionId,
    required String optionId,
  }) async {
    await _client.from('assessment_answers').upsert({
      'assessment_id': assessmentId,
      'question_id': questionId,
      'user_id': _requiredUserId,
      'answer': optionId,
    }, onConflict: 'assessment_id,question_id,user_id');
  }

  Future<void> completeAssessment(String assessmentId) async {
    await _client
        .from('assessments')
        .update({'status': 'completed'})
        .eq('id', assessmentId)
        .eq('user_id', _requiredUserId);
  }
}