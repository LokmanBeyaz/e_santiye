import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';

class DailyReportModel {
  final WeatherModel? weather;
  final List<PersonnelModel>? personnel;
  final List<SubcontractorModel>? subcontractors;
  final List<EquipmentModel>? equipment;
  final List<WorkModel>? works;
  final List<ReportImageModel>? images;

  DailyReportModel({
    this.weather,
    this.personnel,
    this.subcontractors,
    this.equipment,
    this.works,
    this.images,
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
      images: json['images'] != null
          ? (json['images'] as List)
                .map((e) => ReportImageModel.fromJson(e))
                .toList()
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
      'images': images?.map((e) => e.toJson()).toList(),
    };
  }
}
