class Leaderboard {
  int id;
  String name;
  String? description;
  String metric;
  String? top_users;
  String? updated_at;

  Leaderboard({
    required this.id,
    required this.name,
    this.description,
    required this.metric,
    this.top_users,
    this.updated_at,
  });

  factory Leaderboard.fromJson(Map<String, dynamic> json) {
    return Leaderboard(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      metric: json['metric'] ?? '',
      top_users: json['top_users'],
      updated_at: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'metric': metric,
      'top_users': top_users,
      'updated_at': updated_at,
    };
  }

  @override
  String toString() {
    return 'Leaderboard(id: ${id}, name: ${name}, description: ${description}, metric: ${metric}, top_users: ${top_users}, updated_at: ${updated_at})';
  }
