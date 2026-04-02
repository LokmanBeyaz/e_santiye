import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';

/// [ProjectFilterCard] - Tarih seçimi yapılan alan.
class ProjectFilterCard extends StatelessWidget {
  final ProjectSelectionViewModel viewModel;
  const ProjectFilterCard({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.all(context.normalValue),
      padding: EdgeInsets.all(context.normalValue),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1E293B).withValues(alpha: 0.5)
            : Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
        border: Border.all(
          color: context.colors.onSurface.withValues(alpha: 0.1),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlangıç Tarihi
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel(context, 'BAŞLANGIÇ TARİHİ'),
              InkWell(
                onTap: () => viewModel.selectStartDate(context),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
                child: _buildFakeInput(
                  context,
                  viewModel.startDateText,
                  Icons.calendar_month_outlined,
                ),
              ),
            ],
          ),
          SizedBox(height: context.lowValue),
          // Bitiş Tarihi
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel(context, 'BİTİŞ TARİHİ'),
              InkWell(
                onTap: () => viewModel.selectEndDate(context),
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
                child: _buildFakeInput(
                  context,
                  viewModel.endDateText,
                  Icons.calendar_month_outlined,
                ),
              ),
            ],
          ),
          SizedBox(height: context.normalValue),
          _buildActionButton(context),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: viewModel.isLoading ? null : () => viewModel.fetchProjects(),
        child: viewModel.isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text(
                'LİSTELE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: context.colors.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }

  Widget _buildFakeInput(BuildContext context, String value, IconData icon) {
    final isDark = context.theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.black26 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
        border: Border.all(
          color: context.colors.onSurface.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(
            icon,
            size: 20,
            color: context.colors.onSurface.withValues(alpha: 0.6),
          ),
        ],
      ),
    );
  }
}

/// [ProjectListItem] - Listedeki her bir proje kartı.
class ProjectListItem extends StatelessWidget {
  final String index;
  final String name;
  final String startDate;
  final String endDate;
  final VoidCallback onTap;

  const ProjectListItem({
    super.key,
    required this.index,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.normalValue,
        vertical: context.lowValue,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1E293B).withValues(alpha: 0.5)
            : Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
        border: Border.all(
          color: context.colors.onSurface.withValues(alpha: 0.08),
          width: 1.2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
        splashColor: context.colors.primary.withValues(alpha: 0.1),
        child: Padding(
          padding: EdgeInsets.all(context.lowValue),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isDark ? Colors.black26 : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadiusM,
                  ),
                ),
                child: Text(
                  index,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: context.colors.onSurface.withValues(alpha: 0.2),
                  ),
                ),
              ),
              SizedBox(width: context.normalValue),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colors.onSurface.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_formatDate(startDate)} - ${_formatDate(endDate)}',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colors.onSurface.withValues(alpha: 0.5),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Tarih formatlama yardımcısı (DD.MM.YYYY -> D MMMM YYYY)
  String _formatDate(String dateStr) {
    try {
      final parts = dateStr.split('.');
      if (parts.length != 3) return dateStr;
      final date = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
      return DateFormat('dd/MM/yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }
}
