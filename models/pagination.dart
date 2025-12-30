class Pagination {
  int id;
  int? user_id;
  int page_number;
  int page_size;
  int? total_items;
  DateTime? created_at;

  Pagination({
    required this.id,
    this.user_id,
    required this.page_number,
    required this.page_size,
    this.total_items,
    this.created_at,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      page_number: json['page_number'] ?? 0,
      page_size: json['page_size'] ?? 0,
      total_items: json['total_items'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'page_number': page_number,
      'page_size': page_size,
      'total_items': total_items,
      'created_at': created_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Pagination(id: ${id}, user_id: ${user_id}, page_number: ${page_number}, page_size: ${page_size}, total_items: ${total_items}, created_at: ${created_at})';
  }
