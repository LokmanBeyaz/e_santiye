class SubcontractorTaskModel {
  final int? gorevId;
  final String? gorevTanim;
  final int? atananKullaniciId;
  final int? olusturanKullaniciId;
  final int? gorevOncelikId;
  final int? gorevDurumId;
  final String? bitisTarihi;
  final String? gorevTarihi;
  final String? guncellemeTarihi;
  final String? gorevDetay;
  final int? gorevProjeId;
  final String? aciklama;
  final int? aktif;

  SubcontractorTaskModel({
    this.gorevId,
    this.gorevTanim,
    this.atananKullaniciId,
    this.olusturanKullaniciId,
    this.gorevOncelikId,
    this.gorevDurumId,
    this.bitisTarihi,
    this.gorevTarihi,
    this.guncellemeTarihi,
    this.gorevDetay,
    this.gorevProjeId,
    this.aciklama,
    this.aktif,
  });

  factory SubcontractorTaskModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorTaskModel(
      gorevId: json['gorevId'],
      gorevTanim: json['gorevTanim'],
      atananKullaniciId: json['atananKullaniciId'],
      olusturanKullaniciId: json['olusturanKullaniciId'],
      gorevOncelikId: json['gorevOncelikId'],
      gorevDurumId: json['gorevDurumId'],
      bitisTarihi: json['bitisTarihi'],
      gorevTarihi: json['gorevTarihi'],
      guncellemeTarihi: json['guncellemeTarihi'],
      gorevDetay: json['gorevDetay'],
      gorevProjeId: json['gorevProjeId'],
      aciklama: json['aciklama'],
      aktif: json['aktif'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gorevId': gorevId,
      'gorevTanim': gorevTanim,
      'atananKullaniciId': atananKullaniciId,
      'olusturanKullaniciId': olusturanKullaniciId,
      'gorevOncelikId': gorevOncelikId,
      'gorevDurumId': gorevDurumId,
      'bitisTarihi': bitisTarihi,
      'gorevTarihi': gorevTarihi,
      'guncellemeTarihi': guncellemeTarihi,
      'gorevDetay': gorevDetay,
      'gorevProjeId': gorevProjeId,
      'aciklama': aciklama,
      'aktif': aktif,
    };
  }
}
