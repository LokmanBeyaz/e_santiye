class EquipmentModel {
  final String? plate;
  final String? type;
  final String? duration;
  final String? date;

  EquipmentModel({this.plate, this.type, this.duration, this.date});

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      plate: json['plate'],
      type: json['type'],
      duration: json['duration'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() => {
    'plate': plate,
    'type': type,
    'duration': duration,
    'date': date,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentModel &&
          runtimeType == other.runtimeType &&
          plate == other.plate;

  @override
  int get hashCode => plate.hashCode;
}
