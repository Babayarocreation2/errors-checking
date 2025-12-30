class ExamReevaluation {
  int id;
  int? student_id;
  int? exam_id;
  String? subject;
  String? reason;
  String? status;
  DateTime? requested_at;
  DateTime? reviewed_at;
  int? reviewer_id;

  ExamReevaluation({
    required this.id,
    this.student_id,
    this.exam_id,
    this.subject,
    this.reason,
    this.status,
    this.requested_at,
    this.reviewed_at,
    this.reviewer_id,
  });

  factory ExamReevaluation.fromJson(Map<String, dynamic> json) {
    return ExamReevaluation(
      id: json['id'] ?? 0,
      student_id: json['student_id'],
      exam_id: json['exam_id'],
      subject: json['subject'],
      reason: json['reason'],
      status: json['status'],
      requested_at: json['requested_at'] != null ? DateTime.parse(json['requested_at']) : null,
      reviewed_at: json['reviewed_at'] != null ? DateTime.parse(json['reviewed_at']) : null,
      reviewer_id: json['reviewer_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'exam_id': exam_id,
      'subject': subject,
      'reason': reason,
      'status': status,
      'requested_at': requested_at?.toIso8601String(),
      'reviewed_at': reviewed_at?.toIso8601String(),
      'reviewer_id': reviewer_id,
    };
  }

  @override
  String toString() {
    return 'ExamReevaluation(id: ${id}, student_id: ${student_id}, exam_id: ${exam_id}, subject: ${subject}, reason: ${reason}, status: ${status}, requested_at: ${requested_at}, reviewed_at: ${reviewed_at}, reviewer_id: ${reviewer_id})';
  }
