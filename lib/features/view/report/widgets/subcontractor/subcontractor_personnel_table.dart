import 'package:flutter/material.dart';
import 'package:e_santiye/core/models/report/subcontractor_cari_model.dart';
import 'package:e_santiye/core/models/report/subcontractor_personnel_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

/// [SubcontractorPersonnelTable] - Taşeron personellerini listeleyen, responsive genişliğe sahip tablo bileşeni.
class SubcontractorPersonnelTable extends StatefulWidget {
  final DailyReportViewModel viewModel;
  final List<SubcontractorPersonnelModel> list;
  final List<SubcontractorPersonnelModel> selectedItems;
  final SubcontractorCariModel cari;
  final ValueChanged<SubcontractorPersonnelModel> onToggleSelection;
  final ValueChanged<List<SubcontractorPersonnelModel>> onAssign;
  final BuildContext parentContext;

  const SubcontractorPersonnelTable({
    super.key,
    required this.viewModel,
    required this.list,
    required this.selectedItems,
    required this.cari,
    required this.onToggleSelection,
    required this.onAssign,
    required this.parentContext,
  });

  @override
  State<SubcontractorPersonnelTable> createState() =>
      _SubcontractorPersonnelTableState();
}

class _SubcontractorPersonnelTableState
    extends State<SubcontractorPersonnelTable> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border.all(color: context.colors.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final availableWidth = constraints.maxWidth;
          // Dar ekranlarda tablonun çok sıkışmasını engellemek için minimum 600px genişlik ayarlanır.
          // Geniş ekranlarda (Tablet & Desktop) ise tablo tüm kullanılabilir dialog genişliğini kaplar.
          final tableWidth = availableWidth < 600 ? 600.0 : availableWidth;

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: availableWidth < 600
                ? const ClampingScrollPhysics()
                : const NeverScrollableScrollPhysics(),
            child: SizedBox(
              width: tableWidth,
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
                  else if (widget.list.isEmpty)
                    _buildEmptyState(context)
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: widget.list.length,
                      itemBuilder: (context, index) {
                        final item = widget.list[index];
                        final bool isAlreadyAdded = widget
                            .viewModel
                            .apiSubcontractors
                            .any(
                              (s) =>
                                  s.taseronPersonelId == item.taseronPersonelId,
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
          );
        },
      ),
    );
  }

  /// Boş tablo durumunu temsil eden widget.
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

  /// Tablo başlığını oluşturan widget.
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
          SizedBox(
            width: 50,
            child: Center(
              child: Text(
                'İŞLEM',
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Her bir personel kaydı için oluşturulan satır.
  Widget _buildPersonnelRow(
    BuildContext context,
    SubcontractorPersonnelModel item,
    bool isAlreadyAdded,
  ) {
    final isSelected = widget.selectedItems.any(
      (p) => p.taseronPersonelId == item.taseronPersonelId,
    );

    return InkWell(
      onDoubleTap: isAlreadyAdded ? null : () => widget.onAssign([item]),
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
                    : (val) => widget.onToggleSelection(item),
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

  /// Personel silme işlemi için onay diyaloğu penceresi gösterir.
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
            color: context.colors.surface,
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
              Text(
                'Personeli Sil',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${item.taseronPersonelAdSoyad} sistemden tamamen silinecektir. Bu işlem geri alınamaz. Emin misiniz?',
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: context.colors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Vazgeç',
                        style: TextStyle(
                          color: context.colors.onSurface.withValues(
                            alpha: 0.8,
                          ),
                        ),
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
      if (!context.mounted) return;

      BuildContext? loadingCtx;

      // Yükleme diyaloğu göster
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) {
          loadingCtx = ctx; // Diyaloğun kendi context'ini sakla
          return const Center(child: CircularProgressIndicator());
        },
      );

      final success = await widget.viewModel
          .deleteSubcontractorPersonnelFromSystem(
            item.taseronPersonelId!,
            widget.cari.cariId!,
          );

      // Diyaloğun kendi context'i mounted ise güvenle pop yap
      if (loadingCtx != null && loadingCtx!.mounted) {
        Navigator.of(loadingCtx!).pop();
      }

      // Pop animasyonunun tamamlanması için kısa bir gecikme ekleyerek toast çakışmasını engelliyoruz
      await Future.delayed(const Duration(milliseconds: 100));

      if (widget.parentContext.mounted) {
        if (success) {
          MasterToast.show(
            widget.parentContext,
            message: 'Personel sistemden başarıyla silindi.',
            isSuccess: true,
          );
        } else {
          MasterToast.show(
            widget.parentContext,
            message: 'Personel silinirken bir hata oluştu!',
            isSuccess: false,
          );
        }
      }
    }
  }
}
