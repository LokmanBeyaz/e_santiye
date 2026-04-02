import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:flutter/material.dart';
import 'report_shared_widgets.dart';

class EquipmentTable extends StatelessWidget {
  final List<EquipmentModel>? items;
  final Function(int index)? onDelete;

  const EquipmentTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items == null || items!.isEmpty) {
      return const ReportEmptyState(message: 'Henüz ekipman eklenmedi.');
    }

    return Column(
      children: items!
          .asMap()
          .entries
          .map(
            (entry) => _EquipmentRow(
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

class _EquipmentRow extends StatelessWidget {
  final EquipmentModel item;
  final VoidCallback onDelete;

  const _EquipmentRow({required this.item, required this.onDelete});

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
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.plate ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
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
                item.type ?? '',
                style: const TextStyle(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.duration ?? '',
                style: const TextStyle(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.date ?? '',
                style: const TextStyle(fontSize: 12),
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
