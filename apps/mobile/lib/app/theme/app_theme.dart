import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Light and dark Material 3 themes built from the central palette.
abstract final class AppTheme {
  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final ColorScheme colorScheme = isDark
        ? const ColorScheme(
            brightness: Brightness.dark,
            primary: AppColors.silver,
            onPrimary: AppColors.black,
            secondary: AppColors.metallicGrey,
            onSecondary: AppColors.black,
            surface: AppColors.coal,
            onSurface: AppColors.mist,
            surfaceContainerHighest: AppColors.graphite,
            onSurfaceVariant: AppColors.silver,
            outline: AppColors.metallicGrey,
            error: Color(0xFFFFB4AB),
            onError: AppColors.black,
          )
        : const ColorScheme(
            brightness: Brightness.light,
            primary: AppColors.graphite,
            onPrimary: AppColors.white,
            secondary: AppColors.metallicGrey,
            onSecondary: AppColors.white,
            surface: AppColors.white,
            onSurface: AppColors.black,
            surfaceContainerHighest: AppColors.silver,
            onSurfaceVariant: AppColors.graphite,
            outline: AppColors.metallicGrey,
            error: Color(0xFFBA1A1A),
            onError: AppColors.white,
          );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark ? AppColors.black : AppColors.mist,
      textTheme: AppTypography.textTheme(colorScheme.onSurface),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.black : AppColors.mist,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(160, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.35)),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline.withValues(alpha: 0.3),
      ),
    );
  }
}
