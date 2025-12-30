class Permission {
  int id;
  String role_name;
  String module;
  bool? can_view;
  bool? can_create;
  bool? can_edit;
  bool? can_delete;
  bool? can_approve;

  Permission({
    required this.id,
    required this.role_name,
    required this.module,
    this.can_view,
    this.can_create,
    this.can_edit,
    this.can_delete,
    this.can_approve,
  });

  factory Permission.fromJson(Map<String, dynamic> json) {
    return Permission(
      id: json['id'] ?? 0,
      role_name: json['role_name'] ?? '',
      module: json['module'] ?? '',
      can_view: json['can_view'],
      can_create: json['can_create'],
      can_edit: json['can_edit'],
      can_delete: json['can_delete'],
      can_approve: json['can_approve'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role_name': role_name,
      'module': module,
      'can_view': can_view,
      'can_create': can_create,
      'can_edit': can_edit,
      'can_delete': can_delete,
      'can_approve': can_approve,
    };
  }

  @override
  String toString() {
    return 'Permission(id: ${id}, role_name: ${role_name}, module: ${module}, can_view: ${can_view}, can_create: ${can_create}, can_edit: ${can_edit}, can_delete: ${can_delete}, can_approve: ${can_approve})';
  }
