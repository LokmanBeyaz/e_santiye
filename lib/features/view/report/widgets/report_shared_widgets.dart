import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// Tablo başlık bileşeni
class ReportTableHeader extends StatelessWidget {
  final List<String> labels;
  final List<int>? flexValues;

  const ReportTableHeader({
    super.key,
    required this.labels,
    this.flexValues,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: labels.asMap().entries.expand((entry) {
          final i = entry.key;
          final label = entry.value;

          Widget item;
          if (label == '') {
            item = const SizedBox(width: 48); // Action column width
          } else {
            final flex = (flexValues != null && i < flexValues!.length)
                ? flexValues![i]
                : 1;

            item = Expanded(
              flex: flex,
              child: Text(
                label,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.onSurface.withValues(alpha: 0.4),
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            );
          }

          // Add a spacer after each item except the last one
          return [
            item,
            if (i < labels.length - 1) const SizedBox(width: 12),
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
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: Text(
          message,
          style: context.textTheme.labelSmall?.copyWith(
            fontStyle: FontStyle.italic,
            color: context.colors.onSurface.withValues(alpha: 0.5),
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
