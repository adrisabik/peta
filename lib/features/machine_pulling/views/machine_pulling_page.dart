import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_pulling/views/machine_pulling_view.dart';

class MachinePullingPage extends StatelessWidget {
  const MachinePullingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Pulling Stock',
      ),
      body: const MachinePullingView(),
    );
  }
}
