import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_personnel_transfer_dialog.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_add_personnel_form.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_personnel_table.dart';

/// [SubcontractorPersonnelDialog] - Taşeron firmaya ait personellerin listelenmesi,
/// yeni personel eklenmesi ve projelere aktarılması işlemlerinin ana pencerisidir.
class SubcontractorPersonnelDialog extends StatefulWidget {
  final DailyReportViewModel viewModel;
  final SubcontractorCariModel cari;
  final VoidCallback onBack;

  const SubcontractorPersonnelDialog({
    super.key,
    required this.viewModel,
    required this.cari,
    required this.onBack,
  });

  @override
  State<SubcontractorPersonnelDialog> createState() =>
      _SubcontractorPersonnelDialogState();
}

class _SubcontractorPersonnelDialogState
    extends State<SubcontractorPersonnelDialog> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  final List<SubcontractorPersonnelModel> _selectedItems = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchInitialData();
    });
  }

  /// Dialog ilk açıldığında gerekli görev listesi ve cariye ait personel listesi çekilir.
  Future<void> _fetchInitialData() async {
    // API isteklerini paralel (concurrent) olarak tetikleyerek bekleme süresini minimize ediyoruz.
    await Future.wait([
      widget.viewModel.fetchSubcontractorTasks(),
      if (widget.cari.cariId != null)
        widget.viewModel.fetchPersonnelByCari(widget.cari.cariId!),
      widget.viewModel.fetchSubcontractorsFromApi(
        widget.viewModel.startDate,
        widget.viewModel.endDate,
        notify:
            false, // Gereksiz ara arayüz tetiklemelerini engellemek için notify false yapıyoruz.
      ),
    ]);

    // Tüm paralel istekler başarıyla tamamlandıktan sonra tek bir kez arayüzü tetikliyoruz.
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Arama sorgusuna göre filtrelenmiş personel listesini döner.
  List<SubcontractorPersonnelModel> get _filteredList {
    final list = widget.viewModel.apiSubcontractorPersonnel;
    if (_searchQuery.isEmpty) return list;
    return list.where((p) {
      final name = p.taseronPersonelAdSoyad?.toLowerCase() ?? '';
      final task = p.gorevTanim?.toLowerCase() ?? '';
      final q = _searchQuery.toLowerCase();
      return name.contains(q) || task.contains(q);
    }).toList();
  }

  /// Seçili personelleri tarih belirterek projeye aktarır.
  Future<void> _assignPersonnelWithDate(
    List<SubcontractorPersonnelModel> items,
  ) async {
    if (items.isEmpty) return;
    SubcontractorPersonnelTransferDialog.show(
      context,
      items,
      widget.cari,
      widget.viewModel,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ekran genişliği tablet boyutlarındayken dialogun taşmasını engellemek için responsive genişlik hesaplaması.
    final double dialogWidth = context.isMobile
        ? (context.width - 32)
        : (context.width - 80).clamp(600.0, 1000.0);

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
          builder: (ctx, _) {
            return Container(
              width: dialogWidth,
              constraints: BoxConstraints(
                maxWidth: 1000,
                maxHeight: context.height * 0.9,
              ),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  _buildHeader(context),
                  const Divider(height: 1),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SubcontractorAddPersonnelForm(
                            viewModel: widget.viewModel,
                            cari: widget.cari,
                          ),
                          const SizedBox(height: 24),
                          _buildSearchBar(context),
                          const SizedBox(height: 16),
                          SubcontractorPersonnelTable(
                            viewModel: widget.viewModel,
                            list: _filteredList,
                            selectedItems: _selectedItems,
                            cari: widget.cari,
                            parentContext:
                                context, // Asla unmount olmayan ana diyalog context'i
                            onToggleSelection: (item) {
                              setState(() {
                                final exists = _selectedItems.any(
                                  (p) =>
                                      p.taseronPersonelId ==
                                      item.taseronPersonelId,
                                );
                                if (exists) {
                                  _selectedItems.removeWhere(
                                    (p) =>
                                        p.taseronPersonelId ==
                                        item.taseronPersonelId,
                                  );
                                } else {
                                  _selectedItems.add(item);
                                }
                              });
                            },
                            onAssign: (items) =>
                                _assignPersonnelWithDate(items),
                          ),
                        ],
                      ),
                    ),
                  ),
                  _buildFooter(context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Dialog başlığını oluşturan üst çubuk.
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            style: IconButton.styleFrom(
              backgroundColor: context.colors.surfaceContainerHighest
                  .withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '${widget.cari.cariTanim ?? 'Firma'} Personelleri',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 12),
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

  /// Arama çubuğu.
  Widget _buildSearchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
            decoration: InputDecoration(
              hintText: 'Listede ara...',
              prefixIcon: Icon(
                Icons.search_rounded,
                color: context.colors.primary.withValues(alpha: 0.5),
              ),
              fillColor: context.colors.surfaceContainerHighest.withValues(
                alpha: 0.2,
              ),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Toplu aktarım işlemlerinin yapıldığı alt çubuk.
  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _selectedItems.isEmpty
                  ? 'Personelleri çift tıklayarak tekli veya seçerek toplu aktarabilirsiniz.'
                  : '${_selectedItems.length} personel seçildi.',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton.icon(
            onPressed: _selectedItems.isEmpty
                ? null
                : () => _assignPersonnelWithDate(_selectedItems),
            icon: const Icon(Icons.send_rounded, size: 18),
            label: Text('Aktar (${_selectedItems.length})'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              minimumSize: const Size(120, 54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
