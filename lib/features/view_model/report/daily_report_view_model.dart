import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/features/view_model/report/mixins/daily_report_api_mixin.dart';
import 'package:e_santiye/features/view_model/report/mixins/daily_report_data_mixin.dart';

/// [DailyReportViewModel] - Rapor ekranının ana koordinatörü.
/// SOLID prensiplerine uygun olarak iş mantığı Mixin'lere bölünmüştür.
class DailyReportViewModel extends ChangeNotifier with DailyReportApiMixin, DailyReportDataMixin {
  final String username;
  final int projectId;
  final int anaFirmaId;
  final ProjectModel project;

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
    required this.project,
  }) {
    _projectName = project.projeTanim;
    _projeGuid = project.projeGuid;
    
    // Rapor verisini DataMixin üzerinden başlangıçta güncelle
    if (project.gunlukRapor != null) {
      updateReport(project.gunlukRapor!);
    } else {
      updateReport(DailyReportModel(date: DateTime.now().toString()));
    }
  }

  // Getters
  bool get isLoading => _isLoading || isApiLoading;
  String get projectName => _projectName ?? project.projeTanim ?? 'İsimsiz Proje';
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;

  /// Raporu servisten çeker ve API veri havuzlarını doldurur.
  Future<void> fetchReport() async {
    _setLoading(true);
    try {
      // PROJE_NOT_FOUND: Eğer proje bilgileri başlangıçta eksik gelirse buradan tamamlanabilir.
      // Ancak şu anki yapıda redundancy (gereksiz tekrar) vardı.
      
      // API'den canlı verileri çek (ApiMixin metodları)
      await _fetchAllApiData();
      
      // Tüm veriler yüklendikten sonra tek bir bildirim gönder
      notifyListeners();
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
      fetchRolesFromApi(),
      fetchAllPersonnelProcedure(),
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
