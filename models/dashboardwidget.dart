class DashboardWidget {
  int id;
  int user_id;
  String widget_type;
  String? config;

  DashboardWidget({
    required this.id,
    required this.user_id,
    required this.widget_type,
    this.config,
  });

  factory DashboardWidget.fromJson(Map<String, dynamic> json) {
    return DashboardWidget(
      id: json['id'] ?? 0,
      user_id: json['user_id'] ?? 0,
      widget_type: json['widget_type'] ?? '',
      config: json['config'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': user_id,
      'widget_type': widget_type,
      'config': config,
    };
  }

  @override
  String toString() {
    return 'DashboardWidget(id: ${id}, user_id: ${user_id}, widget_type: ${widget_type}, config: ${config})';
  }
