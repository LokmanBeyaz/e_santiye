import 'package:e_santiye/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

extension ResponsiveHelper on BuildContext {
  // Ekran Boyutları
  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  // Dinamik Değerler (Ekran yüzdesine göre)
  double dynamicWidth(double val) => width * val;
  double dynamicHeight(double val) => height * val;

  // --- Responsive Radius (Cihaza göre dengeli köşeler) ---
  // Tablette mobilden biraz daha büyük ama ekran genişliğine göre kontrolsüz büyümeyen yapı.
  double get radiusS => AppConstants.radiusS * (isMobile ? 1.0 : 1.25);
  double get radiusM => AppConstants.radiusM * (isMobile ? 1.0 : 1.25);
  double get radiusL => AppConstants.radiusL * (isMobile ? 1.0 : 1.25);
  double get radiusPill => AppConstants.radiusPill;

  // --- Dynamic Spacing (Padding/Margin Values) ---
  double get lowValue => isMobile ? height * 0.010 : height * 0.012;
  double get xLowValue => lowValue * 0.25;
  double get normalValue => isMobile ? height * 0.02 : height * 0.025;
  double get mediumValue => isMobile ? height * 0.04 : height * 0.045;
  double get highValue => isMobile ? height * 0.1 : height * 0.08;

  // --- Dynamic SizedBox Helpers ---
  Widget get verticalSpaceXLow => SizedBox(height: xLowValue);
  Widget get verticalSpaceLow => SizedBox(height: lowValue);
  Widget get verticalSpaceNormal => SizedBox(height: normalValue);
  Widget get verticalSpaceMedium => SizedBox(height: mediumValue);

  Widget get horizontalSpaceLow => SizedBox(width: lowValue);
  Widget get horizontalSpaceNormal => SizedBox(width: normalValue);

  // --- Dynamic Text Scaling ---
  double dynamicFontSize(double baseSize) {
    if (isDesktop) return baseSize * 1.3;
    if (isTablet) return baseSize * 1.2;
    return baseSize;
  }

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
