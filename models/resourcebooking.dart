class ResourceBooking {
  int id;
  String resource_type;
  int booked_by_id;
  DateTime date;
  String? time;
  String? purpose;

  ResourceBooking({
    required this.id,
    required this.resource_type,
    required this.booked_by_id,
    required this.date,
    this.time,
    this.purpose,
  });

  factory ResourceBooking.fromJson(Map<String, dynamic> json) {
    return ResourceBooking(
      id: json['id'] ?? 0,
      resource_type: json['resource_type'] ?? '',
      booked_by_id: json['booked_by_id'] ?? 0,
      date: DateTime.parse(json['date']),
      time: json['time'],
      purpose: json['purpose'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'resource_type': resource_type,
      'booked_by_id': booked_by_id,
      'date': date.toIso8601String(),
      'time': time,
      'purpose': purpose,
    };
  }

  @override
  String toString() {
    return 'ResourceBooking(id: ${id}, resource_type: ${resource_type}, booked_by_id: ${booked_by_id}, date: ${date}, time: ${time}, purpose: ${purpose})';
  }
