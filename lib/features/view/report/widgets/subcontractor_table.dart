import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:flutter/material.dart';
import 'report_shared_widgets.dart';

class SubcontractorTable extends StatelessWidget {
  final List<SubcontractorModel>? items;
  final Function(int index)? onDelete;

  const SubcontractorTable({super.key, this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items == null || items!.isEmpty) {
      return const ReportEmptyState(
        message: 'Henüz taşeron personel eklenmedi.',
      );
    }

    return Column(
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
                item.company ?? '',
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
                item.role ?? '',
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
