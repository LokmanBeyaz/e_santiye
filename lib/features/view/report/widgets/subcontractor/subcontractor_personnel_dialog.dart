import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_task_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';
import 'package:e_santiye/features/view/report/widgets/subcontractor/subcontractor_personnel_transfer_dialog.dart';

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
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  SubcontractorTaskModel? _selectedTask;
  String _searchQuery = '';
  final List<SubcontractorPersonnelModel> _selectedItems = [];

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    await widget.viewModel.fetchSubcontractorTasks();
    if (widget.cari.cariId != null) {
      await widget.viewModel.fetchPersonnelByCari(widget.cari.cariId!);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _addNewPersonnel() async {
    if (_nameController.text.isEmpty || _selectedTask == null) {
      MasterToast.show(
        context,
        message: 'Lütfen ad soyad ve görev seçiniz.',
        isSuccess: false,
      );
      return;
    }

    final newPersonnel = SubcontractorPersonnelModel(
      taseronPersonelId: 0,
      taseronPersonelAdSoyad: _nameController.text,
      gorevId: _selectedTask!.gorevId,
      cariId: widget.cari.cariId,
      aktif: 1,
    );

    final success = await widget.viewModel.addSubcontractorPersonnelToSystem(
      newPersonnel,
    );
    if (success) {
      _nameController.clear();
      setState(() => _selectedTask = null);
      if (widget.cari.cariId != null) {
        await widget.viewModel.fetchPersonnelByCari(widget.cari.cariId!);
      }
      if (mounted) {
        MasterToast.show(
          context,
          message: 'Yeni personel başarıyla eklendi.',
          isSuccess: true,
        );
      }
    } else {
      if (mounted) {
        MasterToast.show(
          context,
          message: 'Personel eklenirken bir hata oluştu.',
          isSuccess: false,
        );
      }
    }
  }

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
    final double dialogWidth = context.isMobile
        ? (MediaQuery.of(context).size.width - 32)
        : 1000;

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
                          _buildAddForm(context),
                          const SizedBox(height: 24),
                          _buildSearchBar(context),
                          const SizedBox(height: 16),
                          _buildPersonnelTable(context),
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

  Widget _buildAddForm(BuildContext context) {
    final isMobile = context.isMobile;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.colors.primary.withValues(alpha: 0.05),
            context.colors.primary.withValues(alpha: 0.01),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: context.colors.primary.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person_add_rounded,
                size: 20,
                color: context.colors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Yeni Personel Tanımla',
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isMobile) ...[
            _buildInputField(
              label: 'Ad Soyad',
              hint: 'Ahmet Yılmaz',
              controller: _nameController,
            ),
            const SizedBox(height: 12),
            _buildTaskDropdown(context),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _addNewPersonnel,
              icon: const Icon(Icons.add),
              label: const Text('Personeli Kaydet'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 54),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildInputField(
                    label: 'Ad Soyad',
                    hint: 'Ahmet Yılmaz',
                    controller: _nameController,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTaskDropdown(context)),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _addNewPersonnel,
                  icon: const Icon(Icons.add),
                  label: const Text('Kaydet'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            label,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            fillColor: context.colors.surface,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.1),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTaskDropdown(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            'Görev',
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        DropdownButtonFormField<SubcontractorTaskModel>(
          initialValue: _selectedTask,
          hint: const Text('Seçiniz'),
          isExpanded: true,
          decoration: InputDecoration(
            fillColor: context.colors.surface,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.1),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          items: widget.viewModel.apiSubcontractorTasks.map((task) {
            return DropdownMenuItem(
              value: task,
              child: Text(
                task.gorevTanim ?? '-',
                style: context.textTheme.bodyMedium,
              ),
            );
          }).toList(),
          onChanged: (val) => setState(() => _selectedTask = val),
        ),
      ],
    );
  }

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

  Widget _buildPersonnelTable(BuildContext context) {
    final list = _filteredList;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border.all(color: context.colors.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 800,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTableHeader(context),
              const Divider(height: 1),
              if (widget.viewModel.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (list.isEmpty)
                _buildEmptyState(context)
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    final bool isAlreadyAdded = widget
                        .viewModel
                        .apiSubcontractors
                        .any(
                          (s) => s.taseronPersonelId == item.taseronPersonelId,
                        );

                    return Column(
                      children: [
                        _buildPersonnelRow(context, item, isAlreadyAdded),
                        const Divider(height: 1),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Text(
          'Kayıtlı personel bulunamadı.',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 40),
          Expanded(
            flex: 3,
            child: Text(
              'AD SOYAD',
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              'GÖREV',
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(
            width: 50,
            child: Center(
              child: Text(
                'İŞLEM',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonnelRow(
    BuildContext context,
    SubcontractorPersonnelModel item,
    bool isAlreadyAdded,
  ) {
    final isSelected = _selectedItems.any(
      (p) => p.taseronPersonelId == item.taseronPersonelId,
    );

    return InkWell(
      onDoubleTap: isAlreadyAdded
          ? null
          : () => _assignPersonnelWithDate([item]),
      child: Container(
        color: isAlreadyAdded
            ? context.colors.surfaceContainerHighest.withValues(alpha: 0.3)
            : null,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 40,
              child: Checkbox(
                value: isSelected || isAlreadyAdded,
                onChanged: isAlreadyAdded
                    ? null
                    : (val) {
                        setState(() {
                          if (val == true) {
                            _selectedItems.add(item);
                          } else {
                            _selectedItems.removeWhere(
                              (p) =>
                                  p.taseronPersonelId == item.taseronPersonelId,
                            );
                          }
                        });
                      },
              ),
            ),
            Expanded(
              flex: 3,
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    item.taseronPersonelAdSoyad ?? '-',
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: isAlreadyAdded
                          ? context.colors.onSurface.withValues(alpha: 0.4)
                          : null,
                    ),
                  ),
                  if (isAlreadyAdded)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: context.colors.primary.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        'Aktarıldı',
                        style: TextStyle(
                          color: context.colors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                item.gorevTanim ?? '-',
                style: context.textTheme.bodyMedium?.copyWith(
                  color: isAlreadyAdded
                      ? context.colors.onSurface.withValues(alpha: 0.4)
                      : null,
                ),
              ),
            ),
            SizedBox(
              width: 50,
              child: IconButton(
                onPressed: isAlreadyAdded
                    ? null
                    : () => _showDeleteConfirmation(context, item),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: 20,
                  color: isAlreadyAdded
                      ? context.colors.onSurface.withValues(alpha: 0.2)
                      : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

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

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    SubcontractorPersonnelModel item,
  ) async {
    if (item.taseronPersonelId == null || widget.cari.cariId == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_remove_rounded,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Personeli Sil',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                '${item.taseronPersonelAdSoyad} sistemden tamamen silinecektir. Bu işlem geri alınamaz. Emin misiniz?',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Vazgeç',
                        style: TextStyle(color: Colors.black87),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style:
                          ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            minimumSize: const Size(0, 48),
                          ).copyWith(
                            minimumSize: WidgetStateProperty.all(
                              const Size(0, 48),
                            ),
                          ),
                      child: const Text(
                        'Sil',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (confirm == true) {
      final success = await widget.viewModel
          .deleteSubcontractorPersonnelFromSystem(
            item.taseronPersonelId!,
            widget.cari.cariId!,
          );
      if (success && context.mounted) {
        MasterToast.show(
          context,
          message: 'Personel silindi.',
          isSuccess: true,
        );
      }
    }
  }
}
