class ResourceFile {
  int id;
  String title;
  String resource_type;
  String location;
  int uploaded_by;
  String? description;
  DateTime? uploaded_at;

  ResourceFile({
    required this.id,
    required this.title,
    required this.resource_type,
    required this.location,
    required this.uploaded_by,
    this.description,
    this.uploaded_at,
  });

  factory ResourceFile.fromJson(Map<String, dynamic> json) {
    return ResourceFile(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      resource_type: json['resource_type'] ?? '',
      location: json['location'] ?? '',
      uploaded_by: json['uploaded_by'] ?? 0,
      description: json['description'],
      uploaded_at: json['uploaded_at'] != null ? DateTime.parse(json['uploaded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'resource_type': resource_type,
      'location': location,
      'uploaded_by': uploaded_by,
      'description': description,
      'uploaded_at': uploaded_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'ResourceFile(id: ${id}, title: ${title}, resource_type: ${resource_type}, location: ${location}, uploaded_by: ${uploaded_by}, description: ${description}, uploaded_at: ${uploaded_at})';
  }
