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
    if (items.isEmpty)
      return const ReportEmptyState(message: 'Henüz görsel eklenmemiş.');

    return Column(
      children: items.asMap().entries.map((entry) {
        final index = entry.key;
        final image = entry.value;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    image.kategori ?? 'A',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  image.aciklama ?? 'Açıklama yok',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                '${image.gorselUrlleri.length} Görsel',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
              if (onEdit != null)
                IconButton(
                  icon: const Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: Colors.blue,
                  ),
                  onPressed: () => onEdit!(index, image),
                ),
              if (onDelete != null)
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 20,
                    color: Colors.red,
                  ),
                  onPressed: () =>
                      ReportDeleteDialog.show(context, () => onDelete!(index)),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
