import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NavigationItem extends StatelessWidget {
  final VoidCallback callback;
  final bool active;
  final String icon;

  const NavigationItem(
    this.callback,
    this.active,
    this.icon, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: callback,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            width: 28.0,
          ),
        ],
      ),
    );
  }
}
