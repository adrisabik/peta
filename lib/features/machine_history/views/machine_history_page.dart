import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_history/views/machine_history_view.dart';

class MachineHistoryPage extends StatelessWidget {
  const MachineHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'History In/Out Machine',
      ),
      body:  const MachineHistoryView(),
    );
  }
}