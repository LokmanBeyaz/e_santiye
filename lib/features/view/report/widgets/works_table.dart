import 'package:e_santiye/features/view/report/widgets/works/work_row_item.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class WorksTable extends StatelessWidget {
  final List<WorkModel> manualItems;
  final List<WorkModel> apiItems;
  final Function(int)? onDelete;

  const WorksTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz yapılacak iş eklenmemiş.');
    }

    final allItems = [...apiItems, ...manualItems];

    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            WorkRowItem(
              item: allItems[index],
              index: index,
              onDelete: onDelete,
            ),
            Divider(
              height: 1,
              thickness: 1,
              color: context.colors.outlineVariant.withValues(alpha: 0.4),
            ),
          ],
        );
      },
    );
  }
}
