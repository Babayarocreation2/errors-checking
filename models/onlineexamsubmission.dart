class OnlineExamSubmission {
  int id;
  int exam_id;
  int student_id;
  DateTime? submitted_at;
  String? answers;

  OnlineExamSubmission({
    required this.id,
    required this.exam_id,
    required this.student_id,
    this.submitted_at,
    this.answers,
  });

  factory OnlineExamSubmission.fromJson(Map<String, dynamic> json) {
    return OnlineExamSubmission(
      id: json['id'] ?? 0,
      exam_id: json['exam_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      submitted_at: json['submitted_at'] != null ? DateTime.parse(json['submitted_at']) : null,
      answers: json['answers'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_id': exam_id,
      'student_id': student_id,
      'submitted_at': submitted_at?.toIso8601String(),
      'answers': answers,
    };
  }

  @override
  String toString() {
    return 'OnlineExamSubmission(id: ${id}, exam_id: ${exam_id}, student_id: ${student_id}, submitted_at: ${submitted_at}, answers: ${answers})';
  }
