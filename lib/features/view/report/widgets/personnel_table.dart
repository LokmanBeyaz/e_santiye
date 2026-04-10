import 'package:e_santiye/core/models/report/personnel_model.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PersonnelTable extends StatelessWidget {
  final List<PersonnelModel> manualItems;
  final List<PersonnelModel> apiItems;
  final Function(int)? onDelete;

  const PersonnelTable({
    super.key,
    required this.manualItems,
    required this.apiItems,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (manualItems.isEmpty && apiItems.isEmpty) {
      return const ReportEmptyState(message: 'Henüz personel eklenmemiş.');
    }

    return Column(
      children: [
        // API Personeller (Salt Okunur)
        if (apiItems.isNotEmpty)
          ...apiItems.map((item) => _buildRow(context, item, isApi: true)),

        if (apiItems.isNotEmpty && manualItems.isNotEmpty)
          const Divider(thickness: 1),

        // Manuel Personeller
        if (manualItems.isNotEmpty)
          ...manualItems.asMap().entries.map(
            (entry) =>
                _buildRow(context, entry.value, index: entry.key, isApi: false),
          ),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    PersonnelModel item, {
    int? index,
    required bool isApi,
  }) {
    // Tarih formatlama (yyyy-MM-ddTHH:mm:ss -> dd.MM.yyyy)
    String formattedDate = '--';
    if (item.tarih != null) {
      try {
        final date = DateTime.parse(item.tarih!);
        formattedDate = DateFormat('dd.MM.yyyy').format(date);
      } catch (e) {
        formattedDate = item.tarih!.split('T')[0];
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Tarih Sütunu
          Expanded(
            flex: 2,
            child: Text(
              formattedDate,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface.withOpacity(0.6),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 24),

          // Personel Adı Sütunu
          Expanded(
            flex: 4,
            child: Row(
              children: [
                if (isApi)
                  Padding(
                    padding: const EdgeInsets.only(right: 6.0),
                    child: Icon(
                      Icons.sync_rounded,
                      size: 14,
                      color: context.colors.primary,
                    ),
                  ),
                Expanded(
                  child: Text(
                    item.personelAd ?? '',
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: isApi ? FontWeight.w600 : FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),

          // Görev Sütunu
          Expanded(
            flex: 4,
            child: Text(
              item.gorevTanim ?? '--',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface.withOpacity(0.6),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // İşlem Sütunu (Silme Butonu)
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Icon(
                  Icons.delete_outline,
                  size: 20,
                  color: context.colors.error,
                ),
                onPressed: () {
                  // Kullanıcı isteği üzerine işlevi şimdilik boş bırakılmıştır
                  debugPrint('Silme işlemi - Henüz aktif değil');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
}
