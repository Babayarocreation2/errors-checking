class Payment {
  int id;
  int student_id;
  int fee_id;
  double amount_paid;
  DateTime? date_of_payment;
  String payment_mode;
  String receipt_number;

  Payment({
    required this.id,
    required this.student_id,
    required this.fee_id,
    required this.amount_paid,
    this.date_of_payment,
    required this.payment_mode,
    required this.receipt_number,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      fee_id: json['fee_id'] ?? 0,
      amount_paid: (json['amount_paid'] ?? 0).toDouble(),
      date_of_payment: json['date_of_payment'] != null ? DateTime.parse(json['date_of_payment']) : null,
      payment_mode: json['payment_mode'] ?? '',
      receipt_number: json['receipt_number'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'fee_id': fee_id,
      'amount_paid': amount_paid,
      'date_of_payment': date_of_payment?.toIso8601String(),
      'payment_mode': payment_mode,
      'receipt_number': receipt_number,
    };
  }

  @override
  String toString() {
    return 'Payment(id: ${id}, student_id: ${student_id}, fee_id: ${fee_id}, amount_paid: ${amount_paid}, date_of_payment: ${date_of_payment}, payment_mode: ${payment_mode}, receipt_number: ${receipt_number})';
  }
