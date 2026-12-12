import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/course_model.dart';

class CourseService {
  CourseService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  String? get currentUserId => _client.auth.currentUser?.id;
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Future<CourseModel?> fetchCourse() async {
    final row = await _client
        .from('courses')
        .select()
        .eq('is_published', true)
        .order('created_at', ascending: true)
        .limit(1)
        .maybeSingle();
    return row == null ? null : CourseModel.fromMap(row);
  }

  Future<List<LessonModel>> fetchLessons(String courseId) async {
    final rows = await _client
        .from('lessons')
        .select()
        .eq('course_id', courseId)
        .eq('is_published', true)
        .order('order_number', ascending: true);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(LessonModel.fromMap).toList();
  }

  Future<Set<String>> fetchCompletedLessonIds() async {
    final userId = currentUserId;
    if (userId == null) return <String>{};
    final rows = await _client
        .from('lesson_progress')
        .select('lesson_id')
        .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map((row) => row['lesson_id'] as String).toSet();
  }

  Future<void> setCompleted(String lessonId, bool completed) async {
    final userId = currentUserId;
    if (userId == null) throw StateError('Sign in required.');
    if (completed) {
      await _client.from('lesson_progress').upsert({
        'user_id': userId,
        'lesson_id': lessonId,
      }, onConflict: 'user_id,lesson_id');
    } else {
      await _client
          .from('lesson_progress')
          .delete()
          .eq('user_id', userId)
          .eq('lesson_id', lessonId);
    }
  }
}