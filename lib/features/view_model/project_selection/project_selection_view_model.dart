import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/project_model.dart';
import 'package:e_santiye/core/models/user_model.dart';
import 'package:e_santiye/core/services/project_service.dart';

class ProjectSelectionViewModel extends ChangeNotifier {
  final ProjectService _projectService = ProjectService();
  final UserModel user;
  final int selectedCompanyId;

  bool _isLoading = false;
  List<ProjectModel> _projects = [];
  DateTime? _startDate = DateTime.now();
  DateTime? _endDate = DateTime.now();
  ProjectModel? _selectedProject;
  String? _projectErrorMessage;
  String? _startDateErrorMessage;
  String? _endDateErrorMessage;

  ProjectSelectionViewModel({
    required this.user,
    required this.selectedCompanyId,
  });

  bool get isSelectionValid => _selectedProject != null;
  bool get isLoading => _isLoading;
  List<ProjectModel> get projects => _projects;
  ProjectModel? get selectedProject => _selectedProject;
  String? get projectErrorMessage => _projectErrorMessage;
  String? get startDateErrorMessage => _startDateErrorMessage;
  String? get endDateErrorMessage => _endDateErrorMessage;

  void setSelectedProject(ProjectModel? project) {
    _selectedProject = project;
    _projectErrorMessage = null;

    // Proje seçildiğinde tarihleri otomatik ata
    if (project != null) {
      if (project.basTarih != null) {
        _startDate = DateTime.tryParse(project.basTarih!);
      }
      if (project.bitTarih != null) {
        _endDate = DateTime.tryParse(project.bitTarih!);
      }
      _startDateErrorMessage = null;
      _endDateErrorMessage = null;
    }

    notifyListeners();
  }

  Future<void> fetchInitialProjects() async {
    _isLoading = true;
    _projectErrorMessage = null;
    notifyListeners();

    debugPrint(
      'PROJECT_VM: $selectedCompanyId ID\'li firma için projeler çekiliyor...',
    );

    try {
      _projects = await _projectService.getProjects(selectedCompanyId);

      // Test amaçlı 15 adet uzun isimli proje ekliyoruz
      final mockProjects = List.generate(
        15,
        (index) => ProjectModel(
          projeId: 888 + index,
          anaFirmaId: selectedCompanyId,
          projeTanim: index % 2 == 0
              ? "Kuzey Marmara Otoyolu Viyadük ve Tünel İnşaatı Güçlendirme Çalışmaları Genişletme Projesi Etap-2"
              : "Yeni Havalimanı Terminal Binası Akustik ve Ses Yalıtımı Sistemleri Entegrasyonu - $index",
          basTarih: DateTime.now().toIso8601String(),
          bitTarih: DateTime.now()
              .add(const Duration(days: 365))
              .toIso8601String(),
          aktif: 1,
        ),
      );

      _projects.addAll(mockProjects);

      debugPrint(
        'PROJECT_VM: ${_projects.length} adet proje başarıyla yüklendi (Mock dahil).',
      );
    } catch (e) {
      _projectErrorMessage = 'Projeler yüklenirken bir hata oluştu: $e';
      debugPrint('PROJECT_VM ERROR: $e');
    }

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

  void setStartDate(DateTime date) {
    _startDate = date;
    _startDateErrorMessage = null;
    notifyListeners();
  }

  void setEndDate(DateTime date) {
    _endDate = date;
    _endDateErrorMessage = null;
    notifyListeners();
  }

  Future<void> fetchProjects() async {
    _isLoading = true;
    notifyListeners();

    try {
      final allProjects = await _projectService.getProjects(selectedCompanyId);

      if (_startDate != null && _endDate != null) {
        _projects = allProjects.where((project) {
          final projectStart = DateTime.tryParse(project.basTarih ?? "");
          final projectEnd = DateTime.tryParse(project.bitTarih ?? "");

          if (projectStart == null || projectEnd == null)
            return true; // Tarih yoksa göster

          return projectStart.isBefore(
                _endDate!.add(const Duration(days: 1)),
              ) &&
              projectEnd.isAfter(_startDate!.subtract(const Duration(days: 1)));
        }).toList();
      } else {
        _projects = allProjects;
      }
    } catch (e) {
      debugPrint('Filtreleme hatası: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  bool validateAndGo() {
    bool isValid = true;

    if (_startDate == null) {
      _startDateErrorMessage = "Lütfen başlangıç tarihi seçin";
      isValid = false;
    } else {
      _startDateErrorMessage = null;
    }

    if (_endDate == null) {
      _endDateErrorMessage = "Lütfen bitiş tarihi seçin";
      isValid = false;
    } else {
      _endDateErrorMessage = null;
    }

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
