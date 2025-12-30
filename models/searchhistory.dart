class SearchHistory {
  int id;
  int? user_id;
  String query;
  DateTime? searched_at;

  SearchHistory({
    required this.id,
    this.user_id,
    required this.query,
    this.searched_at,
  });

  factory SearchHistory.fromJson(Map<String, dynamic> json) {
    return SearchHistory(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      query: json['query'] ?? '',
      searched_at: json['searched_at'] != null ? DateTime.parse(json['searched_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'query': query,
      'searched_at': searched_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'SearchHistory(id: ${id}, user_id: ${user_id}, query: ${query}, searched_at: ${searched_at})';
  }
