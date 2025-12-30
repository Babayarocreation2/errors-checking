class News {
  int id;
  String title;
  String message;
  String? image;
  DateTime? created_at;
  int? created_by;

  News({
    required this.id,
    required this.title,
    required this.message,
    this.image,
    this.created_at,
    this.created_by,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      image: json['image'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      created_by: json['created_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'image': image,
      'created_at': created_at?.toIso8601String(),
      'created_by': created_by,
    };
  }

  @override
  String toString() {
    return 'News(id: ${id}, title: ${title}, message: ${message}, image: ${image}, created_at: ${created_at}, created_by: ${created_by})';
  }
