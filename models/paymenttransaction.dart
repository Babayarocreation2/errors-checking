class PaymentTransaction {
  int id;
  int parent_id;
  int student_id;
  int fee_id;
  double amount;
  String payment_method;
  String? status;
  String? receipt_url;
  DateTime? paid_at;

  PaymentTransaction({
    required this.id,
    required this.parent_id,
    required this.student_id,
    required this.fee_id,
    required this.amount,
    required this.payment_method,
    this.status,
    this.receipt_url,
    this.paid_at,
  });

  factory PaymentTransaction.fromJson(Map<String, dynamic> json) {
    return PaymentTransaction(
      id: json['id'] ?? 0,
      parent_id: json['parent_id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      fee_id: json['fee_id'] ?? 0,
      amount: (json['amount'] ?? 0).toDouble(),
      payment_method: json['payment_method'] ?? '',
      status: json['status'],
      receipt_url: json['receipt_url'],
      paid_at: json['paid_at'] != null ? DateTime.parse(json['paid_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parent_id': parent_id,
      'student_id': student_id,
      'fee_id': fee_id,
      'amount': amount,
      'payment_method': payment_method,
      'status': status,
      'receipt_url': receipt_url,
      'paid_at': paid_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'PaymentTransaction(id: ${id}, parent_id: ${parent_id}, student_id: ${student_id}, fee_id: ${fee_id}, amount: ${amount}, payment_method: ${payment_method}, status: ${status}, receipt_url: ${receipt_url}, paid_at: ${paid_at})';
  }
