class Document {
  int id;
  String title;
  String file_url;
  int uploaded_by;
  DateTime? uploaded_at;

  Document({
    required this.id,
    required this.title,
    required this.file_url,
    required this.uploaded_by,
    this.uploaded_at,
  });

  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      file_url: json['file_url'] ?? '',
      uploaded_by: json['uploaded_by'] ?? 0,
      uploaded_at: json['uploaded_at'] != null ? DateTime.parse(json['uploaded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'file_url': file_url,
      'uploaded_by': uploaded_by,
      'uploaded_at': uploaded_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Document(id: ${id}, title: ${title}, file_url: ${file_url}, uploaded_by: ${uploaded_by}, uploaded_at: ${uploaded_at})';
  }
