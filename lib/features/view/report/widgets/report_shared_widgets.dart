import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// Tablo başlık bileşeni
class ReportTableHeader extends StatelessWidget {
  final List<String> labels;
  final List<int>? flexValues;

  const ReportTableHeader({super.key, required this.labels, this.flexValues});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: labels.asMap().entries.expand((entry) {
          final i = entry.key;
          final label = entry.value;

          final flex = (flexValues != null && i < flexValues!.length)
              ? flexValues![i]
              : 1;

          final isActionColumn = label == '' || label.toLowerCase() == 'işlem';
          final nextLabel = i + 1 < labels.length ? labels[i + 1] : null;
          final isNextActionColumn =
              nextLabel == '' || nextLabel?.toLowerCase() == 'işlem';

          Widget item;
          if (label == '') {
            // Boş etiket (Genellikle Sil butonu karşılığı)
            item = Expanded(
              flex: flex,
              child: const Align(
                alignment: Alignment.centerRight,
                child: SizedBox(),
              ),
            );
          } else {
            item = Expanded(
              flex: flex,
              child: Align(
                alignment: isActionColumn
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.onSurface.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w900,
                    fontSize: context.dynamicFontSize(11),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            );
          }

          return [
            item,
            if (i < labels.length - 1)
              isNextActionColumn
                  ? const SizedBox(width: 4.0)
                  : (context.isMobile
                        ? context.horizontalSpaceNormal
                        : SizedBox(width: context.lowValue)),
          ];
        }).toList(),
      ),
    );
  }
}

/// Boş durum mesajı bileşeni
class ReportEmptyState extends StatelessWidget {
  final String message;
  const ReportEmptyState({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.mediumValue),
      child: Center(
        child: Text(
          message,
          style: context.textTheme.labelSmall?.copyWith(
            fontStyle: FontStyle.italic,
            color: context.colors.onSurface.withValues(alpha: 0.4),
            fontSize: context.dynamicFontSize(12),
          ),
        ),
      ),
    );
  }
}

/// Silme onay diyaloğu
class ReportDeleteDialog {
  static void show(BuildContext context, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Veriyi Sil'),
        content: const Text('Bu satırı silmek istediğinize emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('İPTAL'),
          ),
          TextButton(
            onPressed: () {
              onConfirm();
              Navigator.pop(context);
            },
            child: const Text('SİL', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
