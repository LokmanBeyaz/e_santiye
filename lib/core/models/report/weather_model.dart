class WeatherModel {
  final String? tarih;
  final String? sicaklik;
  final String? durum;
  final String? nem;
  final String? ruzgarHizi;
  final String? sonGuncelleme;
  final String? aciklama;

  WeatherModel({
    this.tarih,
    this.sicaklik,
    this.durum,
    this.nem,
    this.ruzgarHizi,
    this.sonGuncelleme,
    this.aciklama,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      tarih: json['tarih']?.toString() ?? json['date']?.toString(),
      sicaklik: json['sicaklik']?.toString() ?? json['temp']?.toString(),
      durum: json['durum']?.toString() ?? json['status']?.toString(),
      nem: json['nem']?.toString() ?? json['humidity']?.toString(),
      ruzgarHizi: json['ruzgarHizi']?.toString() ?? json['windSpeed']?.toString(),
      sonGuncelleme: json['sonGuncelleme']?.toString() ?? json['lastUpdate']?.toString(),
      aciklama: json['aciklama']?.toString() ?? json['description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tarih': tarih,
      'sicaklik': sicaklik,
      'durum': durum,
      'nem': nem,
      'ruzgarHizi': ruzgarHizi,
      'sonGuncelleme': sonGuncelleme,
      'aciklama': aciklama,
    };
  }

  WeatherModel copyWith({
    String? tarih,
    String? sicaklik,
    String? durum,
    String? nem,
    String? ruzgarHizi,
    String? sonGuncelleme,
    String? aciklama,
  }) {
    return WeatherModel(
      tarih: tarih ?? this.tarih,
      sicaklik: sicaklik ?? this.sicaklik,
      durum: durum ?? this.durum,
      nem: nem ?? this.nem,
      ruzgarHizi: ruzgarHizi ?? this.ruzgarHizi,
      sonGuncelleme: sonGuncelleme ?? this.sonGuncelleme,
      aciklama: aciklama ?? this.aciklama,
    );
  }
}
