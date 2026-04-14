class WorkModel {
  final int? metrajGirisBaslikId;
  final String? tarih; // metrajGirisTarih
  final double? metraj;
  final String? mahalGrupTanim;
  final String? mahalTip;
  final String? mahalTanim;
  final String? aktiviteKod;
  final String? aktiviteTanim;
  final int? aktiviteId;
  final String? girisYapan; // kullaniciAdSoyad
  final int? birimId;
  final String? birim;
  final double? aktarilan;
  final double? kalan;

  WorkModel({
    this.metrajGirisBaslikId,
    this.tarih,
    this.metraj,
    this.mahalGrupTanim,
    this.mahalTip,
    this.mahalTanim,
    this.aktiviteKod,
    this.aktiviteTanim,
    this.aktiviteId,
    this.girisYapan,
    this.birimId,
    this.birim,
    this.aktarilan,
    this.kalan,
  });

  factory WorkModel.fromJson(Map<String, dynamic> json) {
    return WorkModel(
      metrajGirisBaslikId: json['metrajGirisBaslikId'] as int?,
      tarih: json['metrajGirisTarih']?.toString() ?? json['tarih']?.toString(),
      metraj: (json['metraj'] as num?)?.toDouble(),
      mahalGrupTanim: json['mahalGrupTanim']?.toString(),
      mahalTip: json['mahalTip']?.toString(),
      mahalTanim: json['mahalTanim']?.toString(),
      aktiviteKod:
          json['aktiviteKod']?.toString() ?? json['aktiviteKodu']?.toString(),
      aktiviteTanim:
          json['aktiviteTanim']?.toString() ??
          json['aktiviteTanimi']?.toString(),
      aktiviteId: json['aktiviteId'] as int?,
      girisYapan:
          json['kullaniciAdSoyad']?.toString() ??
          json['girisYapan']?.toString(),
      birimId: json['birimId'] as int?,
      birim: json['birim']?.toString(),
      aktarilan: (json['aktarilan'] as num?)?.toDouble(),
      kalan: (json['kalan'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'metrajGirisBaslikId': metrajGirisBaslikId,
      'metrajGirisTarih': tarih,
      'metraj': metraj,
      'mahalGrupTanim': mahalGrupTanim,
      'mahalTip': mahalTip,
      'mahalTanim': mahalTanim,
      'aktiviteKod': aktiviteKod,
      'aktiviteTanim': aktiviteTanim,
      'aktiviteId': aktiviteId,
      'kullaniciAdSoyad': girisYapan,
      'birimId': birimId,
      'birim': birim,
      'aktarilan': aktarilan,
      'kalan': kalan,
    };
  }
}
