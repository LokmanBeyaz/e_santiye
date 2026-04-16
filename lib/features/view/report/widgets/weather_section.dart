import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class WeatherSection extends StatelessWidget {
  final List<WeatherModel> manualItems;
  final List<WeatherModel> apiItems;
  final Function(int) onDelete;
  final Function(int, WeatherModel) onEdit;

  const WeatherSection({
    super.key,
    required this.manualItems,
    required this.apiItems,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Hava durumu verisi bulunamadı.');
    }

    final allItems = [...apiItems, ...manualItems];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = allItems[index];
        return _WeatherItemTile(
          item: item,
          onDelete: () => onDelete(index),
          onEdit: () => onEdit(index, item),
        );
      },
    );
  }
}

class _WeatherItemTile extends StatelessWidget {
  final WeatherModel item;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const _WeatherItemTile({
    required this.item,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onEdit,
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
                  _formatDate(item.tarih),
                  style: context.textTheme.bodySmall?.copyWith(
                    fontSize: context.dynamicFontSize(12),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 2. Hava Durumu (Flex 6)
            Expanded(
              flex: 6,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.havaDurumTanim ?? '--',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: context.dynamicFontSize(13),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 3. Derece (Flex 2)
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${item.derece?.toString() ?? '--'}°C',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontSize: context.dynamicFontSize(12),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,

            // 4. Açıklama (Flex 4)
            Expanded(
              flex: 4,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.aciklama ?? '',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colors.onSurface.withValues(alpha: 0.6),
                    fontSize: context.dynamicFontSize(12),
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
                    color: context.colors.error.withValues(alpha: 0.5),
                    size: context.isMobile ? 18 : 22,
                  ),
                  onPressed: () => ReportDeleteDialog.show(context, onDelete),
                ),
              ),
            ),
          ],
        ),
      ),
    );

  }

  String _formatDate(String? isoDate) {
    if (isoDate == null) return '--';
    try {
      final date = DateTime.parse(isoDate);
      return DateFormat('dd.MM.yyyy').format(date);
    } catch (e) {
      return isoDate.split('T').first;
    }
  }
}
