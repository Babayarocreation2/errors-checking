class StudentHealthRecord {
  int id;
  int student_id;
  String? medical_condition;
  String? allergies;
  String? immunization_record;
  String? medication_schedule;
  String? doctor_name;
  String? doctor_contact;
  DateTime? last_checkup_date;
  String? notes;

  StudentHealthRecord({
    required this.id,
    required this.student_id,
    this.medical_condition,
    this.allergies,
    this.immunization_record,
    this.medication_schedule,
    this.doctor_name,
    this.doctor_contact,
    this.last_checkup_date,
    this.notes,
  });

  factory StudentHealthRecord.fromJson(Map<String, dynamic> json) {
    return StudentHealthRecord(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      medical_condition: json['medical_condition'],
      allergies: json['allergies'],
      immunization_record: json['immunization_record'],
      medication_schedule: json['medication_schedule'],
      doctor_name: json['doctor_name'],
      doctor_contact: json['doctor_contact'],
      last_checkup_date: json['last_checkup_date'] != null ? DateTime.parse(json['last_checkup_date']) : null,
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'medical_condition': medical_condition,
      'allergies': allergies,
      'immunization_record': immunization_record,
      'medication_schedule': medication_schedule,
      'doctor_name': doctor_name,
      'doctor_contact': doctor_contact,
      'last_checkup_date': last_checkup_date?.toIso8601String(),
      'notes': notes,
    };
  }

  @override
  String toString() {
    return 'StudentHealthRecord(id: ${id}, student_id: ${student_id}, medical_condition: ${medical_condition}, allergies: ${allergies}, immunization_record: ${immunization_record}, medication_schedule: ${medication_schedule}, doctor_name: ${doctor_name}, doctor_contact: ${doctor_contact}, last_checkup_date: ${last_checkup_date}, notes: ${notes})';
  }
