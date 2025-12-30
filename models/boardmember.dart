class BoardMember {
  int id;
  int? user_id;
  String designation;
  DateTime? joined_at;

  BoardMember({
    required this.id,
    this.user_id,
    required this.designation,
    this.joined_at,
  });

  factory BoardMember.fromJson(Map<String, dynamic> json) {
    return BoardMember(
      id: json['id'] ?? 0,
      user_id: json['user_id'],
      designation: json['designation'] ?? '',
      joined_at: json['joined_at'] != null ? DateTime.parse(json['joined_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'designation': designation,
      'joined_at': joined_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'BoardMember(id: ${id}, user_id: ${user_id}, designation: ${designation}, joined_at: ${joined_at})';
  }
