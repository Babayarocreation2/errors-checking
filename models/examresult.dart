class ExamResult {
  int id;
  int exam_id;
  int student_id;
  double total_mark;
  String? grade;
  String? comments;

  ExamResult({
    required this.id,
    required this.exam_id,
    required this.student_id,
    required this.total_mark,
    this.grade,
    this.comments,
  });

  factory ExamResult.fromJson(Map<String, dynamic> json) {
    return ExamResult(
      id: json['id'] ?? 0,
      exam_id: json['exam_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      total_mark: (json['total_mark'] ?? 0).toDouble(),
      grade: json['grade'],
      comments: json['comments'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_id': exam_id,
      'student_id': student_id,
      'total_mark': total_mark,
      'grade': grade,
      'comments': comments,
    };
  }

  @override
  String toString() {
    return 'ExamResult(id: ${id}, exam_id: ${exam_id}, student_id: ${student_id}, total_mark: ${total_mark}, grade: ${grade}, comments: ${comments})';
  }
