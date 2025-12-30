class SessionManagement {
  int id;
  int user_id;
  String? device;
  String? location;
  DateTime? login_time;
  DateTime? logout_time;
  bool? is_active;

  SessionManagement({
    required this.id,
    required this.user_id,
    this.device,
    this.location,
    this.login_time,
    this.logout_time,
    this.is_active,
  });

  factory SessionManagement.fromJson(Map<String, dynamic> json) {
    return SessionManagement(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      device: json['device'],
      location: json['location'],
      login_time: json['login_time'] != null ? DateTime.parse(json['login_time']) : null,
      logout_time: json['logout_time'] != null ? DateTime.parse(json['logout_time']) : null,
      is_active: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'device': device,
      'location': location,
      'login_time': login_time?.toIso8601String(),
      'logout_time': logout_time?.toIso8601String(),
      'is_active': is_active,
    };
  }

  @override
  String toString() {
    return 'SessionManagement(id: ${id}, user_id: ${user_id}, device: ${device}, location: ${location}, login_time: ${login_time}, logout_time: ${logout_time}, is_active: ${is_active})';
  }
