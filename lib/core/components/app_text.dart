import 'package:flutter/material.dart';
import 'package:peta_mobile/core/injections/injection.dart';

const defaultFontFamily = Injection.fontFamily;

class AppTextStyle {
  // Light Text Theme
  static TextTheme lightTextTheme(ColorScheme colorScheme) => TextTheme(
        displayLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 57.0,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 45.0,
          fontWeight: FontWeight.w700,
        ),
        displaySmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 36.0,
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 32.0,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 28.0,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 24.0,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 22.0,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
        titleMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 20.0,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
        titleSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
        ),
        bodyLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 18.0,
        ),
        bodyMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 16.0,
        ),
        bodySmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 14.0,
        ),
        labelLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 14.0,
        ),
        labelMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 12.0,
        ),
        labelSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.onSurface,
          fontSize: 10.0,
        ),
      );
  // Dark Text Theme
  static TextTheme darkTextTheme(ColorScheme colorScheme) => TextTheme(
        displayLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 57.0,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 45.0,
          fontWeight: FontWeight.w700,
        ),
        displaySmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 36.0,
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 32.0,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 28.0,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 24.0,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 22.0,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 16.0,
        ),
        bodyMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 14.0,
        ),
        bodySmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 12.0,
        ),
        labelLarge: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 14.0,
        ),
        labelMedium: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 12.0,
        ),
        labelSmall: TextStyle(
          fontFamily: defaultFontFamily,
          color: colorScheme.surface,
          fontSize: 11.0,
        ),
      );
}
