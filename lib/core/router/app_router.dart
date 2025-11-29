import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/router/redirect_handler.dart';
import 'package:peta_mobile/core/router/stream_listenable.dart';
import 'package:peta_mobile/core/logics/authentication/authentication_cubit.dart';
import 'package:peta_mobile/features/splash/views/splash_page.dart';

// Import routes
import 'routes/auth_routes.dart';
import 'routes/dashboard_routes.dart';
import 'routes/profile_routes.dart';
import 'routes/machine_routes.dart';

class AppRouter {
  AppRouter._();

  static GoRouter create(BuildContext context) {
    final authCubit = context.read<AuthenticationCubit>();

    return GoRouter(
      initialLocation: AppRouterName.splash,
      debugLogDiagnostics: true,

      // Refresh router when auth changes
      refreshListenable: StreamListenable(authCubit.stream),

      // Redirect handler
      // redirect: (context, state) {
      //   final auth = authCubit.state;
      //   return RedirectHandler.handleRedirect(state, auth);
      // },

      // Redirect handler
      redirect: (context, state) => RedirectHandler.redirect(
        context,
        state,
        authCubit,
      ),

      routes: [
        // Public first (splash)
        GoRoute(
          path: AppRouterName.splash,
          builder: (_, __) => const SplashPage(),
        ),

        // Modular routes
        ...authRoutes,
        ...dashboardRoutes,
        ...profileRoutes,
        ...machineRoutes,
      ],
    );
  }
}
