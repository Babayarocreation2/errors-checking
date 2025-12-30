class BackupRecord {
  int id;
  String filename;
  String? schedule;
  DateTime? created_at;
  bool? restored;
  DateTime? restored_at;

  BackupRecord({
    required this.id,
    required this.filename,
    this.schedule,
    this.created_at,
    this.restored,
    this.restored_at,
  });

  factory BackupRecord.fromJson(Map<String, dynamic> json) {
    return BackupRecord(
      id: json['id'] ?? 0,
      filename: json['filename'] ?? '',
      schedule: json['schedule'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      restored: json['restored'],
      restored_at: json['restored_at'] != null ? DateTime.parse(json['restored_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'filename': filename,
      'schedule': schedule,
      'created_at': created_at?.toIso8601String(),
      'restored': restored,
      'restored_at': restored_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'BackupRecord(id: ${id}, filename: ${filename}, schedule: ${schedule}, created_at: ${created_at}, restored: ${restored}, restored_at: ${restored_at})';
  }
