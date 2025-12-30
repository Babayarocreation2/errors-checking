class ClubMembership {
  int id;
  int student_id;
  int club_id;
  DateTime? join_date;

  ClubMembership({
    required this.id,
    required this.student_id,
    required this.club_id,
    this.join_date,
  });

  factory ClubMembership.fromJson(Map<String, dynamic> json) {
    return ClubMembership(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      club_id: json['club_id'] ?? 0,
      join_date: json['join_date'] != null ? DateTime.parse(json['join_date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'club_id': club_id,
      'join_date': join_date?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'ClubMembership(id: ${id}, student_id: ${student_id}, club_id: ${club_id}, join_date: ${join_date})';
  }
