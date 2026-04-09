import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/weather_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class WeatherSection extends StatelessWidget {
  final List<WeatherModel> items;
  final Function(int) onDelete;
  final Function(int, WeatherModel) onEdit;

  const WeatherSection({
    super.key,
    required this.items,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const ReportEmptyState(message: 'Hava durumu verisi girilmedi.');
    }

    return Column(
      children: [
        const ReportTableHeader(
          labels: ['Tarih', 'Hava Durumu', 'Derece', 'Açıklama', ''],
          flexValues: [2, 2, 2, 3, 0],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) => _WeatherItemTile(
            item: items[index],
            onDelete: () => onDelete(index),
            onEdit: () => onEdit(index, items[index]),
          ),
        ),
      ],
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
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                _formatDate(item.tarih),
                style: context.textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Text(
                item.durum ?? '--',
                style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Text(
                item.sicaklik ?? '--',
                style: context.textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: Text(
                item.aciklama ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.onSurface.withOpacity(0.6),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: context.colors.error, size: 20),
              onPressed: () => ReportDeleteDialog.show(context, onDelete),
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
      return isoDate;
    }
  }
}
