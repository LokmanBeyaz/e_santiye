import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';

class EquipmentTable extends StatelessWidget {
  final List<EquipmentModel> items;
  final Function(int)? onDelete;

  const EquipmentTable({super.key, required this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const ReportEmptyState(message: 'Henüz ekipman eklenmemiş.');

    return Column(
      children: items.asMap().entries.map((entry) => _buildRow(context, entry.key, entry.value)).toList(),
    );
  }

  Widget _buildRow(BuildContext context, int index, EquipmentModel item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.plaka ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.tipi ?? '',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.sureSaat ?? '',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.tarih ?? '',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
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
