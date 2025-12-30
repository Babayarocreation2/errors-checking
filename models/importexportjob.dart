class ImportExportJob {
  int id;
  String entity;
  String file_path;
  String action;
  String? status;
  String? error_log;
  DateTime? created_at;
  DateTime? completed_at;
  int user_id;

  ImportExportJob({
    required this.id,
    required this.entity,
    required this.file_path,
    required this.action,
    this.status,
    this.error_log,
    this.created_at,
    this.completed_at,
    required this.user_id,
  });

  factory ImportExportJob.fromJson(Map<String, dynamic> json) {
    return ImportExportJob(
      id: json['id'] ?? 0,
      entity: json['entity'] ?? '',
      file_path: json['file_path'] ?? '',
      action: json['action'] ?? '',
      status: json['status'],
      error_log: json['error_log'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      completed_at: json['completed_at'] != null ? DateTime.parse(json['completed_at']) : null,
      user_id: json['user_id'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'entity': entity,
      'file_path': file_path,
      'action': action,
      'status': status,
      'error_log': error_log,
      'created_at': created_at?.toIso8601String(),
      'completed_at': completed_at?.toIso8601String(),
      'user_id': user_id,
    };
  }

  @override
  String toString() {
    return 'ImportExportJob(id: ${id}, entity: ${entity}, file_path: ${file_path}, action: ${action}, status: ${status}, error_log: ${error_log}, created_at: ${created_at}, completed_at: ${completed_at}, user_id: ${user_id})';
  }
