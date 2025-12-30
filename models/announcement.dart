class Announcement {
  int id;
  String title;
  String message;
  String audience;
  DateTime? expiry_date;
  int created_by;
  DateTime? created_at;
  String? attachment;

  Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.audience,
    this.expiry_date,
    required this.created_by,
    this.created_at,
    this.attachment,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      audience: json['audience'] ?? '',
      expiry_date: json['expiry_date'] != null ? DateTime.parse(json['expiry_date']) : null,
      created_by: json['created_by'] ?? 0,
      created_at: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      attachment: json['attachment'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'audience': audience,
      'expiry_date': expiry_date?.toIso8601String(),
      'created_by': created_by,
      'created_at': created_at?.toIso8601String(),
      'attachment': attachment,
    };
  }

  @override
  String toString() {
    return 'Announcement(id: ${id}, title: ${title}, message: ${message}, audience: ${audience}, expiry_date: ${expiry_date}, created_by: ${created_by}, created_at: ${created_at}, attachment: ${attachment})';
  }
