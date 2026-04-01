import 'package:e_santiye/core/models/report/daily_report_model.dart';

/// [ProjectModel] - Sistemdeki şantiye projelerini temsil eder.
class ProjectModel {
  final String id;
  final String name;
  final String index; // Görseldeki "01", "02" gibi sıralama numarası
  final String startDate; // Yeni: Başlangıç Tarihi
  final String endDate;   // Yeni: Bitiş Tarihi
  final DailyReportModel? dailyReport; // Yeni: Günlük rapor detayı

  ProjectModel({
    required this.id,
    required this.name,
    required this.index,
    required this.startDate,
    required this.endDate,
    this.dailyReport,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      index: json['index'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      dailyReport: json['dailyReport'] != null
          ? DailyReportModel.fromJson(json['dailyReport'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'index': index,
      'startDate': startDate,
      'endDate': endDate,
      'dailyReport': dailyReport?.toJson(),
    };
  }
}
