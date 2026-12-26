import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';

class LanguageProvider extends ChangeNotifier {
  LanguageProvider({AuthService? authService}) : _authService = authService {
    final savedInAccount = authService?.currentUser?.userMetadata?['language'];
    if (_isSupported(savedInAccount)) {
      _locale = Locale(savedInAccount as String);
    }
    _authSubscription = authService?.authStateChanges.listen(_handleAuthState);
    _loadSavedLanguage();
  }

  static const _prefsKey = 'app_language';
  static const _supported = {'en', 'ur'};

  final AuthService? _authService;
  StreamSubscription<AuthState>? _authSubscription;
  Locale _locale = const Locale('ur');
  bool _hasLocalChoice = false;
  bool _disposed = false;

  Locale get locale => _locale;

  bool _isSupported(Object? code) => code is String && _supported.contains(code);

  /// Called when the user picks a language. Works even when logged out.
  Future<void> setLanguage(String languageCode) async {
    if (!_supported.contains(languageCode)) {
      throw ArgumentError.value(
        languageCode,
        'languageCode',
        'Unsupported language.',
      );
    }
    _hasLocalChoice = true;
    _locale = Locale(languageCode);
    _safeNotify();
    await _saveLocally(languageCode);
    await _syncToAccount(languageCode);
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefsKey);
      if (_hasLocalChoice || !_isSupported(saved)) return;
      if (saved != _locale.languageCode) {
        _locale = Locale(saved!);
        _safeNotify();
      }
    } catch (error) {
      debugPrint('Could not read saved language: $error');
    }
  }

  Future<void> _saveLocally(String code) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, code);
    } catch (error) {
      debugPrint('Could not save language: $error');
    }
  }

  Future<void> _syncToAccount(String code) async {
    if (_authService?.currentUser == null) return;
    try {
      await _authService!.updateLanguage(code);
    } catch (error) {
      // The language still changes on this phone even if the network fails.
      debugPrint('Could not sync language to account: $error');
    }
  }

  void _handleAuthState(AuthState state) {
    // Only react to real sign-in events, not token refreshes or sign-outs.
    if (state.event != AuthChangeEvent.signedIn &&
        state.event != AuthChangeEvent.initialSession) {
      return;
    }
    final user = state.session?.user;
    if (user == null) return;

    final savedInAccount = user.userMetadata?['language'];
    if (_isSupported(savedInAccount)) {
      final code = savedInAccount as String;
      if (code != _locale.languageCode) {
        _locale = Locale(code);
        _saveLocally(code);
        _safeNotify();
      }
    } else {
      // New account: store the language chosen before signing up.
      _syncToAccount(_locale.languageCode);
    }
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _authSubscription?.cancel();
    super.dispose();
  }
}