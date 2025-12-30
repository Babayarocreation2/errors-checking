class PushNotification {
  int id;
  int? user_id;
  String message;
  String notification_type;
  DateTime? sent_at;
  bool? is_read;
  String? channel;
  String? audience;

  PushNotification({
    required this.id,
    this.user_id,
    required this.message,
    required this.notification_type,
    this.sent_at,
    this.is_read,
    this.channel,
    this.audience,
  });

  factory PushNotification.fromJson(Map<String, dynamic> json) {
    return PushNotification(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      message: json['message'] ?? '',
      notification_type: json['notification_type'] ?? '',
      sent_at: json['sent_at'] != null ? DateTime.parse(json['sent_at']) : null,
      is_read: json['is_read'],
      channel: json['channel'],
      audience: json['audience'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'message': message,
      'notification_type': notification_type,
      'sent_at': sent_at?.toIso8601String(),
      'is_read': is_read,
      'channel': channel,
      'audience': audience,
    };
  }

  @override
  String toString() {
    return 'PushNotification(id: ${id}, user_id: ${user_id}, message: ${message}, notification_type: ${notification_type}, sent_at: ${sent_at}, is_read: ${is_read}, channel: ${channel}, audience: ${audience})';
  }
