import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/features/view_model/report/daily_report_view_model.dart';

class ReportFilterSection extends StatelessWidget {
  final DailyReportViewModel viewModel;

  const ReportFilterSection({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 1200,
        ), // Yatayda aşırı genişlemeyi önle
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(context.radiusM),
            border: Border.all(
              color: context.colors.onSurface.withValues(alpha: 0.1),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: context.isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildDateRow(context),
                    const SizedBox(height: 16),
                    _buildSubmitButton(context),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 3, child: _buildDateRow(context)),
                      const SizedBox(width: 24),
                      _buildSubmitButton(context),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildDateRow(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildDateButton(
            context,
            label: 'Başlangıç',
            date: viewModel.startDate,
            onTap: () => _selectDate(context, isStart: true),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildDateButton(
            context,
            label: 'Bitiş',
            date: viewModel.endDate,
            onTap: () => _selectDate(context, isStart: false),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    final isLoading = viewModel.isLoading;
    return ElevatedButton(
      onPressed: isLoading ? null : () => viewModel.fetchReportWithFilter(),
      style: ElevatedButton.styleFrom(
        backgroundColor: context.colors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        minimumSize: context.isMobile
            ? const Size(double.infinity, 52)
            : const Size(
                160,
                0,
              ), // IntrinsicHeight ile stretch olması için 0 verildi
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.radiusS),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.search_rounded, size: 20),
          const SizedBox(width: 8),
          Text(
            'LİSTELE',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
              fontSize: context.dynamicFontSize(13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateButton(
    BuildContext context, {
    required String label,
    required DateTime date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(context.radiusS),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(
            color: context.colors.onSurface.withValues(alpha: 0.15),
          ),
          borderRadius: BorderRadius.circular(context.radiusS),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colors.onSurface.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.calendar_month_rounded,
                  size: 16,
                  color: context.colors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  DateFormat('dd/MM/yyyy').format(date),
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(
    BuildContext context, {
    required bool isStart,
  }) async {
    final initialDate = isStart ? viewModel.startDate : viewModel.endDate;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: context.theme.copyWith(
            colorScheme: context.colors.copyWith(
              primary: context.colors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      if (isStart) {
        viewModel.setStartDate(pickedDate);
      } else {
        viewModel.setEndDate(pickedDate);
      }
    }
  }
}
