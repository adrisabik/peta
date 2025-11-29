import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/scanner/repositories/scanner_response.dart';

part 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  ScannerCubit({required this.allowedFormats})
      : cameraController = MobileScannerController(
          formats: allowedFormats,
          autoStart: true,
          torchEnabled: false,
          detectionSpeed: DetectionSpeed.noDuplicates,
        ),
        super(const ScannerState());

  final List<BarcodeFormat> allowedFormats;

  final MobileScannerController cameraController;

  void init() {
    emit(state.copyWith(status: GlobalState.loaded));
  }

  void onDetect(BarcodeCapture capture) {
    if (!state.status.isLoaded) return;
    try {
      final barcode = capture.barcodes.firstOrNull;
      if (barcode == null || barcode.rawValue == null) return;

      emit(
        state.copyWith(
          status: GlobalState.successSubmit,
          scannerData: ScannerResponse(barcode.rawValue!),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: GlobalState.error,
          errorMessage: 'Gagal memindai kode. Silakan coba lagi.',
        ),
      );
    }
  }

  void reset() {
    emit(const ScannerState());
  }

  @override
  Future<void> close() {
    cameraController.dispose();
    return super.close();
  }
}

