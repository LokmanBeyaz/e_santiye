import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/role_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_task_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/services/weather_service.dart';
import 'package:e_santiye/core/services/personnel_service.dart';
import 'package:e_santiye/core/services/machine_service.dart';
import 'package:e_santiye/core/services/subcontractor_service.dart';
import 'package:e_santiye/core/services/work_service.dart';
import 'package:e_santiye/core/services/report_image_service.dart';

/// [DailyReportApiMixin] - Tüm asenkron veri çekme işlemlerinden sorumludur.
mixin DailyReportApiMixin on ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final PersonnelService _personnelService = PersonnelService();
  final MachineService _machineService = MachineService();
  final SubcontractorService _subcontractorService = SubcontractorService();
  final WorkService _workService = WorkService();
  final ReportImageService _imageService = ReportImageService();

  List<WeatherModel> apiWeather = [];
  List<PersonnelModel> apiPersonnel = [];
  List<EquipmentModel> apiEquipment = [];
  List<SubcontractorModel> apiSubcontractors = [];
  List<WorkModel> apiWorks = [];
  List<ReportImageModel> apiImages = [];

  // Data Pools
  List<RoleModel> apiRoles = [];
  List<PersonnelModel> allPersonnelList = [];
  List<SubcontractorCariModel> subcontractorCariList = [];
  List<SubcontractorTaskModel> apiSubcontractorTasks = [];
  List<SubcontractorPersonnelModel> apiSubcontractorPersonnel = [];

  bool isApiLoading = false;

  void _setApiLoading(bool value) {
    isApiLoading = value;
    notifyListeners();
  }

  /// API'den hava durumu verilerini çeker.
  Future<void> fetchWeatherFromApi(
    DateTime start,
    DateTime end, {
    bool notify = true,
  }) async {
    try {
      apiWeather = await _weatherService.getWeather(start, end);
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('WEATHER_API_ERROR: $e');
      apiWeather = [];
    }
  }

  /// API'den personel verilerini çeker.
  Future<void> fetchPersonnelFromApi(
    DateTime start,
    DateTime end, {
    bool notify = true,
  }) async {
    try {
      apiPersonnel = await _personnelService.getPersonnel(start, end);
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('PERSONNEL_API_ERROR: $e');
      apiPersonnel = [];
    }
  }

  /// Tüm görev tiplerini çeker.
  Future<void> fetchRolesFromApi({bool notify = true}) async {
    if (apiRoles.isNotEmpty) return;
    try {
      apiRoles = await _personnelService.getRoles();
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('ROLES_API_ERROR: $e');
      apiRoles = [];
    }
  }

  /// Tüm personelleri (procedure üzerinden) çeker.
  Future<void> fetchAllPersonnelProcedure({bool notify = true}) async {
    if (allPersonnelList.isNotEmpty) return;
    try {
      allPersonnelList = await _personnelService.getPersonnelListProcedure();
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('ALL_PERSONNEL_API_ERROR: $e');
      allPersonnelList = [];
    }
  }

  /// Sisteme yeni personel ekler.
  Future<bool> addPersonnelToSystem(PersonnelModel personnel) async {
    try {
      return await _personnelService.insertOrUpdatePersonnel(personnel);
    } catch (e) {
      debugPrint('ADD_PERSONNEL_API_ERROR: $e');
      return false;
    }
  }

  /// Personeli projeye atar (Aktarır).
  Future<bool> assignPersonnelToProject({
    required int personelId,
    required int projeId,
    required int anaFirmaId,
    required String tarih,
  }) async {
    try {
      return await _personnelService.assignPersonnelToProject(
        personelId: personelId,
        projeId: projeId,
        anaFirmaId: anaFirmaId,
        tarih: tarih,
      );
    } catch (e) {
      debugPrint('ASSIGN_PERSONNEL_API_ERROR: $e');
      return false;
    }
  }

  /// Personeli projeden siler ve listeyi günceller.
  Future<bool> deletePersonnelFromApi(int id, DateTime date) async {
    try {
      final success = await _personnelService.deletePersonnelAssignment(id);
      if (success) {
        await Future.wait([
          fetchPersonnelFromApi(date, date),
          fetchWeatherFromApi(date, date),
        ]);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('DELETE_PERSONNEL_API_ERROR: $e');
      return false;
    }
  }

  /// API'den iş makine verilerini çeker.
  Future<void> fetchEquipmentFromApi(
    DateTime start,
    DateTime end, {
    bool notify = true,
  }) async {
    try {
      apiEquipment = await _machineService.getMachines(start, end);
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('EQUIPMENT_API_ERROR: $e');
      apiEquipment = [];
    }
  }

  /// Yeni iş makine çalışması ekler.
  Future<bool> addEquipmentToApi(EquipmentModel equipment) async {
    try {
      return await _machineService.insertOrUpdateMachine(equipment);
    } catch (e) {
      debugPrint('ADD_EQUIPMENT_API_ERROR: $e');
      return false;
    }
  }

  /// İş makine çalışmasını siler.
  Future<bool> deleteEquipmentFromApi(int id) async {
    try {
      return await _machineService.deleteMachine(id);
    } catch (e) {
      debugPrint('DELETE_EQUIPMENT_API_ERROR: $e');
      return false;
    }
  }

  /// API'den taşeron görevlerini çeker.
  Future<void> fetchSubcontractorTasks() async {
    if (apiSubcontractorTasks.isNotEmpty) return;
    try {
      apiSubcontractorTasks = await _subcontractorService.getTasks();
      notifyListeners();
    } catch (e) {
      debugPrint('FETCH_TASKS_ERROR: $e');
    }
  }

  /// Cari ID'sine göre taşeron personellerini çeker.
  Future<void> fetchPersonnelByCari(int cariId) async {
    _setApiLoading(true);
    try {
      apiSubcontractorPersonnel = await _subcontractorService
          .getPersonnelByCari(cariId);
    } finally {
      _setApiLoading(false);
    }
  }

  /// Yeni taşeron personel ekler.
  Future<bool> addSubcontractorPersonnelToSystem(
    SubcontractorPersonnelModel model,
  ) async {
    try {
      return await _subcontractorService.insertOrUpdatePersonnel(model);
    } catch (e) {
      debugPrint('ADD_SUBCONTRACTOR_PERSONNEL_ERROR: $e');
      return false;
    }
  }

  /// Taşeron personeli sistemden siler.
  Future<bool> deleteSubcontractorPersonnelFromSystem(
    int personnelId,
    int cariId,
  ) async {
    try {
      final success = await _subcontractorService.deletePersonnel(personnelId);
      if (success) {
        await fetchPersonnelByCari(cariId);
      }
      return success;
    } catch (e) {
      debugPrint('DELETE_SUBCONTRACTOR_PERSONNEL_ERROR: $e');
      return false;
    }
  }

  /// Tüm cari kartları (taşeronlar için) çeker.
  Future<void> fetchSubcontractorCaris() async {
    if (subcontractorCariList.isNotEmpty) return;
    _setApiLoading(true);
    try {
      subcontractorCariList = await _subcontractorService
          .getSubcontractorCaris();
    } finally {
      _setApiLoading(false);
    }
  }

  /// API'den taşeron personel verilerini çeker.
  Future<void> fetchSubcontractorsFromApi(
    DateTime start,
    DateTime end, {
    bool notify = true,
  }) async {
    try {
      apiSubcontractors = await _subcontractorService.getSubcontractors(
        start,
        end,
      );
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('SUBCONTRACTOR_API_ERROR: $e');
      apiSubcontractors = [];
    }
  }

  /// Taşeron personeli projeye atar.
  Future<bool> assignSubcontractorPersonnelToProject({
    required int personnelId,
    required int cariId,
    required int projeId,
    required int anaFirmaId,
    required String tarih,
  }) async {
    try {
      return await _subcontractorService.assignPersonnelToProject(
        personnelId: personnelId,
        cariId: cariId,
        projeId: projeId,
        anaFirmaId: anaFirmaId,
        tarih: tarih,
      );
    } catch (e) {
      debugPrint('ASSIGN_SUBCONTRACTOR_PERSONNEL_ERROR: $e');
      return false;
    }
  }

  /// Taşeron personeli projeden (rapordan) siler.
  Future<bool> deleteSubcontractorFromApi(
    int id,
    DateTime start,
    DateTime end,
  ) async {
    try {
      final success = await _subcontractorService.deleteSubcontractorAssignment(
        id,
      );
      if (success) {
        await fetchSubcontractorsFromApi(start, end);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('DELETE_SUBCONTRACTOR_API_ERROR: $e');
      return false;
    }
  }

  /// API'den yapılan işler verilerini çeker.
  Future<void> fetchWorksFromApi(
    DateTime start,
    DateTime end,
    String? guid, {
    bool notify = true,
  }) async {
    if (guid == null) return;
    try {
      apiWorks = await _workService.getWorks(start, end, guid);
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('WORKS_API_ERROR: $e');
      apiWorks = [];
    }
  }

  /// API'den görselleri çeker.
  Future<void> fetchImagesFromApi(
    DateTime start,
    DateTime end,
    String? projeGuid, {
    bool notify = true,
  }) async {
    if (projeGuid == null) return;
    try {
      apiImages = await _imageService.getImages(
        startDate: start,
        endDate: end,
        projeGuid: projeGuid,
      );
      if (notify) notifyListeners();
    } catch (e) {
      debugPrint('FETCH_IMAGES_API_ERROR: $e');
      apiImages = [];
    }
  }

  /// Sunucuya görsel yükler ve listeyi günceller.
  Future<bool> uploadImageToApi({
    required String filePath,
    required String kategori,
    required int projeId,
    required DateTime start,
    required DateTime end,
    required String? projeGuid,
  }) async {
    _setApiLoading(true);
    try {
      final success = await _imageService.uploadImage(
        filePath: filePath,
        kategori: kategori,
        projeId: projeId,
        projeGuid: projeGuid ?? '',
      );
      if (success && projeGuid != null) {
        await fetchImagesFromApi(start, end, projeGuid, notify: true);
      }
      return success;
    } catch (e) {
      debugPrint('UPLOAD_IMAGE_API_ERROR: $e');
      return false;
    } finally {
      _setApiLoading(false);
    }
  }

  /// Sunucudan görsel siler ve listeyi günceller.
  Future<bool> deleteImageFromApi({
    required int fileId,
    required DateTime start,
    required DateTime end,
    required String? projeGuid,
  }) async {
    _setApiLoading(true);
    try {
      final success = await _imageService.deleteImage(fileId);
      if (success && projeGuid != null) {
        await fetchImagesFromApi(start, end, projeGuid, notify: true);
      }
      return success;
    } catch (e) {
      debugPrint('DELETE_IMAGE_API_ERROR: $e');
      return false;
    } finally {
      _setApiLoading(false);
    }
  }
}
