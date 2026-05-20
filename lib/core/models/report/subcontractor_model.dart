class SubcontractorModel {
  final int? taseronPersonelCariBaglantiId;
  final int? taseronPersonelId;
  final int? cariId;
  final int? aktif;
  final String? cariKod;
  final String? cariTanim; // Taşeron Adı
  final String? taseronPersonelAdSoyad; // Ad Soyad
  final int? gorevId;
  final String? gorevTanim; // Görev
  final String? gorevDetay;
  final String? tarih;

  SubcontractorModel({
    this.taseronPersonelCariBaglantiId,
    this.taseronPersonelId,
    this.cariId,
    this.aktif,
    this.cariKod,
    this.cariTanim,
    this.taseronPersonelAdSoyad,
    this.gorevId,
    this.gorevTanim,
    this.gorevDetay,
    this.tarih,
  });

  factory SubcontractorModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorModel(
      taseronPersonelCariBaglantiId:
          (json['taseronPersonelCariBaglantiId'] ?? json['id']) as int?,
      taseronPersonelId: json['taseronPersonelId'] as int?,
      cariId: json['cariId'] as int?,
      aktif: json['aktif'] as int?,
      cariKod: json['cariKod']?.toString(),
      cariTanim: json['cariTanim']?.toString(),
      taseronPersonelAdSoyad: json['taseronPersonelAdSoyad']?.toString(),
      gorevId: json['gorevId'] as int?,
      gorevTanim: json['gorevTanim']?.toString(),
      gorevDetay: json['gorevDetay']?.toString(),
      tarih: json['tarih']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taseronPersonelCariBaglantiId': taseronPersonelCariBaglantiId,
      'taseronPersonelId': taseronPersonelId,
      'cariId': cariId,
      'aktif': aktif,
      'cariKod': cariKod,
      'cariTanim': cariTanim,
      'taseronPersonelAdSoyad': taseronPersonelAdSoyad,
      'gorevId': gorevId,
      'gorevTanim': gorevTanim,
      'gorevDetay': gorevDetay,
      'tarih': tarih,
    };
  }
}
