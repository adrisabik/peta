import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class AppCheckbox extends StatefulWidget {
  final bool value;
  final Function(bool) onChanged;
  final double size;
  final bool isCircle;
  final Color? activeColor;

  const AppCheckbox(
    this.value,
    this.onChanged, {
    this.size = 24,
    this.isCircle = false,
    this.activeColor,
    super.key,
  });

  @override
  State<AppCheckbox> createState() => _AppCheckboxState();
}

class _AppCheckboxState extends State<AppCheckbox> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.size,
      width: widget.size,
      child: Checkbox(
        value: widget.value,
        checkColor: appColorScheme(context).surface,
        activeColor: widget.activeColor ?? appColorScheme(context).primary,
        shape: widget.isCircle ? const CircleBorder() : null,
        side: BorderSide(
          color: appColorScheme(context).outline,
          width: 2,
        ),
        onChanged: (value) {
          widget.onChanged(value!);
        },
      ),
    );
  }
}
