import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';

class PersonnelTable extends StatelessWidget {
  final List<PersonnelModel> items;
  final Function(int)? onDelete;

  const PersonnelTable({super.key, required this.items, this.onDelete});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const ReportEmptyState(message: 'Henüz personel eklenmemiş.');

    return Column(
      children: items.asMap().entries.map((entry) => _buildRow(context, entry.key, entry.value)).toList(),
    );
  }

  Widget _buildRow(BuildContext context, int index, PersonnelModel item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.ad ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.soyad ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.meslek ?? '',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                item.gorevAlani ?? '',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
