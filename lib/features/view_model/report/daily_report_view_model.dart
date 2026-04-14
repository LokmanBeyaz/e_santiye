import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/core/services/project_service.dart';
import 'package:e_santiye/core/services/weather_service.dart';
import 'package:e_santiye/core/services/personnel_service.dart';
import 'package:e_santiye/core/services/machine_service.dart';
import 'package:e_santiye/core/services/subcontractor_service.dart';
import 'package:e_santiye/core/services/work_service.dart';
import 'package:e_santiye/features/view_model/report/mixins/daily_report_pool_mixin.dart';

class DailyReportViewModel extends ChangeNotifier with DailyReportPoolMixin {
  final ProjectService _projectService = ProjectService();
  final WeatherService _weatherService = WeatherService();
  final PersonnelService _personnelService = PersonnelService();
  final MachineService _machineService = MachineService();
  final SubcontractorService _subcontractorService = SubcontractorService();
  final WorkService _workService = WorkService();
  final String username;
  final int projectId;
  final int anaFirmaId;
  final String _initialProjectName;

  bool _isLoading = false;
  DailyReportModel? _report;
  String? _projectName;
  List<WeatherModel> _apiWeather = [];
  List<PersonnelModel> _apiPersonnel = [];
  List<EquipmentModel> _apiEquipment = [];
  List<SubcontractorModel> _apiSubcontractors = [];
  List<WorkModel> _apiWorks = [];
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
  DailyReportModel? get report => _report;
  String get projectName => _projectName ?? _initialProjectName;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;
  List<WeatherModel> get apiWeather => _apiWeather;
  List<PersonnelModel> get apiPersonnel => _apiPersonnel;
  List<EquipmentModel> get apiEquipment => _apiEquipment;
  List<SubcontractorModel> get apiSubcontractors => _apiSubcontractors;
  List<WorkModel> get apiWorks => _apiWorks;

  /// Raporu servisten çeker ve havuzları doldurur.
  Future<void> fetchReport() async {
    _setLoading(true);
    try {
      final projects = await _projectService.getProjects(anaFirmaId);
      final project = projects.firstWhere((p) => p.projeId == projectId);
      _projectName = project.projeTanim;
      _projeGuid = project.projeGuid;
      _report =
          project.gunlukRapor ??
          DailyReportModel(date: DateTime.now().toString());

      // API'den verileri çek (Canlı veri kaynağı)
      await Future.wait([
        fetchWeatherFromApi(),
        fetchPersonnelFromApi(),
        fetchEquipmentFromApi(),
        fetchSubcontractorsFromApi(),
        fetchWorksFromApi(),
      ]);
    } catch (e) {
      _report = null;
    } finally {
      _setLoading(false);
    }
  }

  /// API'den hava durumu verilerini çeker.
  Future<void> fetchWeatherFromApi() async {
    try {
      _apiWeather = await _weatherService.getWeather(_startDate, _endDate);
      notifyListeners();
    } catch (e) {
      debugPrint('WEATHER_VM ERROR: $e');
      _apiWeather = [];
    }
  }

  /// API'den personel verilerini çeker.
  Future<void> fetchPersonnelFromApi() async {
    try {
      _apiPersonnel = await _personnelService.getPersonnel(
        _startDate,
        _endDate,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('PERSONNEL_VM ERROR: $e');
      _apiPersonnel = [];
    }
  }

  /// API'den iş makine çalışma (ekipman) verilerini çeker.
  Future<void> fetchEquipmentFromApi() async {
    try {
      _apiEquipment = await _machineService.getMachines(_startDate, _endDate);
      notifyListeners();
    } catch (e) {
      debugPrint('EQUIPMENT_VM ERROR: $e');
      _apiEquipment = [];
    }
  }

  /// API'den taşeron personel verilerini çeker.
  Future<void> fetchSubcontractorsFromApi() async {
    try {
      _apiSubcontractors = await _subcontractorService.getSubcontractors(
        _startDate,
        _endDate,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('SUBCONTRACTOR_VM ERROR: $e');
      _apiSubcontractors = [];
    }
  }

  /// API'den yapılan işler (metraj) verilerini çeker.
  Future<void> fetchWorksFromApi() async {
    if (_projeGuid == null) return;
    try {
      _apiWorks = await _workService.getWorks(
        _startDate,
        _endDate,
        _projeGuid!,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('WORKS_VM ERROR: $e');
      _apiWorks = [];
    }
  }

  /// Belirli tarih aralığına göre raporu filtreler.
  Future<void> fetchReportWithFilter() async {
    _setLoading(true);
    try {
      await fetchReport();
      // fetchReport içinde zaten handle ediliyor ama garanti olsun
      await Future.wait([
        fetchWeatherFromApi(),
        fetchPersonnelFromApi(),
        fetchEquipmentFromApi(),
        fetchSubcontractorsFromApi(),
        fetchWorksFromApi(),
      ]);
      debugPrint(
        'FILTRELEME: ${_startDate.toString()} - ${_endDate.toString()}',
      );
    } finally {
      _setLoading(false);
    }
  }

  void setStartDate(DateTime date) {
    _startDate = date;
    notifyListeners();
  }

  void setEndDate(DateTime date) {
    _endDate = date;
    notifyListeners();
  }

  // --- Hava Durumu Metotları ---

  void addWeather(WeatherModel item) {
    if (_report == null) return;
    _updateReport(
      _report!.copyWith(weather: List.from(_report!.weather)..add(item)),
    );
  }

  void removeWeather(int index) => _removeListItem(
    () => _report?.weather,
    (list) => _report!.copyWith(weather: list),
    index,
  );

  void updateWeather(int index, WeatherModel item) {
    if (_report?.weather != null &&
        index >= 0 &&
        index < _report!.weather.length) {
      final newList = List<WeatherModel>.from(_report!.weather)..[index] = item;
      _updateReport(_report!.copyWith(weather: newList));
    }
  }

  // --- Veri Ekleme Metotları ---

  void addAllPersonnel(List<PersonnelModel> items) {
    if (_report == null) return;
    _updateReport(
      _report!.copyWith(
        personnel: List.from(_report!.personnel)..addAll(items),
      ),
    );
  }

  void addAllSubcontractors(List<SubcontractorModel> items) {
    if (_report == null) return;
    _updateReport(_report!.copyWith(subcontractors: List.from(items)));
  }

  void addAllEquipment(List<EquipmentModel> items) {
    if (_report == null) return;
    _updateReport(_report!.copyWith(equipment: List.from(items)));
  }

  void addAllWorks(List<WorkModel> items) {
    if (_report == null) return;
    _updateReport(_report!.copyWith(works: List.from(items)));
  }

  void addImage(ReportImageModel item) {
    if (_report == null) return;
    _updateReport(
      _report!.copyWith(images: List.from(_report!.images)..add(item)),
    );
  }

  // --- Veri Silme Metotları ---

  void removePersonnel(int index) => _removeListItem(
    () => _report?.personnel,
    (list) => _report!.copyWith(personnel: list),
    index,
  );
  void removeSubcontractor(int index) => _removeListItem(
    () => _report?.subcontractors,
    (list) => _report!.copyWith(subcontractors: list),
    index,
  );
  void removeEquipment(int index) => _removeListItem(
    () => _report?.equipment,
    (list) => _report!.copyWith(equipment: list),
    index,
  );
  void removeWork(int index) => _removeListItem(
    () => _report?.works,
    (list) => _report!.copyWith(works: list),
    index,
  );
  void removeImage(int index) => _removeListItem(
    () => _report?.images,
    (list) => _report!.copyWith(images: list),
    index,
  );

  void updateImage(int index, ReportImageModel item) {
    if (_report?.images != null &&
        index >= 0 &&
        index < _report!.images.length) {
      final newList = List<ReportImageModel>.from(_report!.images)
        ..[index] = item;
      _updateReport(_report!.copyWith(images: newList));
    }
  }

  /// Raporu sunucuya gönderir.
  Future<bool> sendReport() async {
    _setLoading(true);
    await Future.delayed(const Duration(seconds: 1)); // API Simülasyonu
    _setLoading(false);
    return true;
  }

  // --- Helper Methods ---

  void _updateReport(DailyReportModel newReport) {
    _report = newReport;
    _saveToCache();
    notifyListeners();
  }

  void _removeListItem<T>(
    List<T>? Function() getList,
    DailyReportModel Function(List<T>) updateModel,
    int index,
  ) {
    final list = getList();
    if (list != null && index >= 0 && index < list.length) {
      final newList = List<T>.from(list)..removeAt(index);
      _updateReport(updateModel(newList));
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _saveToCache() {
    // Gelecekte yerel depolama mantığı buraya eklenebilir.
  }
}
