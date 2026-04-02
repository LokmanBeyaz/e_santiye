class WeatherModel {
  final String? temp;
  final String? condition;
  final String? humidity;
  final String? windSpeed;
  final String? lastUpdate;

  WeatherModel({
    this.temp,
    this.condition,
    this.humidity,
    this.windSpeed,
    this.lastUpdate,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      temp: json['temp'],
      condition: json['condition'],
      humidity: json['humidity'],
      windSpeed: json['windSpeed'],
      lastUpdate: json['lastUpdate'],
    );
  }

  Map<String, dynamic> toJson() => {
    'temp': temp,
    'condition': condition,
    'humidity': humidity,
    'windSpeed': windSpeed,
    'lastUpdate': lastUpdate,
  };
}
