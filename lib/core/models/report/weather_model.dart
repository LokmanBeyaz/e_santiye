class WeatherModel {
  final int? havaDurumId;
  final String? havaDurumTanim;
  final String? tarih;
  final double? derece;
  final String? aciklama;
  final int? aktif;

  WeatherModel({
    this.havaDurumId,
    this.havaDurumTanim,
    this.tarih,
    this.derece,
    this.aciklama,
    this.aktif,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      havaDurumId: (json['havaDurumId'] ?? json['HavaDurumId']) as int?,
      havaDurumTanim: (json['havaDurumTanim'] ?? json['HavaDurumTanim'])
          ?.toString(),
      tarih: (json['tarih'] ?? json['Tarih'])?.toString(),
      derece: (json['derece'] ?? json['Derece'] as num?)?.toDouble(),
      aciklama: (json['aciklama'] ?? json['Aciklama'])?.toString(),
      aktif: (json['aktif'] ?? json['Aktif']) as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'havaDurumId': havaDurumId,
      'havaDurumTanim': havaDurumTanim,
      'tarih': tarih,
      'derece': derece,
      'aciklama': aciklama,
      'aktif': aktif,
    };
  }

  WeatherModel copyWith({
    int? havaDurumId,
    String? havaDurumTanim,
    String? tarih,
    double? derece,
    String? aciklama,
    int? aktif,
  }) {
    return WeatherModel(
      havaDurumId: havaDurumId ?? this.havaDurumId,
      havaDurumTanim: havaDurumTanim ?? this.havaDurumTanim,
      tarih: tarih ?? this.tarih,
      derece: derece ?? this.derece,
      aciklama: aciklama ?? this.aciklama,
      aktif: aktif ?? this.aktif,
    );
  }
}
