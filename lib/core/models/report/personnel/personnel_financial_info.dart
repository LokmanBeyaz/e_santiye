class PersonnelFinancialInfo {
  final int? bankaId;
  final String? bankaKod;
  final String? bankaTanim;
  final String? hesapTur;
  final String? hesapNo;
  final String? iban;

  PersonnelFinancialInfo({
    this.bankaId,
    this.bankaKod,
    this.bankaTanim,
    this.hesapTur,
    this.hesapNo,
    this.iban,
  });

  factory PersonnelFinancialInfo.fromJson(Map<String, dynamic> json) => PersonnelFinancialInfo(
        bankaId: json['bankaId'] as int?,
        bankaKod: json['bankaKod'] as String?,
        bankaTanim: json['bankaTanim'] as String?,
        hesapTur: json['hesapTur'] as String?,
        hesapNo: json['hesapNo'] as String?,
        iban: json['iban'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'bankaId': bankaId,
        'bankaKod': bankaKod,
        'bankaTanim': bankaTanim,
        'hesapTur': hesapTur,
        'hesapNo': hesapNo,
        'iban': iban,
      };
}
