class ArticleModel {
  const ArticleModel({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleUr,
    required this.summaryEn,
    required this.summaryUr,
    required this.contentEn,
    required this.contentUr,
    required this.quranReference,
    required this.hadithReference,
    required this.isPremium,
  });

  final String id;
  final String category;
  final String titleEn;
  final String titleUr;
  final String summaryEn;
  final String summaryUr;
  final String contentEn;
  final String contentUr;
  final String quranReference;
  final String hadithReference;
  final bool isPremium;

  factory ArticleModel.fromMap(Map<String, dynamic> map) {
    String text(String key) => (map[key] as String?)?.trim() ?? '';
    return ArticleModel(
      id: map['id'] as String,
      category: text('category'),
      titleEn: text('title_en'),
      titleUr: text('title_ur'),
      summaryEn: text('summary_en'),
      summaryUr: text('summary_ur'),
      contentEn: text('content_en'),
      contentUr: text('content_ur'),
      quranReference: text('quran_reference'),
      hadithReference: text('hadith_reference'),
      isPremium: map['is_premium'] == true,
    );
  }

  String title(String lang) => _pick(lang, titleEn, titleUr);
  String summary(String lang) => _pick(lang, summaryEn, summaryUr);
  String content(String lang) => _pick(lang, contentEn, contentUr);

  /// The article text split into paragraphs (blank line = new paragraph).
  List<String> paragraphs(String lang) => content(lang)
      .split(RegExp(r'\n\s*\n'))
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();
}

String _pick(String lang, String en, String ur) =>
    lang == 'ur' && ur.isNotEmpty ? ur : en;