class Localization {
  int id;
  String key;
  String value;
  String language;

  Localization({
    required this.id,
    required this.key,
    required this.value,
    required this.language,
  });

  factory Localization.fromJson(Map<String, dynamic> json) {
    return Localization(
      id: json['id'] ?? 0,
      key: json['key'] ?? '',
      value: json['value'] ?? '',
      language: json['language'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'key': key,
      'value': value,
      'language': language,
    };
  }

  @override
  String toString() {
    return 'Localization(id: ${id}, key: ${key}, value: ${value}, language: ${language})';
  }
