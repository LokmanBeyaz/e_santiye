import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_add_panel.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_search_bar.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_data_table.dart';
import 'package:e_santiye/features/view/report/widgets/personnel/personnel_transfer_dialog.dart';

/// [PersonnelSelectionView] - Raporlama için personel seçim ve yönetim ana görünümü.
class PersonnelSelectionView extends StatefulWidget {
  final DailyReportViewModel viewModel;

  const PersonnelSelectionView({super.key, required this.viewModel});

  static void show(BuildContext context, DailyReportViewModel viewModel) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) => PersonnelSelectionView(viewModel: viewModel),
    );
  }

  @override
  State<PersonnelSelectionView> createState() => _PersonnelSelectionViewState();
}

class _PersonnelSelectionViewState extends State<PersonnelSelectionView> {
  final TextEditingController _searchController = TextEditingController();
  List<PersonnelModel> _selectedPersonnel = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    await Future.wait([
      widget.viewModel.fetchRolesFromApi(),
      widget.viewModel.fetchAllPersonnelProcedure(),
    ]);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PersonnelModel> get _filteredList {
    if (_searchQuery.isEmpty) return widget.viewModel.allPersonnelList;
    return widget.viewModel.allPersonnelList.where((p) {
      final name = p.personelAd?.toLowerCase() ?? '';
      final role = p.gorevTanim?.toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || role.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: EdgeInsets.symmetric(
          horizontal: context.isMobile ? 12 : 40,
          vertical: context.isMobile ? 24 : 40,
        ),
        child: Container(
          width: context.isMobile ? null : 900,
          constraints: BoxConstraints(
            maxWidth: context.width * (context.isMobile ? 0.95 : 0.85),
            maxHeight: context.height * 0.9,
          ),
          decoration: _dialogDecoration(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context),
              const Divider(height: 1),
              _buildContent(context),
              const Divider(height: 1),
              const SizedBox(height: 16),
            ],
          ),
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

  Widget _buildContent(BuildContext context) {
    return Flexible(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PersonnelAddPanel(viewModel: widget.viewModel),
            const SizedBox(height: 24),
            PersonnelSearchBar(
              controller: _searchController,
              searchQuery: _searchQuery,
              selectedCount: _selectedPersonnel.length,
              onSearchChanged: (val) => setState(() => _searchQuery = val),
              onTransferSelected: _selectedPersonnel.isEmpty
                  ? null
                  : () => PersonnelTransferDialog.show(
                      context,
                      _selectedPersonnel,
                      widget.viewModel,
                    ),
            ),
            const SizedBox(height: 16),
            PersonnelDataTable(
              list: _filteredList,
              selectedPersonnel: _selectedPersonnel,
              alreadyAddedPersonnel: [
                ...(widget.viewModel.report?.personnel ?? []),
                ...widget.viewModel.apiPersonnel,
              ],
              isLoading: widget.viewModel.isLoading,
              onToggleSelection: _toggleSelection,
              onToggleAll: _toggleAll,
              onShowTransferDialog: (item) => PersonnelTransferDialog.show(
                context,
                [item],
                widget.viewModel,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          _headerIcon(context),
          const SizedBox(width: 16),
          _headerText(context),
          _closeButton(context),
        ],
      ),
    );
  }

  // Header helpers
  Widget _headerIcon(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: context.colors.primary.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Icon(Icons.people_alt_rounded, color: context.colors.primary),
  );

  Widget _headerText(BuildContext context) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personel Listesi',
          style: context.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'Genel listeye yeni personel ekleyebilir veya aktarabilirsiniz.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colors.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    ),
  );

  Widget _closeButton(BuildContext context) => IconButton(
    onPressed: () => Navigator.pop(context),
    icon: const Icon(Icons.close),
    style: IconButton.styleFrom(
      backgroundColor: context.colors.surfaceContainerHighest.withValues(alpha: 0.5),
    ),
  );

  void _toggleSelection(PersonnelModel item) {
    setState(() {
      final exists = _selectedPersonnel.any(
        (p) => p.personelId == item.personelId,
      );
      if (exists) {
        _selectedPersonnel.removeWhere((p) => p.personelId == item.personelId);
      } else {
        _selectedPersonnel.add(item);
      }
    });
  }

  void _toggleAll(bool? val) {
    setState(() {
      _selectedPersonnel = (val == true) ? List.from(_filteredList) : [];
    });
  }
}
