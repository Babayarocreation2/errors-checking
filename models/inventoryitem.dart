class InventoryItem {
  int id;
  String item_name;
  String type;
  int quantity;
  String? supplier;
  DateTime? purchase_date;
  DateTime? expiry_date;

  InventoryItem({
    required this.id,
    required this.item_name,
    required this.type,
    required this.quantity,
    this.supplier,
    this.purchase_date,
    this.expiry_date,
  });

  factory InventoryItem.fromJson(Map<String, dynamic> json) {
    return InventoryItem(
      id: json['id'] ?? 0,
      item_name: json['item_name'] ?? '',
      type: json['type'] ?? '',
      quantity: json['quantity'] ?? 0,
      supplier: json['supplier'],
      purchase_date: json['purchase_date'] != null ? DateTime.parse(json['purchase_date']) : null,
      expiry_date: json['expiry_date'] != null ? DateTime.parse(json['expiry_date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_name': item_name,
      'type': type,
      'quantity': quantity,
      'supplier': supplier,
      'purchase_date': purchase_date?.toIso8601String(),
      'expiry_date': expiry_date?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'InventoryItem(id: ${id}, item_name: ${item_name}, type: ${type}, quantity: ${quantity}, supplier: ${supplier}, purchase_date: ${purchase_date}, expiry_date: ${expiry_date})';
  }
