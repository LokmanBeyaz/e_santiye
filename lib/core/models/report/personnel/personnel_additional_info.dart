class PersonnelAdditionalInfo {
  // Eğitim
  final String? egitimDurum;
  final String? egitimSeviye;
  final String? mezunOlunanKurum;

  // Acil Durum
  final String? acilDurumKisiAdSoyad;
  final String? acilDurumKisiYakinlik;
  final String? acilDurumKisiTelefon;

  // Sistem Meta Verileri
  final int? olusturanId;
  final String? olusturmaTarihi;
  final int? duzenleyenId;
  final String? duzenlemeTarihi;
  final int? kullaniciId;
  final String? kullaniciAdSoyad;
  final String? cvOrijinalAd;
  final String? cvYolu;

  PersonnelAdditionalInfo({
    this.egitimDurum,
    this.egitimSeviye,
    this.mezunOlunanKurum,
    this.acilDurumKisiAdSoyad,
    this.acilDurumKisiYakinlik,
    this.acilDurumKisiTelefon,
    this.olusturanId,
    this.olusturmaTarihi,
    this.duzenleyenId,
    this.duzenlemeTarihi,
    this.kullaniciId,
    this.kullaniciAdSoyad,
    this.cvOrijinalAd,
    this.cvYolu,
  });

  factory PersonnelAdditionalInfo.fromJson(Map<String, dynamic> json) =>
      PersonnelAdditionalInfo(
        egitimDurum: json['egitimDurum'] as String?,
        egitimSeviye: json['egitimSeviye'] as String?,
        mezunOlunanKurum: json['mezunOlunanKurum'] as String?,
        acilDurumKisiAdSoyad: json['acilDurumKisiAdSoyad'] as String?,
        acilDurumKisiYakinlik: json['acilDurumKisiYakinlik'] as String?,
        acilDurumKisiTelefon: json['acilDurumKisiTelefon'] as String?,
        olusturanId: json['olusturanId'] as int?,
        olusturmaTarihi: json['olusturmaTarihi'] as String?,
        duzenleyenId: json['duzenleyenId'] as int?,
        duzenlemeTarihi: json['duzenlemeTarihi'] as String?,
        kullaniciId: json['kullaniciId'] as int?,
        kullaniciAdSoyad: json['kullaniciAdSoyad'] as String?,
        cvOrijinalAd: json['cvOrijinalAd'] as String?,
        cvYolu: json['cvYolu'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'egitimDurum': egitimDurum,
        'egitimSeviye': egitimSeviye,
        'mezunOlunanKurum': mezunOlunanKurum,
        'acilDurumKisiAdSoyad': acilDurumKisiAdSoyad,
        'acilDurumKisiYakinlik': acilDurumKisiYakinlik,
        'acilDurumKisiTelefon': acilDurumKisiTelefon,
        'olusturanId': olusturanId,
        'olusturmaTarihi': olusturmaTarihi,
        'duzenleyenId': duzenleyenId,
        'duzenlemeTarihi': duzenlemeTarihi,
        'kullaniciId': kullaniciId,
        'kullaniciAdSoyad': kullaniciAdSoyad,
        'cvOrijinalAd': cvOrijinalAd,
        'cvYolu': cvYolu,
      };
}
