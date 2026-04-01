import 'package:flutter/material.dart';
import 'package:e_santiye/core/constants/app_constants.dart';

/// [AppTheme] - Aydınlık ve Karanlık mod senkronize edilmiş tema.
class AppTheme {
  const AppTheme._();

  /// Karanlık Tema (Görsel 1'e göre)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        tertiary: AppColors.tertiary,
        onSurface: Colors.white.withValues(alpha: 0.9),
        surface: const Color(0xFF1E293B),
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,

      elevatedButtonTheme: _elevatedButtonTheme,
      inputDecorationTheme: _inputDecorationTheme(isDark: true),
    );
  }

  /// Aydınlık Tema (Görsel 2'ye göre)
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        tertiary: AppColors.tertiary,
        onSurface: AppColors.secondary,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: AppColors.neutral,

      elevatedButtonTheme: _elevatedButtonTheme,
      inputDecorationTheme: _inputDecorationTheme(isDark: false),
    );
  }

  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadiusPill),
          ),
          elevation: 8,
          shadowColor: AppColors.primary.withValues(alpha: 0.3),
        ),
      );

  static InputDecorationTheme _inputDecorationTheme({required bool isDark}) =>
      InputDecorationTheme(
        filled: true,
        fillColor: isDark
            ? const Color(0xFF1E293B).withValues(alpha: 0.35)
            : Colors.white.withValues(alpha: 0.8),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),
        border: _outlineInputBorder(isDark),
        enabledBorder: _outlineInputBorder(isDark),
        focusedBorder: _outlineInputBorder(isDark, isFocused: true),
        prefixIconColor: isDark
            ? Colors.white54
            : AppColors.secondary.withValues(alpha: 0.6),
        suffixIconColor: isDark
            ? Colors.white54
            : AppColors.secondary.withValues(alpha: 0.6),
      );

  static OutlineInputBorder _outlineInputBorder(
    bool isDark, {
    bool isFocused = false,
  }) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppConstants.borderRadiusPill),
    borderSide: BorderSide(
      color: isFocused
          ? AppColors.primary
          : (isDark
                ? Colors.white.withValues(alpha: 0.2)
                : AppColors.secondary.withValues(alpha: 0.15)),
      width: isFocused ? 1.8 : 1.2,
    ),
  );
}
