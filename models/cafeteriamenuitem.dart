class CafeteriaMenuItem {
  int id;
  String item_name;
  String category;
  double price;
  bool? is_active;

  CafeteriaMenuItem({
    required this.id,
    required this.item_name,
    required this.category,
    required this.price,
    this.is_active,
  });

  factory CafeteriaMenuItem.fromJson(Map<String, dynamic> json) {
    return CafeteriaMenuItem(
      id: json['id'] ?? 0,
      item_name: json['item_name'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      is_active: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_name': item_name,
      'category': category,
      'price': price,
      'is_active': is_active,
    };
  }

  @override
  String toString() {
    return 'CafeteriaMenuItem(id: ${id}, item_name: ${item_name}, category: ${category}, price: ${price}, is_active: ${is_active})';
  }
