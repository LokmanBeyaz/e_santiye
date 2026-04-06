import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/services/project_service.dart';

class ProjectSelectionViewModel extends ChangeNotifier {
  final ProjectService _projectService = ProjectService();
  final String username;

  bool _isLoading = false;
  List<ProjectModel> _projects = [];
  DateTime? _startDate;
  DateTime? _endDate;
  ProjectModel? _selectedProject; // Seçili Proje
  String? _projectErrorMessage; // Hata Mesajı
  String? _startDateErrorMessage; // Başlangıç Hata Mesajı
  String? _endDateErrorMessage; // Bitiş Hata Mesajı

  ProjectSelectionViewModel({required this.username}) {
    fetchInitialProjects(); // Sayfa açılınca projeleri yükle
  }

  bool get isLoading => _isLoading;
  List<ProjectModel> get projects => _projects;
  ProjectModel? get selectedProject => _selectedProject;
  String? get projectErrorMessage => _projectErrorMessage;
  String? get startDateErrorMessage => _startDateErrorMessage;
  String? get endDateErrorMessage => _endDateErrorMessage;

  void setSelectedProject(ProjectModel? project) {
    _selectedProject = project;
    _projectErrorMessage = null; // Seçim yapılınca hatayı temizle
    notifyListeners();
  }

  // Tarihleri çektikten sonra sadece listeyi doldurmak için (Dropdown için)
  Future<void> fetchInitialProjects() async {
    _isLoading = true;
    notifyListeners();
    _projects = await _projectService.getProjectsByUsername(username);
    _isLoading = false;
    notifyListeners();
  }

  String get startDateText {
    if (_startDate == null) return "Başlangıç Seçin";
    return DateFormat('dd/MM/yyyy').format(_startDate!);
  }

  String get endDateText {
    if (_endDate == null) return "Bitiş Seçin";
    return DateFormat('dd/MM/yyyy').format(_endDate!);
  }

  /// Başlangıç tarihi seçici
  Future<void> selectStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: _endDate ?? DateTime(2030),
      locale: const Locale('tr', 'TR'),
    );
    if (picked != null) {
      _startDate = picked;
      _startDateErrorMessage = null; // Seçilince hatayı temizle
      notifyListeners();
    }
  }

  /// Bitiş tarihi seçici
  Future<void> selectEndDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate ?? DateTime.now(),
      firstDate: _startDate ?? DateTime(2020),
      lastDate: DateTime(2030),
      locale: const Locale('tr', 'TR'),
    );
    if (picked != null) {
      _endDate = picked;
      _endDateErrorMessage = null; // Seçilince hatayı temizle
      notifyListeners();
    }
  }

  /// 'LİSTELE' butonuna basılınca verileri yükler ve tarihe göre filtreler.
  Future<void> fetchProjects() async {
    _isLoading = true;
    _projects = [];
    notifyListeners();

    // Mock API Simülasyonu
    await Future.delayed(const Duration(milliseconds: 600));
    final allProjects = await _projectService.getProjectsByUsername(username);

    // Tarih Filtreleme Mantığı:
    // Projenin başlangıç veya bitiş tarihi seçilen aralık içerisindeyse listele.
    if (_startDate != null && _endDate != null) {
      _projects = allProjects.where((project) {
        final projectStart = _parseProjectDate(project.startDate);
        final projectEnd = _parseProjectDate(project.endDate);

        // Kesişim (Overlap) Kontrolü:
        // (ProjectStart <= EndSelection) && (ProjectEnd >= StartSelection)
        return projectStart.isBefore(_endDate!.add(const Duration(days: 1))) &&
            projectEnd.isAfter(_startDate!.subtract(const Duration(days: 1)));
      }).toList();
    } else {
      _projects = allProjects;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// JSON'daki DD.MM.YYYY formatını DateTime'a çevirir.
  DateTime _parseProjectDate(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return DateTime.now();
      return DateTime(
        int.parse(parts[2]), // Year
        int.parse(parts[1]), // Month
        int.parse(parts[0]), // Day
      );
    } catch (e) {
      return DateTime.now();
    }
  }

  /// 'PROJEYE GİT' butonuna basılınca tüm validasyonları yapar.
  bool validateAndGo() {
    bool isValid = true;

    // 1. Başlangıç Tarihi Kontrolü
    if (_startDate == null) {
      _startDateErrorMessage = "Lütfen başlangıç tarihi seçin";
      isValid = false;
    } else {
      _startDateErrorMessage = null;
    }

    // 2. Bitiş Tarihi Kontrolü
    if (_endDate == null) {
      _endDateErrorMessage = "Lütfen bitiş tarihi seçin";
      isValid = false;
    } else {
      _endDateErrorMessage = null;
    }

    // 3. Proje Seçimi Kontrolü
    if (_selectedProject == null) {
      _projectErrorMessage = "Lütfen bir proje seçiniz";
      isValid = false;
    } else {
      _projectErrorMessage = null;
    }

    notifyListeners();
    return isValid;
  }
}
