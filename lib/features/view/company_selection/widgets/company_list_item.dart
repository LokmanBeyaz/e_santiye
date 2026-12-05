import 'package:flutter/material.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';
import 'package:e_santiye/core/models/company_model.dart';

class CompanyListItem extends StatelessWidget {
  final String index;
  final CompanyModel company;
  final bool isSelected;
  final VoidCallback onTap;

  const CompanyListItem({
    super.key,
    required this.index,
    required this.company,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.isTablet ? context.lowValue : context.normalValue,
        vertical: context.lowValue / 2,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? context.colors.primary.withValues(alpha: 0.05)
            : (isDark
                  ? const Color(0xFF1E293B).withValues(alpha: 0.5)
                  : Colors.white),
        borderRadius: BorderRadius.circular(
          context.radiusL,
        ), // Responsive Radius (L)
        border: Border.all(
          color: isSelected
              ? context.colors.primary
              : context.colors.onSurface.withValues(alpha: 0.30),
          width: isSelected ? 2.2 : 1.2,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: context.colors.primary.withValues(alpha: 0.15),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.05 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(context.radiusL),
        splashColor: context.colors.primary.withValues(alpha: 0.1),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.normalValue,
            vertical: context.lowValue,
          ),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildCompanyIndex(context),
              SizedBox(width: context.normalValue),
              Expanded(child: _buildCompanyDetails(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompanyIndex(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    final size = context.dynamicHeight(0.07).clamp(45.0, 52.0);

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected
            ? context.colors.primary
            : (isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.grey.shade200),
        borderRadius: BorderRadius.circular(context.radiusM),
        border: Border.all(
          color: context.colors.onSurface.withValues(alpha: 0.2),
          width: isSelected ? 2.2 : 1.2,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check_rounded, color: Colors.white, size: size * 0.4)
          : Text(
              index,
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: context.colors.onSurface.withValues(alpha: 0.6),
                fontSize: context.dynamicFontSize(20),
              ),
            ),
    );
  }

  Widget _buildCompanyDetails(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          company.kisaUnvan ?? 'Firma Adı Yok',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: context.colors.onSurface.withValues(alpha: 0.8),
            fontSize: context.dynamicFontSize(16),
          ),
        ),
        context.verticalSpaceXLow,
        Text(
          company.anaFirmaTanim ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colors.onSurface.withValues(alpha: 0.5),
            fontWeight: FontWeight.w500,
            fontSize: context.dynamicFontSize(12),
          ),
        ),
      ],
    );
  }
}
