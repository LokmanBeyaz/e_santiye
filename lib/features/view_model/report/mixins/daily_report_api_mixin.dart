import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/services/weather_service.dart';
import 'package:e_santiye/core/services/personnel_service.dart';
import 'package:e_santiye/core/services/machine_service.dart';
import 'package:e_santiye/core/services/subcontractor_service.dart';
import 'package:e_santiye/core/services/work_service.dart';

/// [DailyReportApiMixin] - Tüm asenkron veri çekme işlemlerinden sorumludur.
mixin DailyReportApiMixin on ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final PersonnelService _personnelService = PersonnelService();
  final MachineService _machineService = MachineService();
  final SubcontractorService _subcontractorService = SubcontractorService();
  final WorkService _workService = WorkService();

  List<WeatherModel> apiWeather = [];
  List<PersonnelModel> apiPersonnel = [];
  List<EquipmentModel> apiEquipment = [];
  List<SubcontractorModel> apiSubcontractors = [];
  List<WorkModel> apiWorks = [];

  /// API'den hava durumu verilerini çeker.
  Future<void> fetchWeatherFromApi(DateTime start, DateTime end) async {
    try {
      apiWeather = await _weatherService.getWeather(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('WEATHER_API_ERROR: $e');
      apiWeather = [];
    }
  }

  /// API'den personel verilerini çeker.
  Future<void> fetchPersonnelFromApi(DateTime start, DateTime end) async {
    try {
      apiPersonnel = await _personnelService.getPersonnel(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('PERSONNEL_API_ERROR: $e');
      apiPersonnel = [];
    }
  }

  /// API'den iş makine verilerini çeker.
  Future<void> fetchEquipmentFromApi(DateTime start, DateTime end) async {
    try {
      apiEquipment = await _machineService.getMachines(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('EQUIPMENT_API_ERROR: $e');
      apiEquipment = [];
    }
  }

  /// API'den taşeron personel verilerini çeker.
  Future<void> fetchSubcontractorsFromApi(DateTime start, DateTime end) async {
    try {
      apiSubcontractors = await _subcontractorService.getSubcontractors(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('SUBCONTRACTOR_API_ERROR: $e');
      apiSubcontractors = [];
    }
  }

  /// API'den yapılan işler verilerini çeker.
  Future<void> fetchWorksFromApi(DateTime start, DateTime end, String? guid) async {
    if (guid == null) return;
    try {
      apiWorks = await _workService.getWorks(start, end, guid);
      notifyListeners();
    } catch (e) {
      debugPrint('WORKS_API_ERROR: $e');
      apiWorks = [];
    }
  }
}
