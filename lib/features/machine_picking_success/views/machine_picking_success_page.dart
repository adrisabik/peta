import 'package:flutter/material.dart';
import 'package:peta_mobile/features/machine_picking_success/views/machine_picking_success_view.dart';

class MachinePickingSuccessPage extends StatelessWidget {
  const MachinePickingSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: const MachinePickingSuccessView(),
    );
  }
}
