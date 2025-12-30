class Achievement {
  int id;
  int student_id;
  String title;
  String? description;
  DateTime? date;

  Achievement({
    required this.id,
    required this.student_id,
    required this.title,
    this.description,
    this.date,
  });

  factory Achievement.fromJson(Map<String, dynamic> json) {
    return Achievement(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'title': title,
      'description': description,
      'date': date?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Achievement(id: ${id}, student_id: ${student_id}, title: ${title}, description: ${description}, date: ${date})';
  }
