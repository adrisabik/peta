import 'dart:async';
import 'dart:ui';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';

part 'scanner_multiple_state.dart';

class ScannerMultipleCubit extends Cubit<ScannerMultipleState> {
  ScannerMultipleCubit() : super(const ScannerMultipleState());

  Timer? _debounceTimer;

  void onDetect(BarcodeCapture capture) {
    // Cancel debounce sebelumnya
    _debounceTimer?.cancel();

    emit(
      state.copyWith(
        detectedBarcodes: capture.barcodes,
        imageSize: capture.size,
      ),
    );

    // Set ulang debounce
    _debounceTimer = Timer(const Duration(seconds: 1), () {
      // Jika tidak ada deteksi baru setelah 300ms → clear highlight
      emit(
        state.copyWith(
          detectedBarcodes: [],
        ),
      );
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
