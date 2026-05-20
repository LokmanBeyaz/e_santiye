import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_row_item.dart';

/// [SubcontractorTable] - Taşeron tablosu.
class SubcontractorTable extends StatelessWidget {
  final DailyReportViewModel viewModel;
  final List<SubcontractorModel> manualItems;
  final List<SubcontractorModel> apiItems;

  const SubcontractorTable({
    super.key,
    required this.viewModel,
    required this.manualItems,
    required this.apiItems,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz taşeron eklenmemiş.');
    }

    // Bütün verileri birleştir ve taseronPersonelId bazında mükerrer kayıtları engelle
    final Map<int, SubcontractorModel> uniqueItems = {};

    for (var item in apiItems) {
      if (item.taseronPersonelId != null) {
        uniqueItems[item.taseronPersonelId!] = item;
      }
    }

    for (var item in manualItems) {
      if (item.taseronPersonelId != null) {
        // API listesindeki kayıt her zaman daha güncel ve API bağlantılıdır
        if (!uniqueItems.containsKey(item.taseronPersonelId)) {
          uniqueItems[item.taseronPersonelId!] = item;
        }
      } else {
        uniqueItems[item.hashCode] = item;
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
            SubcontractorRowItem(
              item: allItems[index],
              index: index,
              viewModel: viewModel,
              manualItems: manualItems,
            ),
            const Divider(height: 1, thickness: 1),
          ],
        );
      },
    );
  }
}
