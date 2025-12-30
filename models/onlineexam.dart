class OnlineExam {
  int id;
  String title;
  String? description;
  DateTime start_time;
  DateTime end_time;

  OnlineExam({
    required this.id,
    required this.title,
    this.description,
    required this.start_time,
    required this.end_time,
  });

  factory OnlineExam.fromJson(Map<String, dynamic> json) {
    return OnlineExam(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      start_time: DateTime.parse(json['start_time']),
      end_time: DateTime.parse(json['end_time']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'start_time': start_time.toIso8601String(),
      'end_time': end_time.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'OnlineExam(id: ${id}, title: ${title}, description: ${description}, start_time: ${start_time}, end_time: ${end_time})';
  }
