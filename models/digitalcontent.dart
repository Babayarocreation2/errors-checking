class DigitalContent {
  int id;
  String title;
  String content_type;
  String url;
  int uploaded_by;
  String access_level;
  DateTime? uploaded_at;

  DigitalContent({
    required this.id,
    required this.title,
    required this.content_type,
    required this.url,
    required this.uploaded_by,
    required this.access_level,
    this.uploaded_at,
  });

  factory DigitalContent.fromJson(Map<String, dynamic> json) {
    return DigitalContent(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      content_type: json['content_type'] ?? '',
      url: json['url'] ?? '',
      uploaded_by: json['uploaded_by'] ?? 0,
      access_level: json['access_level'] ?? '',
      uploaded_at: json['uploaded_at'] != null ? DateTime.parse(json['uploaded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content_type': content_type,
      'url': url,
      'uploaded_by': uploaded_by,
      'access_level': access_level,
      'uploaded_at': uploaded_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'DigitalContent(id: ${id}, title: ${title}, content_type: ${content_type}, url: ${url}, uploaded_by: ${uploaded_by}, access_level: ${access_level}, uploaded_at: ${uploaded_at})';
  }
