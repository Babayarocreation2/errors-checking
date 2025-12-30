class TransportAssignment {
  int id;
  int? route_id;
  int? user_id;
  String? details;

  TransportAssignment({
    required this.id,
    this.route_id,
    this.user_id,
    this.details,
  });

  factory TransportAssignment.fromJson(Map<String, dynamic> json) {
    return TransportAssignment(
      id: json['id'] ?? 0,
      route_id: json['route_id'],
      user_id: json['user_id'],
      details: json['details'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'route_id': route_id,
      'user_id': user_id,
      'details': details,
    };
  }

  @override
  String toString() {
    return 'TransportAssignment(id: ${id}, route_id: ${route_id}, user_id: ${user_id}, details: ${details})';
  }
