import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/features/profile/views/profile_page.dart';
import 'package:peta_mobile/features/profile_qr/views/profile_qr_page.dart';

final profileRoutes = [
  GoRoute(
    path: AppRouterName.profile,
    builder: (_, __) => const ProfilePage(),
  ),
  GoRoute(
    path: AppRouterName.profileQr,
    builder: (_, __) => const ProfileQrPage(),
  ),
];
