import 'package:flutter/material.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class DataSelectionBottomSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final List<String> headers;
  final List<int>? flexValues;
  final List<Widget> Function(T item) rowChildrenBuilder;
  final bool Function(T item, String query) searchMatcher;
  final List<T>? initialSelectedItems;
  final double width;

  const DataSelectionBottomSheet({
    super.key,
    required this.title,
    required this.items,
    required this.headers,
    this.flexValues,
    required this.rowChildrenBuilder,
    required this.searchMatcher,
    this.initialSelectedItems,
    this.width = 700.0,
  });

  static Future<List<T>?> show<T>({
    required BuildContext context,
    required String title,
    required List<T> items,
    required List<String> headers,
    List<int>? flexValues,
    required List<Widget> Function(T item) rowChildrenBuilder,
    required bool Function(T item, String query) searchMatcher,
    List<T>? initialSelectedItems,
    double width = 700.0,
  }) {
    return showModalBottomSheet<List<T>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (context) => DataSelectionBottomSheet<T>(
        title: title,
        items: items,
        headers: headers,
        flexValues: flexValues,
        rowChildrenBuilder: rowChildrenBuilder,
        searchMatcher: searchMatcher,
        initialSelectedItems: initialSelectedItems,
        width: width,
      ),
    );
  }

  @override
  State<DataSelectionBottomSheet<T>> createState() =>
      _DataSelectionBottomSheetState<T>();
}

class _DataSelectionBottomSheetState<T>
    extends State<DataSelectionBottomSheet<T>> {
  final Set<T> _selectedItems = {};
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialSelectedItems != null) {
      _selectedItems.addAll(widget.initialSelectedItems!);
    }
  }

  List<T> get _filteredItems => widget.items
      .where((item) => widget.searchMatcher(item, _searchQuery))
      .toList();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHandle(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildHeader(context),
          ),
          _buildSearchBar(context),
          const Divider(height: 1),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _buildTableArea(context),
            ),
          ),
          _buildBottomActions(context),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Ara...',
          prefixIcon: const Icon(Icons.search_rounded),
          filled: true,
          fillColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildHandle(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                '${widget.items.length} Öğe Listeleniyor',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: Colors.grey),
              ),
            ],
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableArea(BuildContext context) {
    if (_filteredItems.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: ReportEmptyState(message: 'Veri bulunamadı.'),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final responsiveWidth = constraints.maxWidth > widget.width
            ? constraints.maxWidth
            : widget.width;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: SizedBox(
            width: responsiveWidth,
            child: Column(
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(right: 4), // Scrollbar payı
                  child: ReportTableHeader(
                    labels: widget.headers,
                    flexValues: widget.flexValues,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filteredItems.length,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) =>
                        _buildTableRow(context, _filteredItems[index]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTableRow(BuildContext context, T item) {
    final isSelected = _selectedItems.contains(item);
    return InkWell(
      onTap: () => _toggleSelection(item),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
            ),
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 48,
              child: Checkbox(
                value: isSelected,
                onChanged: (_) => _toggleSelection(item),
                activeColor: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 24),
            ...widget.rowChildrenBuilder(item),
          ],
        ),
      ),
    );
  }

  void _toggleSelection(T item) {
    setState(() {
      if (_selectedItems.contains(item)) {
        _selectedItems.remove(item);
      } else {
        _selectedItems.add(item);
      }
    });
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('İPTAL'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _selectedItems.isEmpty
                  ? null
                  : () => Navigator.pop(context, _selectedItems.toList()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('${_selectedItems.length} ÖĞE EKLE'),
            ),
          ),
        ],
      ),
    );
  }
}
