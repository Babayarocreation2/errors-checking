class Alumni {
  int id;
  String full_name;
  int? graduation_year;
  String? contact_info;
  DateTime? joined_at;

  Alumni({
    required this.id,
    required this.full_name,
    this.graduation_year,
    this.contact_info,
    this.joined_at,
  });

  factory Alumni.fromJson(Map<String, dynamic> json) {
    return Alumni(
      id: json['id'] ?? 0,
      full_name: json['full_name'] ?? '',
      graduation_year: json['graduation_year'],
      contact_info: json['contact_info'],
      joined_at: json['joined_at'] != null ? DateTime.parse(json['joined_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': full_name,
      'graduation_year': graduation_year,
      'contact_info': contact_info,
      'joined_at': joined_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Alumni(id: ${id}, full_name: ${full_name}, graduation_year: ${graduation_year}, contact_info: ${contact_info}, joined_at: ${joined_at})';
  }
