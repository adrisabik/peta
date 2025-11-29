import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:peta_mobile/core/components/app_appear_animation.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class ComingSoonWidget extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;

  const ComingSoonWidget({
    super.key,
    this.icon = AppAssets.rocketIllustration,
    this.title = 'Fitur Dalam Pengembangan',
    this.subtitle = 'Segera Hadir di Aplikasi Kami',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppAppearAnimation(
              child: SvgPicture.asset(
                icon,
                width: context.screenWidth * 0.6,
                height: context.screenWidth * 0.6,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: appTextTheme(context).titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: appColorScheme(context).onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: appColorScheme(context).surfaceDim,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
