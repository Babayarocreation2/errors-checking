class SupportTicket {
  int id;
  int user_id;
  String subject;
  String message;
  String? status;
  DateTime? created_at;
  DateTime? updated_at;

  SupportTicket({
    required this.id,
    required this.user_id,
    required this.subject,
    required this.message,
    this.status,
    this.created_at,
    this.updated_at,
  });

  factory SupportTicket.fromJson(Map<String, dynamic> json) {
    return SupportTicket(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      subject: json['subject'] ?? '',
      message: json['message'] ?? '',
      status: json['status'],
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updated_at: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'subject': subject,
      'message': message,
      'status': status,
      'created_at': created_at?.toIso8601String(),
      'updated_at': updated_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'SupportTicket(id: ${id}, user_id: ${user_id}, subject: ${subject}, message: ${message}, status: ${status}, created_at: ${created_at}, updated_at: ${updated_at})';
  }
