import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/question_model.dart';
import '../services/assessment_service.dart';

class AssessmentProvider extends ChangeNotifier {
  AssessmentProvider(this._service) {
    _authSubscription = _service.authStateChanges.listen((state) {
      if (state.event == AuthChangeEvent.signedOut) {
        _reset();
        _notify();
      }
    });
  }

  final AssessmentService _service;
  late final StreamSubscription<AuthState> _authSubscription;

  List<QuestionModel> _questions = [];
  Map<String, String> _answers = {};
  String? _assessmentId;
  String? _loadedForUser;
  bool _isCompleted = false;
  bool _isLoading = false;
  bool _isSaving = false;
  bool _disposed = false;
  Object? _error;
  int _index = 0;

  // ----- What the screens can read -----
  List<QuestionModel> get questions => _questions;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get hasLoaded => _loadedForUser != null;
  bool get hasAssessment => _assessmentId != null;
  bool get isCompleted => _isCompleted;
  Object? get error => _error;
  int get currentIndex => _index;
  int get total => _questions.length;
  int get answeredCount =>
      _questions.where((q) => _answers.containsKey(q.id)).length;

  QuestionModel? get currentQuestion =>
      _questions.isEmpty ? null : _questions[_index];
  bool get isFirst => _index == 0;
  bool get isLast => _questions.isNotEmpty && _index == _questions.length - 1;

  String? answerFor(String questionId) => _answers[questionId];

  // ----- Actions -----

  /// Loads questions and the user's saved progress.
  Future<void> load({bool force = false}) async {
    final userId = _service.currentUserId;
    if (userId == null) return;
    if (_loadedForUser != null && _loadedForUser != userId) _reset();
    if (!force && _loadedForUser == userId && _error == null) return;
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    _notify();
    try {
      final questions = await _service.fetchQuestions();
      final record = await _service.fetchLatestAssessment();
      final answers = record == null
          ? <String, String>{}
          : await _service.fetchAnswers(record.id);

      _questions = questions;
      _assessmentId = record?.id;
      _isCompleted = record?.isCompleted ?? false;
      _answers = answers;
      _loadedForUser = userId;
      if (_index >= _questions.length) _index = 0;
    } catch (error) {
      _error = error;
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  /// Begins, or continues from the first unanswered question.
  Future<void> start() async {
    if (_questions.isEmpty) return;
    if (_assessmentId == null || _isCompleted) await _createNew();
    final firstOpen = _questions.indexWhere((q) => !_answers.containsKey(q.id));
    _index = firstOpen == -1 ? 0 : firstOpen;
    _notify();
  }

  /// Starts a fresh reflection. Earlier answers stay saved in the database.
  Future<void> retake() async {
    await _createNew();
    _notify();
  }

  /// Saves the answer for the current question. Returns false if saving fails.
  Future<bool> answer(String optionId) async {
    final question = currentQuestion;
    final assessmentId = _assessmentId;
    if (question == null || assessmentId == null || _isSaving) return false;

    final previous = _answers[question.id];
    _answers[question.id] = optionId;
    _isSaving = true;
    _notify();
    try {
      await _service.saveAnswer(
        assessmentId: assessmentId,
        questionId: question.id,
        optionId: optionId,
      );
      return true;
    } catch (_) {
      if (previous == null) {
        _answers.remove(question.id);
      } else {
        _answers[question.id] = previous;
      }
      return false;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  void next() {
    if (_index < _questions.length - 1) {
      _index++;
      _notify();
    }
  }

  void back() {
    if (_index > 0) {
      _index--;
      _notify();
    }
  }

  /// Marks the assessment as completed. Throws if saving fails.
  Future<void> finish() async {
    final assessmentId = _assessmentId;
    if (assessmentId == null || _isSaving) return;
    _isSaving = true;
    _notify();
    try {
      await _service.completeAssessment(assessmentId);
      _isCompleted = true;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  // ----- Internals -----

  Future<void> _createNew() async {
    final record = await _service.createAssessment();
    _assessmentId = record.id;
    _isCompleted = false;
    _answers = {};
    _index = 0;
  }

  void _reset() {
    _questions = [];
    _answers = {};
    _assessmentId = null;
    _loadedForUser = null;
    _isCompleted = false;
    _isLoading = false;
    _isSaving = false;
    _error = null;
    _index = 0;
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