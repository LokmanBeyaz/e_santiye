import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';

class DailyReportModel {
  final String date;
  final List<WeatherModel> weather; // Tekil nesneden listeye çevrildi.
  final List<PersonnelModel> personnel;
  final List<SubcontractorModel> subcontractors;
  final List<EquipmentModel> equipment;
  final List<WorkModel> works;
  final List<ReportImageModel> images;

  DailyReportModel({
    required this.date,
    this.weather = const [],
    this.personnel = const [],
    this.subcontractors = const [],
    this.equipment = const [],
    this.works = const [],
    this.images = const [],
  });

  factory DailyReportModel.fromJson(Map<String, dynamic> json) {
    return DailyReportModel(
      date: json['date']?.toString() ?? json['tarih']?.toString() ?? '',
      weather: (json['weather'] as List<dynamic>?)
              ?.map((e) => WeatherModel.fromJson(e))
              .toList() ??
          (json['havaDurumu'] as List<dynamic>?)
              ?.map((e) => WeatherModel.fromJson(e))
              .toList() ??
          [],
      personnel: (json['personnel'] as List<dynamic>?)
              ?.map((e) => PersonnelModel.fromJson(e))
              .toList() ??
          (json['personelListesi'] as List<dynamic>?)
              ?.map((e) => PersonnelModel.fromJson(e))
              .toList() ??
          [],
      subcontractors: (json['subcontractors'] as List<dynamic>?)
              ?.map((e) => SubcontractorModel.fromJson(e))
              .toList() ??
          (json['taseronListesi'] as List<dynamic>?)
              ?.map((e) => SubcontractorModel.fromJson(e))
              .toList() ??
          [],
      equipment: (json['equipment'] as List<dynamic>?)
              ?.map((e) => EquipmentModel.fromJson(e))
              .toList() ??
          (json['ekipmanListesi'] as List<dynamic>?)
              ?.map((e) => EquipmentModel.fromJson(e))
              .toList() ??
          [],
      works: (json['works'] as List<dynamic>?)
              ?.map((e) => WorkModel.fromJson(e))
              .toList() ??
          (json['yapilanIsler'] as List<dynamic>?)
              ?.map((e) => WorkModel.fromJson(e))
              .toList() ??
          [],
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => ReportImageModel.fromJson(e))
              .toList() ??
          (json['gorselListesi'] as List<dynamic>?)
              ?.map((e) => ReportImageModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'weather': weather.map((e) => e.toJson()).toList(),
      'personnel': personnel.map((e) => e.toJson()).toList(),
      'subcontractors': subcontractors.map((e) => e.toJson()).toList(),
      'equipment': equipment.map((e) => e.toJson()).toList(),
      'works': works.map((e) => e.toJson()).toList(),
      'images': images.map((e) => e.toJson()).toList(),
    };
  }

  DailyReportModel copyWith({
    String? date,
    List<WeatherModel>? weather,
    List<PersonnelModel>? personnel,
    List<SubcontractorModel>? subcontractors,
    List<EquipmentModel>? equipment,
    List<WorkModel>? works,
    List<ReportImageModel>? images,
  }) {
    return DailyReportModel(
      date: date ?? this.date,
      weather: weather ?? this.weather,
      personnel: personnel ?? this.personnel,
      subcontractors: subcontractors ?? this.subcontractors,
      equipment: equipment ?? this.equipment,
      works: works ?? this.works,
      images: images ?? this.images,
    );
  }
}
