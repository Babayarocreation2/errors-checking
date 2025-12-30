class ExamAttendance {
  int id;
  int exam_id;
  int student_id;
  String status;
  bool? face_verified;
  String? face_data;

  ExamAttendance({
    required this.id,
    required this.exam_id,
    required this.student_id,
    required this.status,
    this.face_verified,
    this.face_data,
  });

  factory ExamAttendance.fromJson(Map<String, dynamic> json) {
    return ExamAttendance(
      id: json['id'] ?? 0,
      exam_id: json['exam_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      status: json['status'] ?? '',
      face_verified: json['face_verified'],
      face_data: json['face_data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_id': exam_id,
      'student_id': student_id,
      'status': status,
      'face_verified': face_verified,
      'face_data': face_data,
    };
  }

  @override
  String toString() {
    return 'ExamAttendance(id: ${id}, exam_id: ${exam_id}, student_id: ${student_id}, status: ${status}, face_verified: ${face_verified}, face_data: ${face_data})';
  }
