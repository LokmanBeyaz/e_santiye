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

      // JSON'da mevcut rapor varsa onu devral, yoksa yeni boş rapor oluştur.
      _report = project.dailyReport ?? DailyReportModel(
        weather: null,
        personnel: [],
        subcontractors: [],
        equipment: [],
        works: [],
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

  Future<void> _fetchPools() async {
    try {
      final poolString = await rootBundle.loadString(
        'assets/mock/report_pool.json',
      );
      final poolData = json.decode(poolString);

      personnelPool = (poolData['personnelPool'] as List).asMap().entries.map((entry) {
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

  // Bulk Add Methods
  void addAllPersonnel(List<PersonnelModel> items) {
    if (_report != null) {
      _report = DailyReportModel(
        weather: _report!.weather,
        personnel: List.from(items),
        subcontractors: _report!.subcontractors,
        equipment: _report!.equipment,
        works: _report!.works,
      );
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
      );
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
      );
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
      );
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
      );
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
      );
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
      );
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
      );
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
