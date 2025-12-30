class UserBadge {
  int id;
  int user_id;
  int badge_id;
  DateTime? awarded_at;

  UserBadge({
    required this.id,
    required this.user_id,
    required this.badge_id,
    this.awarded_at,
  });

  factory UserBadge.fromJson(Map<String, dynamic> json) {
    return UserBadge(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      badge_id: json['badge_id'] ?? 0,
      awarded_at: json['awarded_at'] != null ? DateTime.parse(json['awarded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'badge_id': badge_id,
      'awarded_at': awarded_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'UserBadge(id: ${id}, user_id: ${user_id}, badge_id: ${badge_id}, awarded_at: ${awarded_at})';
  }
