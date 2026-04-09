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
        Container(
          height: context.dynamicHeight(0.12), // Ekran yüksekliğinin %12'si
          width: context.dynamicHeight(0.12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.radiusM), // Responsive Radius (M)
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(context.radiusM),
            child: Image.asset(
              AssetsConstants.logo1,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.handyman_rounded,
                color: context.colors.onPrimary,
                size: 40,
              ),
            ),
          ),
        ),
        SizedBox(height: context.normalValue),
        Text(
          'e-Şantiye',
          style: context.textTheme.headlineMedium?.copyWith(
            color: context.colors.onSurface,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: context.dynamicWidth(0.07).clamp(24, 32), // Responsive Font
          ),
        ),
        Text(
          'Dijital Şantiye Yönetimi',
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.onSurface.withOpacity(
              AppConstants.opacityMedium,
            ),
            fontSize: context.dynamicWidth(0.035).clamp(12, 16), // Responsive Font
          ),
        ),
      ],
    );
  }
}
