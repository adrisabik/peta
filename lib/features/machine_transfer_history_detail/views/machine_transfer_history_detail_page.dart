import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_transfer_history_detail/views/machine_transfer_history_detail_view.dart';

class MachineTransferHistoryDetailPage extends StatelessWidget {
  const MachineTransferHistoryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'STPTRNR|092025|00012',
      ),
      body: const MachineTransferHistoryDetailView(),
    );
  }
}
