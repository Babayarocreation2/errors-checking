class KYCVerification {
  int id;
  int user_id;
  String type;
  String? status;
  int? attempt_count;
  DateTime? last_attempt;
  DateTime? verified_at;
  int? verified_by;
  String? kyc_data_path;

  KYCVerification({
    required this.id,
    required this.user_id,
    required this.type,
    this.status,
    this.attempt_count,
    this.last_attempt,
    this.verified_at,
    this.verified_by,
    this.kyc_data_path,
  });

  factory KYCVerification.fromJson(Map<String, dynamic> json) {
    return KYCVerification(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      type: json['type'] ?? '',
      status: json['status'],
      attempt_count: json['attempt_count'],
      last_attempt: json['last_attempt'] != null ? DateTime.parse(json['last_attempt']) : null,
      verified_at: json['verified_at'] != null ? DateTime.parse(json['verified_at']) : null,
      verified_by: json['verified_by'],
      kyc_data_path: json['kyc_data_path'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'type': type,
      'status': status,
      'attempt_count': attempt_count,
      'last_attempt': last_attempt?.toIso8601String(),
      'verified_at': verified_at?.toIso8601String(),
      'verified_by': verified_by,
      'kyc_data_path': kyc_data_path,
    };
  }

  @override
  String toString() {
    return 'KYCVerification(id: ${id}, user_id: ${user_id}, type: ${type}, status: ${status}, attempt_count: ${attempt_count}, last_attempt: ${last_attempt}, verified_at: ${verified_at}, verified_by: ${verified_by}, kyc_data_path: ${kyc_data_path})';
  }
