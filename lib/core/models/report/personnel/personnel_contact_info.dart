class PersonnelContactInfo {
  final String? isMail;
  final String? kisiselMail;
  final String? isTelefon;
  final String? kisiselTelefon;
  final String? evTelefon;
  final String? adres;
  final int? ulkeId;
  final String? ulkeAdi;
  final int? ilId;
  final String? ilAd;
  final int? ilceId;
  final String? postaKodu;

  PersonnelContactInfo({
    this.isMail,
    this.kisiselMail,
    this.isTelefon,
    this.kisiselTelefon,
    this.evTelefon,
    this.adres,
    this.ulkeId,
    this.ulkeAdi,
    this.ilId,
    this.ilAd,
    this.ilceId,
    this.postaKodu,
  });

  factory PersonnelContactInfo.fromJson(Map<String, dynamic> json) => PersonnelContactInfo(
        isMail: json['isMail'] as String?,
        kisiselMail: json['kisiselMail'] as String?,
        isTelefon: json['isTelefon'] as String?,
        kisiselTelefon: json['kisiselTelefon'] as String?,
        evTelefon: json['evTelefon'] as String?,
        adres: json['adres'] as String?,
        ulkeId: json['ulkeId'] as int?,
        ulkeAdi: json['ulkeAdi'] as String?,
        ilId: json['ilId'] as int?,
        ilAd: json['ilAd'] as String?,
        ilceId: json['ilceId'] as int?,
        postaKodu: json['postaKodu'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'isMail': isMail,
        'kisiselMail': kisiselMail,
        'isTelefon': isTelefon,
        'kisiselTelefon': kisiselTelefon,
        'evTelefon': evTelefon,
        'adres': adres,
        'ulkeId': ulkeId,
        'ulkeAdi': ulkeAdi,
        'ilId': ilId,
        'ilAd': ilAd,
        'ilceId': ilceId,
        'postaKodu': postaKodu,
      };
}
