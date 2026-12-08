import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SecureSupabaseStorage extends LocalStorage implements GotrueAsyncStorage {
  SecureSupabaseStorage({
    required this.storage,
    required this.persistSessionKey,
  });

  final FlutterSecureStorage storage;
  final String persistSessionKey;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => await accessToken() != null;

  @override
  Future<String?> accessToken() => storage.read(key: persistSessionKey);

  @override
  Future<void> removePersistedSession() =>
      storage.delete(key: persistSessionKey);

  @override
  Future<void> persistSession(String persistSessionString) =>
      storage.write(key: persistSessionKey, value: persistSessionString);

  @override
  Future<String?> getItem({required String key}) =>
      storage.read(key: 'pkce_$key');

  @override
  Future<void> removeItem({required String key}) =>
      storage.delete(key: 'pkce_$key');

  @override
  Future<void> setItem({required String key, required String value}) =>
      storage.write(key: 'pkce_$key', value: value);
}
