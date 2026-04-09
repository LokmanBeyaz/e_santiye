import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

extension ResponsiveHelper on BuildContext {
  // Ekran Boyutları
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  // Dinamik Değerler (Ekran yüzdesine göre)
  double dynamicWidth(double val) => width * val;
  double dynamicHeight(double val) => height * val;

  // Padding Değerleri
  double get lowValue => height * 0.01;
  double get normalValue => height * 0.02;
  double get mediumValue => height * 0.04;
  double get highValue => height * 0.1;

  // Responsive Radius (Cihaza göre ölçeklenen köşeler)
  double get radiusS =>
      isMobile ? AppConstants.radiusS : AppConstants.radiusS * 1.5;
  double get radiusM =>
      isMobile ? AppConstants.radiusM : AppConstants.radiusM * 1.5;
  double get radiusL =>
      isMobile ? AppConstants.radiusL : AppConstants.radiusL * 1.5;
  double get radiusPill => AppConstants.radiusPill;

  // Breakpoints
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1200;
  bool get isDesktop => width >= 1200;
}

/// Temaya kolay erişim için extension.
extension ThemeExtensionHelper on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colors => theme.colorScheme;
}
