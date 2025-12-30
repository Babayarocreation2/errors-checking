class Assignment {
  int id;
  String title;
  String? description;
  int teacher_id;
  int? subject_id;
  String class_name;
  String section;
  DateTime due_date;
  int? max_mark;
  String? attachment;
  int? number_of_questions;

  Assignment({
    required this.id,
    required this.title,
    this.description,
    required this.teacher_id,
    this.subject_id,
    required this.class_name,
    required this.section,
    required this.due_date,
    this.max_mark,
    this.attachment,
    this.number_of_questions,
  });

  factory Assignment.fromJson(Map<String, dynamic> json) {
    return Assignment(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      teacher_id: json['teacher_id'] ?? 0,
      subject_id: json['subject_id'],
      class_name: json['class_name'] ?? '',
      section: json['section'] ?? '',
      due_date: DateTime.parse(json['due_date']),
      max_mark: json['max_mark'],
      attachment: json['attachment'],
      number_of_questions: json['number_of_questions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'teacher_id': teacher_id,
      'subject_id': subject_id,
      'class_name': class_name,
      'section': section,
      'due_date': due_date.toIso8601String(),
      'max_mark': max_mark,
      'attachment': attachment,
      'number_of_questions': number_of_questions,
    };
  }

  @override
  String toString() {
    return 'Assignment(id: ${id}, title: ${title}, description: ${description}, teacher_id: ${teacher_id}, subject_id: ${subject_id}, class_name: ${class_name}, section: ${section}, due_date: ${due_date}, max_mark: ${max_mark}, attachment: ${attachment}, number_of_questions: ${number_of_questions})';
  }
