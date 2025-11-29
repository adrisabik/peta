import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/scanner/logics/scanner_cubit.dart';
import 'scanner_overlay.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerView extends StatelessWidget {
  const ScannerView({super.key});

  bool is1D(List allowedFormats) {
    return allowedFormats.contains(BarcodeFormat.code128) ||
        allowedFormats.contains(BarcodeFormat.code39) ||
        allowedFormats.contains(BarcodeFormat.code93) ||
        allowedFormats.contains(BarcodeFormat.codebar);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ScannerCubit>();
    final oneD = is1D(cubit.allowedFormats);

    final helperText = oneD
        ? "Arahkan barcode ke dalam area"
        : "Arahkan QR Code ke dalam kotak";

    return BlocConsumer<ScannerCubit, ScannerState>(
      listener: (context, state) {
        if (state.status.isSuccessSubmit && state.scannerData != null) {
          Navigator.pop(context, state.scannerData!.value);
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            MobileScanner(
              controller: cubit.cameraController,
              onDetect: cubit.onDetect,
              
            ),
            Positioned.fill(
              child: ScannerOverlay(
                is1D: oneD,
                helperText: helperText,
              ),
            ),
          ],
        );
      },
    );
  }
}
