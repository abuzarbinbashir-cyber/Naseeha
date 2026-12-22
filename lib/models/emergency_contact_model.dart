class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.countryCode,
    required this.category,
    required this.nameEn,
    required this.nameUr,
    required this.phone,
    required this.descriptionEn,
    required this.descriptionUr,
  });

  final String id;
  final String countryCode;
  final String category;
  final String nameEn;
  final String nameUr;
  final String phone;
  final String descriptionEn;
  final String descriptionUr;

  factory EmergencyContact.fromMap(Map<String, dynamic> map) {
    String text(String key) => (map[key] as String?)?.trim() ?? '';
    return EmergencyContact(
      id: map['id'] as String,
      countryCode: text('country_code'),
      category: text('category'),
      nameEn: text('name_en'),
      nameUr: text('name_ur'),
      phone: text('phone'),
      descriptionEn: text('description_en'),
      descriptionUr: text('description_ur'),
    );
  }

  /// The number with spaces and dashes removed, ready for the phone dialer.
  String get dialNumber => phone.replaceAll(RegExp(r'[^0-9+]'), '');

  String name(String lang) => lang == 'ur' && nameUr.isNotEmpty ? nameUr : nameEn;
  String description(String lang) =>
      lang == 'ur' && descriptionUr.isNotEmpty ? descriptionUr : descriptionEn;
}