import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/components/app_button.dart';
import 'package:peta_mobile/core/components/app_dialog.dart';
import 'package:peta_mobile/features/coming_soon/views/coming_soon_widget.dart';
import 'package:peta_mobile/features/dashboard/components/dashboard_bottom_navigation_bar.dart';
import 'package:peta_mobile/features/dashboard/logics/dashboard_bottom_nav_cubit.dart';
import 'package:peta_mobile/features/home/views/home_page.dart';
import 'package:peta_mobile/features/machine_stock/views/machine_stock_page.dart';
import 'package:peta_mobile/features/profile/views/profile_page.dart';

class DashboardPage extends StatefulWidget {
  final int pageIndex;

  const DashboardPage({this.pageIndex = 0, super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Widget> currentScreenList = const [
    HomePage(), 
    ComingSoonWidget(),
    MachineStockPage(),
    ComingSoonWidget(),
    ProfilePage(),
  ];

  final PageStorageBucket bucket = PageStorageBucket();

  @override
  void initState() {
    super.initState();
    context.read<DashboardBottomNavCubit>().changeIndex(widget.pageIndex);
  }

  Future<bool> showModalExit(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AppDialog(
          label: 'Exit App',
          description: 'Are you sure you want to exit the app?',
          actions: [
            Expanded(
              child: AppButton(
                label: 'Cancel',
                onTap: () {
                  Navigator.of(context).pop(false);
                },
                type: AppButtonType.secondary,
                size: AppButtonSize.medium,
                isFullWidth: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: 'Exit',
                onTap: () {
                  Navigator.of(context).pop(true);
                },
                type: AppButtonType.error,
                size: AppButtonSize.medium,
                isFullWidth: true,
              ),
            ),
          ],
        );
      },
    ).then((value) => value ?? false);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBottomNavCubit, int>(
      builder: (context, state) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;

            final shouldExit = await showModalExit(context);

            if (shouldExit) {
              SystemNavigator.pop();
            }
          },
          child: Scaffold(
            body: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                PageStorage(bucket: bucket, child: currentScreenList[state]),
                DashboardBottomNavigationBar(state, (index) {
                  context.read<DashboardBottomNavCubit>().changeIndex(index);
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}
