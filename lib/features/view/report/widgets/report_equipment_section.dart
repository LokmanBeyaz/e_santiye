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
      title: 'İŞ MAKİNESİ ÇALIŞMASI',
      columnWidths: const [110, 250, 250, 150, 100],
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['TARİH', 'PLAKA', 'TİPİ', 'SÜRE/SAAT', 'İŞLEM'],
        columnWidths: [110, 250, 250, 150, 100],
      ),
      content: EquipmentTable(
        manualItems: viewModel.report?.equipment ?? [],
        apiItems: viewModel.apiEquipment,
        onDelete: (index) {
          // viewModel.removeEquipment(index); // Şimdilik işlevi yorum satırına alındı
        },
      ),
    );
  }

  void _showSelection(BuildContext context) {
    // API'den gelen ekipmanları kullan
    final allEquipment = viewModel.apiEquipment;

    DataSelectionBottomSheet.show<EquipmentModel>(
      context: context,
      title: 'Ekipman Seçimi',
      items: allEquipment,
      initialSelectedItems: viewModel.report?.equipment ?? [],
      headers: const ['PLAKA', 'TİPİ', 'SÜRE/SAAT', 'TARİH'],

      itemMapper: (item) => [
        item.plaka ?? '',
        item.tipTanim ?? '',
        item.sureSaat?.toString() ?? '',
        item.tarih ?? '',
      ],
      onConfirm: (selected) => viewModel.addAllEquipment(selected),
    );
  }
}
