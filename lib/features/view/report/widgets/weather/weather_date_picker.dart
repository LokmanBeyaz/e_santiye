import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class WeatherDatePicker extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const WeatherDatePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2100),
        );
        if (date != null) {
          onDateSelected(date);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: context.colors.outlineVariant),
          borderRadius: BorderRadius.circular(context.radiusM),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today_rounded, color: context.colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tarih',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colors.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  Text(
                    DateFormat('dd/MM/yyyy').format(selectedDate),
                    style: context.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_drop_down, color: context.colors.outline),
          ],
        ),
      ),
    );
  }
}
