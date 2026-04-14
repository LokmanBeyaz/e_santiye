import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';

mixin DailyReportPoolMixin {
  List<PersonnelModel> personnelPool = [];
  List<SubcontractorModel> subcontractorPool = [];
  List<EquipmentModel> equipmentPool = [];
  List<WorkModel> workPool = [];

  Future<void> fetchPools() async {
    // Veriler artık ilgili servisler üzerinden canlı olarak çekilmektedir.
  }
}
