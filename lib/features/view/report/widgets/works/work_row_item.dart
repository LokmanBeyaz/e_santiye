import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/models/report/work_model.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view/report/widgets/report_shared_widgets.dart';

class WorkRowItem extends StatelessWidget {
  final WorkModel item;
  final int index;
  final Function(int)? onDelete;

  const WorkRowItem({
    super.key,
    required this.item,
    required this.index,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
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
            _buildCell(context, formattedDate, 110),
            _buildGap(context),
            _buildCell(context, item.mahalTanim ?? '-', 140),
            _buildGap(context),
            _buildCell(context, item.aktiviteKod ?? '-', 140),
            _buildGap(context),
            _buildCell(context, item.aktiviteTanim ?? '-', 320),
            _buildGap(context),
            _buildCell(context, item.birim ?? '-', 80),
            _buildGap(context),
            _buildCell(context, item.metraj?.toString() ?? '-', 80, isBold: true),
            _buildGap(context),
            _buildCell(context, item.girisYapan ?? '-', 130, isMuted: true),
            SizedBox(width: ReportTableHeader.getColumnGapWidth(context, true)),
            _buildActions(context),
            const SizedBox(width: 8.0),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(
    BuildContext context,
    String text,
    double baseWidth, {
    bool isBold = false,
    bool isMuted = false,
  }) {
    return SizedBox(
      width: ReportTableHeader.getResponsiveWidth(context, baseWidth),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: context.textTheme.bodySmall?.copyWith(
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: context.dynamicFontSize(13),
            color: isMuted
                ? context.colors.onSurface.withValues(alpha: 0.7)
                : context.colors.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return SizedBox(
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
          itemBuilder: (BuildContext context) => [
            _buildPopupItem(context, 'edit', Icons.edit_outlined, 'Düzenle'),
            _buildPopupItem(context, 'delete', Icons.delete_outline, 'Sil', isError: true),
          ],
        ),
      ),
    );
  }

  PopupMenuItem<String> _buildPopupItem(
    BuildContext context,
    String value,
    IconData icon,
    String text, {
    bool isError = false,
  }) {
    return PopupMenuItem<String>(
      value: value,
      enabled: false,
      child: Row(
        children: [
          Icon(icon, size: 18, color: isError ? context.colors.error : context.colors.onSurface),
          const SizedBox(width: 8),
          Text(
            text,
            style: context.textTheme.bodySmall?.copyWith(
              fontSize: context.dynamicFontSize(13),
              color: isError ? context.colors.error : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGap(BuildContext context) {
    return SizedBox(width: ReportTableHeader.getColumnGapWidth(context, false));
  }
}
