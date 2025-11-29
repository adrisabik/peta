import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/logics/authentication/authentication_cubit.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // Timer(const Duration(seconds: 2), () {
    //   if (mounted) {
    //     context.go(AppRouterName.onboard);
    //   }
    // });
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      final auth = context.read<AuthenticationCubit>().state;

      if (auth.status == AuthenticationStatus.authenticated) {
        context.go(AppRouterName.dashboard);
      } else {
        context.go(AppRouterName.onboard);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: appColorScheme(context).surface,
        child: Center(
          child: SvgPicture.asset(
            AppAssets.appIcon,
            width: context.screenWidth * 0.5,
          ),
        ),
      ),
    );
  }
}
