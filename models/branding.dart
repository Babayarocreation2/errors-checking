class Branding {
  int id;
  String school_name;
  String? address;
  String? motto;
  String? phone_number;
  String? advertising_text;
  String? news;
  String? vision;
  String? mission;
  String? photos;
  String? logo;
  String? theme_colors;
  String? fonts;
  String? sms_sender_id;
  String? email_address;

  Branding({
    required this.id,
    required this.school_name,
    this.address,
    this.motto,
    this.phone_number,
    this.advertising_text,
    this.news,
    this.vision,
    this.mission,
    this.photos,
    this.logo,
    this.theme_colors,
    this.fonts,
    this.sms_sender_id,
    this.email_address,
  });

  factory Branding.fromJson(Map<String, dynamic> json) {
    return Branding(
      id: json['id'] ?? 0,
      school_name: json['school_name'] ?? '',
      address: json['address'],
      motto: json['motto'],
      phone_number: json['phone_number'],
      advertising_text: json['advertising_text'],
      news: json['news'],
      vision: json['vision'],
      mission: json['mission'],
      photos: json['photos'],
      logo: json['logo'],
      theme_colors: json['theme_colors'],
      fonts: json['fonts'],
      sms_sender_id: json['sms_sender_id'],
      email_address: json['email_address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'school_name': school_name,
      'address': address,
      'motto': motto,
      'phone_number': phone_number,
      'advertising_text': advertising_text,
      'news': news,
      'vision': vision,
      'mission': mission,
      'photos': photos,
      'logo': logo,
      'theme_colors': theme_colors,
      'fonts': fonts,
      'sms_sender_id': sms_sender_id,
      'email_address': email_address,
    };
  }

  @override
  String toString() {
    return 'Branding(id: ${id}, school_name: ${school_name}, address: ${address}, motto: ${motto}, phone_number: ${phone_number}, advertising_text: ${advertising_text}, news: ${news}, vision: ${vision}, mission: ${mission}, photos: ${photos}, logo: ${logo}, theme_colors: ${theme_colors}, fonts: ${fonts}, sms_sender_id: ${sms_sender_id}, email_address: ${email_address})';
  }
