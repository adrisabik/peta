import 'package:flutter/material.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class AppEmptyData extends StatelessWidget {
  final String title;
  final bool isCenter;
  final String image;
  final IconData? icon;

  const AppEmptyData(
    this.title, {
    this.image = AppAssets.appIcon,
    this.icon,
    this.isCenter = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          isCenter ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        _buildImage(context),
        const SizedBox(height: 16.0),
        Text(
          title,
          textAlign: TextAlign.center,
          style: appTextTheme(context).titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }

  Widget _buildImage(BuildContext context) {
    if (icon != null) {
      return Container(
        width: 84.0,
        height: 84.0,
        decoration: BoxDecoration(
          color: appColorScheme(context).primaryContainer,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon!,
          size: 42.0,
          color: appColorScheme(context).onPrimaryContainer,
        ),
      );
    }

    return Container(
      width: 84.0,
      height: 84.0,
      decoration: BoxDecoration(
        color: appColorScheme(context).surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        Icons.inventory_2_outlined,
        size: 42.0,
        color: appColorScheme(context).outline,
      ),
    );
  }
}
