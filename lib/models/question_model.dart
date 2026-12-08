/// One answer choice. The [id] (a, b, c, d) is what gets saved in the
/// database, so saved answers stay correct when the language changes.
class AnswerOption {
  const AnswerOption({required this.id, required this.en, required this.ur});

  final String id;
  final String en;
  final String ur;

  factory AnswerOption.fromMap(Map<String, dynamic> map) {
    return AnswerOption(
      id: map['id'].toString(),
      en: (map['en'] as String?) ?? '',
      ur: (map['ur'] as String?) ?? '',
    );
  }

  String label(String languageCode) => _pick(languageCode, en, ur);
}

class QuestionModel {
  const QuestionModel({
    required this.id,
    required this.category,
    required this.sortOrder,
    required this.questionEn,
    required this.questionUr,
    required this.options,
    required this.whyEn,
    required this.whyUr,
    required this.followUpEn,
    required this.followUpUr,
  });

  final String id;
  final String category;
  final int sortOrder;
  final String questionEn;
  final String questionUr;
  final List<AnswerOption> options;
  final String whyEn;
  final String whyUr;
  final String followUpEn;
  final String followUpUr;

  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    final rawOptions = map['options'];
    final options = rawOptions is List
        ? rawOptions
              .whereType<Map>()
              .map((o) => AnswerOption.fromMap(Map<String, dynamic>.from(o)))
              .toList()
        : <AnswerOption>[];

    return QuestionModel(
      id: map['id'] as String,
      category: (map['category'] as String?) ?? '',
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
      questionEn: (map['question_en'] as String?) ?? '',
      questionUr: (map['question_ur'] as String?) ?? '',
      options: options,
      whyEn: (map['why_it_matters_en'] as String?) ?? '',
      whyUr: (map['why_it_matters_ur'] as String?) ?? '',
      followUpEn: (map['follow_up_prompt'] as String?) ?? '',
      followUpUr: (map['follow_up_prompt_ur'] as String?) ?? '',
    );
  }

  String text(String languageCode) =>
      _pick(languageCode, questionEn, questionUr);
  String why(String languageCode) => _pick(languageCode, whyEn, whyUr);
  String followUp(String languageCode) =>
      _pick(languageCode, followUpEn, followUpUr);

  AnswerOption? optionById(String? optionId) {
    if (optionId == null) return null;
    for (final option in options) {
      if (option.id == optionId) return option;
    }
    return null;
  }
}

/// Display names for the question categories stored in the database.
class QuestionCategory {
  static const Map<String, ({String en, String ur})> _labels = {
    'deen_character': (en: 'Faith and character', ur: 'دین اور کردار'),
    'family': (en: 'Family expectations', ur: 'خاندانی توقعات'),
    'money': (en: 'Money and finances', ur: 'مال اور مالی منصوبہ بندی'),
    'career_education': (en: 'Career and education', ur: 'ملازمت اور تعلیم'),
    'children_parenting': (en: 'Children and parenting', ur: 'بچے اور تربیت'),
    'home_living': (en: 'Home and living arrangements', ur: 'گھر اور رہائش'),
    'communication': (en: 'Communication style', ur: 'گفتگو کا انداز'),
    'conflict': (en: 'Handling disagreements', ur: 'اختلافات سے نمٹنا'),
    'privacy_boundaries': (en: 'Privacy and boundaries', ur: 'رازداری اور حدود'),
    'health_wellbeing': (en: 'Health and wellbeing', ur: 'صحت اور فلاح'),
    'long_term_goals': (en: 'Long-term goals', ur: 'طویل مدتی مقاصد'),
    'deal_breakers': (en: 'Important limits', ur: 'اہم حدود'),
  };

  static String label(String key, String languageCode) {
    final entry = _labels[key];
    if (entry == null) return key;
    return languageCode == 'ur' ? entry.ur : entry.en;
  }
}

String _pick(String languageCode, String en, String ur) =>
    languageCode == 'ur' && ur.isNotEmpty ? ur : en;