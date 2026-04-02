import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:flutter/material.dart';
import 'report_shared_widgets.dart';

class PersonnelTable extends StatelessWidget {
  final List<PersonnelModel>? items;
  final Function(int index)? onDelete;

  const PersonnelTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items == null || items!.isEmpty) {
      return const ReportEmptyState(message: 'Henüz personel eklenmedi.');
    }

    return Column(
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
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.name ?? '',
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
                item.surname ?? '',
                style: const TextStyle(fontSize: 12),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 24),
          _buildJobBadge(context),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.area ?? '',
                style: const TextStyle(fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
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
        child: Text(
          item.job ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12),
        ),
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
