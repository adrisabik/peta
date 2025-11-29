import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class AppDottedLine extends StatelessWidget {
  const AppDottedLine({super.key});

  @override
  Widget build(BuildContext context) {
    return DottedLine(
      lineThickness: 2.0,
      dashLength: 8.0,
      dashColor: appColorScheme(context).outlineVariant,
      dashGapLength: 8.0,
    );
  }
}
