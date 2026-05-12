class SubcontractorPersonnelModel {
  final int? taseronPersonelId;
  final String? taseronPersonelAdSoyad;
  final int? gorevId;
  final int? cariId;
  final String? tarih;
  final int? aktif;
  final int? olusturanId;
  final String? olusturmaTarihi;
  final int? duzenleyenId;
  final String? duzenlemeTarihi;
  final String? gorevTanim;
  final String? gorevDetay;
  final String? cariKod;
  final String? cariTanim;

  SubcontractorPersonnelModel({
    this.taseronPersonelId,
    this.taseronPersonelAdSoyad,
    this.gorevId,
    this.cariId,
    this.tarih,
    this.aktif,
    this.olusturanId,
    this.olusturmaTarihi,
    this.duzenleyenId,
    this.duzenlemeTarihi,
    this.gorevTanim,
    this.gorevDetay,
    this.cariKod,
    this.cariTanim,
  });

  factory SubcontractorPersonnelModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorPersonnelModel(
      taseronPersonelId: json['taseronPersonelId'],
      taseronPersonelAdSoyad: json['taseronPersonelAdSoyad'],
      gorevId: json['gorevId'],
      cariId: json['cariId'],
      tarih: json['tarih'],
      aktif: json['aktif'],
      olusturanId: json['olusturanId'],
      olusturmaTarihi: json['olusturmaTarihi'],
      duzenleyenId: json['duzenleyenId'],
      duzenlemeTarihi: json['duzenlemeTarihi'],
      gorevTanim: json['gorevTanim'],
      gorevDetay: json['gorevDetay'],
      cariKod: json['cariKod'],
      cariTanim: json['cariTanim'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taseronPersonelId': taseronPersonelId,
      'taseronPersonelAdSoyad': taseronPersonelAdSoyad,
      'gorevId': gorevId,
      'cariId': cariId,
      'tarih': tarih,
      'aktif': aktif,
      'olusturanId': olusturanId,
      'olusturmaTarihi': olusturmaTarihi,
      'duzenleyenId': duzenleyenId,
      'duzenlemeTarihi': duzenlemeTarihi,
      'gorevTanim': gorevTanim,
      'gorevDetay': gorevDetay,
      'cariKod': cariKod,
      'cariTanim': cariTanim,
    };
  }

  SubcontractorPersonnelModel copyWith({
    int? taseronPersonelId,
    String? taseronPersonelAdSoyad,
    int? gorevId,
    int? cariId,
    String? tarih,
    int? aktif,
    int? olusturanId,
    String? olusturmaTarihi,
    int? duzenleyenId,
    String? duzenlemeTarihi,
    String? gorevTanim,
    String? gorevDetay,
    String? cariKod,
    String? cariTanim,
  }) {
    return SubcontractorPersonnelModel(
      taseronPersonelId: taseronPersonelId ?? this.taseronPersonelId,
      taseronPersonelAdSoyad:
          taseronPersonelAdSoyad ?? this.taseronPersonelAdSoyad,
      gorevId: gorevId ?? this.gorevId,
      cariId: cariId ?? this.cariId,
      tarih: tarih ?? this.tarih,
      aktif: aktif ?? this.aktif,
      olusturanId: olusturanId ?? this.olusturanId,
      olusturmaTarihi: olusturmaTarihi ?? this.olusturmaTarihi,
      duzenleyenId: duzenleyenId ?? this.duzenleyenId,
      duzenlemeTarihi: duzenlemeTarihi ?? this.duzenlemeTarihi,
      gorevTanim: gorevTanim ?? this.gorevTanim,
      gorevDetay: gorevDetay ?? this.gorevDetay,
      cariKod: cariKod ?? this.cariKod,
      cariTanim: cariTanim ?? this.cariTanim,
    );
  }
}
