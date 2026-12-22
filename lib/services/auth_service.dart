import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  AuthService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  User? get currentUser => _client.auth.currentUser;
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) {
    return _client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': name},
    );
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) {
    return _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> updateLanguage(String languageCode) async {
    await _client.auth.updateUser(
      UserAttributes(data: {'language': languageCode}),
    );
  }

  Future<void> signOut() => _client.auth.signOut();

  /// Permanently deletes the signed-in account.
  /// 1) checks the password again, 2) asks the secure server function to
  /// delete the account and all its data, 3) signs out on this phone.
  Future<void> deleteAccount({required String password}) async {
    final email = currentUser?.email;
    if (email == null) {
      throw StateError('No signed-in user.');
    }
    // Throws an AuthException if the password is wrong.
    await _client.auth.signInWithPassword(email: email, password: password);

    await _client.functions.invoke('delete-account', body: {'confirm': true});

    try {
      await _client.auth.signOut(scope: SignOutScope.local);
    } catch (_) {
      // The account is already gone; the session is cleared either way.
    }
  }
}