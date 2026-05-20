import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/equipment_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view/report/widgets/machine/machine_operation_dialog.dart';

class ReportEquipmentSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportEquipmentSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'İŞ MAKİNESİ ÇALIŞMASI',
      isLoading: viewModel.isLoading,
      columnWidths: const [110, 250, 250, 150, 100],
      onAddPressed: () => MachineOperationDialog.show(context, viewModel),
      tableHeader: const ReportTableHeader(
        labels: ['TARİH', 'PLAKA', 'TİPİ', 'SÜRE/SAAT', 'İŞLEM'],
        columnWidths: [110, 250, 250, 150, 100],
      ),
      content: EquipmentTable(
        viewModel: viewModel,
        manualItems: viewModel.report?.equipment ?? [],
        apiItems: viewModel.apiEquipment,
      ),
    );
  }
}

