class PhotoGallery {
  int id;
  String? title;
  String? description;
  String image_path;
  DateTime? uploaded_at;
  int? uploaded_by;

  PhotoGallery({
    required this.id,
    this.title,
    this.description,
    required this.image_path,
    this.uploaded_at,
    this.uploaded_by,
  });

  factory PhotoGallery.fromJson(Map<String, dynamic> json) {
    return PhotoGallery(
      id: json['id'] ?? 0,
      title: json['title'],
      description: json['description'],
      image_path: json['image_path'] ?? '',
      uploaded_at: json['uploaded_at'] != null ? DateTime.parse(json['uploaded_at']) : null,
      uploaded_by: json['uploaded_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_path': image_path,
      'uploaded_at': uploaded_at?.toIso8601String(),
      'uploaded_by': uploaded_by,
    };
  }

  @override
  String toString() {
    return 'PhotoGallery(id: ${id}, title: ${title}, description: ${description}, image_path: ${image_path}, uploaded_at: ${uploaded_at}, uploaded_by: ${uploaded_by})';
  }
