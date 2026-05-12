import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/machine/machine_operation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EquipmentTable extends StatelessWidget {
  final DailyReportViewModel viewModel;
  final List<EquipmentModel> manualItems;
  final List<EquipmentModel> apiItems;

  const EquipmentTable({
    super.key,
    required this.viewModel,
    required this.manualItems,
    required this.apiItems,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz ekipman eklenmemiş.');
    }

    final allItems = [...apiItems, ...manualItems];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            _buildItemTile(context, allItems[index], index: index),
            const Divider(height: 1, thickness: 1),
          ],
        );
      },
    );
  }

  Widget _buildItemTile(
    BuildContext context,
    EquipmentModel item, {
    required int index,
  }) {
    String formattedDate = '--';
    if (item.tarih != null) {
      try {
        final date = DateTime.parse(item.tarih!);
        formattedDate = DateFormat('dd.MM.yyyy').format(date);
      } catch (e) {
        formattedDate = item.tarih!.split('T')[0];
      }
    }

    return Container(
      padding: EdgeInsets.only(
        left: context.lowValue,
        top: context.lowValue * 0.4,
        bottom: context.lowValue * 0.4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 1. Tarih
          SizedBox(
            width: ReportTableHeader.getResponsiveWidth(context, 110),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                formattedDate,
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.dynamicFontSize(13),
                ),
              ),
            ),
          ),
          _buildGap(context),

          // 2. Plaka
          SizedBox(
            width: ReportTableHeader.getResponsiveWidth(context, 250),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.plaka ?? '-',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: context.dynamicFontSize(13),
                ),
              ),
            ),
          ),
          _buildGap(context),

          // 3. Tip
          SizedBox(
            width: ReportTableHeader.getResponsiveWidth(context, 250),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.tipTanim ?? '-',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.dynamicFontSize(13),
                ),
              ),
            ),
          ),
          _buildGap(context),

          // 4. Süre
          SizedBox(
            width: ReportTableHeader.getResponsiveWidth(context, 150),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                (item.sureSaat ?? 0) % 1 == 0
                    ? (item.sureSaat ?? 0).toInt().toString()
                    : (item.sureSaat ?? 0).toString(),
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: context.dynamicFontSize(13),
                ),
              ),
            ),
          ),
          SizedBox(width: ReportTableHeader.getColumnGapWidth(context, true)),

          // 5. İşlem
          SizedBox(
            width: ReportTableHeader.getResponsiveWidth(context, 100),
            child: Align(
              alignment: Alignment.centerRight,
              child: PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                icon: Icon(
                  Icons.more_vert,
                  size: context.isMobile ? 20 : 24,
                  color: context.colors.onSurface.withValues(alpha: 0.6),
                ),
                onSelected: (value) async {
                  if (value == 'edit') {
                    MachineOperationDialog.show(
                      context,
                      viewModel,
                      equipment: item,
                    );
                  } else if (value == 'delete') {
                    _showDeleteConfirmation(context, item);
                  }
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem<String>(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit_outlined,
                          size: 18,
                          color: context.colors.primary,
                        ),
                        const SizedBox(width: 8),
                        const Text('Düzenle'),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 18,
                          color: context.colors.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Sil',
                          style: TextStyle(color: context.colors.error),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8.0),
        ],
      ),
    );
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    EquipmentModel item,
  ) async {
    if (item.isMakineCalismaId == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.delete_sweep_rounded,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'İşlemi Onayla',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Bu iş makinesi çalışması silinecektir. Bu işlem geri alınamaz. Emin misiniz?',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Vazgeç',
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            minimumSize: const Size(0, 48),
                          ).copyWith(
                            minimumSize: WidgetStateProperty.all(
                              const Size(0, 48),
                            ),
                          ),
                      child: const Text(
                        'Sil',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (confirm == true) {
      final success = await viewModel.deleteEquipmentFromApi(
        item.isMakineCalismaId!,
      );
      if (success) {
        viewModel.fetchEquipmentFromApi(viewModel.startDate, viewModel.endDate);
      }
    }
  }

  Widget _buildGap(BuildContext context) {
    return SizedBox(width: ReportTableHeader.getColumnGapWidth(context, false));
  }
}
