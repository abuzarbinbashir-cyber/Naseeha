import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/course_model.dart';
import '../services/course_service.dart';

class CourseProvider extends ChangeNotifier {
  CourseProvider(this._service) {
    _authSubscription = _service.authStateChanges.listen((state) {
      if (state.event == AuthChangeEvent.signedOut) {
        _reset();
        _notify();
      }
    });
  }

  final CourseService _service;
  late final StreamSubscription<AuthState> _authSubscription;

  CourseModel? _course;
  List<LessonModel> _lessons = [];
  Set<String> _done = {};
  String? _loadedForUser;
  bool _loading = false;
  bool _saving = false;
  bool _disposed = false;
  Object? _error;

  CourseModel? get course => _course;
  List<LessonModel> get lessons => _lessons;
  bool get isLoading => _loading;
  bool get isSaving => _saving;
  bool get hasLoaded => _loadedForUser != null;
  bool get hasError => _error != null;
  int get totalCount => _lessons.length;
  int get completedCount => _lessons.where((l) => _done.contains(l.id)).length;
  bool isCompleted(String lessonId) => _done.contains(lessonId);

  /// The first lesson not finished yet, or null when all are done.
  LessonModel? get nextLesson {
    for (final lesson in _lessons) {
      if (!_done.contains(lesson.id)) return lesson;
    }
    return null;
  }

  LessonModel? lessonAfter(LessonModel lesson) {
    final index = _lessons.indexWhere((l) => l.id == lesson.id);
    if (index == -1 || index + 1 >= _lessons.length) return null;
    return _lessons[index + 1];
  }

  Future<void> load({bool force = false}) async {
    final userId = _service.currentUserId;
    if (userId == null) return;
    if (_loadedForUser != null && _loadedForUser != userId) _reset();
    if (!force && _loadedForUser == userId && _error == null) return;
    if (_loading) return;

    _loading = true;
    _error = null;
    _notify();
    try {
      final course = await _service.fetchCourse();
      final lessons = course == null
          ? <LessonModel>[]
          : await _service.fetchLessons(course.id);
      final done = await _service.fetchCompletedLessonIds();
      _course = course;
      _lessons = lessons;
      _done = done;
      _loadedForUser = userId;
    } catch (error) {
      _error = error;
    } finally {
      _loading = false;
      _notify();
    }
  }

  /// Marks a lesson done, or undoes it. Returns false if saving fails.
  Future<bool> toggleCompleted(String lessonId) async {
    if (_saving) return false;
    final wasDone = _done.contains(lessonId);
    _saving = true;
    _done = wasDone ? ({..._done}..remove(lessonId)) : {..._done, lessonId};
    _notify();
    try {
      await _service.setCompleted(lessonId, !wasDone);
      return true;
    } catch (_) {
      _done = wasDone ? {..._done, lessonId} : ({..._done}..remove(lessonId));
      return false;
    } finally {
      _saving = false;
      _notify();
    }
  }

  void _reset() {
    _course = null;
    _lessons = [];
    _done = {};
    _loadedForUser = null;
    _loading = false;
    _saving = false;
    _error = null;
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