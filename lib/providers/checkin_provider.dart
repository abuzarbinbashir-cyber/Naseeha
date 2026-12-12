import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/checkin_model.dart';
import '../services/checkin_service.dart';

class CheckInProvider extends ChangeNotifier {
  CheckInProvider(this._service) {
    _authSubscription = _service.authStateChanges.listen((state) {
      if (state.event == AuthChangeEvent.signedOut) {
        _reset();
        _notify();
      }
    });
  }

  final CheckInService _service;
  late final StreamSubscription<AuthState> _authSubscription;

  List<CheckInModel> _recent = [];
  String? _loadedForUser;
  bool _loading = false;
  bool _saving = false;
  bool _disposed = false;
  Object? _error;

  static String _key(DateTime day) => DateFormat('yyyy-MM-dd').format(day);

  List<CheckInModel> get recent => _recent;
  bool get isLoading => _loading;
  bool get isSaving => _saving;
  bool get hasLoaded => _loadedForUser != null;
  bool get hasError => _error != null;

  CheckInModel? get today {
    final key = _key(DateTime.now());
    for (final entry in _recent) {
      if (entry.date == key) return entry;
    }
    return null;
  }

  /// Days in a row with a check-in (today or yesterday counts as the start).
  int get streak {
    final dates = _recent.map((e) => e.date).toSet();
    var day = DateTime.now();
    if (!dates.contains(_key(day))) {
      day = day.subtract(const Duration(days: 1));
    }
    var count = 0;
    while (dates.contains(_key(day))) {
      count++;
      day = day.subtract(const Duration(days: 1));
    }
    return count;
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
      _recent = await _service.fetchRecent();
      _loadedForUser = userId;
    } catch (error) {
      _error = error;
    } finally {
      _loading = false;
      _notify();
    }
  }

  /// Saves (or updates) today's check-in. Returns false if saving fails.
  Future<bool> save({
    required int level,
    required String gratitude,
    required String positive,
    required String concern,
    required String improvement,
  }) async {
    if (_saving) return false;
    final entry = CheckInModel(
      date: _key(DateTime.now()),
      connectionLevel: level,
      gratitude: gratitude,
      positive: positive,
      concern: concern,
      improvement: improvement,
    );
    _saving = true;
    _notify();
    try {
      await _service.save(entry);
      _recent = [entry, ..._recent.where((e) => e.date != entry.date)];
      return true;
    } catch (_) {
      return false;
    } finally {
      _saving = false;
      _notify();
    }
  }

  void _reset() {
    _recent = [];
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