class Badge {
  int id;
  String name;
  String? description;
  String? icon_url;

  Badge({
    required this.id,
    required this.name,
    this.description,
    this.icon_url,
  });

  factory Badge.fromJson(Map<String, dynamic> json) {
    return Badge(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'],
      icon_url: json['icon_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon_url': icon_url,
    };
  }

  @override
  String toString() {
    return 'Badge(id: ${id}, name: ${name}, description: ${description}, icon_url: ${icon_url})';
  }
