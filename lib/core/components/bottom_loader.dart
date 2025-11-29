import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class BottomLoader extends StatelessWidget {
  const BottomLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 1.5,
          color: appColorScheme(context).primary,
        ),
      ),
    );
  }
}
