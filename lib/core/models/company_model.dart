class CompanyModel {
  final int anaFirmaId;
  final String? anaFirmaTanim;
  final String? kisaUnvan;

  CompanyModel({
    required this.anaFirmaId,
    this.anaFirmaTanim,
    this.kisaUnvan,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      anaFirmaId: json['anaFirmaId'] as int,
      anaFirmaTanim: json['anaFirmaTanim']?.toString(),
      kisaUnvan: json['kisaUnvan']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'anaFirmaId': anaFirmaId,
      'anaFirmaTanim': anaFirmaTanim,
      'kisaUnvan': kisaUnvan,
    };
  }
}
