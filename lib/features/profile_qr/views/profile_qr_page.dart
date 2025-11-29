import 'package:flutter/material.dart';
import 'package:peta_mobile/core/components/app_bar.dart';
import 'package:peta_mobile/features/profile_qr/views/profile_qr_view.dart';

class ProfileQrPage extends StatelessWidget {
  const ProfileQrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarComp.lightAppBar(
        context,
        'Barcode Profile',
      ),
      body: const ProfileQrView(),
    );
  }
}