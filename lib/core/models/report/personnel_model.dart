class PersonnelModel {
  final String id;
  final String? name;
  final String? surname;
  final String? job;
  final String? area;

  PersonnelModel({
    required this.id,
    this.name,
    this.surname,
    this.job,
    this.area,
  });

  factory PersonnelModel.fromJson(Map<String, dynamic> json) {
    return PersonnelModel(
      id: json['id'],
      name: json['name'],
      surname: json['surname'],
      job: json['job'],
      area: json['area'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'surname': surname,
    'job': job,
    'area': area,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonnelModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
