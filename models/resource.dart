class Resource {
  int id;
  String title;
  String resource_type;
  String? location;
  String? file_upload;
  String? description;
  int created_by;
  DateTime? created_at;

  Resource({
    required this.id,
    required this.title,
    required this.resource_type,
    this.location,
    this.file_upload,
    this.description,
    required this.created_by,
    this.created_at,
  });

  factory Resource.fromJson(Map<String, dynamic> json) {
    return Resource(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      resource_type: json['resource_type'] ?? '',
      location: json['location'],
      file_upload: json['file_upload'],
      description: json['description'],
      created_by: json['created_by'] ?? 0,
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'resource_type': resource_type,
      'location': location,
      'file_upload': file_upload,
      'description': description,
      'created_by': created_by,
      'created_at': created_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Resource(id: ${id}, title: ${title}, resource_type: ${resource_type}, location: ${location}, file_upload: ${file_upload}, description: ${description}, created_by: ${created_by}, created_at: ${created_at})';
  }
