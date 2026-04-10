import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';

/// [DailyReportPoolMixin] - Raporlama ekranında kullanılan veri havuzlarını (Personel, Taşeron vb.) yönetir.
/// ViewModel'in satır sayısını azaltmak ve SOLID prensiplerine uymak için ayrıştırılmıştır.
mixin DailyReportPoolMixin {
  List<PersonnelModel> personnelPool = [];
  List<SubcontractorModel> subcontractorPool = [];
  List<EquipmentModel> equipmentPool = [];
  List<WorkModel> workPool = [];

  /// Mock veya API üzerinden seçim havuzlarını yükler.
  Future<void> fetchPools(int personnelCount) async {
    try {
      final poolString = await rootBundle.loadString('assets/mock/report_pool.json');
      final poolData = json.decode(poolString);

      personnelPool = (poolData['personnelPool'] as List).map((e) {
        return PersonnelModel(
          personelId: (personnelCount + 1),
          personelAd: '${e['name']} ${e['surname']}',
          gorevTanim: e['job'],
          gorevDetay: e['area'],
          aktif: 1,
        );
      }).toList();

      subcontractorPool = (poolData['subcontractorPool'] as List)
          .map((e) => SubcontractorModel.fromJson(e))
          .toList();

      equipmentPool = (poolData['equipmentPool'] as List)
          .map((e) => EquipmentModel.fromJson(e))
          .toList();

      workPool = (poolData['workPool'] as List)
          .map((e) => WorkModel.fromJson(e))
          .toList();
    } catch (e) {
      debugPrint('DailyReportPoolMixin Error: $e');
    }
  }
}
