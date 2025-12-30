class Teacher {
  int id;
  int user_id;
  String? type;
  String? education;
  int? years_of_experience;
  String? status;
  String? section;
  String? class_name;
  String? assigned_subjects;
  String? assigned_classes;
  String? address;
  String? phone_number;
  String? email;
  DateTime? date_of_birth;
  String? nationality;
  String? state_of_origin;
  String? local_government_area;
  String religion;
  String? blood_group;
  String? genotype;
  String? emergency_contact_name;
  String? emergency_contact_phone;
  String? emergency_contact_relationship;
  String? disability_status;
  String? passport_number;

  Teacher({
    required this.id,
    required this.user_id,
    this.type,
    this.education,
    this.years_of_experience,
    this.status,
    this.section,
    this.class_name,
    this.assigned_subjects,
    this.assigned_classes,
    this.address,
    this.phone_number,
    this.email,
    this.date_of_birth,
    this.nationality,
    this.state_of_origin,
    this.local_government_area,
    required this.religion,
    this.blood_group,
    this.genotype,
    this.emergency_contact_name,
    this.emergency_contact_phone,
    this.emergency_contact_relationship,
    this.disability_status,
    this.passport_number,
  });

  factory Teacher.fromJson(Map<String, dynamic> json) {
    return Teacher(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      type: json['type'],
      education: json['education'],
      years_of_experience: json['years_of_experience'],
      status: json['status'],
      section: json['section'],
      class_name: json['class_name'],
      assigned_subjects: json['assigned_subjects'],
      assigned_classes: json['assigned_classes'],
      address: json['address'],
      phone_number: json['phone_number'],
      email: json['email'],
      date_of_birth: json['date_of_birth'] != null ? DateTime.parse(json['date_of_birth']) : null,
      nationality: json['nationality'],
      state_of_origin: json['state_of_origin'],
      local_government_area: json['local_government_area'],
      religion: json['religion'] ?? '',
      blood_group: json['blood_group'],
      genotype: json['genotype'],
      emergency_contact_name: json['emergency_contact_name'],
      emergency_contact_phone: json['emergency_contact_phone'],
      emergency_contact_relationship: json['emergency_contact_relationship'],
      disability_status: json['disability_status'],
      passport_number: json['passport_number'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'type': type,
      'education': education,
      'years_of_experience': years_of_experience,
      'status': status,
      'section': section,
      'class_name': class_name,
      'assigned_subjects': assigned_subjects,
      'assigned_classes': assigned_classes,
      'address': address,
      'phone_number': phone_number,
      'email': email,
      'date_of_birth': date_of_birth?.toIso8601String(),
      'nationality': nationality,
      'state_of_origin': state_of_origin,
      'local_government_area': local_government_area,
      'religion': religion,
      'blood_group': blood_group,
      'genotype': genotype,
      'emergency_contact_name': emergency_contact_name,
      'emergency_contact_phone': emergency_contact_phone,
      'emergency_contact_relationship': emergency_contact_relationship,
      'disability_status': disability_status,
      'passport_number': passport_number,
    };
  }

  @override
  String toString() {
    return 'Teacher(id: ${id}, user_id: ${user_id}, type: ${type}, education: ${education}, years_of_experience: ${years_of_experience}, status: ${status}, section: ${section}, class_name: ${class_name}, assigned_subjects: ${assigned_subjects}, assigned_classes: ${assigned_classes}, address: ${address}, phone_number: ${phone_number}, email: ${email}, date_of_birth: ${date_of_birth}, nationality: ${nationality}, state_of_origin: ${state_of_origin}, local_government_area: ${local_government_area}, religion: ${religion}, blood_group: ${blood_group}, genotype: ${genotype}, emergency_contact_name: ${emergency_contact_name}, emergency_contact_phone: ${emergency_contact_phone}, emergency_contact_relationship: ${emergency_contact_relationship}, disability_status: ${disability_status}, passport_number: ${passport_number})';
  }
