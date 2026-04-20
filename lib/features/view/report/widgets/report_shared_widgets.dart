import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// Tablo başlık bileşeni
class ReportTableHeader extends StatelessWidget {
  final List<String> labels;
  final List<int>? flexValues;
  final List<double>? columnWidths;

  const ReportTableHeader({
    super.key,
    required this.labels,
    this.flexValues,
    this.columnWidths,
  });

  /// Genişliği cihaz tipine göre ölçekleyen yardımcı metod
  static double getResponsiveWidth(BuildContext context, double baseWidth) {
    if (context.isDesktop) return baseWidth * 1.3;
    if (context.isTablet) return baseWidth * 1.2;
    return baseWidth;
  }

  /// Sütunlar arası boşluk genişliğini dönen merkezi metod
  static double getColumnGapWidth(BuildContext context, bool isNextAction) {
    if (isNextAction) return 4.0;
    // ResponsiveHelper'daki normalValue (isMobile ? height * 0.02 : height * 0.025)
    return context.isMobile
        ? MediaQuery.of(context).size.height * 0.02
        : context.lowValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: context.lowValue,
        top: context.lowValue * 0.8,
        bottom: context.lowValue * 0.8,
      ),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(context.radiusS),
        border: Border.all(
          color: context.colors.outlineVariant.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: labels.asMap().entries.expand((entry) {
          final i = entry.key;
          final label = entry.value;

          final isActionColumn = label == '' || label.toLowerCase() == 'işlem';
          final nextLabel = i + 1 < labels.length ? labels[i + 1] : null;
          final isNextActionColumn =
              nextLabel == '' || nextLabel?.toLowerCase() == 'işlem';

          Widget item;

          // Genişlik Mantığı (Sabit veya Flex)
          if (columnWidths != null && i < columnWidths!.length) {
            final scaledWidth = getResponsiveWidth(context, columnWidths![i]);
            item = SizedBox(
              width: scaledWidth,
              child: _buildLabel(context, label, isActionColumn),
            );
          } else {
            final flex = (flexValues != null && i < flexValues!.length)
                ? flexValues![i]
                : 1;
            item = Expanded(
              flex: flex,
              child: _buildLabel(context, label, isActionColumn),
            );
          }

          return [
            item,
            if (i < labels.length - 1)
              SizedBox(width: getColumnGapWidth(context, isNextActionColumn)),
          ];
        }).toList()
          ..add(const SizedBox(width: 8.0)), // En sağ boşluk payı
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String label, bool isActionColumn) {
    if (label == '') return const SizedBox();
    return Align(
      alignment: isActionColumn ? Alignment.centerRight : Alignment.centerLeft,
      child: Text(
        label.toUpperCase(),
        maxLines: 2, // Çok uzun başlıklar için
        softWrap: true,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colors.onSurfaceVariant,
          fontWeight: FontWeight.bold,
          fontSize: context.dynamicFontSize(12),
          letterSpacing: 0.6,
        ),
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
