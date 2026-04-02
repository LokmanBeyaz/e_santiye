import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:flutter/material.dart';
import 'report_shared_widgets.dart';

class WorksTable extends StatelessWidget {
  final List<WorkModel>? items;
  final Function(int index)? onDelete;

  const WorksTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items == null || items!.isEmpty) {
      return const ReportEmptyState(message: 'Henüz yapılan iş eklenmedi.');
    }

    return Column(
      children: items!
          .asMap()
          .entries
          .map(
            (entry) => _WorkRow(
              item: entry.value,
              onDelete: () => ReportDeleteDialog.show(
                context,
                () => onDelete?.call(entry.key),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _WorkRow extends StatelessWidget {
  final WorkModel item;
  final VoidCallback onDelete;

  const _WorkRow({required this.item, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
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
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.date ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.location ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.code ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 5,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.description ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.unit ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.quantity ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.user ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 4.0),
          _buildDeleteButton(context),
        ],
      ),
    );
  }

  Widget _buildDeleteButton(BuildContext context) {
    return SizedBox(
      width: 32,
      child: Align(
        alignment: Alignment.centerLeft,
        child: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: Icon(
            Icons.delete_outline_rounded,
            size: 18,
            color: Theme.of(context).colorScheme.error.withOpacity(0.5),
          ),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
