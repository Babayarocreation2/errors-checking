class Auditor {
  int id;
  int? user_id;
  String auditor_type;
  String? certification;
  DateTime? appointed_at;

  Auditor({
    required this.id,
    this.user_id,
    required this.auditor_type,
    this.certification,
    this.appointed_at,
  });

  factory Auditor.fromJson(Map<String, dynamic> json) {
    return Auditor(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      auditor_type: json['auditor_type'] ?? '',
      certification: json['certification'],
      appointed_at: json['appointed_at'] != null ? DateTime.parse(json['appointed_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'auditor_type': auditor_type,
      'certification': certification,
      'appointed_at': appointed_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Auditor(id: ${id}, user_id: ${user_id}, auditor_type: ${auditor_type}, certification: ${certification}, appointed_at: ${appointed_at})';
  }
