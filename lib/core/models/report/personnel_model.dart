class PersonnelModel {
  final int? personelBaglantiId;
  final int? personelId;
  final int? aktif;
  final int? gorevId;
  final String? personelAd;
  final String? gorevDetay;
  final String? gorevTanim;
  final String? tarih;

  PersonnelModel({
    this.personelBaglantiId,
    this.personelId,
    this.aktif,
    this.gorevId,
    this.personelAd,
    this.gorevDetay,
    this.gorevTanim,
    this.tarih,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      personelBaglantiId: json['personelBaglantiId'] as int?,
      personelId: json['personelId'] as int?,
      aktif: json['aktif'] as int?,
      gorevId: json['gorevId'] as int?,
      personelAd: json['personelAd'] as String?,
      gorevDetay: json['gorevDetay'] as String?,
      gorevTanim: json['gorevTanim'] as String?,
      tarih: json['tarih'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personelBaglantiId': personelBaglantiId,
      'personelId': personelId,
      'aktif': aktif,
      'gorevId': gorevId,
      'personelAd': personelAd,
      'gorevDetay': gorevDetay,
      'gorevTanim': gorevTanim,
      'tarih': tarih,
    };
  }
}
