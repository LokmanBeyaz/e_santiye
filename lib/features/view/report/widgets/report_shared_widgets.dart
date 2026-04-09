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

          Widget item;
          if (label == '') {
            final isLast = i == labels.length - 1;
            // Boş etiket (buton alanı) sonda değilse 32+4=36px yer kaplamalı
            // Sondaysa sadece 32px kaplamalı (arkasında başka veri yok)
            item = SizedBox(width: isLast ? 32.0 : 36.0);
          } else {
            final flex = (flexValues != null && i < flexValues!.length)
                ? flexValues![i]
                : 1;

            item = Expanded(
              flex: flex,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  label.toUpperCase(), // Daha kurumsal bir görünüm
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.onSurface.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            );
          }

          final nextLabel = i + 1 < labels.length ? labels[i + 1] : null;
          return [
            item,
            if (i < labels.length - 1 && label != '')
              SizedBox(width: nextLabel == '' ? 4.0 : 24.0),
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
            color: context.colors.onSurface.withValues(alpha: 0.4),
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
