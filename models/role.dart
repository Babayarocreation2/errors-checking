class Role {
  int id;
  int user_id;
  String role_name;
  DateTime? assigned_at;
  String? extra_fields;

  Role({
    required this.id,
    required this.user_id,
    required this.role_name,
    this.assigned_at,
    this.extra_fields,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      role_name: json['role_name'] ?? '',
      assigned_at: json['assigned_at'] != null ? DateTime.parse(json['assigned_at']) : null,
      extra_fields: json['extra_fields'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'role_name': role_name,
      'assigned_at': assigned_at?.toIso8601String(),
      'extra_fields': extra_fields,
    };
  }

  @override
  String toString() {
    return 'Role(id: ${id}, user_id: ${user_id}, role_name: ${role_name}, assigned_at: ${assigned_at}, extra_fields: ${extra_fields})';
  }
