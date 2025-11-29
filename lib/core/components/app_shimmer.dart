import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {
  final double? height, width, rounded;
  final EdgeInsetsGeometry? margin;
  const AppShimmer(
    this.height,
    this.width,
    this.rounded, {
    this.margin,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appColorScheme(context).outlineVariant,
      highlightColor: appColorScheme(context).outline,
      child: Container(
        height: height ?? 30,
        width: width ?? 100,
        margin: margin ?? const EdgeInsets.only(bottom: 3.0),
        decoration: BoxDecoration(
          color: appColorScheme(context).surface,
          borderRadius: BorderRadius.circular(rounded ?? 0),
        ),
      ),
    );
  }
}
