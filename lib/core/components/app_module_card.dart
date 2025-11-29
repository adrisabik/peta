import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class AppModuleCard extends StatelessWidget {
  const AppModuleCard(
    this.name,
    this.icon,
    this.onTap, {
    this.width,
    this.height,
    this.isLocalAsset = true,
    this.bgColor,
    this.isBorder = false,
    super.key,
  });

  final String name;
  final String icon;
  final double? width;
  final double? height;
  final void Function() onTap;
  final bool isLocalAsset;
  final Color? bgColor;
  final bool isBorder;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 8.0,
          horizontal: 8.0,
        ),
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          border: isBorder
              ? Border.all(color: appColorScheme(context).outlineVariant)
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            isLocalAsset
                ? Flexible(
                    flex: 5,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        color: bgColor ?? appColorScheme(context).surface,
                      ),
                      child: Image.asset(
                        icon,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                : Flexible(
                    flex: 5,
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.0),
                          color: appColorScheme(context).surface,
                        ),
                        child: Image.asset(
                          icon,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
            const SizedBox(height: 6.0),
            Flexible(
              flex: 2,
              child: Text(
                name,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: appTextTheme(context).labelMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
