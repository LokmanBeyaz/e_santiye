class PersonnelModel {
  final int? personelId;
  final String? personelAd;
  final int? gorevId;
  final int? aktif;
  final String? gorevTanim;
  final String? gorevDetay;
  final int? olusturanId;
  final String? olusturmaTarihi;
  final int? duzenleyenId;
  final String? duzenlemeTarihi;
  final int? anaFirmaSubeId;
  final String? anaFirmaSubeTanim;
  final int? departmanId;
  final String? departmanTanim;
  final String? isBaslangicTarih;
  final String? sozlesmeBitisTarih;
  final String? isAyrilisTarih;
  final String? isMail;
  final String? kisiselMail;
  final String? isTelefon;
  final String? kisiselTelefon;
  final String? dogumTarih;
  final String? medeniDurum;
  final String? engelDerecesi;
  final int? cocukSayisi;
  final String? egitimDurum;
  final String? egitimSeviye;
  final String? mezunOlunanKurum;
  final String? tcNo;
  final String? cinsiyet;
  final int? uyrukId;
  final String? kanGrubu;
  final String? adres;
  final String? evTelefon;
  final int? ulkeId;
  final String? ulkeAdi;
  final int? ilId;
  final String? ilAd;
  final int? ilceId;
  final String? postaKodu;
  final String? acilDurumKisiAdSoyad;
  final String? acilDurumKisiYakinlik;
  final String? acilDurumKisiTelefon;
  final int? bankaId;
  final String? bankaKod;
  final String? bankaTanim;
  final String? hesapTur;
  final String? hesapNo;
  final String? iban;
  final int? kullaniciId;
  final String? kullaniciAdSoyad;
  final String? sozlesmeTur;
  final int? meslekId;
  final String? meslek;
  final String? cvOrijinalAd;
  final String? cvYolu;
  final String? cikisNedeni;
  // Ek olarak mevcut rapor yapısındaki alanlar
  final int? personelBaglantiId;
  final String? tarih;

  PersonnelModel({
    this.personelId,
    this.personelAd,
    this.gorevId,
    this.aktif,
    this.gorevTanim,
    this.gorevDetay,
    this.olusturanId,
    this.olusturmaTarihi,
    this.duzenleyenId,
    this.duzenlemeTarihi,
    this.anaFirmaSubeId,
    this.anaFirmaSubeTanim,
    this.departmanId,
    this.departmanTanim,
    this.isBaslangicTarih,
    this.sozlesmeBitisTarih,
    this.isAyrilisTarih,
    this.isMail,
    this.kisiselMail,
    this.isTelefon,
    this.kisiselTelefon,
    this.dogumTarih,
    this.medeniDurum,
    this.engelDerecesi,
    this.cocukSayisi,
    this.egitimDurum,
    this.egitimSeviye,
    this.mezunOlunanKurum,
    this.tcNo,
    this.cinsiyet,
    this.uyrukId,
    this.kanGrubu,
    this.adres,
    this.evTelefon,
    this.ulkeId,
    this.ulkeAdi,
    this.ilId,
    this.ilAd,
    this.ilceId,
    this.postaKodu,
    this.acilDurumKisiAdSoyad,
    this.acilDurumKisiYakinlik,
    this.acilDurumKisiTelefon,
    this.bankaId,
    this.bankaKod,
    this.bankaTanim,
    this.hesapTur,
    this.hesapNo,
    this.iban,
    this.kullaniciId,
    this.kullaniciAdSoyad,
    this.sozlesmeTur,
    this.meslekId,
    this.meslek,
    this.cvOrijinalAd,
    this.cvYolu,
    this.cikisNedeni,
    this.personelBaglantiId,
    this.tarih,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      personelId: json['personelId'] as int?,
      personelAd: json['personelAd'] as String?,
      gorevId: json['gorevId'] as int?,
      aktif: json['aktif'] as int?,
      gorevTanim: json['gorevTanim'] as String?,
      gorevDetay: json['gorevDetay'] as String?,
      olusturanId: json['olusturanId'] as int?,
      olusturmaTarihi: json['olusturmaTarihi'] as String?,
      duzenleyenId: json['duzenleyenId'] as int?,
      duzenlemeTarihi: json['duzenlemeTarihi'] as String?,
      anaFirmaSubeId: json['anaFirmaSubeId'] as int?,
      anaFirmaSubeTanim: json['anaFirmaSubeTanim'] as String?,
      departmanId: json['departmanId'] as int?,
      departmanTanim: json['departmanTanim'] as String?,
      isBaslangicTarih: json['isBaslangicTarih'] as String?,
      sozlesmeBitisTarih: json['sozlesmeBitisTarih'] as String?,
      isAyrilisTarih: json['isAyrilisTarih'] as String?,
      isMail: json['isMail'] as String?,
      kisiselMail: json['kisiselMail'] as String?,
      isTelefon: json['isTelefon'] as String?,
      kisiselTelefon: json['kisiselTelefon'] as String?,
      dogumTarih: json['dogumTarih'] as String?,
      medeniDurum: json['medeniDurum'] as String?,
      engelDerecesi: json['engelDerecesi'] as String?,
      cocukSayisi: json['cocukSayisi'] as int?,
      egitimDurum: json['egitimDurum'] as String?,
      egitimSeviye: json['egitimSeviye'] as String?,
      mezunOlunanKurum: json['mezunOlunanKurum'] as String?,
      tcNo: json['tcNo'] as String?,
      cinsiyet: json['cinsiyet'] as String?,
      uyrukId: json['uyrukId'] as int?,
      kanGrubu: json['kanGrubu'] as String?,
      adres: json['adres'] as String?,
      evTelefon: json['evTelefon'] as String?,
      ulkeId: json['ulkeId'] as int?,
      ulkeAdi: json['ulkeAdi'] as String?,
      ilId: json['ilId'] as int?,
      ilAd: json['ilAd'] as String?,
      ilceId: json['ilceId'] as int?,
      postaKodu: json['postaKodu'] as String?,
      acilDurumKisiAdSoyad: json['acilDurumKisiAdSoyad'] as String?,
      acilDurumKisiYakinlik: json['acilDurumKisiYakinlik'] as String?,
      acilDurumKisiTelefon: json['acilDurumKisiTelefon'] as String?,
      bankaId: json['bankaId'] as int?,
      bankaKod: json['bankaKod'] as String?,
      bankaTanim: json['bankaTanim'] as String?,
      hesapTur: json['hesapTur'] as String?,
      hesapNo: json['hesapNo'] as String?,
      iban: json['iban'] as String?,
      kullaniciId: json['kullaniciId'] as int?,
      kullaniciAdSoyad: json['kullaniciAdSoyad'] as String?,
      sozlesmeTur: json['sozlesmeTur'] as String?,
      meslekId: json['meslekId'] as int?,
      meslek: json['meslek'] as String?,
      cvOrijinalAd: json['cvOrijinalAd'] as String?,
      cvYolu: json['cvYolu'] as String?,
      cikisNedeni: json['cikisNedeni'] as String?,
      personelBaglantiId: json['personelBaglantiId'] as int?,
      tarih: json['tarih'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personelId': personelId,
      'personelAd': personelAd,
      'gorevId': gorevId,
      'aktif': aktif,
      'gorevTanim': gorevTanim,
      'gorevDetay': gorevDetay,
      'olusturanId': olusturanId,
      'olusturmaTarihi': olusturmaTarihi,
      'duzenleyenId': duzenleyenId,
      'duzenlemeTarihi': duzenlemeTarihi,
      'anaFirmaSubeId': anaFirmaSubeId,
      'anaFirmaSubeTanim': anaFirmaSubeTanim,
      'departmanId': departmanId,
      'departmanTanim': departmanTanim,
      'isBaslangicTarih': isBaslangicTarih,
      'sozlesmeBitisTarih': sozlesmeBitisTarih,
      'isAyrilisTarih': isAyrilisTarih,
      'isMail': isMail,
      'kisiselMail': kisiselMail,
      'isTelefon': isTelefon,
      'kisiselTelefon': kisiselTelefon,
      'dogumTarih': dogumTarih,
      'medeniDurum': medeniDurum,
      'engelDerecesi': engelDerecesi,
      'cocukSayisi': cocukSayisi,
      'egitimDurum': egitimDurum,
      'egitimSeviye': egitimSeviye,
      'mezunOlunanKurum': mezunOlunanKurum,
      'tcNo': tcNo,
      'cinsiyet': cinsiyet,
      'uyrukId': uyrukId,
      'kanGrubu': kanGrubu,
      'adres': adres,
      'evTelefon': evTelefon,
      'ulkeId': ulkeId,
      'ulkeAdi': ulkeAdi,
      'ilId': ilId,
      'ilAd': ilAd,
      'ilceId': ilceId,
      'postaKodu': postaKodu,
      'acilDurumKisiAdSoyad': acilDurumKisiAdSoyad,
      'acilDurumKisiYakinlik': acilDurumKisiYakinlik,
      'acilDurumKisiTelefon': acilDurumKisiTelefon,
      'bankaId': bankaId,
      'bankaKod': bankaKod,
      'bankaTanim': bankaTanim,
      'hesapTur': hesapTur,
      'hesapNo': hesapNo,
      'iban': iban,
      'kullaniciId': kullaniciId,
      'kullaniciAdSoyad': kullaniciAdSoyad,
      'sozlesmeTur': sozlesmeTur,
      'meslekId': meslekId,
      'meslek': meslek,
      'cvOrijinalAd': cvOrijinalAd,
      'cvYolu': cvYolu,
      'cikisNedeni': cikisNedeni,
      'personelBaglantiId': personelBaglantiId,
      'tarih': tarih,
    };
  }

  PersonnelModel copyWith({
    int? personelId,
    String? personelAd,
    int? gorevId,
    int? aktif,
    String? gorevTanim,
    String? gorevDetay,
    String? tcNo,
    int? personelBaglantiId,
    String? tarih,
  }) {
    return PersonnelModel(
      personelId: personelId ?? this.personelId,
      personelAd: personelAd ?? this.personelAd,
      gorevId: gorevId ?? this.gorevId,
      aktif: aktif ?? this.aktif,
      gorevTanim: gorevTanim ?? this.gorevTanim,
      gorevDetay: gorevDetay ?? this.gorevDetay,
      tcNo: tcNo ?? this.tcNo,
      personelBaglantiId: personelBaglantiId ?? this.personelBaglantiId,
      tarih: tarih ?? this.tarih,
    );
  }
}
