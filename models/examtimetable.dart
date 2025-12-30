class ExamTimetable {
  int id;
  String? exam_name;
  int? class_id;
  String? subject;
  DateTime? start_time;
  DateTime? end_time;
  String? room;

  ExamTimetable({
    required this.id,
    this.exam_name,
    this.class_id,
    this.subject,
    this.start_time,
    this.end_time,
    this.room,
  });

  factory ExamTimetable.fromJson(Map<String, dynamic> json) {
    return ExamTimetable(
      id: json['id'] ?? 0,
      exam_name: json['exam_name'],
      class_id: json['class_id'],
      subject: json['subject'],
      start_time: json['start_time'] != null ? DateTime.parse(json['start_time']) : null,
      end_time: json['end_time'] != null ? DateTime.parse(json['end_time']) : null,
      room: json['room'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exam_name': exam_name,
      'class_id': class_id,
      'subject': subject,
      'start_time': start_time?.toIso8601String(),
      'end_time': end_time?.toIso8601String(),
      'room': room,
    };
  }

  @override
  String toString() {
    return 'ExamTimetable(id: ${id}, exam_name: ${exam_name}, class_id: ${class_id}, subject: ${subject}, start_time: ${start_time}, end_time: ${end_time}, room: ${room})';
  }
