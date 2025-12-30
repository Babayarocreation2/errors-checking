class User {
  int id;
  String username;
  String email;
  String full_name;
  String hashed_password;
  String? gender;
  DateTime? date_of_birth;
  String? address;
  String? phone_number;
  String? photo;
  String? section;
  String? class_name;
  String? education;
  int? years_of_experience;
  String? status;
  bool? kyc_status;
  String? role;
  bool? is_active;
  bool? is_suspended;
  DateTime? created_at;
  DateTime? updated_at;
  String? nationality;
  String? language;
  String? state_of_origin;
  String? local_government_area;
  String? religion;
  String? blood_group;
  String? genotype;
  String? emergency_contact_name;
  String? emergency_contact_phone;
  String? emergency_contact_relationship;
  String? guardian_name;
  String? guardian_phone;
  String? guardian_address;
  String? previous_school;
  DateTime? admission_date;
  DateTime? graduation_date;
  String? disability_status;
  String? passport_number;
  String? parent_occupation;
  String? parent_email;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.full_name,
    required this.hashed_password,
    this.gender,
    this.date_of_birth,
    this.address,
    this.phone_number,
    this.photo,
    this.section,
    this.class_name,
    this.education,
    this.years_of_experience,
    this.status,
    this.kyc_status,
    this.role,
    this.is_active,
    this.is_suspended,
    this.created_at,
    this.updated_at,
    this.nationality,
    this.language,
    this.state_of_origin,
    this.local_government_area,
    this.religion,
    this.blood_group,
    this.genotype,
    this.emergency_contact_name,
    this.emergency_contact_phone,
    this.emergency_contact_relationship,
    this.guardian_name,
    this.guardian_phone,
    this.guardian_address,
    this.previous_school,
    this.admission_date,
    this.graduation_date,
    this.disability_status,
    this.passport_number,
    this.parent_occupation,
    this.parent_email,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      full_name: json['full_name'] ?? '',
      hashed_password: json['hashed_password'] ?? '',
      gender: json['gender'],
      date_of_birth: json['date_of_birth'] != null ? DateTime.parse(json['date_of_birth']) : null,
      address: json['address'],
      phone_number: json['phone_number'],
      photo: json['photo'],
      section: json['section'],
      class_name: json['class_name'],
      education: json['education'],
      years_of_experience: json['years_of_experience'],
      status: json['status'],
      kyc_status: json['kyc_status'],
      role: json['role'],
      is_active: json['is_active'],
      is_suspended: json['is_suspended'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updated_at: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      nationality: json['nationality'],
      language: json['language'],
      state_of_origin: json['state_of_origin'],
      local_government_area: json['local_government_area'],
      religion: json['religion'],
      blood_group: json['blood_group'],
      genotype: json['genotype'],
      emergency_contact_name: json['emergency_contact_name'],
      emergency_contact_phone: json['emergency_contact_phone'],
      emergency_contact_relationship: json['emergency_contact_relationship'],
      guardian_name: json['guardian_name'],
      guardian_phone: json['guardian_phone'],
      guardian_address: json['guardian_address'],
      previous_school: json['previous_school'],
      admission_date: json['admission_date'] != null ? DateTime.parse(json['admission_date']) : null,
      graduation_date: json['graduation_date'] != null ? DateTime.parse(json['graduation_date']) : null,
      disability_status: json['disability_status'],
      passport_number: json['passport_number'],
      parent_occupation: json['parent_occupation'],
      parent_email: json['parent_email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'full_name': full_name,
      'hashed_password': hashed_password,
      'gender': gender,
      'date_of_birth': date_of_birth?.toIso8601String(),
      'address': address,
      'phone_number': phone_number,
      'photo': photo,
      'section': section,
      'class_name': class_name,
      'education': education,
      'years_of_experience': years_of_experience,
      'status': status,
      'kyc_status': kyc_status,
      'role': role,
      'is_active': is_active,
      'is_suspended': is_suspended,
      'created_at': created_at?.toIso8601String(),
      'updated_at': updated_at?.toIso8601String(),
      'nationality': nationality,
      'language': language,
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
      'previous_school': previous_school,
      'admission_date': admission_date?.toIso8601String(),
      'graduation_date': graduation_date?.toIso8601String(),
      'disability_status': disability_status,
      'passport_number': passport_number,
      'parent_occupation': parent_occupation,
      'parent_email': parent_email,
    };
  }

  @override
  String toString() {
    return 'User(id: ${id}, username: ${username}, email: ${email}, full_name: ${full_name}, hashed_password: ${hashed_password}, gender: ${gender}, date_of_birth: ${date_of_birth}, address: ${address}, phone_number: ${phone_number}, photo: ${photo}, section: ${section}, class_name: ${class_name}, education: ${education}, years_of_experience: ${years_of_experience}, status: ${status}, kyc_status: ${kyc_status}, role: ${role}, is_active: ${is_active}, is_suspended: ${is_suspended}, created_at: ${created_at}, updated_at: ${updated_at}, nationality: ${nationality}, language: ${language}, state_of_origin: ${state_of_origin}, local_government_area: ${local_government_area}, religion: ${religion}, blood_group: ${blood_group}, genotype: ${genotype}, emergency_contact_name: ${emergency_contact_name}, emergency_contact_phone: ${emergency_contact_phone}, emergency_contact_relationship: ${emergency_contact_relationship}, guardian_name: ${guardian_name}, guardian_phone: ${guardian_phone}, guardian_address: ${guardian_address}, previous_school: ${previous_school}, admission_date: ${admission_date}, graduation_date: ${graduation_date}, disability_status: ${disability_status}, passport_number: ${passport_number}, parent_occupation: ${parent_occupation}, parent_email: ${parent_email})';
  }
