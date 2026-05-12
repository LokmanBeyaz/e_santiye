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
import 'package:e_santiye/core/services/weather_service.dart';
import 'package:e_santiye/core/services/personnel_service.dart';
import 'package:e_santiye/core/services/machine_service.dart';
import 'package:e_santiye/core/services/subcontractor_service.dart';
import 'package:e_santiye/core/services/work_service.dart';

/// [DailyReportApiMixin] - Tüm asenkron veri çekme işlemlerinden sorumludur.
mixin DailyReportApiMixin on ChangeNotifier {
  final WeatherService _weatherService = WeatherService();
  final PersonnelService _personnelService = PersonnelService();
  final MachineService _machineService = MachineService();
  final SubcontractorService _subcontractorService = SubcontractorService();
  final WorkService _workService = WorkService();

  List<WeatherModel> apiWeather = [];
  List<PersonnelModel> apiPersonnel = [];
  List<EquipmentModel> apiEquipment = [];
  List<SubcontractorModel> apiSubcontractors = [];
  List<WorkModel> apiWorks = [];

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
  Future<void> fetchWeatherFromApi(DateTime start, DateTime end) async {
    try {
      apiWeather = await _weatherService.getWeather(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('WEATHER_API_ERROR: $e');
      apiWeather = [];
    }
  }

  /// API'den personel verilerini çeker.
  Future<void> fetchPersonnelFromApi(DateTime start, DateTime end) async {
    try {
      apiPersonnel = await _personnelService.getPersonnel(start, end);
      notifyListeners();
    } catch (e) {
      debugPrint('PERSONNEL_API_ERROR: $e');
      apiPersonnel = [];
    }
  }

  /// Tüm görev tiplerini çeker.
  Future<void> fetchRolesFromApi() async {
    try {
      apiRoles = await _personnelService.getRoles();
      notifyListeners();
    } catch (e) {
      debugPrint('ROLES_API_ERROR: $e');
      apiRoles = [];
    }
  }

  /// Tüm personelleri (procedure üzerinden) çeker.
  Future<void> fetchAllPersonnelProcedure() async {
    try {
      allPersonnelList = await _personnelService.getPersonnelListProcedure();
      notifyListeners();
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
  Future<void> fetchEquipmentFromApi(DateTime start, DateTime end) async {
    try {
      apiEquipment = await _machineService.getMachines(start, end);
      notifyListeners();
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
    _setApiLoading(true);
    try {
      subcontractorCariList = await _subcontractorService
          .getSubcontractorCaris();
    } finally {
      _setApiLoading(false);
    }
  }

  /// API'den taşeron personel verilerini çeker.
  Future<void> fetchSubcontractorsFromApi(DateTime start, DateTime end) async {
    try {
      apiSubcontractors = await _subcontractorService.getSubcontractors(
        start,
        end,
      );
      notifyListeners();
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
  Future<bool> deleteSubcontractorFromApi(int id, DateTime date) async {
    try {
      final success = await _subcontractorService.deleteSubcontractorAssignment(
        id,
      );
      if (success) {
        await fetchSubcontractorsFromApi(date, date);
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
    String? guid,
  ) async {
    if (guid == null) return;
    try {
      apiWorks = await _workService.getWorks(start, end, guid);
      notifyListeners();
    } catch (e) {
      debugPrint('WORKS_API_ERROR: $e');
      apiWorks = [];
    }
  }
}
