import 'package:flutter/material.dart';
import 'package:peta_mobile/features/machine_pulling_success/views/machine_pulling_success_view.dart';

class MachinePullingSuccessPage extends StatelessWidget {
  const MachinePullingSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: MachinePullingSuccessView(),
    );
  }
}
