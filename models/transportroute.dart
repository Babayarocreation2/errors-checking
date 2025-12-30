class TransportRoute {
  int id;
  String? name;
  String? description;

  TransportRoute({
    required this.id,
    this.name,
    this.description,
  });

  factory TransportRoute.fromJson(Map<String, dynamic> json) {
    return TransportRoute(
      id: json['id'] ?? 0,
      name: json['name'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'TransportRoute(id: ${id}, name: ${name}, description: ${description})';
  }
