class IncidentLog {
  int id;
  int student_id;
  DateTime? date_time;
  String incident_type;
  String? description;
  String? action_taken;
  String? staff_involved;
  String? follow_up;
  String? attachments;

  IncidentLog({
    required this.id,
    required this.student_id,
    this.date_time,
    required this.incident_type,
    this.description,
    this.action_taken,
    this.staff_involved,
    this.follow_up,
    this.attachments,
  });

  factory IncidentLog.fromJson(Map<String, dynamic> json) {
    return IncidentLog(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      date_time: json['date_time'] != null ? DateTime.parse(json['date_time']) : null,
      incident_type: json['incident_type'] ?? '',
      description: json['description'],
      action_taken: json['action_taken'],
      staff_involved: json['staff_involved'],
      follow_up: json['follow_up'],
      attachments: json['attachments'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'date_time': date_time?.toIso8601String(),
      'incident_type': incident_type,
      'description': description,
      'action_taken': action_taken,
      'staff_involved': staff_involved,
      'follow_up': follow_up,
      'attachments': attachments,
    };
  }

  @override
  String toString() {
    return 'IncidentLog(id: ${id}, student_id: ${student_id}, date_time: ${date_time}, incident_type: ${incident_type}, description: ${description}, action_taken: ${action_taken}, staff_involved: ${staff_involved}, follow_up: ${follow_up}, attachments: ${attachments})';
  }
