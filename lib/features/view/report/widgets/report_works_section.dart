import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/works_table.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_bottom_sheet.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class ReportWorksSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportWorksSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'YAPILAN İŞLER',
      columnWidths: const [110, 140, 140, 320, 80, 80, 130, 100],
      onAddPressed: () => _showSelection(context),
      tableHeader: const ReportTableHeader(
        labels: [
          'TARİH',
          'MAHAL',
          'AKTİVİTE KOD',
          'AKTİVİTE TANIM',
          'BİRİM',
          'METRAJ',
          'PERSONEL',
          'İŞLEM',
        ],
        columnWidths: [110, 140, 140, 320, 80, 80, 130, 100],
      ),

      content: WorksTable(
        manualItems: viewModel.report?.works ?? [],
        apiItems: viewModel.apiWorks,
        onDelete: (index) {
          // viewModel.removeWork(index); // Şimdilik işlevi yorum satırına alındı
        },
      ),
    );
  }

  void _showSelection(BuildContext context) {
    DataSelectionBottomSheet.show<WorkModel>(
      context: context,
      title: 'İş Seçimi',
      items: viewModel.apiWorks,
      initialSelectedItems: viewModel.report?.works ?? [],

      headers: const [
        'TARİH',
        'MAHAL TANIM',
        'AKTİVİTE KODU',
        'AKTİVİTE TANIMI',
        'BİRİM',
        'METRAJ',
      ],
      itemMapper: (item) => [
        item.tarih ?? '',
        item.mahalTanim ?? '',
        item.aktiviteKod ?? '',
        item.aktiviteTanim ?? '',
        item.birim ?? '',
        item.metraj?.toString() ?? '',
      ],
      onConfirm: (selected) => viewModel.addAllWorks(selected),
    );
  }
}
