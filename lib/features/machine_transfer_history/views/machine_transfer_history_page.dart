import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/machine_transfer_history/views/machine_transfer_history_view.dart';

class MachineTransferHistoryPage extends StatelessWidget {
  final int pageIndex;

  const MachineTransferHistoryPage({super.key, this.pageIndex = 0});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.gradientAppBar(
        context,
        'Transfer History',
      ),
      body: MachineTransferHistoryView(pageIndex: pageIndex),
    );
  }
}
