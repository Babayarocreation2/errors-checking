class EmergencyContact {
  int id;
  String name;
  String role;
  String phone;
  String? email;

  EmergencyContact({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    this.email,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'phone': phone,
      'email': email,
    };
  }

  @override
  String toString() {
    return 'EmergencyContact(id: ${id}, name: ${name}, role: ${role}, phone: ${phone}, email: ${email})';
  }
