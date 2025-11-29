import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_history_detail/views/machine_history_detail_view.dart';

class MachineHistoryDetailPage extends StatelessWidget {
  const MachineHistoryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'Minggu, 13 Sept 2025',
      ),
      body: const MachineHistoryDetailView(),
    );
  }
}
