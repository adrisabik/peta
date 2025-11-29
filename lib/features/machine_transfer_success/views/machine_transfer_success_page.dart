import 'package:flutter/material.dart';
import 'package:peta_mobile/features/machine_transfer_success/views/machine_transfer_success_view.dart';

class MachineTransferSuccessPage extends StatelessWidget {
  const MachineTransferSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: MachineTransferSuccessView(),
    );
  }
}
