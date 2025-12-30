class KYCSettings {
  int id;
  bool? enabled;
  bool? face_id_enabled;
  bool? two_fa_enabled;
  int? user_id;

  KYCSettings({
    required this.id,
    this.enabled,
    this.face_id_enabled,
    this.two_fa_enabled,
    this.user_id,
  });

  factory KYCSettings.fromJson(Map<String, dynamic> json) {
    return KYCSettings(
      id: json['id'] ?? 0,
      enabled: json['enabled'],
      face_id_enabled: json['face_id_enabled'],
      two_fa_enabled: json['two_fa_enabled'],
      user_id: json['user_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'enabled': enabled,
      'face_id_enabled': face_id_enabled,
      'two_fa_enabled': two_fa_enabled,
      'user_id': user_id,
    };
  }

  @override
  String toString() {
    return 'KYCSettings(id: ${id}, enabled: ${enabled}, face_id_enabled: ${face_id_enabled}, two_fa_enabled: ${two_fa_enabled}, user_id: ${user_id})';
  }
