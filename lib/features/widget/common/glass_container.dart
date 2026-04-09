import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:e_santiye/core/extensions/responsive_helper.dart';

/// [GlassContainer] - Projedeki Glassmorphism efektini tek merkezden yöneten atomik widget.
///
/// Neden?
/// ThemeExtension gibi karmaşık yapılar yerine, tasarım mantığını bu widget içinde
/// kapsülleyerek (Encapsulation) kullanımı daha kolay hale getirdik.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius,
    this.padding,
    this.width,
    this.height,
  });

  final Widget child;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;

    // Renkleri burada merkezi olarak belirliyoruz (Aydınlık/Karanlık uyumlu)
    final glassColor = isDark
        ? const Color(0xFF1E293B).withValues(
            alpha: 0.5,
          ) // %50 Şeffaflık (Modern Dark)
        : Colors.white.withValues(alpha: 0.7); // %70 Şeffaflık (Soft Light)

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.2)
        : AppColors.secondary.withValues(alpha: 0.15);

    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: glassColor,
        borderRadius: BorderRadius.circular(
          borderRadius ?? context.radiusL * 1.5, // Responsive Radius (L * 1.5)
        ),
        border: Border.all(
          color: borderColor.withValues(alpha: 0.15),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: context.colors.onSurface.withValues(alpha: 0.1),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: child,
    );
  }
}
