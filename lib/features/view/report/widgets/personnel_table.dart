import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PersonnelTable extends StatelessWidget {
  final List<PersonnelModel> manualItems;
  final List<PersonnelModel> apiItems;
  final Function(int)? onDelete;
  final Function(PersonnelModel)? onDeleteApi;

  const PersonnelTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
    this.onDeleteApi,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz personel eklenmemiş.');
    }

    // Bütün verileri birleştir ve personelId bazında mükerrer kayıtları engelle
    final Map<int, PersonnelModel> uniqueItems = {};

    for (var item in apiItems) {
      if (item.personelId != null) {
        uniqueItems[item.personelId!] = item;
      }
    }

    for (var item in manualItems) {
      if (item.personelId != null) {
        // API listesindeki kayıt her zaman daha güncel ve API bağlantılıdır
        if (!uniqueItems.containsKey(item.personelId)) {
          uniqueItems[item.personelId!] = item;
        }
      } else {
        uniqueItems[item.hashCode] = item;
      }
    }

    final allItems = uniqueItems.values.toList();

    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: allItems.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            _buildItemTile(context, allItems[index], index: index),
            const Divider(height: 1, thickness: 1),
          ],
        );
      },
    );
  }

  Widget _buildItemTile(
    BuildContext context,
    PersonnelModel item, {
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

            // 2. Personel Adı (Base: 300)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 300),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.personelAd ?? '-',
                  style: context.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.dynamicFontSize(13),
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
            _buildGap(context),

            // 3. Görev (Base: 250)
            SizedBox(
              width: ReportTableHeader.getResponsiveWidth(context, 250),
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

            // 4. İşlem (Base: 100)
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
                      if (item.personelBaglantiId != null) {
                        onDeleteApi?.call(item);
                      } else {
                        onDelete?.call(index);
                      }
                    }
                  },
                  itemBuilder: (BuildContext context) => [
                    PopupMenuItem<String>(
                      value: 'delete',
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
