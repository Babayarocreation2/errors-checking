class ThemeSetting {
  int id;
  String school_name;
  String? logo_url;
  String? primary_color;
  String? secondary_color;
  String? font_family;
  String? theme_mode;
  int? updated_by;

  ThemeSetting({
    required this.id,
    required this.school_name,
    this.logo_url,
    this.primary_color,
    this.secondary_color,
    this.font_family,
    this.theme_mode,
    this.updated_by,
  });

  factory ThemeSetting.fromJson(Map<String, dynamic> json) {
    return ThemeSetting(
      id: json['id'] ?? 0,
      school_name: json['school_name'] ?? '',
      logo_url: json['logo_url'],
      primary_color: json['primary_color'],
      secondary_color: json['secondary_color'],
      font_family: json['font_family'],
      theme_mode: json['theme_mode'],
      updated_by: json['updated_by'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'school_name': school_name,
      'logo_url': logo_url,
      'primary_color': primary_color,
      'secondary_color': secondary_color,
      'font_family': font_family,
      'theme_mode': theme_mode,
      'updated_by': updated_by,
    };
  }

  @override
  String toString() {
    return 'ThemeSetting(id: ${id}, school_name: ${school_name}, logo_url: ${logo_url}, primary_color: ${primary_color}, secondary_color: ${secondary_color}, font_family: ${font_family}, theme_mode: ${theme_mode}, updated_by: ${updated_by})';
  }
