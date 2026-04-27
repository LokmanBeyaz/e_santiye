import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/equipment_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EquipmentTable extends StatelessWidget {
  final List<EquipmentModel> manualItems;
  final List<EquipmentModel> apiItems;
  final Function(int)? onDelete;

  const EquipmentTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz ekipman eklenmemiş.');
    }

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
    EquipmentModel item, {
    required int index,
  }) {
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

            // 2. Plaka (Base: 250)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 250),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.plaka ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 3. Tip (Base: 250)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 250),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.tipTanim ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 4. Süre (Base: 150)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 150),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${item.sureSaat ?? 0} Saat',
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
                  onSelected: null,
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
                      enabled: false,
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
