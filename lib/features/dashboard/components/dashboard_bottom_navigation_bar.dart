import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/themes/app_shadow.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/features/dashboard/components/navigation_item.dart';
import 'package:peta_mobile/main.dart';

class DashboardBottomNavigationBar extends StatelessWidget {
  const DashboardBottomNavigationBar(
    this.currentIndex,
    this.onTap, {
    super.key,
  });

  final int currentIndex;
  final void Function(int index) onTap;

  @override
  Widget build(BuildContext context) {
    return AppDefaultCard(
      padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      borderRadius: 12,
      shadow: appColorScheme(context).shadow3,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavigationItem(
            () {
              onTap(0);
            },
            currentIndex == 0,
            currentIndex == 0 ? AppAssets.homeIcon : AppAssets.homeDisableIcon,
          ),
          NavigationItem(
            () {
              onTap(1);
            },
            currentIndex == 1,
            currentIndex == 1 ? AppAssets.clipboardIcon : AppAssets.clipboardDisableIcon,
          ),
          NavigationItem(
            () {
              onTap(2);
            },
            currentIndex == 2,
            currentIndex == 2 ? AppAssets.arrowChangeIcon : AppAssets.arrowChangeDisableIcon,
          ),
          NavigationItem(
            () {
              onTap(3);
            },
            currentIndex == 3,
            currentIndex == 3 ? AppAssets.walletIcon : AppAssets.walletDisableIcon,
          ),
          NavigationItem(
            () {
              onTap(4);
            },
            currentIndex == 4,
            currentIndex == 4 ? AppAssets.mailIcon : AppAssets.mailDisableIcon,
          ),
        ],
      ),
    );
  }
}