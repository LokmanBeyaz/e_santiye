import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/core/services/project_service.dart';
import 'dart:convert';
import 'package:flutter/services.dart';

class DailyReportViewModel extends ChangeNotifier {
  final ProjectService _projectService = ProjectService();
  final String username;
  final String projectId;
  final String _initialProjectName;

  bool _isLoading = false;
  DailyReportModel? _report;
  String? _projectName;

  // Selection Pools
  List<PersonnelModel> personnelPool = [];
  List<SubcontractorModel> subcontractorPool = [];
  List<EquipmentModel> equipmentPool = [];
  List<WorkModel> workPool = [];

  DailyReportViewModel({
    required this.username,
    required this.projectId,
    required String projectName,
  }) : _initialProjectName = projectName;

  bool get isLoading => _isLoading;
  DailyReportModel? get report => _report;
  String get projectName => _projectName ?? _initialProjectName;

  /// Rapor verilerini ve veri havuzlarını çeker.
  Future<void> fetchReport() async {
    _isLoading = true;
    notifyListeners();

    try {
      // 1. Proje Raporunu Getir
      final projects = await _projectService.getProjectsByUsername(username);
      final project = projects.firstWhere((p) => p.id == projectId);

      _projectName = project.name;

      // Önbellekte rapor varsa onu kullan, yoksa boş başlat.
      _report =
          project.dailyReport ??
          DailyReportModel(
            weather: null,
            personnel: [],
            subcontractors: [],
            equipment: [],
            works: [],
            images: [],
          );

      // 2. Veri Havuzlarını Yükle
      await _fetchPools();
    } catch (e) {
      debugPrint('Error fetching report: $e');
      _report = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Farklı hava durumu senaryolarından birini rastgele ekler.
  void setWeather() {
    if (_report != null) {
      final weatherScenarios = [
        {
          'temp': '24°C',
          'condition': 'Güneşli',
          'humidity': '42%',
          'wind': '12 km/h',
        },
        {
          'temp': '18°C',
          'condition': 'Parçalı Bulutlu',
          'humidity': '55%',
          'wind': '18 km/h',
        },
        {
          'temp': '12°C',
          'condition': 'Yağmurlu',
          'humidity': '85%',
          'wind': '25 km/h',
        },
        {
          'temp': '28°C',
          'condition': 'Açık',
          'humidity': '30%',
          'wind': '8 km/h',
        },
      ];

      final scenario =
          weatherScenarios[DateTime.now().second % weatherScenarios.length];

      _report = DailyReportModel(
        weather: WeatherModel(
          temp: scenario['temp']!,
          condition: scenario['condition']!,
          humidity: scenario['humidity']!,
          windSpeed: scenario['wind']!,
          lastUpdate:
              '${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')} GÜNCELLEMESİ',
        ),
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  Future<void> _fetchPools() async {
    try {
      final poolString = await rootBundle.loadString(
        'assets/mock/report_pool.json',
      );
      final poolData = json.decode(poolString);

      personnelPool = (poolData['personnelPool'] as List).asMap().entries.map((
        entry,
      ) {
        final i = entry.key;
        final e = entry.value;
        return PersonnelModel(
          id: 'p_${i}_${e['name']}',
          name: e['name'],
          surname: e['surname'],
          job: e['job'],
          area: e['area'],
        );
      }).toList();

      subcontractorPool = (poolData['subcontractorPool'] as List)
          .map((e) => SubcontractorModel.fromJson(e))
          .toList();
      equipmentPool = (poolData['equipmentPool'] as List)
          .map((e) => EquipmentModel.fromJson(e))
          .toList();
      workPool = (poolData['workPool'] as List)
          .map((e) => WorkModel.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint('Error fetching pools: $e');
    }
  }

  void _saveToCache() {
    _projectService.updateProjectReport(username, projectId, _report);
  }

  // Bulk Add Methods
  void addAllPersonnel(List<PersonnelModel> items) {
    if (_report != null) {
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: List.from(items),
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void addAllSubcontractors(List<SubcontractorModel> items) {
    if (_report != null) {
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: List.from(items),
        equipment: _report!.equipment,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void addAllEquipment(List<EquipmentModel> items) {
    if (_report != null) {
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: List.from(items),
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void addAllWorks(List<WorkModel> items) {
    if (_report != null) {
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: List.from(items),
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  // Remove Methods
  void removePersonnel(int index) {
    if (_report?.personnel != null) {
      final newList = List<PersonnelModel>.from(_report!.personnel!);
      newList.removeAt(index);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: newList,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void removeSubcontractor(int index) {
    if (_report?.subcontractors != null) {
      final newList = List<SubcontractorModel>.from(_report!.subcontractors!);
      newList.removeAt(index);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: newList,
        equipment: _report!.equipment,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void removeEquipment(int index) {
    if (_report?.equipment != null) {
      final newList = List<EquipmentModel>.from(_report!.equipment!);
      newList.removeAt(index);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: newList,
        works: _report!.works,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void removeWork(int index) {
    if (_report?.works != null) {
      final newList = List<WorkModel>.from(_report!.works!);
      newList.removeAt(index);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: newList,
        images: _report!.images,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void addImage(ReportImageModel item) {
    if (_report != null) {
      final newList = List<ReportImageModel>.from(_report!.images ?? []);
      newList.add(item);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: newList,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void removeImage(int index) {
    if (_report?.images != null) {
      final newList = List<ReportImageModel>.from(_report!.images!);
      newList.removeAt(index);
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: newList,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  void updateImage(int index, ReportImageModel item) {
    if (_report?.images != null &&
        index >= 0 &&
        index < _report!.images!.length) {
      final newList = List<ReportImageModel>.from(_report!.images!);
      newList[index] = item;
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: _report!.personnel,
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
        images: newList,
      );
      _saveToCache();
      notifyListeners();
    }
  }

  /// Raporu tamamla ve gönder.
  Future<bool> sendReport() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
    return true;
  }
}
