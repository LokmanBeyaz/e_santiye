import 'package:e_santiye/core/extensions/responsive_helper.dart';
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
        padding: EdgeInsets.symmetric(vertical: context.lowValue * 1.5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: context.isMobile ? 36 : 44,
              height: context.isMobile ? 36 : 44,
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.colors.primary.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  (image.kategori?.isNotEmpty ?? false)
                      ? image.kategori!.substring(0, 1).toUpperCase()
                      : 'G',
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colors.primary,
                    fontSize: context.dynamicFontSize(14),
                  ),
                ),
              ),
            ),
            context.horizontalSpaceNormal,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    image.kategori ?? 'Genel Görsel',
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.dynamicFontSize(13),
                      color: context.colors.onSurface,
                    ),
                  ),
                  Text(
                    image.aciklama ?? '-',
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: context.dynamicFontSize(12),
                      color: context.colors.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            context.horizontalSpaceNormal,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(context.radiusS),
              ),
              child: Text(
                '${image.gorselUrlleri.length} Görsel',
                style: context.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colors.onSecondaryContainer,
                  fontSize: context.dynamicFontSize(11),
                ),
              ),
            ),
            context.horizontalSpaceNormal,
            if (onEdit != null)
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.edit_outlined,
                  size: context.isMobile ? 18 : 22,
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
                size: context.isMobile ? 18 : 22,
                color: context.colors.error.withValues(alpha: 0.6),
              ),
              onPressed: onDelete != null ? () => onDelete!(index) : null,
            ),
          ],
        ),
      ),
    );
  }
}
