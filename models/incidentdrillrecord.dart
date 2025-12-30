class IncidentDrillRecord {
  int id;
  String incident_type;
  DateTime? date;
  String? description;
  String? staff_involved;
  String? outcome_report;

  IncidentDrillRecord({
    required this.id,
    required this.incident_type,
    this.date,
    this.description,
    this.staff_involved,
    this.outcome_report,
  });

  factory IncidentDrillRecord.fromJson(Map<String, dynamic> json) {
    return IncidentDrillRecord(
      id: json['id'] ?? 0,
      incident_type: json['incident_type'] ?? '',
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      description: json['description'],
      staff_involved: json['staff_involved'],
      outcome_report: json['outcome_report'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'incident_type': incident_type,
      'date': date?.toIso8601String(),
      'description': description,
      'staff_involved': staff_involved,
      'outcome_report': outcome_report,
    };
  }

  @override
  String toString() {
    return 'IncidentDrillRecord(id: ${id}, incident_type: ${incident_type}, date: ${date}, description: ${description}, staff_involved: ${staff_involved}, outcome_report: ${outcome_report})';
  }
