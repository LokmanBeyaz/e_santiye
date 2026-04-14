class EquipmentModel {
  final int? isMakineCalismaId;
  final String? plaka;
  final String? tipTanim;
  final dynamic sureSaat;
  final String? tarih;
  final int? aktif;
  final String? olusturmaTarihi;

  EquipmentModel({
    this.isMakineCalismaId,
    this.plaka,
    this.tipTanim,
    this.sureSaat,
    this.tarih,
    this.aktif,
    this.olusturmaTarihi,
  });

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      isMakineCalismaId: json['isMakineCalismaId'] as int?,
      plaka: json['plaka']?.toString(),
      tipTanim: json['tipTanim']?.toString(),
      sureSaat: json['sureSaat'],
      tarih: json['tarih']?.toString(),
      aktif: json['aktif'] as int?,
      olusturmaTarihi: json['olusturmaTarihi']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isMakineCalismaId': isMakineCalismaId,
      'plaka': plaka,
      'tipTanim': tipTanim,
      'sureSaat': sureSaat,
      'tarih': tarih,
      'aktif': aktif,
      'olusturmaTarihi': olusturmaTarihi,
    };
  }
}
