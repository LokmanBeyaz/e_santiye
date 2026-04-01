import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/services/project_service.dart';

class ProjectSelectionViewModel extends ChangeNotifier {
  final ProjectService _projectService = ProjectService();
  final String username;
  
  bool _isLoading = false;
  List<ProjectModel> _projects = []; // Başlangıçta boş
  DateTimeRange? _selectedDateRange;

  ProjectSelectionViewModel({required this.username});

  bool get isLoading => _isLoading;
  List<ProjectModel> get projects => _projects;

  String get dateRangeText {
    if (_selectedDateRange == null) return "Tarih Seçin";
    return "${_selectedDateRange!.start.day}/${_selectedDateRange!.start.month}/${_selectedDateRange!.start.year} - ${_selectedDateRange!.end.day}/${_selectedDateRange!.end.month}/${_selectedDateRange!.end.year}";
  }

  /// Tarih aralığı seçiciyi tetikler.
  Future<void> selectDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDateRange: _selectedDateRange,
    );
    if (picked != null) {
      _selectedDateRange = picked;
      notifyListeners();
    }
  }

  /// 'LİSTELE' butonuna basılınca verileri yükler (Sadece bu kullanıcıya özel).
  Future<void> fetchProjects() async {
    _isLoading = true;
    _projects = [];
    notifyListeners();

    // Mock API Simülasyonu
    await Future.delayed(const Duration(milliseconds: 800));
    _projects = await _projectService.getProjectsByUsername(username);

    _isLoading = false;
    notifyListeners();
  }
}
