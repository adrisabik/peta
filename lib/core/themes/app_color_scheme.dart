import 'package:flutter/material.dart';

class AppColorScheme {
  static const light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF696CFF),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE7E7FF),
    onPrimaryContainer: Color(0xFF021A71),

    secondary: Color(0xFF006FB7),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE3E4FF),
    onSecondaryContainer: Color(0xFF070A4B),

    tertiary: Color(0xFFFFB300),
    onTertiary: Color(0xFF1A1300),
    tertiaryContainer: Color(0xFFFFF3CF),
    onTertiaryContainer: Color(0xFF6B5000),

    error: Color(0xFFDC2626),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFE4E4),
    onErrorContainer: Color(0xFF620000),

    outline: Color(0xFFC9C6C6),
    outlineVariant: Color(0xFFE2E2E4),

    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF1A1B1F),
    surfaceContainerHighest: Color(0xFFE9EAFF),
    onSurfaceVariant: Color(0xFF5A5C75),

    inverseSurface: Color(0xFF1A1B1F),
    onInverseSurface: Color(0xFFEDEEFF),

    surfaceBright: Color(0xFFF7F7F7),
    surfaceDim: Color(0xFF9CA3AF),
  );

  static const dark = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF397351),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFF5FFF9),
    onPrimaryContainer: Color(0xFF153622),
    secondary: Color(0xFF008C4B),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFECFFF3),
    onSecondaryContainer: Color(0xFF004B1C),
    tertiary: Color(0xFFFEBC04),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFFBCE),
    onTertiaryContainer: Color(0xFFCA8A04),
    error: Color(0xFFDC2626),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFF4F4),
    onErrorContainer: Color(0xFF620000),
    outline: Color(0xFFC9C6C6),
    outlineVariant: Color(0xFFF4F4F5),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF191C20),
    surfaceContainerHighest: Color(0xFFEAF2FF),
    onSurfaceVariant: Color(0xFF0B1C12),
    inverseSurface: Color(0xFF0D2215),
    onInverseSurface: Color(0xFFEFF5F1),
    surfaceBright: Color(0xFFF8F9FF),
    surfaceDim: Color(0xFF9CA3AF),
  );
}


extension GradientTheme on ColorScheme {
  LinearGradient get primaryGradient => LinearGradient(
        colors: [
          onPrimaryContainer,
          primaryContainer,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
  LinearGradient get primaryBackgroundGradient => LinearGradient(
        colors: [
          onPrimaryContainer,
          surface.withValues(alpha: 0),
          onPrimaryContainer,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
}