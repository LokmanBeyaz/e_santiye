import 'package:e_santiye/core/models/report/report_image_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';

class ReportImageTable extends StatelessWidget {
  final List<ReportImageModel> items;
  final Function(int)? onDelete;
  final Function(int, ReportImageModel)? onEdit;

  const ReportImageTable({
    super.key,
    required this.items,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const ReportEmptyState(message: 'Henüz görsel eklenmemiş.');
    }

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          _buildRow(context, i, items[i]),
          if (i != items.length - 1)
            Divider(
              height: 1,
              thickness: 1,
              color: context.colors.outlineVariant.withValues(alpha: 0.4),
            ),
        ],
      ],
    );
  }

  Widget _buildRow(BuildContext context, int index, ReportImageModel image) {
    return InkWell(
      onTap: onEdit != null ? () => onEdit!(index, image) : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  image.kategori ?? 'A',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colors.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Text(
                image.aciklama ?? 'Açıklama yok',
                style: context.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 24),
            Text(
              '${image.gorselUrlleri.length} Görsel',
              style: context.textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
                color: context.colors.onSurface.withValues(alpha: 0.5),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 24),
            if (onEdit != null)
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.edit_outlined,
                  size: 20,
                  color: context.colors.primary,
                ),
                onPressed: () => onEdit!(index, image),
              ),
            const SizedBox(width: 4),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                Icons.delete_outline,
                size: 20,
                color: context.colors.error.withValues(alpha: 0.4),
              ),
              onPressed: null, // Şimdilik pasif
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
