import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/logics/authentication/authentication_cubit.dart';
import 'package:peta_mobile/core/router/router_guard.dart';

class RedirectHandler {
  // Store the last processed authentication status
  static AuthenticationStatus? _lastAuthStatus;

  static String? redirect(
    BuildContext context,
    GoRouterState state,
    AuthenticationCubit authCubit,
  ) {
    final auth = authCubit.state;

    print('====== Current Auth Status: ${auth.status} ======');
    print('====== Last Auth Status: $_lastAuthStatus ======');
    
    // If status hasn't changed, don't redirect
    if (_lastAuthStatus == auth.status) {
      print('====== No status change, skipping redirect ======');
      return null;
    }

    final location = state.matchedLocation;
    String? redirectPath;

    // 1. Initial → splash
    if (auth.status == AuthenticationStatus.initial) {
      redirectPath = AppRouterName.splash;
    }
    // 2. Belum login → hanya redirect jika akses protected page
    else if (auth.status != AuthenticationStatus.authenticated) {
      if (RouteGuard.isProtected(location)) {
        redirectPath = AppRouterName.onboard;
      }
    }
    // 3. Sudah login → redirect ke dashboard jika di halaman auth
    else if (auth.status == AuthenticationStatus.authenticated) {
      // Only redirect to dashboard if currently on auth pages
      if (location == AppRouterName.splash ||
          location == AppRouterName.onboard ||
          location == AppRouterName.login ||
          location == AppRouterName.forgotPassword ||
          location == AppRouterName.otpPassword) {
        redirectPath = AppRouterName.dashboard;
      }
    }

    // Update last status only if we're actually redirecting
    if (redirectPath != null) {
      _lastAuthStatus = auth.status;
      print('====== Redirecting to: $redirectPath ======');
    }

    return redirectPath;
  }

//   // Legacy method for backward compatibility
//   static String? handleRedirect(
//     GoRouterState state,
//     AuthenticationState auth,
//   ) {
//     print('====== Auth Status: ${auth.status} ======');
//     final location = state.matchedLocation;

//     // 1. Initial → splash
//     if (auth.status == AuthenticationStatus.initial) {
//       return AppRouterName.splash;
//     }

//     // 2. Belum login → hanya redirect jika akses protected page
//     if (auth.status != AuthenticationStatus.authenticated) {
//       if (RouteGuard.isProtected(location)) {
//         return AppRouterName.onboard;
//       }
//       return null;
//     }

//     // 3. Sudah login → tidak boleh masuk login page
//     if (auth.status == AuthenticationStatus.authenticated) {
//       return AppRouterName.dashboard;
//     }

//     // 4. Tidak redirect
//     return null;
//   }

//   // Reset the handler state (useful for testing or logout)
//   static void reset() {
//     _lastAuthStatus = null;
//   }
}
