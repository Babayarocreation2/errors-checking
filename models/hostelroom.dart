class HostelRoom {
  int id;
  int hostel_id;
  String room_number;
  int capacity;
  bool? is_active;

  HostelRoom({
    required this.id,
    required this.hostel_id,
    required this.room_number,
    required this.capacity,
    this.is_active,
  });

  factory HostelRoom.fromJson(Map<String, dynamic> json) {
    return HostelRoom(
      id: json['id'] ?? 0,
      hostel_id: json['hostel_id'] ?? 0,
      room_number: json['room_number'] ?? '',
      capacity: json['capacity'] ?? 0,
      is_active: json['is_active'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hostel_id': hostel_id,
      'room_number': room_number,
      'capacity': capacity,
      'is_active': is_active,
    };
  }

  @override
  String toString() {
    return 'HostelRoom(id: ${id}, hostel_id: ${hostel_id}, room_number: ${room_number}, capacity: ${capacity}, is_active: ${is_active})';
  }
