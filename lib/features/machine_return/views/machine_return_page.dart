import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_return/views/machine_return_view.dart';

class MachineReturnPage extends StatelessWidget {
  const MachineReturnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Return',
      ),
      body: const MachineReturnView(),
    );
  }
}
