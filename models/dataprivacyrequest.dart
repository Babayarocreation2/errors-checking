class DataPrivacyRequest {
  int id;
  int user_id;
  String request_type;
  String? reason;
  String? status;
  DateTime? created_at;
  DateTime? processed_at;
  int? processed_by;
  String? details;

  DataPrivacyRequest({
    required this.id,
    required this.user_id,
    required this.request_type,
    this.reason,
    this.status,
    this.created_at,
    this.processed_at,
    this.processed_by,
    this.details,
  });

  factory DataPrivacyRequest.fromJson(Map<String, dynamic> json) {
    return DataPrivacyRequest(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      request_type: json['request_type'] ?? '',
      reason: json['reason'],
      status: json['status'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      processed_at: json['processed_at'] != null ? DateTime.parse(json['processed_at']) : null,
      processed_by: json['processed_by'],
      details: json['details'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'request_type': request_type,
      'reason': reason,
      'status': status,
      'created_at': created_at?.toIso8601String(),
      'processed_at': processed_at?.toIso8601String(),
      'processed_by': processed_by,
      'details': details,
    };
  }

  @override
  String toString() {
    return 'DataPrivacyRequest(id: ${id}, user_id: ${user_id}, request_type: ${request_type}, reason: ${reason}, status: ${status}, created_at: ${created_at}, processed_at: ${processed_at}, processed_by: ${processed_by}, details: ${details})';
  }
