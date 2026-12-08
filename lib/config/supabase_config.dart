import 'package:flutter_dotenv/flutter_dotenv.dart';

class SupabaseConfig {
  static bool get isConfigured {
    final url = dotenv.env['SUPABASE_URL']?.trim();
    final key = dotenv.env['SUPABASE_ANON_KEY']?.trim();
    return url != null &&
        url.startsWith('https://') &&
        !url.contains('xxxx') &&
        key != null &&
        key.isNotEmpty &&
        key != 'aapki_anon_key';
  }

  static String get url => _requiredValue('SUPABASE_URL');
  static String get anonKey => _requiredValue('SUPABASE_ANON_KEY');

  static String _requiredValue(String name) {
    final value = dotenv.env[name]?.trim();
    if (!isConfigured || value == null || value.isEmpty) {
      throw StateError(
        'Set a valid Supabase URL and publishable key in the project root .env file.',
      );
    }
    return value;
  }
}
