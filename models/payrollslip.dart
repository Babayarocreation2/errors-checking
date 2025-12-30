class PayrollSlip {
  int id;
  int staff_id;
  String month;
  String year;
  double amount;
  String? pdf_file;
  DateTime? uploaded_at;

  PayrollSlip({
    required this.id,
    required this.staff_id,
    required this.month,
    required this.year,
    required this.amount,
    this.pdf_file,
    this.uploaded_at,
  });

  factory PayrollSlip.fromJson(Map<String, dynamic> json) {
    return PayrollSlip(
      id: json['id'] ?? 0,
      staff_id: json['staff_id'] ?? 0,
      month: json['month'] ?? '',
      year: json['year'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      pdf_file: json['pdf_file'],
      uploaded_at: json['uploaded_at'] != null ? DateTime.parse(json['uploaded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'staff_id': staff_id,
      'month': month,
      'year': year,
      'amount': amount,
      'pdf_file': pdf_file,
      'uploaded_at': uploaded_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'PayrollSlip(id: ${id}, staff_id: ${staff_id}, month: ${month}, year: ${year}, amount: ${amount}, pdf_file: ${pdf_file}, uploaded_at: ${uploaded_at})';
  }
