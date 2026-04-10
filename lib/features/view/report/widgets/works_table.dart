import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';

class WorksTable extends StatelessWidget {
  final List<WorkModel> items;
  final Function(int)? onDelete;

  const WorksTable({super.key, required this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const ReportEmptyState(message: 'Henüz iş eklenmemiş.');

    return Column(
      children: items.asMap().entries.map((entry) => _buildRow(context, entry.key, entry.value)).toList(),
    );
  }

  Widget _buildRow(BuildContext context, int index, WorkModel item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Text(item.tarih ?? '', style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(item.mahalTanim ?? '', style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(item.aktiviteKodu ?? '', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 5,
            child: Text(item.aktiviteTanimi ?? '', style: Theme.of(context).textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(item.birim ?? '', style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(item.metraj ?? '', style: Theme.of(context).textTheme.bodySmall),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Text(item.girisYapan ?? '', style: Theme.of(context).textTheme.bodySmall),
          ),
          if (onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
              onPressed: () => ReportDeleteDialog.show(context, () => onDelete!(index)),
            ),
        ],
      ),
    );
  }
}
