class Subject {
  int id;
  String subject_name;
  String section;
  String class_name;
  String? subject_code;
  String? description;
  int? assigned_teacher_id;
  String? status;

  Subject({
    required this.id,
    required this.subject_name,
    required this.section,
    required this.class_name,
    this.subject_code,
    this.description,
    this.assigned_teacher_id,
    this.status,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'] ?? 0,
      subject_name: json['subject_name'] ?? '',
      section: json['section'] ?? '',
      class_name: json['class_name'] ?? '',
      subject_code: json['subject_code'],
      description: json['description'],
      assigned_teacher_id: json['assigned_teacher_id'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_name': subject_name,
      'section': section,
      'class_name': class_name,
      'subject_code': subject_code,
      'description': description,
      'assigned_teacher_id': assigned_teacher_id,
      'status': status,
    };
  }

  @override
  String toString() {
    return 'Subject(id: ${id}, subject_name: ${subject_name}, section: ${section}, class_name: ${class_name}, subject_code: ${subject_code}, description: ${description}, assigned_teacher_id: ${assigned_teacher_id}, status: ${status})';
  }
