class CafeteriaTransaction {
  int id;
  int item_id;
  int quantity;
  String? buyer;
  String? seller;
  DateTime? date;
  double price;

  CafeteriaTransaction({
    required this.id,
    required this.item_id,
    required this.quantity,
    this.buyer,
    this.seller,
    this.date,
    required this.price,
  });

  factory CafeteriaTransaction.fromJson(Map<String, dynamic> json) {
    return CafeteriaTransaction(
      id: json['id'] ?? 0,
      item_id: json['item_id'] ?? 0,
      quantity: json['quantity'] ?? 0,
      buyer: json['buyer'],
      seller: json['seller'],
      date: json['date'] != null ? DateTime.parse(json['date']) : null,
      price: (json['price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_id': item_id,
      'quantity': quantity,
      'buyer': buyer,
      'seller': seller,
      'date': date?.toIso8601String(),
      'price': price,
    };
  }

  @override
  String toString() {
    return 'CafeteriaTransaction(id: ${id}, item_id: ${item_id}, quantity: ${quantity}, buyer: ${buyer}, seller: ${seller}, date: ${date}, price: ${price})';
  }
