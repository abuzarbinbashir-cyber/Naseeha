import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'config/supabase_config.dart';
import 'services/secure_supabase_storage.dart';

export 'app.dart' show MyApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  final isConfigured = SupabaseConfig.isConfigured;
  if (isConfigured) {
    final secureStorage = SecureSupabaseStorage(
      storage: const FlutterSecureStorage(),
      persistSessionKey:
          'sb-${Uri.parse(SupabaseConfig.url).host.split('.').first}-auth-token',
    );
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.anonKey,
      authOptions: FlutterAuthClientOptions(
        localStorage: secureStorage,
        pkceAsyncStorage: secureStorage,
      ),
    );
  }
  runApp(NaseehaApp(supabaseConfigured: isConfigured));
}
