class LegalComplianceOfficer {
  int id;
  int? user_id;
  String? certification;
  DateTime? appointed_at;

  LegalComplianceOfficer({
    required this.id,
    this.user_id,
    this.certification,
    this.appointed_at,
  });

  factory LegalComplianceOfficer.fromJson(Map<String, dynamic> json) {
    return LegalComplianceOfficer(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      certification: json['certification'],
      appointed_at: json['appointed_at'] != null ? DateTime.parse(json['appointed_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'certification': certification,
      'appointed_at': appointed_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'LegalComplianceOfficer(id: ${id}, user_id: ${user_id}, certification: ${certification}, appointed_at: ${appointed_at})';
  }
