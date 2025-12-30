class Hostel {
  int id;
  String hostel_name;
  String gender;

  Hostel({
    required this.id,
    required this.hostel_name,
    required this.gender,
  });

  factory Hostel.fromJson(Map<String, dynamic> json) {
    return Hostel(
      id: json['id'] ?? 0,
      hostel_name: json['hostel_name'] ?? '',
      gender: json['gender'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hostel_name': hostel_name,
      'gender': gender,
    };
  }

  @override
  String toString() {
    return 'Hostel(id: ${id}, hostel_name: ${hostel_name}, gender: ${gender})';
  }
