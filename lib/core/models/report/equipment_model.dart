class EquipmentModel {
  final String? plaka;
  final String? tipi;
  final String? sureSaat;
  final String? tarih;

  EquipmentModel({
    this.plaka,
    this.tipi,
    this.sureSaat,
    this.tarih,
  });

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      plaka: json['plaka']?.toString() ?? json['plate']?.toString(),
      tipi: json['tipi']?.toString() ?? json['type']?.toString(),
      sureSaat: json['sureSaat']?.toString() ?? json['duration']?.toString(),
      tarih: json['tarih']?.toString() ?? json['date']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'plaka': plaka,
      'tipi': tipi,
      'sureSaat': sureSaat,
      'tarih': tarih,
    };
  }
}
