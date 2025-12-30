class Prescription {
  int id;
  int student_id;
  DateTime? date;
  String medication;
  String? prescription_file;

  Prescription({
    required this.id,
    required this.student_id,
    this.date,
    required this.medication,
    this.prescription_file,
  });

  factory Prescription.fromJson(Map<String, dynamic> json) {
    return Prescription(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      medication: json['medication'] ?? '',
      prescription_file: json['prescription_file'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'date': date?.toIso8601String(),
      'medication': medication,
      'prescription_file': prescription_file,
    };
  }

  @override
  String toString() {
    return 'Prescription(id: ${id}, student_id: ${student_id}, date: ${date}, medication: ${medication}, prescription_file: ${prescription_file})';
  }
