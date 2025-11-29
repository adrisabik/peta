import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_text.dart';
import 'package:peta_mobile/core/themes/app_color_scheme.dart';
import 'package:peta_mobile/main.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      textTheme: AppTextStyle.lightTextTheme(appColorScheme(context)),
      colorScheme: AppColorScheme.light,
      dividerColor: Colors.transparent,
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      textTheme: AppTextStyle.darkTextTheme(appColorScheme(context)),
      dividerColor: Colors.transparent,
    );
  }
}
