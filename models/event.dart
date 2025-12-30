class Event {
  int id;
  String title;
  String? description;
  DateTime start_time;
  DateTime end_time;
  int created_by;
  String audience;
  String event_type;
  DateTime? created_at;

  Event({
    required this.id,
    required this.title,
    this.description,
    required this.start_time,
    required this.end_time,
    required this.created_by,
    required this.audience,
    required this.event_type,
    this.created_at,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'],
      start_time: DateTime.parse(json['start_time']),
      end_time: DateTime.parse(json['end_time']),
      created_by: json['created_by'] ?? 0,
      audience: json['audience'] ?? '',
      event_type: json['event_type'] ?? '',
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'start_time': start_time.toIso8601String(),
      'end_time': end_time.toIso8601String(),
      'created_by': created_by,
      'audience': audience,
      'event_type': event_type,
      'created_at': created_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Event(id: ${id}, title: ${title}, description: ${description}, start_time: ${start_time}, end_time: ${end_time}, created_by: ${created_by}, audience: ${audience}, event_type: ${event_type}, created_at: ${created_at})';
  }
