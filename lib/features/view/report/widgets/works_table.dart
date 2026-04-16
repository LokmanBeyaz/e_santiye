import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class WorksTable extends StatelessWidget {
  final List<WorkModel> manualItems;
  final List<WorkModel> apiItems;
  final Function(int)? onDelete;

  const WorksTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz yapılacak iş eklenmemiş.');
    }

    // Bütün verileri tek bir listede birleştir
    final allItems = [...apiItems, ...manualItems];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        thickness: 1,
        color: context.colors.outlineVariant.withValues(alpha: 0.4),
      ),
      itemBuilder: (context, index) =>
          _buildItemTile(context, index, allItems[index]),
    );
  }

  Widget _buildItemTile(BuildContext context, int index, WorkModel item) {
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
            // 1. Tarih
            Expanded(
              flex: 3,
              child: Text(
                formattedDate,
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 2. Mahal Tanim
            Expanded(
              flex: 3,
              child: Text(
                item.mahalTanim ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 3. Aktivite Kodu
            Expanded(
              flex: 3,
              child: Text(
                item.aktiviteKod ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 4. Aktivite Tanımı
            Expanded(
              flex: 5,
              child: Text(
                item.aktiviteTanim ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 5. Birim
            Expanded(
              flex: 2,
              child: Text(
                item.birim ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 6. Metraj
            Expanded(
              flex: 2,
              child: Text(
                item.metraj?.toString() ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(12),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 7. Giriş Yapan
            Expanded(
              flex: 3,
              child: Text(
                item.girisYapan ?? '--',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: context.dynamicFontSize(11),
                ),
              ),
            ),
            const SizedBox(width: 4),

            // 8. İşlem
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
