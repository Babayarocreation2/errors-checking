class ExamResultAnalytics {
  int id;
  int? student_id;
  int? exam_id;
  String? subject;
  double? score;
  String? grade;
  String? remarks;

  ExamResultAnalytics({
    required this.id,
    this.student_id,
    this.exam_id,
    this.subject,
    this.score,
    this.grade,
    this.remarks,
  });

  factory ExamResultAnalytics.fromJson(Map<String, dynamic> json) {
    return ExamResultAnalytics(
      id: json['id'] ?? 0,
      student_id: json['student_id'],
      exam_id: json['exam_id'],
      subject: json['subject'],
      score: json['score'],
      grade: json['grade'],
      remarks: json['remarks'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'exam_id': exam_id,
      'subject': subject,
      'score': score,
      'grade': grade,
      'remarks': remarks,
    };
  }

  @override
  String toString() {
    return 'ExamResultAnalytics(id: ${id}, student_id: ${student_id}, exam_id: ${exam_id}, subject: ${subject}, score: ${score}, grade: ${grade}, remarks: ${remarks})';
  }
