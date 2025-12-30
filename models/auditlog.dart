class AuditLog {
  int id;
  int user_id;
  String action;
  String target_type;
  int? target_id;
  String? details;
  DateTime? timestamp;
  String? ip_address;
  String? device_info;

  AuditLog({
    required this.id,
    required this.user_id,
    required this.action,
    required this.target_type,
    this.target_id,
    this.details,
    this.timestamp,
    this.ip_address,
    this.device_info,
  });

  factory AuditLog.fromJson(Map<String, dynamic> json) {
    return AuditLog(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      action: json['action'] ?? '',
      target_type: json['target_type'] ?? '',
      target_id: json['target_id'],
      details: json['details'],
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : null,
      ip_address: json['ip_address'],
      device_info: json['device_info'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'action': action,
      'target_type': target_type,
      'target_id': target_id,
      'details': details,
      'timestamp': timestamp?.toIso8601String(),
      'ip_address': ip_address,
      'device_info': device_info,
    };
  }

  @override
  String toString() {
    return 'AuditLog(id: ${id}, user_id: ${user_id}, action: ${action}, target_type: ${target_type}, target_id: ${target_id}, details: ${details}, timestamp: ${timestamp}, ip_address: ${ip_address}, device_info: ${device_info})';
  }
