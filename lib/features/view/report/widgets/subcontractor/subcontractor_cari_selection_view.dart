import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_cari_data_table.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_personnel_dialog.dart';

class SubcontractorCariSelectionView extends StatefulWidget {
  final DailyReportViewModel viewModel;

  const SubcontractorCariSelectionView({super.key, required this.viewModel});

  static void show(BuildContext context, DailyReportViewModel viewModel) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) =>
          SubcontractorCariSelectionView(viewModel: viewModel),
    );
  }

  @override
  State<SubcontractorCariSelectionView> createState() =>
      _SubcontractorCariSelectionViewState();
}

class _SubcontractorCariSelectionViewState
    extends State<SubcontractorCariSelectionView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  SubcontractorCariModel? _selectedCari;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchData();
    });
  }

  Future<void> _fetchData() async {
    await widget.viewModel.fetchSubcontractorCaris();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SubcontractorCariModel> get _filteredList {
    final list = widget.viewModel.subcontractorCariList;
    if (_searchQuery.isEmpty) return list;
    return list.where((c) {
      final kod = c.cariKod?.toLowerCase() ?? '';
      final tanim = c.cariTanim?.toLowerCase() ?? '';
      final q = _searchQuery.toLowerCase();
      return kod.contains(q) || tanim.contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedCari != null) {
      return SubcontractorPersonnelDialog(
        viewModel: widget.viewModel,
        cari: _selectedCari!,
        onBack: () => setState(() => _selectedCari = null),
      );
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(
          horizontal: context.isMobile ? 16 : 40,
          vertical: context.isMobile ? 24 : 40,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            final double dialogWidth = context.isMobile
                ? (context.width - 32)
                : (context.width - 80).clamp(600.0, 1000.0);
            return Container(
              width: dialogWidth,
              constraints: BoxConstraints(
                maxWidth: 1000,
                maxHeight: context.height * 0.9,
              ),
              decoration: _dialogDecoration(context),
              child: Column(
                children: [
                  _buildHeader(context),
                  _buildContent(context),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  BoxDecoration _dialogDecoration(BuildContext context) => BoxDecoration(
    color: context.colors.surface,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.2),
        blurRadius: 30,
        offset: const Offset(0, 15),
      ),
    ],
  );

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Şantiye Cari Listesi',
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Listeden bir taşeron / cari seçmek için satıra çift tıklayın.',
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            style: IconButton.styleFrom(
              backgroundColor: context.colors.surfaceContainerHighest
                  .withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            _buildSearchBar(context),
            const SizedBox(height: 16),
            Expanded(
              child: SubcontractorCariDataTable(
                list: _filteredList,
                isLoading: widget.viewModel.isLoading,
                onSelected: (cari) => setState(() => _selectedCari = cari),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return TextField(
      controller: _searchController,
      onChanged: (val) => setState(() => _searchQuery = val),
      decoration: InputDecoration(
        hintText: 'Firma Adı veya Kod ile ara...',
        prefixIcon: const Icon(Icons.search),
        fillColor: context.colors.surfaceContainerHighest.withValues(
          alpha: 0.3,
        ),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}
