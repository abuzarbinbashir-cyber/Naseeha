class CourseModel {
  const CourseModel({
    required this.id,
    required this.titleEn,
    required this.titleUr,
    required this.descriptionEn,
    required this.descriptionUr,
  });

  final String id;
  final String titleEn;
  final String titleUr;
  final String descriptionEn;
  final String descriptionUr;

  factory CourseModel.fromMap(Map<String, dynamic> map) {
    String text(String key) => (map[key] as String?)?.trim() ?? '';
    return CourseModel(
      id: map['id'] as String,
      titleEn: text('title_en'),
      titleUr: text('title_ur'),
      descriptionEn: text('description_en'),
      descriptionUr: text('description_ur'),
    );
  }

  String title(String lang) => _pick(lang, titleEn, titleUr);
  String description(String lang) => _pick(lang, descriptionEn, descriptionUr);
}

class LessonModel {
  const LessonModel({
    required this.id,
    required this.courseId,
    required this.orderNumber,
    required this.titleEn,
    required this.titleUr,
    required this.contentEn,
    required this.contentUr,
    required this.practicalEn,
    required this.practicalUr,
    required this.quranReference,
    required this.hadithReference,
  });

  final String id;
  final String courseId;
  final int orderNumber;
  final String titleEn;
  final String titleUr;
  final String contentEn;
  final String contentUr;
  final String practicalEn;
  final String practicalUr;
  final String quranReference;
  final String hadithReference;

  factory LessonModel.fromMap(Map<String, dynamic> map) {
    String text(String key) => (map[key] as String?)?.trim() ?? '';
    return LessonModel(
      id: map['id'] as String,
      courseId: map['course_id'] as String,
      orderNumber: (map['order_number'] as num?)?.toInt() ?? 0,
      titleEn: text('title_en'),
      titleUr: text('title_ur'),
      contentEn: text('content_en'),
      contentUr: text('content_ur'),
      practicalEn: text('practical_action'),
      practicalUr: text('practical_action_ur'),
      quranReference: text('quran_reference'),
      hadithReference: text('hadith_reference'),
    );
  }

  String title(String lang) => _pick(lang, titleEn, titleUr);
  String content(String lang) => _pick(lang, contentEn, contentUr);
  String practicalAction(String lang) => _pick(lang, practicalEn, practicalUr);

  List<String> paragraphs(String lang) => content(lang)
      .split(RegExp(r'\n\s*\n'))
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty)
      .toList();
}

String _pick(String lang, String en, String ur) =>
    lang == 'ur' && ur.isNotEmpty ? ur : en;