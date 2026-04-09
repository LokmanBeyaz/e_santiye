class SubcontractorModel {
  final String? taseronAdi;
  final String? adSoyad;
  final String? gorev;

  SubcontractorModel({
    this.taseronAdi,
    this.adSoyad,
    this.gorev,
  });

  factory SubcontractorModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorModel(
      taseronAdi: json['taseronAdi']?.toString() ?? json['company']?.toString(),
      adSoyad: json['adSoyad']?.toString() ?? json['name']?.toString(),
      gorev: json['gorev']?.toString() ?? json['role']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taseronAdi': taseronAdi,
      'adSoyad': adSoyad,
      'gorev': gorev,
    };
  }
}
