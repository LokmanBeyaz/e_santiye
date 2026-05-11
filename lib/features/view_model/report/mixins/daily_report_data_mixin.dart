import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';

/// [DailyReportDataMixin] - Rapor verilerinin (CRUD) yönetiminden sorumludur.
mixin DailyReportDataMixin on ChangeNotifier {
  DailyReportModel? report;

  // --- Veri Güncelleme Koordinatörü ---
  void updateReport(DailyReportModel newReport) {
    report = newReport;
    notifyListeners();
  }

  // --- Liste Elemanı Silme Yardımcısı ---
  void removeListItem<T>(
    List<T>? Function() getList,
    DailyReportModel Function(List<T>) updateModel,
    int index,
  ) {
    final list = getList();
    if (list != null && index >= 0 && index < list.length) {
      final newList = List<T>.from(list)..removeAt(index);
      updateReport(updateModel(newList));
    }
  }

  // --- Hava Durumu İşlemleri ---
  void addWeather(WeatherModel item) {
    if (report == null) return;
    updateReport(report!.copyWith(weather: List.from(report!.weather)..add(item)));
  }

  void removeWeather(int index) => removeListItem(
    () => report?.weather,
    (list) => report!.copyWith(weather: list),
    index,
  );

  void updateWeather(int index, WeatherModel item) {
    if (report?.weather != null && index >= 0 && index < report!.weather.length) {
      final newList = List<WeatherModel>.from(report!.weather)..[index] = item;
      updateReport(report!.copyWith(weather: newList));
    }
  }

  // --- Personel İşlemleri ---
  void addAllPersonnel(List<PersonnelModel> items) {
    if (report == null) return;
    
    final currentList = List<PersonnelModel>.from(report!.personnel);
    for (var newItem in items) {
      if (!currentList.any((p) => p.personelId == newItem.personelId)) {
        currentList.add(newItem);
      }
    }
    
    updateReport(report!.copyWith(personnel: currentList));
  }

  void removePersonnel(int index) => removeListItem(
    () => report?.personnel,
    (list) => report!.copyWith(personnel: list),
    index,
  );

  // --- Taşeron İşlemleri ---
  void addAllSubcontractors(List<SubcontractorModel> items) {
    if (report == null) return;
    updateReport(report!.copyWith(subcontractors: List.from(items)));
  }

  void addAllSubcontractorPersonnel(List<SubcontractorPersonnelModel> items) {
    if (report == null) return;

    final currentList = List<SubcontractorModel>.from(report!.subcontractors);
    for (var newItem in items) {
      if (!currentList
          .any((p) => p.taseronPersonelId == newItem.taseronPersonelId)) {
        currentList.add(SubcontractorModel(
          taseronPersonelId: newItem.taseronPersonelId,
          cariId: newItem.cariId,
          cariKod: newItem.cariKod,
          cariTanim: newItem.cariTanim,
          taseronPersonelAdSoyad: newItem.taseronPersonelAdSoyad,
          gorevId: newItem.gorevId,
          gorevTanim: newItem.gorevTanim,
          gorevDetay: newItem.gorevDetay,
          tarih: newItem.tarih,
          aktif: newItem.aktif,
        ));
      }
    }

    updateReport(report!.copyWith(subcontractors: currentList));
  }

  void removeSubcontractor(int index) => removeListItem(
        () => report?.subcontractors,
        (list) => report!.copyWith(subcontractors: list),
        index,
      );

  // --- Ekipman İşlemleri ---
  void addAllEquipment(List<EquipmentModel> items) {
    if (report == null) return;
    updateReport(report!.copyWith(equipment: List.from(items)));
  }

  void removeEquipment(int index) => removeListItem(
    () => report?.equipment,
    (list) => report!.copyWith(equipment: list),
    index,
  );

  // --- Yapılan İşler İşlemleri ---
  void addAllWorks(List<WorkModel> items) {
    if (report == null) return;
    updateReport(report!.copyWith(works: List.from(items)));
  }

  void removeWork(int index) => removeListItem(
    () => report?.works,
    (list) => report!.copyWith(works: list),
    index,
  );

  // --- Görsel İşlemleri ---
  void addImage(ReportImageModel item) {
    if (report == null) return;
    updateReport(report!.copyWith(images: List.from(report!.images)..add(item)));
  }

  void removeImage(int index) => removeListItem(
    () => report?.images,
    (list) => report!.copyWith(images: list),
    index,
  );

  void updateImage(int index, ReportImageModel item) {
    if (report?.images != null && index >= 0 && index < report!.images.length) {
      final newList = List<ReportImageModel>.from(report!.images)..[index] = item;
      updateReport(report!.copyWith(images: newList));
    }
  }
}
