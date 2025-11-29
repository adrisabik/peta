import 'package:flutter/material.dart';

extension AppShadows on ColorScheme {
  /// ☁️ Elevation shadow 1 — card, small container
  List<BoxShadow> get shadow1 => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.08),
          blurRadius: 3,
          offset: const Offset(0, 1),
        ),
        BoxShadow(
          color: surfaceTint.withValues(alpha: 0.10),
          blurRadius: 1,
          offset: const Offset(0, 1),
        ),
      ];

  /// 🌤️ Elevation shadow 2 — button hover, menu, small popup
  List<BoxShadow> get shadow2 => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.10),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
        BoxShadow(
          color: surfaceTint.withValues(alpha: 0.12),
          blurRadius: 2,
          offset: const Offset(0, 2),
        ),
      ];

  /// 🌥️ Elevation shadow 3 — FAB, active card
  List<BoxShadow> get shadow3 => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.12),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: surfaceTint.withValues(alpha: 0.14),
          blurRadius: 3,
          offset: const Offset(0, 3),
        ),
      ];

  /// 🌆 Elevation shadow 4 — modal, elevated surface
  List<BoxShadow> get shadow4 => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.14),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: surfaceTint.withValues(alpha: 0.16),
          blurRadius: 4,
          offset: const Offset(0, 4),
        ),
      ];

  /// 🌑 Elevation shadow 5 — app bar, drawer
  List<BoxShadow> get shadow5 => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.16),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
        BoxShadow(
          color: surfaceTint.withValues(alpha: 0.18),
          blurRadius: 6,
          offset: const Offset(0, 6),
        ),
      ];
}
