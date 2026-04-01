class DailyReportModel {
  final WeatherModel? weather;
  final List<PersonnelModel>? personnel;
  final List<SubcontractorModel>? subcontractors;
  final List<EquipmentModel>? equipment;
  final List<WorkModel>? works;

  DailyReportModel({
    this.weather,
    this.personnel,
    this.subcontractors,
    this.equipment,
    this.works,
  });

  factory DailyReportModel.fromJson(Map<String, dynamic> json) {
    return DailyReportModel(
      weather: json['weather'] != null
          ? WeatherModel.fromJson(json['weather'])
          : null,
      personnel: json['personnel'] != null
          ? (json['personnel'] as List)
                .map((e) => PersonnelModel.fromJson(e))
                .toList()
          : [],
      subcontractors: json['subcontractors'] != null
          ? (json['subcontractors'] as List)
                .map((e) => SubcontractorModel.fromJson(e))
                .toList()
          : [],
      equipment: json['equipment'] != null
          ? (json['equipment'] as List)
                .map((e) => EquipmentModel.fromJson(e))
                .toList()
          : [],
      works: json['works'] != null
          ? (json['works'] as List).map((e) => WorkModel.fromJson(e)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'weather': weather?.toJson(),
      'personnel': personnel?.map((e) => e.toJson()).toList(),
      'subcontractors': subcontractors?.map((e) => e.toJson()).toList(),
      'equipment': equipment?.map((e) => e.toJson()).toList(),
      'works': works?.map((e) => e.toJson()).toList(),
    };
  }
}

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

class EquipmentModel {
  final String? plate;
  final String? type;
  final String? user;

  EquipmentModel({this.plate, this.type, this.user});

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      plate: json['plate'],
      type: json['type'],
      user: json['user'],
    );
  }

  Map<String, dynamic> toJson() => {'plate': plate, 'type': type, 'user': user};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentModel &&
          runtimeType == other.runtimeType &&
          plate == other.plate;

  @override
  int get hashCode => plate.hashCode;
}

class WorkModel {
  final String? code;
  final String? description;

  WorkModel({this.code, this.description});

  factory WorkModel.fromJson(Map<String, dynamic> json) {
    return WorkModel(code: json['code'], description: json['description']);
  }

  Map<String, dynamic> toJson() => {'code': code, 'description': description};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkModel &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;
}
