import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_picking/views/machine_picking_view.dart';

class MachinePickingPage extends StatelessWidget {
  const MachinePickingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Picking Machine',
      ),
      body: const MachinePickingView(),
    );
  }
}