class WorkModel {
  final String? tarih;
  final String? mahalTanim;
  final String? aktiviteKodu;
  final String? aktiviteTanimi;
  final String? birim;
  final String? metraj;
  final String? girisYapan;

  WorkModel({
    this.tarih,
    this.mahalTanim,
    this.aktiviteKodu,
    this.aktiviteTanimi,
    this.birim,
    this.metraj,
    this.girisYapan,
  });

  factory WorkModel.fromJson(Map<String, dynamic> json) {
    return WorkModel(
      tarih: json['tarih']?.toString() ?? json['date']?.toString(),
      mahalTanim: json['mahalTanim']?.toString() ?? json['location']?.toString(),
      aktiviteKodu: json['aktiviteKodu']?.toString() ?? json['code']?.toString(),
      aktiviteTanimi: json['aktiviteTanimi']?.toString() ?? json['description']?.toString(),
      birim: json['birim']?.toString() ?? json['unit']?.toString(),
      metraj: json['metraj']?.toString() ?? json['quantity']?.toString(),
      girisYapan: json['girisYapan']?.toString() ?? json['user']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tarih': tarih,
      'mahalTanim': mahalTanim,
      'aktiviteKodu': aktiviteKodu,
      'aktiviteTanimi': aktiviteTanimi,
      'birim': birim,
      'metraj': metraj,
      'girisYapan': girisYapan,
    };
  }
}
