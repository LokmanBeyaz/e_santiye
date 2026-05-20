import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:e_santiye/core/widgets/master_toast.dart';

/// [SubcontractorRowItem] - Taşeron satır bileşeni.
class SubcontractorRowItem extends StatelessWidget {
  final SubcontractorModel item;
  final int index;
  final DailyReportViewModel viewModel;
  final List<SubcontractorModel> manualItems;

  const SubcontractorRowItem({
    super.key,
    required this.item,
    required this.index,
    required this.viewModel,
    required this.manualItems,
  });

  @override
  Widget build(BuildContext context) {
    // Tarih formatlama
    String formattedDate = '--';
    if (item.tarih != null) {
      try {
        final date = DateTime.parse(item.tarih!);
        formattedDate = DateFormat('dd.MM.yyyy').format(date);
      } catch (e) {
        formattedDate = item.tarih!.split('T')[0];
      }
    }

    return InkWell(
      onTap: null,
      child: Container(
        padding: EdgeInsets.only(
          left: context.lowValue,
          top: context.lowValue * 1.0,
          bottom: context.lowValue * 1.0,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Tarih (Base: 110)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 110),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  formattedDate,
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 2. Taşeron Adı (Base: 280)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 280),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.cariTanim ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 3. Ad Soyad (Base: 220)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 220),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.taseronPersonelAdSoyad ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 4. Görev (Base: 220)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 220),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.gorevTanim ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            SizedBox(width: ReportTableHeader.getColumnGapWidth(context, true)),

            // 5. İşlem (Base: 100)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 100),
              child: Align(
                alignment: Alignment.centerRight,
                child: PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.more_vert,
                    size: context.isMobile ? 20 : 24,
                    color: context.colors.onSurface.withValues(alpha: 0.6),
                  ),
                  onSelected: (value) {
                    if (value == 'delete') {
                      _showDeleteConfirmation(context, item);
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    PopupMenuItem<String>(
                      value: 'delete',
                      enabled: true,
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: context.colors.error,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Sil',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontSize: context.dynamicFontSize(13),
                              color: context.colors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8.0), // En sağ boşluk
          ],
        ),
      ),
    );
  }

  Widget _buildGap(BuildContext context) {
    return SizedBox(width: ReportTableHeader.getColumnGapWidth(context, false));
  }

  Future<void> _showDeleteConfirmation(
    BuildContext context,
    SubcontractorModel item,
  ) async {
    final bool isApiItem = item.taseronPersonelCariBaglantiId != null;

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
                  Icons.delete_forever_rounded,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Kaydı Sil',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                '${item.taseronPersonelAdSoyad} isimli taşeron personel kaydını silmek istediğinize emin misiniz?',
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
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(
                          color: context.colors.outline.withValues(alpha: 0.5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Vazgeç',
                        style: TextStyle(
                          color: context.colors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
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
      if (isApiItem) {
        // Yükleme diyaloğu göster
        BuildContext? loadingCtx;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) {
            loadingCtx = ctx; // Diyaloğun kendi context'ini sakla
            return const Center(child: CircularProgressIndicator());
          },
        );

        final success = await viewModel.deleteSubcontractorFromApi(
          item.taseronPersonelCariBaglantiId!,
          viewModel.startDate,
          viewModel.endDate,
        );

        // Diyaloğun kendi context'i mounted ise güvenle pop yap
        if (loadingCtx != null && loadingCtx!.mounted) {
          Navigator.of(loadingCtx!).pop();
        }

        // Pop animasyonunun tamamlanması için kısa bir gecikme ekliyoruz
        await Future.delayed(const Duration(milliseconds: 100));

        if (context.mounted) {
          if (success) {
            // API'den başarıyla silindi, yerel listeden de taseronPersonelId bazında temizle!
            final int localIndex = manualItems.indexWhere(
              (element) => element.taseronPersonelId == item.taseronPersonelId,
            );
            if (localIndex != -1) {
              viewModel.removeSubcontractor(localIndex);
            }

            MasterToast.show(
              context,
              message: 'Kayıt başarıyla silindi',
              isSuccess: true,
            );
          } else {
            MasterToast.show(
              context,
              message: 'Silme işlemi sırasında hata oluştu',
              isSuccess: false,
            );
          }
        }
      } else {
        // Manuel eklenen öğe (Henüz API'ye gitmemiş, local listeden sil)
        final int manualIndex = manualItems.indexWhere(
          (element) => element.taseronPersonelId == item.taseronPersonelId,
        );
        if (manualIndex != -1) {
          viewModel.removeSubcontractor(manualIndex);
          if (context.mounted) {
            MasterToast.show(
              context,
              message: 'Kayıt başarıyla silindi',
              isSuccess: true,
            );
          }
        }
      }
    }
  }
}
