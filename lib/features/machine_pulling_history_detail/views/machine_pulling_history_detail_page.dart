import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_pulling_history_detail/views/machine_pulling_history_detail_view.dart';

class MachinePullingHistoryDetailPage extends StatelessWidget {
  const MachinePullingHistoryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'STPPS|092025|00012',
      ),
      body: const MachinePullingHistoryDetailView(),
    );
  }
}
