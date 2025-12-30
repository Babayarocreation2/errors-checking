class GuestVisitor {
  int id;
  String name;
  String? organization;
  String purpose;
  DateTime? date_time;
  String? id_upload;
  DateTime? registered_at;
  String? approved;
  int? approved_by;

  GuestVisitor({
    required this.id,
    required this.name,
    this.organization,
    required this.purpose,
    this.date_time,
    this.id_upload,
    this.registered_at,
    this.approved,
    this.approved_by,
  });

  factory GuestVisitor.fromJson(Map<String, dynamic> json) {
    return GuestVisitor(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      organization: json['organization'],
      purpose: json['purpose'] ?? '',
      date_time: json['date_time'] != null ? DateTime.parse(json['date_time']) : null,
      id_upload: json['id_upload'],
      registered_at: json['registered_at'] != null ? DateTime.parse(json['registered_at']) : null,
      approved: json['approved'],
      approved_by: json['approved_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'organization': organization,
      'purpose': purpose,
      'date_time': date_time?.toIso8601String(),
      'id_upload': id_upload,
      'registered_at': registered_at?.toIso8601String(),
      'approved': approved,
      'approved_by': approved_by,
    };
  }

  @override
  String toString() {
    return 'GuestVisitor(id: ${id}, name: ${name}, organization: ${organization}, purpose: ${purpose}, date_time: ${date_time}, id_upload: ${id_upload}, registered_at: ${registered_at}, approved: ${approved}, approved_by: ${approved_by})';
  }
