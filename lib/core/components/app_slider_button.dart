import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';
import 'package:slide_to_act/slide_to_act.dart';

class AppSliderButton extends StatelessWidget {
  final String text;
  final VoidCallback onSubmit;

  const AppSliderButton({super.key, required this.text, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return SlideAction(
      height: 56,
      sliderButtonIconSize: 24,
      sliderButtonIconPadding: 10,
      borderRadius: 30,
      elevation: 0,
      innerColor: appColorScheme(context).surface,
      outerColor: appColorScheme(context).primary,
      sliderRotate: false,
      text: text,
      textStyle: appTextTheme(context).bodyLarge?.copyWith(
        color: appColorScheme(context).onPrimary,
        fontWeight: FontWeight.w600,
      ),
      sliderButtonIcon: Icon(
        Icons.arrow_forward,
        color: appColorScheme(context).primary,
      ),
      onSubmit: () {
        onSubmit();

        return;
      },
    );
  }
}