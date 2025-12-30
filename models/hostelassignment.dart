class HostelAssignment {
  int id;
  int student_id;
  int room_id;
  DateTime? assigned_at;

  HostelAssignment({
    required this.id,
    required this.student_id,
    required this.room_id,
    this.assigned_at,
  });

  factory HostelAssignment.fromJson(Map<String, dynamic> json) {
    return HostelAssignment(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      room_id: json['room_id'] ?? 0,
      assigned_at: json['assigned_at'] != null ? DateTime.parse(json['assigned_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'room_id': room_id,
      'assigned_at': assigned_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'HostelAssignment(id: ${id}, student_id: ${student_id}, room_id: ${room_id}, assigned_at: ${assigned_at})';
  }
