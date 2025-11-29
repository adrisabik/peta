import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/features/reset_password/views/reset_password_page.dart';
import 'package:peta_mobile/features/login/views/login_page.dart';
import 'package:peta_mobile/features/onboard/views/onboard_page.dart';
import 'package:peta_mobile/features/forgot_password/views/forgot_password_page.dart';
import 'package:peta_mobile/features/otp_password/views/otp_password_page.dart';

final authRoutes = [
  GoRoute(
    path: AppRouterName.onboard,
    builder: (_, __) => const OnboardPage(),
  ),
  GoRoute(
    path: AppRouterName.login,
    builder: (_, __) => const LoginPage(),
  ),
  GoRoute(
    path: AppRouterName.forgotPassword,
    builder: (_, __) => const ForgotPasswordPage(),
  ),
  GoRoute(
    path: '${AppRouterName.otpPassword}/:email',
    builder: (context, state) {
      final email = state.pathParameters['email']!;
      return OtpPasswordPage(email: email);
    },
  ),
  GoRoute(
    path: AppRouterName.resetPassword,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>?;
      return ResetPasswordPage(
        userId: extra?['userId'],
        resetToken: extra?['resetToken'],
      );
    },
  ),
];
