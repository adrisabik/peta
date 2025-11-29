import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.onboardBackground),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                appColorScheme(context).onPrimaryContainer.withValues(alpha: 0.9),
                appColorScheme(context).primary.withValues(alpha: 0.05),
                appColorScheme(context).onPrimaryContainer.withValues(alpha: 0.9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: context.screenHeight * 0.05),
              SvgPicture.asset(
                AppAssets.appWhiteIcon,
                width: context.screenWidth * 0.45,
              ),
              Spacer(),
              Text(
                'Secure, Fast,',
                textAlign: TextAlign.start,
                style: appTextTheme(context).headlineLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: appColorScheme(context).surface,
                ),
              ),
              Text(
                'and Smart Solution',
                textAlign: TextAlign.start,
                style: appTextTheme(context).headlineLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: appColorScheme(context).surface,
                ),
              ),
              const SizedBox(height: 40.0),
              AppButton(
                label: 'Masuk',
                onTap: () {
                  context.push(AppRouterName.login);
                },
                type: AppButtonType.transparent,
                size: AppButtonSize.large,
                isFullWidth: true,
                isShadow: false,
              ),
              SizedBox(height: context.screenHeight * 0.04),
            ],
          ),
        ),
      ],
    );
  }
}