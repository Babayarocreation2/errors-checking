class FeeAssignment {
  int id;
  int fee_structure_id;
  int student_id;
  DateTime? assigned_at;

  FeeAssignment({
    required this.id,
    required this.fee_structure_id,
    required this.student_id,
    this.assigned_at,
  });

  factory FeeAssignment.fromJson(Map<String, dynamic> json) {
    return FeeAssignment(
      id: json['id'] ?? 0,
      fee_structure_id: json['fee_structure_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      assigned_at: json['assigned_at'] != null ? DateTime.parse(json['assigned_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fee_structure_id': fee_structure_id,
      'student_id': student_id,
      'assigned_at': assigned_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'FeeAssignment(id: ${id}, fee_structure_id: ${fee_structure_id}, student_id: ${student_id}, assigned_at: ${assigned_at})';
  }
