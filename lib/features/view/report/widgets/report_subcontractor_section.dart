import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_cari_selection_view.dart';

class ReportSubcontractorSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportSubcontractorSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'TAŞERON PERSONELLER',
      columnWidths: const [110, 280, 220, 220, 100],
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['TARİH', 'TAŞERON', 'AD SOYAD', 'GÖREV', 'İŞLEM'],
        columnWidths: [110, 280, 220, 220, 100], // Toplam ~930 base width
      ),
      content: SubcontractorTable(
        manualItems: viewModel.report?.subcontractors ?? [],
        apiItems: viewModel.apiSubcontractors,
        onDelete: (index) {
          viewModel.removeSubcontractor(index);
        },
      ),
    );
  }

  void _showSelection(BuildContext context) {
    SubcontractorCariSelectionView.show(context, viewModel);
  }
}
