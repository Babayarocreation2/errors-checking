class PaginationSearchHistory {
  int id;
  int? user_id;
  String module_name;
  String? search_query;
  int? page_number;
  String? filters;
  DateTime? timestamp;

  PaginationSearchHistory({
    required this.id,
    this.user_id,
    required this.module_name,
    this.search_query,
    this.page_number,
    this.filters,
    this.timestamp,
  });

  factory PaginationSearchHistory.fromJson(Map<String, dynamic> json) {
    return PaginationSearchHistory(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      module_name: json['module_name'] ?? '',
      search_query: json['search_query'],
      page_number: json['page_number'],
      filters: json['filters'],
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'module_name': module_name,
      'search_query': search_query,
      'page_number': page_number,
      'filters': filters,
      'timestamp': timestamp?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'PaginationSearchHistory(id: ${id}, user_id: ${user_id}, module_name: ${module_name}, search_query: ${search_query}, page_number: ${page_number}, filters: ${filters}, timestamp: ${timestamp})';
  }
