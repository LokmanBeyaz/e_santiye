import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/machine/equipment_row_item.dart';
import 'package:flutter/material.dart';

/// [EquipmentTable] - Ekipman (İş Makinesi) tablosu.
class EquipmentTable extends StatelessWidget {
  final DailyReportViewModel viewModel;
  final List<EquipmentModel> manualItems;
  final List<EquipmentModel> apiItems;

  const EquipmentTable({
    super.key,
    required this.viewModel,
    required this.manualItems,
    required this.apiItems,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz ekipman eklenmemiş.');
    }

    // Bütün verileri birleştir ve plaka bazında mükerrer kayıtları engelle
    final Map<String, EquipmentModel> uniqueItems = {};

    for (var item in apiItems) {
      if (item.plaka != null) {
        uniqueItems[item.plaka!] = item;
      }
    }

    for (var item in manualItems) {
      if (item.plaka != null) {
        // API listesindeki kayıt her zaman daha güncel ve API bağlantılıdır
        if (!uniqueItems.containsKey(item.plaka)) {
          uniqueItems[item.plaka!] = item;
        }
      } else {
        uniqueItems[item.hashCode.toString()] = item;
      }
    }

    final allItems = uniqueItems.values.toList();

    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            EquipmentRowItem(
              item: allItems[index],
              index: index,
              viewModel: viewModel,
            ),
            const Divider(height: 1, thickness: 1),
          ],
        );
      },
    );
  }
}
