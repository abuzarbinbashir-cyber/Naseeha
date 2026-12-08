/// One entry in the Quran list: either the full Quran or a single para.
class QuranItem {
  const QuranItem({
    required this.id,
    required this.isFull,
    required this.paraNumber,
    required this.nameAr,
    required this.nameEn,
    required this.fileUrl,
    required this.sortOrder,
  });

  final String id;
  final bool isFull;
  final int? paraNumber;
  final String nameAr;
  final String nameEn;
  final String? fileUrl;
  final int sortOrder;

  bool get hasFile => fileUrl != null && fileUrl!.trim().isNotEmpty;

  factory QuranItem.fromMap(Map<String, dynamic> map) {
    return QuranItem(
      id: map['id'] as String,
      isFull: map['item_type'] == 'full',
      paraNumber: (map['para_number'] as num?)?.toInt(),
      nameAr: (map['name_ar'] as String?) ?? '',
      nameEn: (map['name_en'] as String?) ?? '',
      fileUrl: map['file_url'] as String?,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }
}