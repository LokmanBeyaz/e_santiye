import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_section_card.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_table.dart';
import 'package:e_santiye/features/view/report/widgets/personnel_selection_view.dart';
import 'package:e_santiye/core/widgets/master_confirm_dialog.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

class ReportPersonnelSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportPersonnelSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ReportSectionCard(
      title: 'ÇALIŞAN PERSONELLER',
      isLoading: viewModel.isLoading,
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
        onDeleteApi: (item) async {
          if (item.personelBaglantiId != null) {
            MasterConfirmDialog.show(
              context,
              title: 'Personeli Sil',
              message:
                  '${item.personelAd} isimli personeli bu rapordan silmek istediğinize emin misiniz?',
              onConfirm: () async {
                final date = item.tarih != null
                    ? DateTime.parse(item.tarih!)
                    : DateTime.now();
                final success = await viewModel.deletePersonnelFromApi(
                  item.personelBaglantiId!,
                  date,
                );
                if (success && context.mounted) {
                  // Yerel listeden de personelId bazında temizle
                  final personnelList = viewModel.report?.personnel ?? [];
                  final int localIndex = personnelList.indexWhere(
                    (element) => element.personelId == item.personelId,
                  );
                  if (localIndex != -1) {
                    viewModel.removePersonnel(localIndex);
                  }
                  MasterToast.show(
                    context,
                    message: 'Personel Başarıyla Silindi',
                  );
                }
              },
            );
          }
        },
      ),
    );
  }

  void _showSelection(BuildContext context) {
    PersonnelSelectionView.show(context, viewModel);
  }
}
