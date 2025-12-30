class AutoNumber {
  int id;
  String context;
  int? last_number;
  String? prefix;

  AutoNumber({
    required this.id,
    required this.context,
    this.last_number,
    this.prefix,
  });

  factory AutoNumber.fromJson(Map<String, dynamic> json) {
    return AutoNumber(
      id: json['id'] ?? 0,
      context: json['context'] ?? '',
      last_number: json['last_number'],
      prefix: json['prefix'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'context': context,
      'last_number': last_number,
      'prefix': prefix,
    };
  }

  @override
  String toString() {
    return 'AutoNumber(id: ${id}, context: ${context}, last_number: ${last_number}, prefix: ${prefix})';
  }
