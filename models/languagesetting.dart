class LanguageSetting {
  int id;
  String language_code;
  String language_name;
  int? added_by;

  LanguageSetting({
    required this.id,
    required this.language_code,
    required this.language_name,
    this.added_by,
  });

  factory LanguageSetting.fromJson(Map<String, dynamic> json) {
    return LanguageSetting(
      id: json['id'] ?? 0,
      language_code: json['language_code'] ?? '',
      language_name: json['language_name'] ?? '',
      added_by: json['added_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'language_code': language_code,
      'language_name': language_name,
      'added_by': added_by,
    };
  }

  @override
  String toString() {
    return 'LanguageSetting(id: ${id}, language_code: ${language_code}, language_name: ${language_name}, added_by: ${added_by})';
  }
