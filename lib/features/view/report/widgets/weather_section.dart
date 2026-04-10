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

    return Column(
      children: [
        // API Verileri (Salt Okunur)
        if (apiItems.isNotEmpty)
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: apiItems.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) =>
                _WeatherItemTile(item: apiItems[index], isApi: true),
          ),
        if (apiItems.isNotEmpty && manualItems.isNotEmpty)
          const Divider(thickness: 2),
        // Manuel Veriler
        if (manualItems.isNotEmpty)
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: manualItems.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) => _WeatherItemTile(
              item: manualItems[index],
              onDelete: () => onDelete(index),
              onEdit: () => onEdit(index, manualItems[index]),
              isApi: false,
            ),
          ),
      ],
    );
  }
}

class _WeatherItemTile extends StatelessWidget {
  final WeatherModel item;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final bool isApi;

  const _WeatherItemTile({
    required this.item,
    this.onDelete,
    this.onEdit,
    required this.isApi,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isApi ? null : onEdit,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        // Arka plan rengi kaldırıldı
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                _formatDate(item.tarih),
                style: context.textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 6, // 4 -> 6 yapıldı
              child: Row(
                children: [
                  if (isApi)
                    Padding(
                      padding: const EdgeInsets.only(right: 4.0),
                      child: Icon(
                        Icons.cloud_sync_rounded,
                        size: 14,
                        color: context.colors.primary,
                      ),
                    ),
                  Expanded(
                    child: Text(
                      item.havaDurumTanim ?? '--',
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 2,
              child: Text(
                '${item.derece?.toString() ?? '--'}°C',
                style: context.textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              flex: 4,
              child: Text(
                item.aciklama ?? '',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.onSurface.withOpacity(0.6),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (!isApi)
              IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  color: context.colors.error,
                  size: 20,
                ),
                onPressed: () => ReportDeleteDialog.show(context, onDelete!),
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
