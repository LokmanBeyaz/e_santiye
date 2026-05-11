class PersonnelIdentity {
  final int? personelId;
  final String? personelAd;
  final String? tcNo;
  final String? dogumTarih;
  final String? cinsiyet;
  final String? medeniDurum;
  final String? kanGrubu;
  final int? uyrukId;
  final String? engelDerecesi;
  final int? cocukSayisi;

  PersonnelIdentity({
    this.personelId,
    this.personelAd,
    this.tcNo,
    this.dogumTarih,
    this.cinsiyet,
    this.medeniDurum,
    this.kanGrubu,
    this.uyrukId,
    this.engelDerecesi,
    this.cocukSayisi,
  });

  factory PersonnelIdentity.fromJson(Map<String, dynamic> json) => PersonnelIdentity(
        personelId: json['personelId'] as int?,
        personelAd: json['personelAd'] as String?,
        tcNo: json['tcNo'] as String?,
        dogumTarih: json['dogumTarih'] as String?,
        cinsiyet: json['cinsiyet'] as String?,
        medeniDurum: json['medeniDurum'] as String?,
        kanGrubu: json['kanGrubu'] as String?,
        uyrukId: json['uyrukId'] as int?,
        engelDerecesi: json['engelDerecesi'] as String?,
        cocukSayisi: json['cocukSayisi'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'personelId': personelId,
        'personelAd': personelAd,
        'tcNo': tcNo,
        'dogumTarih': dogumTarih,
        'cinsiyet': cinsiyet,
        'medeniDurum': medeniDurum,
        'kanGrubu': kanGrubu,
        'uyrukId': uyrukId,
        'engelDerecesi': engelDerecesi,
        'cocukSayisi': cocukSayisi,
      };
}
