class Bus {
  int id;
  String route_name;
  String bus_number;
  String? driver_name;
  int? capacity;

  Bus({
    required this.id,
    required this.route_name,
    required this.bus_number,
    this.driver_name,
    this.capacity,
  });

  factory Bus.fromJson(Map<String, dynamic> json) {
    return Bus(
      id: json['id'] ?? 0,
      route_name: json['route_name'] ?? '',
      bus_number: json['bus_number'] ?? '',
      driver_name: json['driver_name'],
      capacity: json['capacity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'route_name': route_name,
      'bus_number': bus_number,
      'driver_name': driver_name,
      'capacity': capacity,
    };
  }

  @override
  String toString() {
    return 'Bus(id: ${id}, route_name: ${route_name}, bus_number: ${bus_number}, driver_name: ${driver_name}, capacity: ${capacity})';
  }
