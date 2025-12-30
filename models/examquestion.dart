class ExamQuestion {
  int id;
  int exam_id;
  String question_text;
  String question_type;
  String? options;
  String? correct_answer;
  double mark_value;
  String? attachments;

  ExamQuestion({
    required this.id,
    required this.exam_id,
    required this.question_text,
    required this.question_type,
    this.options,
    this.correct_answer,
    required this.mark_value,
    this.attachments,
  });

  factory ExamQuestion.fromJson(Map<String, dynamic> json) {
    return ExamQuestion(
      id: json['id'] ?? 0,
      exam_id: json['exam_id'] ?? 0,
      question_text: json['question_text'] ?? '',
      question_type: json['question_type'] ?? '',
      options: json['options'],
      correct_answer: json['correct_answer'],
      mark_value: (json['mark_value'] ?? 0).toDouble(),
      attachments: json['attachments'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_id': exam_id,
      'question_text': question_text,
      'question_type': question_type,
      'options': options,
      'correct_answer': correct_answer,
      'mark_value': mark_value,
      'attachments': attachments,
    };
  }

  @override
  String toString() {
    return 'ExamQuestion(id: ${id}, exam_id: ${exam_id}, question_text: ${question_text}, question_type: ${question_type}, options: ${options}, correct_answer: ${correct_answer}, mark_value: ${mark_value}, attachments: ${attachments})';
  }
