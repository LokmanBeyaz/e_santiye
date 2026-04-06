import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/project_model.dart';

import 'package:e_santiye/features/view_model/project_selection/project_selection_view_model.dart';

/// [ProjectFilterCard] - Tarih seçimi yapılan alan.
class ProjectFilterCard extends StatelessWidget {
  final ProjectSelectionViewModel viewModel;
  final VoidCallback onNavigate;
  const ProjectFilterCard({
    super.key,
    required this.viewModel,
    required this.onNavigate,
  });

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
                  hasError: viewModel.startDateErrorMessage != null,
                ),
              ),
              if (viewModel.startDateErrorMessage != null)
                _buildErrorText(context, viewModel.startDateErrorMessage!),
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
                  hasError: viewModel.endDateErrorMessage != null,
                ),
              ),
              if (viewModel.endDateErrorMessage != null)
                _buildErrorText(context, viewModel.endDateErrorMessage!),
            ],
          ),
          SizedBox(height: context.normalValue),
          // Proje Seçimi Dropdown
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel(context, 'PROJE SEÇİN'),
              _buildProjectDropdown(context),
              if (viewModel.projectErrorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8, left: 4),
                  child: Text(
                    viewModel.projectErrorMessage!,
                    style: TextStyle(
                      color: context.colors.error,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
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

  Widget _buildProjectDropdown(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Theme(
      data: context.theme.copyWith(
        canvasColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      ),
      child: DropdownButtonFormField<ProjectModel>(
        value: viewModel.selectedProject,
        hint: Text(
          'Proje Listesinden Seçin',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface.withValues(alpha: 0.4),
          ),
        ),
        isExpanded: true,
        decoration: InputDecoration(
          filled: true,
          fillColor: isDark ? Colors.black26 : Colors.grey.shade50,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
            borderSide: BorderSide(
              color: context.colors.onSurface.withValues(alpha: 0.1),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
            borderSide: BorderSide(
              color: context.colors.onSurface.withValues(alpha: 0.1),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
            borderSide: BorderSide(color: context.colors.primary, width: 1.5),
          ),
        ),
        items: viewModel.projects.map((project) {
          return DropdownMenuItem<ProjectModel>(
            value: project,
            child: Text(
              project.name,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList(),
        onChanged: viewModel.setSelectedProject,
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: viewModel.isLoading
            ? null
            : () {
                // View katmanında kontrol edilecek
                if (viewModel.validateAndGo()) {
                  onNavigate();
                }
              },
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
                'PROJEYE GİT',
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

  Widget _buildFakeInput(
    BuildContext context,
    String value,
    IconData icon, {
    bool hasError = false,
  }) {
    final isDark = context.theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.black26 : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
        border: Border.all(
          color: hasError
              ? context.colors.error
              : context.colors.onSurface.withValues(alpha: 0.1),
          width: hasError ? 1.5 : 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: hasError ? context.colors.error : null,
            ),
          ),
          Icon(
            icon,
            size: 20,
            color: hasError
                ? context.colors.error
                : context.colors.onSurface.withValues(alpha: 0.6),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorText(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4),
      child: Text(
        text,
        style: TextStyle(
          color: context.colors.error,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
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
