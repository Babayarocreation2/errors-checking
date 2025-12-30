class LeaveRequest {
  int id;
  int staff_id;
  DateTime date_from;
  DateTime date_to;
  String leave_type;
  String? reason;
  String? status;
  DateTime? requested_at;
  int? approved_by;
  DateTime? approved_at;

  LeaveRequest({
    required this.id,
    required this.staff_id,
    required this.date_from,
    required this.date_to,
    required this.leave_type,
    this.reason,
    this.status,
    this.requested_at,
    this.approved_by,
    this.approved_at,
  });

  factory LeaveRequest.fromJson(Map<String, dynamic> json) {
    return LeaveRequest(
      id: json['id'] ?? 0,
      staff_id: json['staff_id'] ?? 0,
      date_from: DateTime.parse(json['date_from']),
      date_to: DateTime.parse(json['date_to']),
      leave_type: json['leave_type'] ?? '',
      reason: json['reason'],
      status: json['status'],
      requested_at: json['requested_at'] != null ? DateTime.parse(json['requested_at']) : null,
      approved_by: json['approved_by'],
      approved_at: json['approved_at'] != null ? DateTime.parse(json['approved_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'staff_id': staff_id,
      'date_from': date_from.toIso8601String(),
      'date_to': date_to.toIso8601String(),
      'leave_type': leave_type,
      'reason': reason,
      'status': status,
      'requested_at': requested_at?.toIso8601String(),
      'approved_by': approved_by,
      'approved_at': approved_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'LeaveRequest(id: ${id}, staff_id: ${staff_id}, date_from: ${date_from}, date_to: ${date_to}, leave_type: ${leave_type}, reason: ${reason}, status: ${status}, requested_at: ${requested_at}, approved_by: ${approved_by}, approved_at: ${approved_at})';
  }
