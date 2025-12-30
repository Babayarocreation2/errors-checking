class Vendor {
  int id;
  String name;
  String? contact_info;
  String? service_type;
  String? contract_upload;

  Vendor({
    required this.id,
    required this.name,
    this.contact_info,
    this.service_type,
    this.contract_upload,
  });

  factory Vendor.fromJson(Map<String, dynamic> json) {
    return Vendor(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      contact_info: json['contact_info'],
      service_type: json['service_type'],
      contract_upload: json['contract_upload'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'contact_info': contact_info,
      'service_type': service_type,
      'contract_upload': contract_upload,
    };
  }

  @override
  String toString() {
    return 'Vendor(id: ${id}, name: ${name}, contact_info: ${contact_info}, service_type: ${service_type}, contract_upload: ${contract_upload})';
  }
