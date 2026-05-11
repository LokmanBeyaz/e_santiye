class SubcontractorCariModel {
  final int? cariId;
  final String? cariGuid;
  final int? anaFirmaId;
  final String? anaFirmaYetki;
  final String? cariKod;
  final String? cariTanimKisa;
  final String? cariTanim;
  final int? cariTurId;
  final String? cariTurAdi;
  final int? vergiDaireId;
  final String? vergiDairesiAdi;
  final String? vergiNo;
  final String? kimlikNo;
  final String? gsm;
  final String? telefonNo;
  final String? faxNo;
  final String? mailAdresi;
  final String? webAdres;
  final String? yetkiliAdSoyad;
  final String? yetkiliGsm;
  final String? yetkiliMail;
  final int? ulkeId;
  final String? ulke;
  final int? ilId;
  final String? il;
  final int? ilceId;
  final String? ilce;
  final String? postaKodu;
  final String? adres;
  final int? ozelKodId1;
  final int? ozelKodId2;
  final int? ozelKodId3;
  final int? ozelKodId4;
  final int? personelId;
  final int? eFaturaSenaryoId;
  final String? eFaturaSenaryoTanim;
  final bool? eFaturaMukellefMi;
  final String? eFaturaDurum;
  final String? eFaturaPostaKutusu;
  final String? eArsivMail;
  final int? cariDurumId;
  final String? cariDurumTanim;
  final String? eFaturaTurTanim;
  final String? kayitTuru;
  final int? eFaturaTurId;
  final int? aktif;
  final String? aciklama;
  final int? olusturanId;
  final String? olusturmaTarihi;
  final int? duzenleyenId;
  final String? duzenlemeTarihi;
  final int? potansiyel;
  final String? duzeltKulIdList;
  final int? tedarikciPuanId;
  final String? cariDurumAciklama;
  final double? genelBakiye;
  final double? tryCurrency;
  final double? usd;
  final double? eur;
  final double? trYBorc;
  final double? usDBorc;
  final double? euRBorc;
  final double? trYAlacak;
  final double? usDAlacak;
  final double? euRAlacak;
  final String? personelAdSoyad;

  SubcontractorCariModel({
    this.cariId,
    this.cariGuid,
    this.anaFirmaId,
    this.anaFirmaYetki,
    this.cariKod,
    this.cariTanimKisa,
    this.cariTanim,
    this.cariTurId,
    this.cariTurAdi,
    this.vergiDaireId,
    this.vergiDairesiAdi,
    this.vergiNo,
    this.kimlikNo,
    this.gsm,
    this.telefonNo,
    this.faxNo,
    this.mailAdresi,
    this.webAdres,
    this.yetkiliAdSoyad,
    this.yetkiliGsm,
    this.yetkiliMail,
    this.ulkeId,
    this.ulke,
    this.ilId,
    this.il,
    this.ilceId,
    this.ilce,
    this.postaKodu,
    this.adres,
    this.ozelKodId1,
    this.ozelKodId2,
    this.ozelKodId3,
    this.ozelKodId4,
    this.personelId,
    this.eFaturaSenaryoId,
    this.eFaturaSenaryoTanim,
    this.eFaturaMukellefMi,
    this.eFaturaDurum,
    this.eFaturaPostaKutusu,
    this.eArsivMail,
    this.cariDurumId,
    this.cariDurumTanim,
    this.eFaturaTurTanim,
    this.kayitTuru,
    this.eFaturaTurId,
    this.aktif,
    this.aciklama,
    this.olusturanId,
    this.olusturmaTarihi,
    this.duzenleyenId,
    this.duzenlemeTarihi,
    this.potansiyel,
    this.duzeltKulIdList,
    this.tedarikciPuanId,
    this.cariDurumAciklama,
    this.genelBakiye,
    this.tryCurrency,
    this.usd,
    this.eur,
    this.trYBorc,
    this.usDBorc,
    this.euRBorc,
    this.trYAlacak,
    this.usDAlacak,
    this.euRAlacak,
    this.personelAdSoyad,
  });

  factory SubcontractorCariModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorCariModel(
      cariId: json['cariId'],
      cariGuid: json['cariGuid'],
      anaFirmaId: json['anaFirmaId'],
      anaFirmaYetki: json['anaFirmaYetki']?.toString(),
      cariKod: json['cariKod'],
      cariTanimKisa: json['cariTanimKisa'],
      cariTanim: json['cariTanim'],
      cariTurId: json['cariTurId'],
      cariTurAdi: json['cariTurAdi'],
      vergiDaireId: json['vergiDaireId'],
      vergiDairesiAdi: json['vergiDairesiAdi'],
      vergiNo: json['vergiNo'],
      kimlikNo: json['kimlikNo'],
      gsm: json['gsm'],
      telefonNo: json['telefonNo'],
      faxNo: json['faxNo'],
      mailAdresi: json['mailAdresi'],
      webAdres: json['webAdres'],
      yetkiliAdSoyad: json['yetkiliAdSoyad'],
      yetkiliGsm: json['yetkiliGsm'],
      yetkiliMail: json['yetkiliMail'],
      ulkeId: json['ulkeId'],
      ulke: json['ulke'],
      ilId: json['ilId'],
      il: json['il'],
      ilceId: json['ilceId'],
      ilce: json['ilce'],
      postaKodu: json['postaKodu'],
      adres: json['adres'],
      ozelKodId1: json['ozelKodId1'],
      ozelKodId2: json['ozelKodId2'],
      ozelKodId3: json['ozelKodId3'],
      ozelKodId4: json['ozelKodId4'],
      personelId: json['personelId'],
      eFaturaSenaryoId: json['eFaturaSenaryoId'],
      eFaturaSenaryoTanim: json['eFaturaSenaryoTanim'],
      eFaturaMukellefMi: json['eFaturaMukellefMi'],
      eFaturaDurum: json['eFaturaDurum'],
      eFaturaPostaKutusu: json['eFaturaPostaKutusu'],
      eArsivMail: json['eArsivMail'],
      cariDurumId: json['cariDurumId'],
      cariDurumTanim: json['cariDurumTanim'],
      eFaturaTurTanim: json['eFaturaTurTanim'],
      kayitTuru: json['kayitTuru'],
      eFaturaTurId: json['eFaturaTurId'],
      aktif: json['aktif'],
      aciklama: json['aciklama'],
      olusturanId: json['olusturanId'],
      olusturmaTarihi: json['olusturmaTarihi'],
      duzenleyenId: json['duzenleyenId'],
      duzenlemeTarihi: json['duzenlemeTarihi'],
      potansiyel: json['potansiyel'],
      duzeltKulIdList: json['duzeltKulIdList'],
      tedarikciPuanId: json['tedarikciPuanId'],
      cariDurumAciklama: json['cariDurumAciklama'],
      genelBakiye: (json['genelBakiye'] as num?)?.toDouble(),
      tryCurrency: (json['try'] as num?)?.toDouble(),
      usd: (json['usd'] as num?)?.toDouble(),
      eur: (json['eur'] as num?)?.toDouble(),
      trYBorc: (json['trY_Borc'] as num?)?.toDouble(),
      usDBorc: (json['usD_Borc'] as num?)?.toDouble(),
      euRBorc: (json['euR_Borc'] as num?)?.toDouble(),
      trYAlacak: (json['trY_Alacak'] as num?)?.toDouble(),
      usDAlacak: (json['usD_Alacak'] as num?)?.toDouble(),
      euRAlacak: (json['euR_Alacak'] as num?)?.toDouble(),
      personelAdSoyad: json['personelAdSoyad'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cariId': cariId,
      'cariGuid': cariGuid,
      'anaFirmaId': anaFirmaId,
      'anaFirmaYetki': anaFirmaYetki,
      'cariKod': cariKod,
      'cariTanimKisa': cariTanimKisa,
      'cariTanim': cariTanim,
      'cariTurId': cariTurId,
      'cariTurAdi': cariTurAdi,
      'vergiDaireId': vergiDaireId,
      'vergiDairesiAdi': vergiDairesiAdi,
      'vergiNo': vergiNo,
      'kimlikNo': kimlikNo,
      'gsm': gsm,
      'telefonNo': telefonNo,
      'faxNo': faxNo,
      'mailAdresi': mailAdresi,
      'webAdres': webAdres,
      'yetkiliAdSoyad': yetkiliAdSoyad,
      'yetkiliGsm': yetkiliGsm,
      'yetkiliMail': yetkiliMail,
      'ulkeId': ulkeId,
      'ulke': ulke,
      'ilId': ilId,
      'il': il,
      'ilceId': ilceId,
      'ilce': ilce,
      'postaKodu': postaKodu,
      'adres': adres,
      'ozelKodId1': ozelKodId1,
      'ozelKodId2': ozelKodId2,
      'ozelKodId3': ozelKodId3,
      'ozelKodId4': ozelKodId4,
      'personelId': personelId,
      'eFaturaSenaryoId': eFaturaSenaryoId,
      'eFaturaSenaryoTanim': eFaturaSenaryoTanim,
      'eFaturaMukellefMi': eFaturaMukellefMi,
      'eFaturaDurum': eFaturaDurum,
      'eFaturaPostaKutusu': eFaturaPostaKutusu,
      'eArsivMail': eArsivMail,
      'cariDurumId': cariDurumId,
      'cariDurumTanim': cariDurumTanim,
      'eFaturaTurTanim': eFaturaTurTanim,
      'kayitTuru': kayitTuru,
      'eFaturaTurId': eFaturaTurId,
      'aktif': aktif,
      'aciklama': aciklama,
      'olusturanId': olusturanId,
      'olusturmaTarihi': olusturmaTarihi,
      'duzenleyenId': duzenleyenId,
      'duzenlemeTarihi': duzenlemeTarihi,
      'potansiyel': potansiyel,
      'duzeltKulIdList': duzeltKulIdList,
      'tedarikciPuanId': tedarikciPuanId,
      'cariDurumAciklama': cariDurumAciklama,
      'genelBakiye': genelBakiye,
      'try': tryCurrency,
      'usd': usd,
      'eur': eur,
      'trY_Borc': trYBorc,
      'usD_Borc': usDBorc,
      'euR_Borc': euRBorc,
      'trY_Alacak': trYAlacak,
      'usD_Alacak': usDAlacak,
      'euR_Alacak': euRAlacak,
      'personelAdSoyad': personelAdSoyad,
    };
  }
}
