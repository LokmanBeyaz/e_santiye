import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/core/services/project_service.dart';
import 'package:e_santiye/features/view_model/report/mixins/daily_report_api_mixin.dart';
import 'package:e_santiye/features/view_model/report/mixins/daily_report_data_mixin.dart';

/// [DailyReportViewModel] - Rapor ekranının ana koordinatörü.
/// SOLID prensiplerine uygun olarak iş mantığı Mixin'lere bölünmüştür.
class DailyReportViewModel extends ChangeNotifier with DailyReportApiMixin, DailyReportDataMixin {
  final ProjectService _projectService = ProjectService();
  
  final String username;
  final int projectId;
  final int anaFirmaId;
  final String _initialProjectName;

  bool _isLoading = false;
  String? _projectName;
  String? _projeGuid;

  // Filtreleme Tarihleri
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();

  DailyReportViewModel({
    required this.username,
    required this.projectId,
    required this.anaFirmaId,
    required String projectName,
  }) : _initialProjectName = projectName;

  // Getters
  bool get isLoading => _isLoading;
  String get projectName => _projectName ?? _initialProjectName;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;

  /// Raporu servisten çeker ve API veri havuzlarını doldurur.
  Future<void> fetchReport() async {
    _setLoading(true);
    try {
      final projects = await _projectService.getProjects(anaFirmaId);
      final project = projects.firstWhere((p) => p.projeId == projectId);
      
      _projectName = project.projeTanim;
      _projeGuid = project.projeGuid;
      
      // Rapor verisini DataMixin üzerinden güncelle
      updateReport(project.gunlukRapor ?? DailyReportModel(date: DateTime.now().toString()));

      // API'den canlı verileri çek (ApiMixin metodları)
      await _fetchAllApiData();
    } catch (e) {
      debugPrint('FETCH_REPORT_ERROR: $e');
      updateReport(DailyReportModel(date: DateTime.now().toString())); 
    } finally {
      _setLoading(false);
    }
  }

  /// Tüm API verilerini paralel olarak çeker.
  Future<void> _fetchAllApiData() async {
    await Future.wait([
      fetchWeatherFromApi(_startDate, _endDate),
      fetchPersonnelFromApi(_startDate, _endDate),
      fetchEquipmentFromApi(_startDate, _endDate),
      fetchSubcontractorsFromApi(_startDate, _endDate),
      fetchWorksFromApi(_startDate, _endDate, _projeGuid),
    ]);
  }

  /// Filtreli veri çekme işlemi.
  Future<void> fetchReportWithFilter() async {
    _setLoading(true);
    try {
      await _fetchAllApiData();
    } finally {
      _setLoading(false);
    }
  }

  // --- Filtre Ayarları ---
  void setStartDate(DateTime date) {
    _startDate = date;
    notifyListeners();
  }

  void setEndDate(DateTime date) {
    _endDate = date;
    notifyListeners();
  }

  /// Raporu sunucuya gönderir.
  Future<bool> sendReport() async {
    _setLoading(true);
    try {
      // TODO: Gerçek API entegrasyonu buraya gelecek.
      await Future.delayed(const Duration(seconds: 1)); 
      return true;
    } catch (e) {
      debugPrint('SEND_REPORT_ERROR: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
