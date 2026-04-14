import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class ReportSubcontractorSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportSubcontractorSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'Taşeron Personeller',
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['TARİH', 'TAŞERON ADI', 'AD SOYAD', 'GÖREV', ''],
        flexValues: [2, 3, 3, 2, 1], // Toplam 11 flex
      ),
      content: SubcontractorTable(
        manualItems: viewModel.report?.subcontractors ?? [],
        apiItems: viewModel.apiSubcontractors,
        onDelete: viewModel.removeSubcontractor,
      ),
    );
  }

  void _showSelection(BuildContext context) {
    DataSelectionBottomSheet.show<SubcontractorModel>(
      context: context,
      title: 'Taşeron Seçimi',
      items: viewModel.subcontractorPool,
      initialSelectedItems: viewModel.report?.subcontractors ?? [],
      headers: const ['TAŞERON ADI', 'AD SOYAD', 'GÖREV'],
      itemMapper: (item) => [
        item.cariTanim ?? '',
        item.taseronPersonelAdSoyad ?? '',
        item.gorevTanim ?? '',
      ],
      onConfirm: (selected) => viewModel.addAllSubcontractors(selected),
    );
  }
}
