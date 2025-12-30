class ChatMessage {
  int id;
  int sender_id;
  int receiver_id;
  String content;
  DateTime? timestamp;
  String? chat_group;

  ChatMessage({
    required this.id,
    required this.sender_id,
    required this.receiver_id,
    required this.content,
    this.timestamp,
    this.chat_group,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'] ?? 0,
      sender_id: json['sender_id'] ?? 0,
      receiver_id: json['receiver_id'] ?? 0,
      content: json['content'] ?? '',
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp']) : null,
      chat_group: json['chat_group'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender_id': sender_id,
      'receiver_id': receiver_id,
      'content': content,
      'timestamp': timestamp?.toIso8601String(),
      'chat_group': chat_group,
    };
  }

  @override
  String toString() {
    return 'ChatMessage(id: ${id}, sender_id: ${sender_id}, receiver_id: ${receiver_id}, content: ${content}, timestamp: ${timestamp}, chat_group: ${chat_group})';
  }
