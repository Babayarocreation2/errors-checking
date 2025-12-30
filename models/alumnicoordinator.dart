class AlumniCoordinator {
  int id;
  int? user_id;
  String? years_active;
  DateTime? appointed_at;

  AlumniCoordinator({
    required this.id,
    this.user_id,
    this.years_active,
    this.appointed_at,
  });

  factory AlumniCoordinator.fromJson(Map<String, dynamic> json) {
    return AlumniCoordinator(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      years_active: json['years_active'],
      appointed_at: json['appointed_at'] != null ? DateTime.parse(json['appointed_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'years_active': years_active,
      'appointed_at': appointed_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'AlumniCoordinator(id: ${id}, user_id: ${user_id}, years_active: ${years_active}, appointed_at: ${appointed_at})';
  }
