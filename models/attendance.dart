class Attendance {
  int id;
  int? student_id;
  int? teacher_id;
  String? class_name;
  String? section;
  DateTime? date;
  String attendance_type;
  String? comment;
  int taken_by;
  int? exam_id;

  Attendance({
    required this.id,
    this.student_id,
    this.teacher_id,
    this.class_name,
    this.section,
    this.date,
    required this.attendance_type,
    this.comment,
    required this.taken_by,
    this.exam_id,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      id: json['id'] ?? 0,
      student_id: json['student_id'],
      teacher_id: json['teacher_id'],
      class_name: json['class_name'],
      section: json['section'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      attendance_type: json['attendance_type'] ?? '',
      comment: json['comment'],
      taken_by: json['taken_by'] ?? 0,
      exam_id: json['exam_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'teacher_id': teacher_id,
      'class_name': class_name,
      'section': section,
      'date': date?.toIso8601String(),
      'attendance_type': attendance_type,
      'comment': comment,
      'taken_by': taken_by,
      'exam_id': exam_id,
    };
  }

  @override
  String toString() {
    return 'Attendance(id: ${id}, student_id: ${student_id}, teacher_id: ${teacher_id}, class_name: ${class_name}, section: ${section}, date: ${date}, attendance_type: ${attendance_type}, comment: ${comment}, taken_by: ${taken_by}, exam_id: ${exam_id})';
  }
