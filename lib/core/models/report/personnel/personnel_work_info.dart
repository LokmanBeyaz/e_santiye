class PersonnelWorkInfo {
  final int? gorevId;
  final String? gorevTanim;
  final String? gorevDetay;
  final int? anaFirmaSubeId;
  final String? anaFirmaSubeTanim;
  final int? departmanId;
  final String? departmanTanim;
  final String? isBaslangicTarih;
  final String? sozlesmeBitisTarih;
  final String? isAyrilisTarih;
  final String? sozlesmeTur;
  final int? meslekId;
  final String? meslek;
  final String? cikisNedeni;

  PersonnelWorkInfo({
    this.gorevId,
    this.gorevTanim,
    this.gorevDetay,
    this.anaFirmaSubeId,
    this.anaFirmaSubeTanim,
    this.departmanId,
    this.departmanTanim,
    this.isBaslangicTarih,
    this.sozlesmeBitisTarih,
    this.isAyrilisTarih,
    this.sozlesmeTur,
    this.meslekId,
    this.meslek,
    this.cikisNedeni,
  });

  factory PersonnelWorkInfo.fromJson(Map<String, dynamic> json) => PersonnelWorkInfo(
        gorevId: json['gorevId'] as int?,
        gorevTanim: json['gorevTanim'] as String?,
        gorevDetay: json['gorevDetay'] as String?,
        anaFirmaSubeId: json['anaFirmaSubeId'] as int?,
        anaFirmaSubeTanim: json['anaFirmaSubeTanim'] as String?,
        departmanId: json['departmanId'] as int?,
        departmanTanim: json['departmanTanim'] as String?,
        isBaslangicTarih: json['isBaslangicTarih'] as String?,
        sozlesmeBitisTarih: json['sozlesmeBitisTarih'] as String?,
        isAyrilisTarih: json['isAyrilisTarih'] as String?,
        sozlesmeTur: json['sozlesmeTur'] as String?,
        meslekId: json['meslekId'] as int?,
        meslek: json['meslek'] as String?,
        cikisNedeni: json['cikisNedeni'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'gorevId': gorevId,
        'gorevTanim': gorevTanim,
        'gorevDetay': gorevDetay,
        'anaFirmaSubeId': anaFirmaSubeId,
        'anaFirmaSubeTanim': anaFirmaSubeTanim,
        'departmanId': departmanId,
        'departmanTanim': departmanTanim,
        'isBaslangicTarih': isBaslangicTarih,
        'sozlesmeBitisTarih': sozlesmeBitisTarih,
        'isAyrilisTarih': isAyrilisTarih,
        'sozlesmeTur': sozlesmeTur,
        'meslekId': meslekId,
        'meslek': meslek,
        'cikisNedeni': cikisNedeni,
      };
}
