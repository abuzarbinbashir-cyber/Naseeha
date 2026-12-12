import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/checkin_model.dart';

class CheckInService {
  CheckInService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  String? get currentUserId => _client.auth.currentUser?.id;
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  String get _requiredUserId {
    final id = currentUserId;
    if (id == null) throw StateError('Sign in required.');
    return id;
  }

  Future<List<CheckInModel>> fetchRecent({int limit = 30}) async {
    final rows = await _client
        .from('daily_checkins')
        .select()
        .eq('user_id', _requiredUserId)
        .order('checkin_date', ascending: false)
        .limit(limit);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(CheckInModel.fromMap).toList();
  }

  /// One check-in per person per day: saving again the same day updates it.
  Future<void> save(CheckInModel checkIn) async {
    await _client
        .from('daily_checkins')
        .upsert(
          checkIn.toRow(_requiredUserId),
          onConflict: 'user_id,checkin_date',
        );
  }
}