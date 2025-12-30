class Club {
  int id;
  String club_name;
  int? supervisor_id;
  String? description;
  String? meeting_day_time;

  Club({
    required this.id,
    required this.club_name,
    this.supervisor_id,
    this.description,
    this.meeting_day_time,
  });

  factory Club.fromJson(Map<String, dynamic> json) {
    return Club(
      id: json['id'] ?? 0,
      club_name: json['club_name'] ?? '',
      supervisor_id: json['supervisor_id'],
      description: json['description'],
      meeting_day_time: json['meeting_day_time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'club_name': club_name,
      'supervisor_id': supervisor_id,
      'description': description,
      'meeting_day_time': meeting_day_time,
    };
  }

  @override
  String toString() {
    return 'Club(id: ${id}, club_name: ${club_name}, supervisor_id: ${supervisor_id}, description: ${description}, meeting_day_time: ${meeting_day_time})';
  }
