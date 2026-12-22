import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/emergency_contact_model.dart';

class EmergencyService {
  EmergencyService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  /// Basic Pakistan numbers that always work, even without internet.
  static const List<EmergencyContact> fallbackContacts = [
    EmergencyContact(
      id: 'fallback-15',
      countryCode: 'PK',
      category: 'emergency',
      nameEn: 'Police',
      nameUr: 'پولیس',
      phone: '15',
      descriptionEn: 'For immediate danger or a crime in progress.',
      descriptionUr: 'فوری خطرے یا جرم کی صورت میں۔',
    ),
    EmergencyContact(
      id: 'fallback-1122',
      countryCode: 'PK',
      category: 'emergency',
      nameEn: 'Rescue 1122',
      nameUr: 'ریسکیو 1122',
      phone: '1122',
      descriptionEn:
          'Ambulance, fire and rescue. Available in many cities, but not everywhere.',
      descriptionUr: 'ایمبولینس، آگ اور ریسکیو۔ کئی شہروں میں دستیاب، ہر جگہ نہیں۔',
    ),
    EmergencyContact(
      id: 'fallback-115',
      countryCode: 'PK',
      category: 'emergency',
      nameEn: 'Edhi Ambulance',
      nameUr: 'ایدھی ایمبولینس',
      phone: '115',
      descriptionEn: 'Ambulance service.',
      descriptionUr: 'ایمبولینس کی خدمت۔',
    ),
  ];

  Future<List<EmergencyContact>> fetchContacts() async {
    final rows = await _client
        .from('emergency_contacts')
        .select()
        .eq('is_published', true)
        .order('sort_order', ascending: true);
    return List<Map<String, dynamic>>.from(
      rows,
    ).map(EmergencyContact.fromMap).toList();
  }
}