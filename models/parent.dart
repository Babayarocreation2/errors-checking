class Parent {
  int id;
  int user_id;
  String full_name;
  String? relationship_to_student;
  String? home_address;
  String? phone_number;
  String? email;
  String? occupation;
  String? workplace;
  String? emergency_contact_name;
  String? emergency_contact_phone;
  String? emergency_contact_relationship;
  String? id_type;
  String? id_number;
  String? marital_status;
  String? preferred_language;
  String? special_custody;
  String? nationality;
  String? state_of_origin;
  String? local_government_area;
  String religion;
  String? blood_group;
  String? genotype;
  String? disability_status;
  String? passport_number;
  String? parent_occupation;
  String? parent_email;

  Parent({
    required this.id,
    required this.user_id,
    required this.full_name,
    this.relationship_to_student,
    this.home_address,
    this.phone_number,
    this.email,
    this.occupation,
    this.workplace,
    this.emergency_contact_name,
    this.emergency_contact_phone,
    this.emergency_contact_relationship,
    this.id_type,
    this.id_number,
    this.marital_status,
    this.preferred_language,
    this.special_custody,
    this.nationality,
    this.state_of_origin,
    this.local_government_area,
    required this.religion,
    this.blood_group,
    this.genotype,
    this.disability_status,
    this.passport_number,
    this.parent_occupation,
    this.parent_email,
  });

  factory Parent.fromJson(Map<String, dynamic> json) {
    return Parent(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      full_name: json['full_name'] ?? '',
      relationship_to_student: json['relationship_to_student'],
      home_address: json['home_address'],
      phone_number: json['phone_number'],
      email: json['email'],
      occupation: json['occupation'],
      workplace: json['workplace'],
      emergency_contact_name: json['emergency_contact_name'],
      emergency_contact_phone: json['emergency_contact_phone'],
      emergency_contact_relationship: json['emergency_contact_relationship'],
      id_type: json['id_type'],
      id_number: json['id_number'],
      marital_status: json['marital_status'],
      preferred_language: json['preferred_language'],
      special_custody: json['special_custody'],
      nationality: json['nationality'],
      state_of_origin: json['state_of_origin'],
      local_government_area: json['local_government_area'],
      religion: json['religion'] ?? '',
      blood_group: json['blood_group'],
      genotype: json['genotype'],
      disability_status: json['disability_status'],
      passport_number: json['passport_number'],
      parent_occupation: json['parent_occupation'],
      parent_email: json['parent_email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'full_name': full_name,
      'relationship_to_student': relationship_to_student,
      'home_address': home_address,
      'phone_number': phone_number,
      'email': email,
      'occupation': occupation,
      'workplace': workplace,
      'emergency_contact_name': emergency_contact_name,
      'emergency_contact_phone': emergency_contact_phone,
      'emergency_contact_relationship': emergency_contact_relationship,
      'id_type': id_type,
      'id_number': id_number,
      'marital_status': marital_status,
      'preferred_language': preferred_language,
      'special_custody': special_custody,
      'nationality': nationality,
      'state_of_origin': state_of_origin,
      'local_government_area': local_government_area,
      'religion': religion,
      'blood_group': blood_group,
      'genotype': genotype,
      'disability_status': disability_status,
      'passport_number': passport_number,
      'parent_occupation': parent_occupation,
      'parent_email': parent_email,
    };
  }

  @override
  String toString() {
    return 'Parent(id: ${id}, user_id: ${user_id}, full_name: ${full_name}, relationship_to_student: ${relationship_to_student}, home_address: ${home_address}, phone_number: ${phone_number}, email: ${email}, occupation: ${occupation}, workplace: ${workplace}, emergency_contact_name: ${emergency_contact_name}, emergency_contact_phone: ${emergency_contact_phone}, emergency_contact_relationship: ${emergency_contact_relationship}, id_type: ${id_type}, id_number: ${id_number}, marital_status: ${marital_status}, preferred_language: ${preferred_language}, special_custody: ${special_custody}, nationality: ${nationality}, state_of_origin: ${state_of_origin}, local_government_area: ${local_government_area}, religion: ${religion}, blood_group: ${blood_group}, genotype: ${genotype}, disability_status: ${disability_status}, passport_number: ${passport_number}, parent_occupation: ${parent_occupation}, parent_email: ${parent_email})';
  }
