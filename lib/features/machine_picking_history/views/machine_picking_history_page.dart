import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_picking_history/views/machine_picking_history_view.dart';

class MachinePickingHistoryPage extends StatelessWidget {
  final int pageIndex;

  const MachinePickingHistoryPage({super.key, this.pageIndex = 0});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Picking History',
      ),
      body: MachinePickingHistoryView(pageIndex: pageIndex),
    );
  }
}