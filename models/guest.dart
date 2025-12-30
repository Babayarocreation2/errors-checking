class Guest {
  int id;
  String name;
  String? organization;
  String? purpose;
  DateTime? date_time;
  String? id_upload;

  Guest({
    required this.id,
    required this.name,
    this.organization,
    this.purpose,
    this.date_time,
    this.id_upload,
  });

  factory Guest.fromJson(Map<String, dynamic> json) {
    return Guest(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      organization: json['organization'],
      purpose: json['purpose'],
      date_time: json['date_time'] != null ? DateTime.parse(json['date_time']) : null,
      id_upload: json['id_upload'],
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
    };
  }

  @override
  String toString() {
    return 'Guest(id: ${id}, name: ${name}, organization: ${organization}, purpose: ${purpose}, date_time: ${date_time}, id_upload: ${id_upload})';
  }
