class WorkModel {
  final String? date;
  final String? location;
  final String? code;
  final String? description;
  final String? unit;
  final String? quantity;
  final String? user;

  WorkModel({
    this.date,
    this.location,
    this.code,
    this.description,
    this.unit,
    this.quantity,
    this.user,
  });

  factory WorkModel.fromJson(Map<String, dynamic> json) {
    return WorkModel(
      date: json['date'],
      location: json['location'],
      code: json['code'],
      description: json['description'],
      unit: json['unit'],
      quantity: json['quantity'],
      user: json['user'],
    );
  }

  Map<String, dynamic> toJson() => {
    'date': date,
    'location': location,
    'code': code,
    'description': description,
    'unit': unit,
    'quantity': quantity,
    'user': user,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkModel &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;
}
