import 'package:e_santiye/core/utils/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/features/view/report/widgets/data_selection_elements.dart';

class DataSelectionBottomSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final List<String> headers;
  final List<String> Function(T) itemMapper;
  final List<T> initialSelectedItems;
  final Function(List<T>) onConfirm;
  final bool isMultiSelect;

  const DataSelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.headers,
    required this.itemMapper,
    required this.onConfirm,
    this.initialSelectedItems = const [],
    this.isMultiSelect = true,
  });

  static Future<void> show<T>({
    required BuildContext context,
    required String title,
    required List<T> items,
    required List<String> headers,
    required List<String> Function(T) itemMapper,
    required Function(List<T>) onConfirm,
    List<T> initialSelectedItems = const [],
    bool isMultiSelect = true,
  }) {
    return UiHelpers.showFadeBottomSheet<void>(
      context: context,
      child: DataSelectionBottomSheet<T>(
        title: title,
        items: items,
        headers: headers,
        itemMapper: itemMapper,
        onConfirm: onConfirm,
        initialSelectedItems: initialSelectedItems,
        isMultiSelect: isMultiSelect,
      ),
    );
  }

  @override
  State<DataSelectionBottomSheet<T>> createState() =>
      _DataSelectionBottomSheetState<T>();
}

class _DataSelectionBottomSheetState<T>
    extends State<DataSelectionBottomSheet<T>> {
  late List<T> _selectedItems;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _selectedItems = List.from(widget.initialSelectedItems);
  }

  List<T> get _filteredItems {
    if (_searchQuery.isEmpty) return widget.items;
    return widget.items.where((item) {
      final values = widget.itemMapper(item);
      return values.any(
        (v) => v.toLowerCase().contains(_searchQuery.toLowerCase()),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        left: 20,
        right: 20,
        top: 12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDragHandle(context),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SelectionTitle(
                  title: widget.title,
                  count: _filteredItems.length,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          SelectionSearchBar(
            onChanged: (v) => setState(() => _searchQuery = v),
          ),
          const Divider(height: 1),
          Flexible(
            child: _filteredItems.isEmpty
                ? _buildEmptyState()
                : _buildListSection(),
          ),
          const SizedBox(height: 24),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildDragHandle(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İPTAL'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _selectedItems.isEmpty
                ? null
                : () {
                    widget.onConfirm(_selectedItems);
                    Navigator.pop(context);
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.radiusM),
              ),
            ),
            child: const Text('KAYDET'),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: ReportEmptyState(
          message: 'Arama kriterlerinize uygun sonuç bulunamadı.',
        ),
      ),
    );
  }

  Widget _buildListSection() {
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
                  labels: [if (widget.isMultiSelect) '', ...widget.headers],
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: _filteredItems.length,
                    itemBuilder: (context, index) =>
                        _buildItemRow(_filteredItems[index]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildItemRow(T item) {
    final values = widget.itemMapper(item);
    final isSelected = _selectedItems.contains(item);

    return InkWell(
      onTap: () => _toggleSelection(item),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor.withOpacity(0.5),
            ),
          ),
          color: isSelected
              ? Theme.of(context).primaryColor.withOpacity(0.05)
              : null,
        ),
        child: Row(
          children: [
            if (widget.isMultiSelect)
              SizedBox(
                width: 48,
                child: Checkbox(
                  value: isSelected,
                  onChanged: (_) => _toggleSelection(item),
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

  void _toggleSelection(T item) {
    setState(() {
      if (widget.isMultiSelect) {
        if (_selectedItems.contains(item)) {
          _selectedItems.remove(item);
        } else {
          _selectedItems.add(item);
        }
      } else {
        _selectedItems = [item];
        widget.onConfirm(_selectedItems);
        Navigator.pop(context);
      }
    });
  }
}
