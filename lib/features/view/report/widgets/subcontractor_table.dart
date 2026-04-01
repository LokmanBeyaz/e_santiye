import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'report_shared_widgets.dart';

class SubcontractorTable extends StatelessWidget {
  final List<SubcontractorModel>? items;
  final Function(int index)? onDelete;

  const SubcontractorTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ReportTableHeader(
          labels: ['FİRMA', 'İSİM', 'GÖREV', ''],
        ),
        const Divider(height: 1, thickness: 0.5),
        if (items != null && items!.isNotEmpty)
          Column(
            children: items!
                .asMap()
                .entries
                .map(
                  (entry) => _SubcontractorRow(
                    item: entry.value,
                    onDelete: () => ReportDeleteDialog.show(
                      context,
                      () => onDelete?.call(entry.key),
                    ),
                  ),
                )
                .toList(),
          )
        else
          const ReportEmptyState(message: 'Henüz taşeron personel eklenmedi.'),
      ],
    );
  }
}

class _SubcontractorRow extends StatelessWidget {
  final SubcontractorModel item;
  final VoidCallback onDelete;

  const _SubcontractorRow({required this.item, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              item.company ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              item.name ?? '',
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              item.role ?? '',
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _buildDeleteButton(context),
        ],
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.delete_outline_rounded,
        size: 18,
        color: Theme.of(context).colorScheme.error.withOpacity(0.5),
      ),
      onPressed: onDelete,
    );
  }
}
