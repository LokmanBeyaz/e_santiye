import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/assets_constants.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo (Boyut Master UI standartlarına göre artırıldı)
        SizedBox(
          height: context.dynamicHeight(0.12),
          width: context.dynamicHeight(0.12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(context.radiusM),
            child: Image.asset(
              AssetsConstants.logo1,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.handyman_rounded,
                color: context.colors.onPrimary,
                size: context.dynamicHeight(0.05),
              ),
            ),
          ),
        ),
        context.verticalSpaceNormal,
        Text(
          'e-Şantiye',
          style: context.textTheme.headlineMedium?.copyWith(
            color: context.colors.onSurface,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: context.dynamicFontSize(context.isTablet ? 32 : 28),
          ),
        ),
        Text(
          'Dijital Şantiye Yönetimi',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface.withValues(
              alpha: AppConstants.opacityMedium,
            ),
            fontSize: context.dynamicFontSize(context.isTablet ? 18 : 16),
          ),
        ),
      ],
    );
  }
}
