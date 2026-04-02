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

  ProjectSelectionViewModel({required this.username}) {
    // Varsayılan olarak son 1 ayı seçelim
    _endDate = DateTime.now();
    _startDate = DateTime.now().subtract(const Duration(days: 30));
  }

  bool get isLoading => _isLoading;
  List<ProjectModel> get projects => _projects;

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
}
