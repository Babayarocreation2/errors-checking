class SubjectGrade {
  int id;
  int report_card_id;
  String subject;
  double score;
  String? grade;

  SubjectGrade({
    required this.id,
    required this.report_card_id,
    required this.subject,
    required this.score,
    this.grade,
  });

  factory SubjectGrade.fromJson(Map<String, dynamic> json) {
    return SubjectGrade(
      id: json['id'] ?? 0,
      report_card_id: json['report_card_id'] ?? 0,
      subject: json['subject'] ?? '',
      score: (json['score'] ?? 0).toDouble(),
      grade: json['grade'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'report_card_id': report_card_id,
      'subject': subject,
      'score': score,
      'grade': grade,
    };
  }

  @override
  String toString() {
    return 'SubjectGrade(id: ${id}, report_card_id: ${report_card_id}, subject: ${subject}, score: ${score}, grade: ${grade})';
  }
