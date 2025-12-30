class RolePermission {
  int id;
  String role;
  String module;
  int? can_view;
  int? can_create;
  int? can_edit;
  int? can_delete;
  int? can_approve;

  RolePermission({
    required this.id,
    required this.role,
    required this.module,
    this.can_view,
    this.can_create,
    this.can_edit,
    this.can_delete,
    this.can_approve,
  });

  factory RolePermission.fromJson(Map<String, dynamic> json) {
    return RolePermission(
      id: json['id'] ?? 0,
      role: json['role'] ?? '',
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
      'role': role,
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
    return 'RolePermission(id: ${id}, role: ${role}, module: ${module}, can_view: ${can_view}, can_create: ${can_create}, can_edit: ${can_edit}, can_delete: ${can_delete}, can_approve: ${can_approve})';
  }
