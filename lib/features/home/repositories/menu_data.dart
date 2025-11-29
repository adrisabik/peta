import 'package:flutter/material.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MenuData {
  final String title;
  final String subtitle;
  final String icon;
  final int value;
  final Color bgColor;
  final VoidCallback onTap;

  MenuData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.bgColor,
    required this.onTap,
  });
}

List<MenuData> listMenuData(context) => [
  MenuData(
    title: "Open",
    subtitle: "VO",
    icon: AppAssets.locationAddIcon,
    value: 20,
    bgColor: appColorScheme(context).secondary,
    onTap: () {},
  ),
  MenuData(
    title: "Done",
    subtitle: "VO",
    icon: AppAssets.locationTickIcon,
    value: 10,
    bgColor: appColorScheme(context).tertiary,
    onTap: () {},
  ),
  MenuData(
    title: "Machine",
    subtitle: "On Hand",
    icon: AppAssets.edcIcon,
    value: 3,
    bgColor: appColorScheme(context).primary,
    onTap: () {},
  ),
  MenuData(
    title: "Product",
    subtitle: "On Hand",
    icon: AppAssets.cableIcon,
    value: 5,
    bgColor: appColorScheme(context).secondary,
    onTap: () {},
  ),
];