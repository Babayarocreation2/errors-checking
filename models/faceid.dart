class FaceID {
  int id;
  int user_id;
  String face_image;
  String? face_embedding;

  FaceID({
    required this.id,
    required this.user_id,
    required this.face_image,
    this.face_embedding,
  });

  factory FaceID.fromJson(Map<String, dynamic> json) {
    return FaceID(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      face_image: json['face_image'] ?? '',
      face_embedding: json['face_embedding'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'face_image': face_image,
      'face_embedding': face_embedding,
    };
  }

  @override
  String toString() {
    return 'FaceID(id: ${id}, user_id: ${user_id}, face_image: ${face_image}, face_embedding: ${face_embedding})';
  }
