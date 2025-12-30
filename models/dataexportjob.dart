class DataExportJob {
  int id;
  int user_id;
  String entity;
  String? status;
  String? file_url;
  DateTime? created_at;

  DataExportJob({
    required this.id,
    required this.user_id,
    required this.entity,
    this.status,
    this.file_url,
    this.created_at,
  });

  factory DataExportJob.fromJson(Map<String, dynamic> json) {
    return DataExportJob(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      entity: json['entity'] ?? '',
      status: json['status'],
      file_url: json['file_url'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'entity': entity,
      'status': status,
      'file_url': file_url,
      'created_at': created_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'DataExportJob(id: ${id}, user_id: ${user_id}, entity: ${entity}, status: ${status}, file_url: ${file_url}, created_at: ${created_at})';
  }
