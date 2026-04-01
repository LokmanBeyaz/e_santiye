import 'package:flutter/material.dart';

/// [AppConstants] - Uygulama genelinde kullanılan tasarım sabitleri.
/// 
/// Neden? 
/// "Hard-coded" değerleri (16, 24, 0.1 vb.) tek merkezde toplayarak 
/// tasarımda tutarlılık sağlamak için.
class AppConstants {
  const AppConstants._();

  // Border Radius
  static const double borderRadiusL = 28.0;
  static const double borderRadiusM = 20.0;
  static const double borderRadiusS = 16.0;
  static const double borderRadiusPill = 100.0; 
  
  static const double borderRadiusSmall = 12.0;
  static const double borderRadiusMedium = 16.0;
  static const double borderRadiusLarge = 24.0;

  // Spacing
  static const double paddingL = 24.0;
  static const double paddingM = 20.0;
  static const double paddingS = 16.0;

  // Glassmorphism default
  static const double blurSigma = 15.0;
  static const double glassOpacity = 0.1;
  static const double glassBorderOpacity = 0.2;

  // Opacity Constants
  static const double opacityHigh = 0.9;
  static const double opacityMedium = 0.7;
  static const double opacityLow = 0.4;
  static const double opacityHint = 0.2;
}

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFFFF5722);
  static const Color secondary = Color(0xFF455A64);
  static const Color tertiary = Color(0xFF009AD8);
  static const Color neutral = Color(0xFFF5F7F8);

  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color overlayColor = Colors.black;
}
