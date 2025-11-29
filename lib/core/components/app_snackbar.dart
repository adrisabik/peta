import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

enum SnackBarType { success, danger, info }

class AppSnackBar {
  static void show(
    BuildContext context,
    String message, {
    SnackBarType type = SnackBarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final scheme = appColorScheme(context);
    final textTheme = appTextTheme(context);

    Color color;
    Color bgColor;
    IconData icon;

    switch (type) {
      case SnackBarType.success:
        color = scheme.primary;
        bgColor = scheme.primaryContainer;
        icon = Icons.check_circle;
        break;
      case SnackBarType.danger:
        color = scheme.error;
        bgColor = scheme.errorContainer;
        icon = Icons.error;
        break;
      case SnackBarType.info:
        color = scheme.tertiary;
        bgColor = scheme.tertiaryContainer;
        icon = Icons.info;
        break;
    }

    final snackBar = SnackBar(
      duration: duration,
      backgroundColor: bgColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodySmall?.copyWith(
                color: scheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  static void showSuccess(BuildContext context, String message) {
    show(context, message, type: SnackBarType.success);
  }

  static void showDanger(BuildContext context, String message) {
    show(context, message, type: SnackBarType.danger);
  }

  static void showInfo(BuildContext context, String message) {
    show(context, message, type: SnackBarType.info);
  }
}
