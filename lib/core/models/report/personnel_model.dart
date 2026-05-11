import 'package:e_santiye/core/models/report/personnel/personnel_identity.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_work_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_contact_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_financial_info.dart';
import 'package:e_santiye/core/models/report/personnel/personnel_additional_info.dart';

/// [PersonnelModel] - Personel verilerini tutan ana model.
/// Sorumluluklar alt modellere bölünerek 250 satır kuralına uyum sağlanmıştır.
class PersonnelModel {
  final PersonnelIdentity identity;
  final PersonnelWorkInfo workInfo;
  final PersonnelContactInfo contactInfo;
  final PersonnelFinancialInfo financialInfo;
  final PersonnelAdditionalInfo additionalInfo;
  
  // Root seviyesindeki özel alanlar
  final int? aktif;
  final int? personelBaglantiId;
  final String? tarih;

  PersonnelModel({
    required this.identity,
    required this.workInfo,
    required this.contactInfo,
    required this.financialInfo,
    required this.additionalInfo,
    this.aktif,
    this.personelBaglantiId,
    this.tarih,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      identity: PersonnelIdentity.fromJson(json),
      workInfo: PersonnelWorkInfo.fromJson(json),
      contactInfo: PersonnelContactInfo.fromJson(json),
      financialInfo: PersonnelFinancialInfo.fromJson(json),
      additionalInfo: PersonnelAdditionalInfo.fromJson(json),
      aktif: json['aktif'] as int?,
      personelBaglantiId: json['personelBaglantiId'] as int?,
      tarih: json['tarih'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ...identity.toJson(),
      ...workInfo.toJson(),
      ...contactInfo.toJson(),
      ...financialInfo.toJson(),
      ...additionalInfo.toJson(),
      'aktif': aktif,
      'personelBaglantiId': personelBaglantiId,
      'tarih': tarih,
    };
  }

  PersonnelModel copyWith({
    PersonnelIdentity? identity,
    PersonnelWorkInfo? workInfo,
    PersonnelContactInfo? contactInfo,
    PersonnelFinancialInfo? financialInfo,
    PersonnelAdditionalInfo? additionalInfo,
    int? aktif,
    int? personelBaglantiId,
    String? tarih,
  }) {
    return PersonnelModel(
      identity: identity ?? this.identity,
      workInfo: workInfo ?? this.workInfo,
      contactInfo: contactInfo ?? this.contactInfo,
      financialInfo: financialInfo ?? this.financialInfo,
      additionalInfo: additionalInfo ?? this.additionalInfo,
      aktif: aktif ?? this.aktif,
      personelBaglantiId: personelBaglantiId ?? this.personelBaglantiId,
      tarih: tarih ?? this.tarih,
    );
  }

  // Yardımcı getter'lar (Mevcut kodlardaki erişimi bozmamak için)
  String? get personelAd => identity.personelAd;
  int? get personelId => identity.personelId;
  String? get tcNo => identity.tcNo;
  String? get gorevTanim => workInfo.gorevTanim;
}
