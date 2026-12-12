import 'package:flutter/material.dart';

/// Central typography scale for IRONLIFE.
///
/// No custom font files are bundled yet; when brand fonts are approved
/// they can be registered in pubspec.yaml and applied here only.
abstract final class AppTypography {
  static TextTheme textTheme(Color color) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        letterSpacing: 2,
        color: color,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: color,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: color,
      ),
      bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: color),
      bodyMedium: TextStyle(fontSize: 14, height: 1.5, color: color),
      labelLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
}
