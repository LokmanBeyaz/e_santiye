import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/subcontractor_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SubcontractorTable extends StatelessWidget {
  final List<SubcontractorModel> manualItems;
  final List<SubcontractorModel> apiItems;
  final Function(int)? onDelete;

  const SubcontractorTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz taşeron eklenmemiş.');
    }

    // Bütün verileri tek bir listede birleştir
    final allItems = [...apiItems, ...manualItems];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, thickness: 1),
      itemBuilder: (context, index) =>
          _buildItemTile(context, allItems[index], index: index),
    );
  }

  Widget _buildItemTile(
    BuildContext context,
    SubcontractorModel item, {
    required int index,
  }) {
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
          top: context.lowValue * 1.5,
          bottom: context.lowValue * 1.5,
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
                    if (value == 'delete' && onDelete != null) {
                      // Eğer apiItems varsa index kaymasını hesapla
                      final manualIndex = index - apiItems.length;
                      if (manualIndex >= 0) {
                        onDelete!(manualIndex);
                      }
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    PopupMenuItem<String>(
                      value: 'edit',
                      enabled: false,
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: context.colors.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Düzenle',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontSize: context.dynamicFontSize(13),
                            ),
                          ),
                        ],
                      ),
                    ),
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
}
