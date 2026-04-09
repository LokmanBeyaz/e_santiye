class PersonnelModel {
  final String? personelId;
  final String? ad;
  final String? soyad;
  final String? meslek;
  final String? gorevAlani;

  PersonnelModel({
    this.personelId,
    this.ad,
    this.soyad,
    this.meslek,
    this.gorevAlani,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      personelId: json['personelId']?.toString() ?? json['id']?.toString(),
      ad: json['ad']?.toString() ?? json['name']?.toString(),
      soyad: json['soyad']?.toString() ?? json['surname']?.toString(),
      meslek: json['meslek']?.toString() ?? json['job']?.toString(),
      gorevAlani: json['gorevAlani']?.toString() ?? json['area']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personelId': personelId,
      'ad': ad,
      'soyad': soyad,
      'meslek': meslek,
      'gorevAlani': gorevAlani,
    };
  }
}
