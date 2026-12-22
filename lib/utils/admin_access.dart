import 'package:supabase_flutter/supabase_flutter.dart';

/// True only for accounts marked as admin on the server (app_metadata.role).
/// This only decides what the app SHOWS. The database itself blocks any
/// non-admin from changing content (Row Level Security).
bool isAdminUser(User? user) => user?.appMetadata['role'] == 'admin';