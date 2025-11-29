import 'package:peta_mobile/core/router/app_router_name.dart';

class RouteGuard {
  static const publicRoutes = {
    AppRouterName.splash,
    AppRouterName.onboard,
    AppRouterName.login,
    AppRouterName.forgotPassword,
    AppRouterName.otpPassword,
    AppRouterName.resetPassword,
  };

  // static bool isPublic(String location) {
  //   return publicRoutes.contains(location);
  // }
  
  static bool isPublic(String location) {
    // Check if location starts with any public route
    return publicRoutes.any((route) => location.startsWith(route));
  }

  static bool isProtected(String location) {
    return !isPublic(location);
  }
}
