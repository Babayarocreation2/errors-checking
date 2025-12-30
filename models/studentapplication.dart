class StudentApplication {
  int id;
  String first_name;
  String? middle_name;
  String last_name;
  String gender;
  DateTime date_of_birth;
  String section_need;
  String? admission_date;
  String address;
  String email;
  String parent_name;
  String parent_phone;
  String? photo;
  String? health_info;
  String? special_needs;
  String? previous_school;
  String? admission_number;
  String? status;

  StudentApplication({
    required this.id,
    required this.first_name,
    this.middle_name,
    required this.last_name,
    required this.gender,
    required this.date_of_birth,
    required this.section_need,
    this.admission_date,
    required this.address,
    required this.email,
    required this.parent_name,
    required this.parent_phone,
    this.photo,
    this.health_info,
    this.special_needs,
    this.previous_school,
    this.admission_number,
    this.status,
  });

  factory StudentApplication.fromJson(Map<String, dynamic> json) {
    return StudentApplication(
      id: json['id'] ?? 0,
      first_name: json['first_name'] ?? '',
      middle_name: json['middle_name'],
      last_name: json['last_name'] ?? '',
      gender: json['gender'] ?? '',
      date_of_birth: DateTime.parse(json['date_of_birth']),
      section_need: json['section_need'] ?? '',
      admission_date: json['admission_date'],
      address: json['address'] ?? '',
      email: json['email'] ?? '',
      parent_name: json['parent_name'] ?? '',
      parent_phone: json['parent_phone'] ?? '',
      photo: json['photo'],
      health_info: json['health_info'],
      special_needs: json['special_needs'],
      previous_school: json['previous_school'],
      admission_number: json['admission_number'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': first_name,
      'middle_name': middle_name,
      'last_name': last_name,
      'gender': gender,
      'date_of_birth': date_of_birth.toIso8601String(),
      'section_need': section_need,
      'admission_date': admission_date,
      'address': address,
      'email': email,
      'parent_name': parent_name,
      'parent_phone': parent_phone,
      'photo': photo,
      'health_info': health_info,
      'special_needs': special_needs,
      'previous_school': previous_school,
      'admission_number': admission_number,
      'status': status,
    };
  }

  @override
  String toString() {
    return 'StudentApplication(id: ${id}, first_name: ${first_name}, middle_name: ${middle_name}, last_name: ${last_name}, gender: ${gender}, date_of_birth: ${date_of_birth}, section_need: ${section_need}, admission_date: ${admission_date}, address: ${address}, email: ${email}, parent_name: ${parent_name}, parent_phone: ${parent_phone}, photo: ${photo}, health_info: ${health_info}, special_needs: ${special_needs}, previous_school: ${previous_school}, admission_number: ${admission_number}, status: ${status})';
  }
