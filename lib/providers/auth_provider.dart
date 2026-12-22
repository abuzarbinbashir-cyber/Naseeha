import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service) {
    _user = _service.currentUser;
    _subscription = _service.authStateChanges.listen(
      (state) {
        _user = state.session?.user;
        _isLoading = false;
        notifyListeners();
      },
      onError: (Object error, StackTrace stackTrace) {
        _authError = error;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  final AuthService _service;
  late final StreamSubscription<AuthState> _subscription;
  User? _user;
  bool _isLoading = true;
  Object? _authError;

  User? get user => _user;
  bool get isLoading => _isLoading;
  Object? get authError => _authError;

  /// True when the signed-in user has the admin role (set on the server only).
  bool get isAdmin => _user?.appMetadata['role'] == 'admin';

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) {
    return _service.signIn(email: email, password: password);
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) {
    return _service.signUp(email: email, password: password, name: name);
  }

  Future<void> signOut() => _service.signOut();

  Future<void> deleteAccount({required String password}) =>
      _service.deleteAccount(password: password);

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}