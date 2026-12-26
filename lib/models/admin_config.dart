import 'package:material_ui/material_ui.dart';

enum AdminFieldType { text, multiline, integer, boolean, choice }

/// One editable column of a table in the Admin panel.
class AdminField {
  const AdminField(
    this.key,
    this.label, {
    this.type = AdminFieldType.text,
    this.required = false,
    this.choices = const [],
    this.hint,
    this.rtl = false,
    this.lines = 3,
    this.defaultValue,
  });

  final String key;
  final String label;
  final AdminFieldType type;
  final bool required;
  final List<String> choices;
  final String? hint;
  final bool rtl; // right-to-left text (Urdu / Arabic)
  final int lines;
  final Object? defaultValue;
}

/// Describes one table the admin can manage. The Admin panel builds its list
/// and edit screens from this, so adding a table is just adding a config.
class AdminTableConfig {
  const AdminTableConfig({
    required this.table,
    required this.title,
    required this.description,
    required this.icon,
    required this.titleKey,
    required this.fields,
    this.subtitleKeys = const [],
    this.orderBy = 'created_at',
    this.ascending = false,
    this.filter = const {},
    this.createDefaults = const {},
    this.canCreate = true,
    this.canDelete = true,
  });

  final String table;
  final String title;
  final String description;
  final IconData icon;
  final String titleKey;
  final List<String> subtitleKeys;
  final List<AdminField> fields;
  final String orderBy;
  final bool ascending;

  /// Only rows matching these values are listed (for example section = hadith).
  final Map<String, Object> filter;

  /// Values added to every new row.
  final Map<String, Object> createDefaults;
  final bool canCreate;
  final bool canDelete;
}

/// What the edit screen needs: the table and the row (null = new row).
class AdminEditArgs {
  const AdminEditArgs(this.config, this.row);

  final AdminTableConfig config;
  final Map<String, dynamic>? row;
}

/// The list of things the admin can manage.
class AdminConfigs {
  static const articles = AdminTableConfig(
    table: 'articles',
    title: 'Articles',
    description: 'Write articles. Only "approved" ones are visible to users.',
    icon: Icons.article_outlined,
    titleKey: 'title_en',
    subtitleKeys: ['scholar_review_status', 'category'],
    fields: [
      AdminField('category', 'Category', required: true, hint: 'For example: Communication'),
      AdminField('title_en', 'Title (English)', required: true),
      AdminField('title_ur', 'Title (Urdu)', required: true, rtl: true),
      AdminField('summary_en', 'Summary (English)', type: AdminFieldType.multiline, lines: 3),
      AdminField('summary_ur', 'Summary (Urdu)', type: AdminFieldType.multiline, lines: 3, rtl: true),
      AdminField('content_en', 'Article text (English)', type: AdminFieldType.multiline, lines: 10, hint: 'Leave a blank line between paragraphs'),
      AdminField('content_ur', 'Article text (Urdu)', type: AdminFieldType.multiline, lines: 10, rtl: true, hint: 'Leave a blank line between paragraphs'),
      AdminField('quran_reference', 'Qur’an reference', type: AdminFieldType.multiline, lines: 2, hint: 'Only scholar-approved references'),
      AdminField('hadith_reference', 'Hadith reference', type: AdminFieldType.multiline, lines: 2, hint: 'Only scholar-approved references'),
      AdminField(
        'scholar_review_status',
        'Review status',
        type: AdminFieldType.choice,
        choices: ['pending', 'approved', 'rejected'],
        required: true,
        defaultValue: 'pending',
        hint: 'Users only see "approved"',
      ),
      AdminField('is_premium', 'Premium article', type: AdminFieldType.boolean, defaultValue: false),
    ],
  );

  static const hadithBooks = AdminTableConfig(
    table: 'library_books',
    title: 'Hadith books',
    description: 'Books shown in the Hadith tab.',
    icon: Icons.auto_stories_outlined,
    titleKey: 'title_en',
    subtitleKeys: ['author_en'],
    orderBy: 'sort_order',
    ascending: true,
    filter: {'section': 'hadith'},
    createDefaults: {'section': 'hadith'},
    fields: _bookFields,
  );

  static const marriageBooks = AdminTableConfig(
    table: 'library_books',
    title: 'Read before marriage',
    description: 'Books shown in the Read before marriage list.',
    icon: Icons.local_library_outlined,
    titleKey: 'title_en',
    subtitleKeys: ['author_en'],
    orderBy: 'sort_order',
    ascending: true,
    filter: {'section': 'read_before_marriage'},
    createDefaults: {'section': 'read_before_marriage'},
    fields: _bookFields,
  );

  static const quran = AdminTableConfig(
    table: 'quran_items',
    title: 'Qur’an links',
    description: 'Add the reading link (PDF) for the full Qur’an and each para.',
    icon: Icons.menu_book,
    titleKey: 'name_en',
    subtitleKeys: ['para_number'],
    orderBy: 'sort_order',
    ascending: true,
    canCreate: false,
    canDelete: false,
    fields: [
      AdminField('name_ar', 'Name (Arabic)', rtl: true),
      AdminField('name_en', 'Name (English)', required: true),
      AdminField('file_url', 'Reading link (https)', hint: 'Public link to the PDF'),
      AdminField('is_published', 'Visible to users', type: AdminFieldType.boolean, defaultValue: true),
    ],
  );

  static const lessons = AdminTableConfig(
    table: 'lessons',
    title: 'Course lessons',
    description: 'Add lesson text and references after scholar review.',
    icon: Icons.calendar_month_outlined,
    titleKey: 'title_en',
    subtitleKeys: ['order_number'],
    orderBy: 'order_number',
    ascending: true,
    canCreate: false,
    canDelete: false,
    fields: [
      AdminField('order_number', 'Day number', type: AdminFieldType.integer, required: true),
      AdminField('title_en', 'Title (English)', required: true),
      AdminField('title_ur', 'Title (Urdu)', required: true, rtl: true),
      AdminField('content_en', 'Lesson text (English)', type: AdminFieldType.multiline, lines: 10, hint: 'Leave a blank line between paragraphs'),
      AdminField('content_ur', 'Lesson text (Urdu)', type: AdminFieldType.multiline, lines: 10, rtl: true),
      AdminField('practical_action', 'Practical step (English)', type: AdminFieldType.multiline, lines: 3),
      AdminField('practical_action_ur', 'Practical step (Urdu)', type: AdminFieldType.multiline, lines: 3, rtl: true),
      AdminField('quran_reference', 'Qur’an reference', type: AdminFieldType.multiline, lines: 2),
      AdminField('hadith_reference', 'Hadith reference', type: AdminFieldType.multiline, lines: 2),
      AdminField('is_published', 'Visible to users', type: AdminFieldType.boolean, defaultValue: true),
    ],
  );

  static const emergency = AdminTableConfig(
    table: 'emergency_contacts',
    title: 'Emergency contacts',
    description: 'Phone numbers shown on the Emergency page. Keep them accurate.',
    icon: Icons.health_and_safety_outlined,
    titleKey: 'name_en',
    subtitleKeys: ['phone', 'country_code'],
    orderBy: 'sort_order',
    ascending: true,
    createDefaults: {'country_code': 'PK'},
    fields: [
      AdminField('country_code', 'Country code', required: true, defaultValue: 'PK', hint: 'For example: PK'),
      AdminField(
        'category',
        'Type',
        type: AdminFieldType.choice,
        choices: ['emergency', 'women_safety', 'child', 'mental_health', 'legal', 'cyber', 'counseling'],
        required: true,
        defaultValue: 'emergency',
      ),
      AdminField('name_en', 'Name (English)', required: true),
      AdminField('name_ur', 'Name (Urdu)', required: true, rtl: true),
      AdminField('phone', 'Phone number', required: true, hint: 'For example: 15 or 0800 39393'),
      AdminField('description_en', 'Description (English)', type: AdminFieldType.multiline, lines: 2),
      AdminField('description_ur', 'Description (Urdu)', type: AdminFieldType.multiline, lines: 2, rtl: true),
      AdminField('sort_order', 'Order in list', type: AdminFieldType.integer, defaultValue: 0),
      AdminField('is_published', 'Visible to users', type: AdminFieldType.boolean, defaultValue: true),
    ],
  );

  static const List<AdminField> _bookFields = [
    AdminField('title_en', 'Title (English)', required: true),
    AdminField('title_ur', 'Title (Urdu)', required: true, rtl: true),
    AdminField('author_en', 'Author (English)'),
    AdminField('author_ur', 'Author (Urdu)', rtl: true),
    AdminField('description_en', 'Description (English)', type: AdminFieldType.multiline, lines: 3),
    AdminField('description_ur', 'Description (Urdu)', type: AdminFieldType.multiline, lines: 3, rtl: true),
    AdminField('cover_url', 'Cover image link (https)'),
    AdminField('file_url', 'Reading link (https)', hint: 'Public link to the PDF'),
    AdminField('sort_order', 'Order in list', type: AdminFieldType.integer, defaultValue: 0),
    AdminField('is_published', 'Visible to users', type: AdminFieldType.boolean, defaultValue: true),
  ];

  static const List<AdminTableConfig> all = [
    articles,
    hadithBooks,
    marriageBooks,
    quran,
    lessons,
    emergency,
  ];
}