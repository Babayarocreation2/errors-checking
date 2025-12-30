class Exam {
  int id;
  String exam_title;
  String exam_type;
  String class_name;
  String section;
  int? subject_id;
  DateTime date;
  int duration;
  String? seating_plan;
  bool? randomize_questions;
  String? proctoring_options;
  String? grading_scheme;
  int max_mark;
  int? passing_mark;
  String? instructions;
  String? file_attachment;

  Exam({
    required this.id,
    required this.exam_title,
    required this.exam_type,
    required this.class_name,
    required this.section,
    this.subject_id,
    required this.date,
    required this.duration,
    this.seating_plan,
    this.randomize_questions,
    this.proctoring_options,
    this.grading_scheme,
    required this.max_mark,
    this.passing_mark,
    this.instructions,
    this.file_attachment,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'] ?? 0,
      exam_title: json['exam_title'] ?? '',
      exam_type: json['exam_type'] ?? '',
      class_name: json['class_name'] ?? '',
      section: json['section'] ?? '',
      subject_id: json['subject_id'],
      date: DateTime.parse(json['date']),
      duration: json['duration'] ?? 0,
      seating_plan: json['seating_plan'],
      randomize_questions: json['randomize_questions'],
      proctoring_options: json['proctoring_options'],
      grading_scheme: json['grading_scheme'],
      max_mark: json['max_mark'] ?? 0,
      passing_mark: json['passing_mark'],
      instructions: json['instructions'],
      file_attachment: json['file_attachment'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_title': exam_title,
      'exam_type': exam_type,
      'class_name': class_name,
      'section': section,
      'subject_id': subject_id,
      'date': date.toIso8601String(),
      'duration': duration,
      'seating_plan': seating_plan,
      'randomize_questions': randomize_questions,
      'proctoring_options': proctoring_options,
      'grading_scheme': grading_scheme,
      'max_mark': max_mark,
      'passing_mark': passing_mark,
      'instructions': instructions,
      'file_attachment': file_attachment,
    };
  }

  @override
  String toString() {
    return 'Exam(id: ${id}, exam_title: ${exam_title}, exam_type: ${exam_type}, class_name: ${class_name}, section: ${section}, subject_id: ${subject_id}, date: ${date}, duration: ${duration}, seating_plan: ${seating_plan}, randomize_questions: ${randomize_questions}, proctoring_options: ${proctoring_options}, grading_scheme: ${grading_scheme}, max_mark: ${max_mark}, passing_mark: ${passing_mark}, instructions: ${instructions}, file_attachment: ${file_attachment})';
  }
