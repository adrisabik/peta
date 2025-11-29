import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_pulling_history/views/machine_pulling_history_view.dart';

class MachinePullingHistoryPage extends StatelessWidget {
  const MachinePullingHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Pulling History',
      ),
      body: const MachinePullingHistoryView(),
    );
  }
}
