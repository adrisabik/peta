import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_transfer/views/machine_transfer_view.dart';

class MachineTransferPage extends StatelessWidget {
  const MachineTransferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Transfer',
      ),
      body: const MachineTransferView(),
    );
  }
}
