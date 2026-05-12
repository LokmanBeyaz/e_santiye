import 'package:flutter/material.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class SelectionListView<T> extends StatelessWidget {
  final List<T> items;
  final List<String> headers;
  final List<String> Function(T) itemMapper;
  final List<T> selectedItems;
  final Function(T) onToggle;
  final bool isMultiSelect;

  const SelectionListView({
    super.key,
    required this.items,
    required this.headers,
    required this.itemMapper,
    required this.selectedItems,
    required this.onToggle,
    required this.isMultiSelect,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: SizedBox(
            width: constraints.maxWidth > 500 ? constraints.maxWidth : 500,
            child: Column(
              children: [
                const SizedBox(height: 8),
                ReportTableHeader(
                  labels: [if (isMultiSelect) '', ...headers],
                ),
                const SizedBox(height: 4),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  itemBuilder: (context, index) => _buildItemRow(context, items[index]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildItemRow(BuildContext context, T item) {
    final values = itemMapper(item);
    final isSelected = selectedItems.contains(item);

    return InkWell(
      onTap: () => onToggle(item),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
            ),
          ),
          color: isSelected ? Theme.of(context).primaryColor.withValues(alpha: 0.05) : null,
        ),
        child: Row(
          children: [
            if (isMultiSelect)
              SizedBox(
                width: 48,
                child: Checkbox(
                  value: isSelected,
                  onChanged: (_) => onToggle(item),
                  activeColor: Theme.of(context).primaryColor,
                ),
              ),
            ...values.map(
              (v) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(v, style: const TextStyle(fontSize: 13)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
