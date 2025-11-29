import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/features/dashboard/views/dashboard_page.dart';

final dashboardRoutes = [
  GoRoute(
    path: AppRouterName.dashboard,
    builder: (context, state) {
      final index = int.tryParse(state.uri.queryParameters['index'] ?? '0') ?? 0;
      return DashboardPage(pageIndex: index);
    },
  ),
];
