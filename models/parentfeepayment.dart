class ParentFeePayment {
  int id;
  int parent_id;
  int student_id;
  int fee_id;
  double amount_paid;
  String payment_method;
  DateTime? date_of_payment;
  String receipt_number;

  ParentFeePayment({
    required this.id,
    required this.parent_id,
    required this.student_id,
    required this.fee_id,
    required this.amount_paid,
    required this.payment_method,
    this.date_of_payment,
    required this.receipt_number,
  });

  factory ParentFeePayment.fromJson(Map<String, dynamic> json) {
    return ParentFeePayment(
      id: json['id'] ?? 0,
      parent_id: json['parent_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      fee_id: json['fee_id'] ?? 0,
      amount_paid: (json['amount_paid'] ?? 0).toDouble(),
      payment_method: json['payment_method'] ?? '',
      date_of_payment: json['date_of_payment'] != null ? DateTime.parse(json['date_of_payment']) : null,
      receipt_number: json['receipt_number'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_id': parent_id,
      'student_id': student_id,
      'fee_id': fee_id,
      'amount_paid': amount_paid,
      'payment_method': payment_method,
      'date_of_payment': date_of_payment?.toIso8601String(),
      'receipt_number': receipt_number,
    };
  }

  @override
  String toString() {
    return 'ParentFeePayment(id: ${id}, parent_id: ${parent_id}, student_id: ${student_id}, fee_id: ${fee_id}, amount_paid: ${amount_paid}, payment_method: ${payment_method}, date_of_payment: ${date_of_payment}, receipt_number: ${receipt_number})';
  }
