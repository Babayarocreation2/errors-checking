class Student {
  int id;
  int user_id;
  String admission_number;
  String section;
  String class_name;
  DateTime? date_of_admission;
  String? address;
  String? email;
  int? parent_id;
  String? photo;
  String? health_info;
  String? special_needs;
  String? previous_school;
  bool? is_active;
  String? nationality;
  String? state_of_origin;
  String? local_government_area;
  String religion;
  String? blood_group;
  String? genotype;
  String? emergency_contact_name;
  String? emergency_contact_phone;
  String? emergency_contact_relationship;
  String? guardian_name;
  String? guardian_phone;
  String? guardian_address;
  String? disability_status;
  String? passport_number;

  Student({
    required this.id,
    required this.user_id,
    required this.admission_number,
    required this.section,
    required this.class_name,
    this.date_of_admission,
    this.address,
    this.email,
    this.parent_id,
    this.photo,
    this.health_info,
    this.special_needs,
    this.previous_school,
    this.is_active,
    this.nationality,
    this.state_of_origin,
    this.local_government_area,
    required this.religion,
    this.blood_group,
    this.genotype,
    this.emergency_contact_name,
    this.emergency_contact_phone,
    this.emergency_contact_relationship,
    this.guardian_name,
    this.guardian_phone,
    this.guardian_address,
    this.disability_status,
    this.passport_number,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      admission_number: json['admission_number'] ?? '',
      section: json['section'] ?? '',
      class_name: json['class_name'] ?? '',
      date_of_admission: json['date_of_admission'] != null ? DateTime.parse(json['date_of_admission']) : null,
      address: json['address'],
      email: json['email'],
      parent_id: json['parent_id'],
      photo: json['photo'],
      health_info: json['health_info'],
      special_needs: json['special_needs'],
      previous_school: json['previous_school'],
      is_active: json['is_active'],
      nationality: json['nationality'],
      state_of_origin: json['state_of_origin'],
      local_government_area: json['local_government_area'],
      religion: json['religion'] ?? '',
      blood_group: json['blood_group'],
      genotype: json['genotype'],
      emergency_contact_name: json['emergency_contact_name'],
      emergency_contact_phone: json['emergency_contact_phone'],
      emergency_contact_relationship: json['emergency_contact_relationship'],
      guardian_name: json['guardian_name'],
      guardian_phone: json['guardian_phone'],
      guardian_address: json['guardian_address'],
      disability_status: json['disability_status'],
      passport_number: json['passport_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'admission_number': admission_number,
      'section': section,
      'class_name': class_name,
      'date_of_admission': date_of_admission?.toIso8601String(),
      'address': address,
      'email': email,
      'parent_id': parent_id,
      'photo': photo,
      'health_info': health_info,
      'special_needs': special_needs,
      'previous_school': previous_school,
      'is_active': is_active,
      'nationality': nationality,
      'state_of_origin': state_of_origin,
      'local_government_area': local_government_area,
      'religion': religion,
      'blood_group': blood_group,
      'genotype': genotype,
      'emergency_contact_name': emergency_contact_name,
      'emergency_contact_phone': emergency_contact_phone,
      'emergency_contact_relationship': emergency_contact_relationship,
      'guardian_name': guardian_name,
      'guardian_phone': guardian_phone,
      'guardian_address': guardian_address,
      'disability_status': disability_status,
      'passport_number': passport_number,
    };
  }

  @override
  String toString() {
    return 'Student(id: ${id}, user_id: ${user_id}, admission_number: ${admission_number}, section: ${section}, class_name: ${class_name}, date_of_admission: ${date_of_admission}, address: ${address}, email: ${email}, parent_id: ${parent_id}, photo: ${photo}, health_info: ${health_info}, special_needs: ${special_needs}, previous_school: ${previous_school}, is_active: ${is_active}, nationality: ${nationality}, state_of_origin: ${state_of_origin}, local_government_area: ${local_government_area}, religion: ${religion}, blood_group: ${blood_group}, genotype: ${genotype}, emergency_contact_name: ${emergency_contact_name}, emergency_contact_phone: ${emergency_contact_phone}, emergency_contact_relationship: ${emergency_contact_relationship}, guardian_name: ${guardian_name}, guardian_phone: ${guardian_phone}, guardian_address: ${guardian_address}, disability_status: ${disability_status}, passport_number: ${passport_number})';
  }
