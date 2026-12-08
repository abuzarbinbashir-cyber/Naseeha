/// A book in the Hadith or "Read before marriage" sections.
class LibraryBook {
  const LibraryBook({
    required this.id,
    required this.section,
    required this.titleEn,
    required this.titleUr,
    required this.authorEn,
    required this.authorUr,
    required this.descriptionEn,
    required this.descriptionUr,
    required this.coverUrl,
    required this.fileUrl,
    required this.sortOrder,
  });

  final String id;
  final String section;
  final String titleEn;
  final String titleUr;
  final String authorEn;
  final String authorUr;
  final String descriptionEn;
  final String descriptionUr;
  final String? coverUrl;
  final String? fileUrl;
  final int sortOrder;

  bool get hasFile => fileUrl != null && fileUrl!.trim().isNotEmpty;
  bool get hasCover => coverUrl != null && coverUrl!.trim().isNotEmpty;

  factory LibraryBook.fromMap(Map<String, dynamic> map) {
    return LibraryBook(
      id: map['id'] as String,
      section: (map['section'] as String?) ?? '',
      titleEn: (map['title_en'] as String?) ?? '',
      titleUr: (map['title_ur'] as String?) ?? '',
      authorEn: (map['author_en'] as String?) ?? '',
      authorUr: (map['author_ur'] as String?) ?? '',
      descriptionEn: (map['description_en'] as String?) ?? '',
      descriptionUr: (map['description_ur'] as String?) ?? '',
      coverUrl: map['cover_url'] as String?,
      fileUrl: map['file_url'] as String?,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  String title(String languageCode) => _pick(languageCode, titleEn, titleUr);
  String author(String languageCode) => _pick(languageCode, authorEn, authorUr);
  String description(String languageCode) =>
      _pick(languageCode, descriptionEn, descriptionUr);
}

String _pick(String languageCode, String en, String ur) =>
    languageCode == 'ur' && ur.isNotEmpty ? ur : en;