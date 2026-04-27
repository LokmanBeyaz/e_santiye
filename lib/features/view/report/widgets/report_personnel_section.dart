import 'package:flutter/material.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_table.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_selection_view.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class ReportPersonnelSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportPersonnelSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'ÇALIŞAN PERSONELLER',
      columnWidths: const [110, 300, 250, 100],
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['Tarih', 'Personel Adı', 'Görev', 'İşlem'],
        columnWidths: [110, 300, 250, 100],
      ),
      content: PersonnelTable(
        manualItems: viewModel.report?.personnel ?? [],
        apiItems: viewModel.apiPersonnel,
        onDelete: (index) {
          viewModel.removePersonnel(index);
        },
      ),
    );
  }

  void _showSelection(BuildContext context) {
    PersonnelSelectionView.show(context, viewModel);
  }
}
