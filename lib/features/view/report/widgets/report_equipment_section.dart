import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/equipment_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class ReportEquipmentSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportEquipmentSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'İş Makinesi Çalışması',
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['PLAKA', 'TİPİ', 'SÜRE/SAAT', 'TARİH', ''],
        flexValues: [2, 2, 1, 1],
      ),
      content: EquipmentTable(
        items: viewModel.report?.equipment ?? [],
        onDelete: viewModel.removeEquipment,
      ),
    );
  }

  void _showSelection(BuildContext context) {
    DataSelectionBottomSheet.show<EquipmentModel>(
      context: context,
      title: 'Ekipman Seçimi',
      items: viewModel.equipmentPool,
      initialSelectedItems: viewModel.report?.equipment ?? [],
      headers: const ['PLAKA', 'TİPİ', 'SÜRE/SAAT', 'TARİH'],
      itemMapper: (item) => [
        item.plaka ?? '',
        item.tipi ?? '',
        item.sureSaat ?? '',
        item.tarih ?? '',
      ],
      onConfirm: (selected) => viewModel.addAllEquipment(selected),
    );
  }
}
