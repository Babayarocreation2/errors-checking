class AssignmentSubmission {
  int id;
  int assignment_id;
  int student_id;
  DateTime? submitted_at;
  String? file_upload;
  String? answer_text;
  String? comments;
  int? mark;
  String? feedback;

  AssignmentSubmission({
    required this.id,
    required this.assignment_id,
    required this.student_id,
    this.submitted_at,
    this.file_upload,
    this.answer_text,
    this.comments,
    this.mark,
    this.feedback,
  });

  factory AssignmentSubmission.fromJson(Map<String, dynamic> json) {
    return AssignmentSubmission(
      id: json['id'] ?? 0,
      assignment_id: json['assignment_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      submitted_at: json['submitted_at'] != null ? DateTime.parse(json['submitted_at']) : null,
      file_upload: json['file_upload'],
      answer_text: json['answer_text'],
      comments: json['comments'],
      mark: json['mark'],
      feedback: json['feedback'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'assignment_id': assignment_id,
      'student_id': student_id,
      'submitted_at': submitted_at?.toIso8601String(),
      'file_upload': file_upload,
      'answer_text': answer_text,
      'comments': comments,
      'mark': mark,
      'feedback': feedback,
    };
  }

  @override
  String toString() {
    return 'AssignmentSubmission(id: ${id}, assignment_id: ${assignment_id}, student_id: ${student_id}, submitted_at: ${submitted_at}, file_upload: ${file_upload}, answer_text: ${answer_text}, comments: ${comments}, mark: ${mark}, feedback: ${feedback})';
  }
