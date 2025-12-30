class FeeStructure {
  int id;
  String fee_name;
  String section;
  String class_name;
  double amount;
  DateTime due_date;
  String frequency;
  String? discount_scholarship;
  bool? is_active;

  FeeStructure({
    required this.id,
    required this.fee_name,
    required this.section,
    required this.class_name,
    required this.amount,
    required this.due_date,
    required this.frequency,
    this.discount_scholarship,
    this.is_active,
  });

  factory FeeStructure.fromJson(Map<String, dynamic> json) {
    return FeeStructure(
      id: json['id'] ?? 0,
      fee_name: json['fee_name'] ?? '',
      section: json['section'] ?? '',
      class_name: json['class_name'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      due_date: DateTime.parse(json['due_date']),
      frequency: json['frequency'] ?? '',
      discount_scholarship: json['discount_scholarship'],
      is_active: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fee_name': fee_name,
      'section': section,
      'class_name': class_name,
      'amount': amount,
      'due_date': due_date.toIso8601String(),
      'frequency': frequency,
      'discount_scholarship': discount_scholarship,
      'is_active': is_active,
    };
  }

  @override
  String toString() {
    return 'FeeStructure(id: ${id}, fee_name: ${fee_name}, section: ${section}, class_name: ${class_name}, amount: ${amount}, due_date: ${due_date}, frequency: ${frequency}, discount_scholarship: ${discount_scholarship}, is_active: ${is_active})';
  }
