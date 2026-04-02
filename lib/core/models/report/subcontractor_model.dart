class SubcontractorModel {
  final String? company;
  final String? name;
  final String? role;

  SubcontractorModel({this.company, this.name, this.role});

  factory SubcontractorModel.fromJson(Map<String, dynamic> json) {
    return SubcontractorModel(
      company: json['company'],
      name: json['name'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() => {
    'company': company,
    'name': name,
    'role': role,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubcontractorModel &&
          runtimeType == other.runtimeType &&
          company == other.company &&
          name == other.name;

  @override
  int get hashCode => company.hashCode ^ name.hashCode;
}
