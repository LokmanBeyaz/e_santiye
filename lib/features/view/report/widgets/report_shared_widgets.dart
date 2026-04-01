import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// Tablo başlık bileşeni
class ReportTableHeader extends StatelessWidget {
  final List<String> labels;
  const ReportTableHeader({super.key, required this.labels});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: labels.map((e) {
          if (e == '') return const SizedBox(width: 40);
          return Expanded(
            flex: (e == 'MESLEK' || e == 'GÖREV ALANI' || e == 'FİRMA ADI' || e == 'TANIM')
                ? 2
                : 1,
            child: Text(
              e,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colors.onSurface.withValues(alpha: 0.4),
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          );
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
