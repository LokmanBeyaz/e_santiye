import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class ReportPersonnelSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportPersonnelSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'Çalışan Personeller',
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: ['AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI', ''],
        flexValues: [1, 1, 2, 1],
      ),
      content: PersonnelTable(
        items: viewModel.report?.personnel ?? [],
        onDelete: viewModel.removePersonnel,
      ),
    );
  }

  void _showSelection(BuildContext context) {
    DataSelectionBottomSheet.show<PersonnelModel>(
      context: context,
      title: 'Personel Seçimi',
      items: viewModel.personnelPool,
      initialSelectedItems: viewModel.report?.personnel ?? [],
      headers: const ['AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI'],
      itemMapper: (item) => [
        item.ad ?? '',
        item.soyad ?? '',
        item.meslek ?? '',
        item.gorevAlani ?? '',
      ],
      onConfirm: (selected) => viewModel.addAllPersonnel(selected),
    );
  }
}
