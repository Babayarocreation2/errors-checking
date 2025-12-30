class Signature {
  int id;
  int document_id;
  int signed_by;
  String signature_url;
  DateTime? signed_at;

  Signature({
    required this.id,
    required this.document_id,
    required this.signed_by,
    required this.signature_url,
    this.signed_at,
  });

  factory Signature.fromJson(Map<String, dynamic> json) {
    return Signature(
      id: json['id'] ?? 0,
      document_id: json['document_id'] ?? 0,
      signed_by: json['signed_by'] ?? 0,
      signature_url: json['signature_url'] ?? '',
      signed_at: json['signed_at'] != null ? DateTime.parse(json['signed_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'document_id': document_id,
      'signed_by': signed_by,
      'signature_url': signature_url,
      'signed_at': signed_at?.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Signature(id: ${id}, document_id: ${document_id}, signed_by: ${signed_by}, signature_url: ${signature_url}, signed_at: ${signed_at})';
  }
