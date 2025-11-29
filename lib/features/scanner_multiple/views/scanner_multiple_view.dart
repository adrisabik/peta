import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:peta_mobile/features/scanner_multiple/logics/scanner_multiple_cubit.dart';

import 'scanner_multiple_highlight.dart';

class ScannerMultipleView extends StatefulWidget {
  final bool scan1D;
  final String helperText;

  const ScannerMultipleView({
    super.key,
    required this.scan1D,
    required this.helperText,
  });

  @override
  State<ScannerMultipleView> createState() => _ScannerMultipleViewState();
}

class _ScannerMultipleViewState extends State<ScannerMultipleView> {
  late MobileScannerController cameraController;

  @override
  void initState() {
    super.initState();
    cameraController = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
      formats: widget.scan1D
          ? [
              BarcodeFormat.code128,
            BarcodeFormat.code39,
            BarcodeFormat.code93,
            BarcodeFormat.codebar,
          ]
        : BarcodeFormat.values,
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// ===========================
        /// CAMERA PREVIEW
        /// ===========================
        MobileScanner(
          controller: cameraController,
          onDetect: (capture) {
            context.read<ScannerMultipleCubit>().onDetect(capture);
          },
        ),

        /// ===========================
        /// BARCODE HIGHLIGHT
        /// ===========================
        BlocBuilder<ScannerMultipleCubit, ScannerMultipleState>(
          builder: (context, state) {
            if (state.detectedBarcodes.isEmpty || state.imageSize == null) {
              return const SizedBox.shrink();
            }

            return ScannerMultipleHighlight(
              barcodes: state.detectedBarcodes,
              imageSize: state.imageSize,
              onTap: (barcode) {
                Navigator.pop(context, barcode.rawValue);
              },
            );
          },
        ),

        /// ===========================
        /// OVERLAY SCANNER
        /// ===========================
        // ScannerMultipleOverlay(
        //   is1D: widget.scan1D,
        //   helperText: widget.helperText,
        // ),

        /// ===========================
        /// BUTTON TOMBOL FLASH / EXIT
        /// ===========================
        // Positioned(
        //   top: 40,
        //   left: 16,
        //   child: GestureDetector(
        //     onTap: () => Navigator.pop(context),
        //     child: Container(
        //       padding: const EdgeInsets.all(10),
        //       decoration: BoxDecoration(
        //         color: Colors.black.withOpacity(0.4),
        //         shape: BoxShape.circle,
        //       ),
        //       child: const Icon(Icons.arrow_back, color: Colors.white),
        //     ),
        //   ),
        // ),

        // Positioned(
        //   top: 40,
        //   right: 16,
        //   child: StatefulBuilder(
        //     builder: (context, setState) {
        //       return GestureDetector(
        //         onTap: () async {
        //           await cameraController.toggleTorch();
        //           setState(() {}); // refresh UI
        //         },
        //         child: Container(
        //           padding: const EdgeInsets.all(10),
        //           decoration: BoxDecoration(
        //             color: Colors.black.withOpacity(0.4),
        //             shape: BoxShape.circle,
        //           ),
        //           child: Icon(
        //             (cameraController.torchEnabled ?? false)
        //                 ? Icons.flash_on
        //                 : Icons.flash_off,
        //             color: Colors.white,
        //           ),
        //         ),
        //       );
        //     },
        //   ),
        // ),
      ],
    );
  }
}
