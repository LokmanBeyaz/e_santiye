import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EquipmentTable extends StatelessWidget {
  final List<EquipmentModel> manualItems;
  final List<EquipmentModel> apiItems;
  final Function(int)? onDelete;

  const EquipmentTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz ekipman eklenmemiş.');
    }

    final allItems = [...apiItems, ...manualItems];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, thickness: 1),
      itemBuilder: (context, index) =>
          _buildItemTile(context, allItems[index], index: index),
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

    return InkWell(
      onTap: null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Tarih (Flex 2)
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  formattedDate,
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 24),

            // 2. Plaka (Flex 4)
            Expanded(
              flex: 4,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.plaka ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 24),

            // 3. Tip (Flex 3)
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.tipTanim ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 24),

            // 4. Süre (Flex 2)
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.sureSaat?.toString() ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4), // İŞLEM'den önce 4px (Header ile uyumlu)

            // 5. İşlem (Flex 1)
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: context.colors.error.withValues(alpha: 0.4),
                  ),
                  onPressed: () {
                    if (onDelete != null) {
                      onDelete!(index);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
}
