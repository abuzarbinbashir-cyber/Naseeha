class CheckInModel {
  const CheckInModel({
    required this.date,
    required this.connectionLevel,
    this.gratitude = '',
    this.positive = '',
    this.concern = '',
    this.improvement = '',
  });

  /// Day of the check-in as yyyy-MM-dd.
  final String date;
  final int? connectionLevel;
  final String gratitude;
  final String positive;
  final String concern;
  final String improvement;

  factory CheckInModel.fromMap(Map<String, dynamic> map) {
    String text(String key) => (map[key] as String?) ?? '';
    return CheckInModel(
      date: map['checkin_date'] as String,
      connectionLevel: (map['connection_level'] as num?)?.toInt(),
      gratitude: text('gratitude_note'),
      positive: text('positive_note'),
      concern: text('concern_note'),
      improvement: text('improvement_note'),
    );
  }

  Map<String, dynamic> toRow(String userId) => {
    'user_id': userId,
    'checkin_date': date,
    'connection_level': connectionLevel,
    'gratitude_note': gratitude,
    'positive_note': positive,
    'concern_note': concern,
    'improvement_note': improvement,
  };
}