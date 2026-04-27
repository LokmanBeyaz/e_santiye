class RoleModel {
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
  final int? aktif;

  RoleModel({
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
    this.aktif,
  });

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(
      gorevId: json['gorevId'] as int?,
      gorevTanim: json['gorevTanim'] as String?,
      atananKullaniciId: json['atananKullaniciId'] as int?,
      olusturanKullaniciId: json['olusturanKullaniciId'] as int?,
      gorevOncelikId: json['gorevOncelikId'] as int?,
      gorevDurumId: json['gorevDurumId'] as int?,
      bitisTarihi: json['bitisTarihi'] as String?,
      gorevTarihi: json['gorevTarihi'] as String?,
      guncellemeTarihi: json['guncellemeTarihi'] as String?,
      gorevDetay: json['gorevDetay'] as String?,
      gorevProjeId: json['gorevProjeId'] as int?,
      aktif: json['aktif'] as int?,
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
      'aktif': aktif,
    };
  }
}
