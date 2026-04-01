import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/daily_report_model.dart';
import 'report_shared_widgets.dart';

class PersonnelTable extends StatelessWidget {
  final List<PersonnelModel>? items;
  final Function(int index)? onDelete;

  const PersonnelTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ReportTableHeader(
          labels: ['AD', 'SOYAD', 'MESLEK', 'GÖREV ALANI', ''],
        ),
        const Divider(height: 1, thickness: 0.5),
        if (items != null && items!.isNotEmpty)
          Column(
            children: items!
                .asMap()
                .entries
                .map(
                  (entry) => _PersonnelRow(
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
          const ReportEmptyState(message: 'Henüz personel eklenmedi.'),
      ],
    );
  }
}

class _PersonnelRow extends StatelessWidget {
  final PersonnelModel item;
  final VoidCallback onDelete;

  const _PersonnelRow({required this.item, required this.onDelete});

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
            child: Text(
              item.name ?? '',
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Text(
              item.surname ?? '',
              style: const TextStyle(fontSize: 12),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _buildJobBadge(context),
          Expanded(
            flex: 2,
            child: Text(
              item.area ?? '',
              style: const TextStyle(fontSize: 11),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _buildDeleteButton(context),
        ],
      ),
    );
  }

  Widget _buildJobBadge(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            ),
          ),
          child: Text(
            item.job ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 9,
                ),
          ),
        ),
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
