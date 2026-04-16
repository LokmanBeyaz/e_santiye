import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SubcontractorTable extends StatelessWidget {
  final List<SubcontractorModel> manualItems;
  final List<SubcontractorModel> apiItems;
  final Function(int)? onDelete;

  const SubcontractorTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz taşeron eklenmemiş.');
    }

    // Bütün verileri tek bir listede birleştir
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
    SubcontractorModel item, {
    required int index,
  }) {
    // Tarih formatlama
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
        padding: EdgeInsets.symmetric(vertical: context.lowValue * 1.5),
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
                    fontSize: context.dynamicFontSize(12),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 2. Taşeron Adı (Flex 3)
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.cariTanim ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.dynamicFontSize(13),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 3. Ad Soyad (Flex 3)
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.taseronPersonelAdSoyad ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: context.dynamicFontSize(13),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 4. Görev (Flex 2)
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.gorevTanim ?? '--',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: context.dynamicFontSize(13),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 4),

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
                    size: context.isMobile ? 18 : 22,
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

