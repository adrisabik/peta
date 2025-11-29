part of 'scanner_multiple_cubit.dart';

class ScannerMultipleState extends Equatable {
  final GlobalState status;
  final List<Barcode> detectedBarcodes;
  final Size? imageSize;

  const ScannerMultipleState({
    this.status = GlobalState.initial,
    this.detectedBarcodes = const [],
    this.imageSize,
  });

  ScannerMultipleState copyWith({
    GlobalState? status,
    List<Barcode>? detectedBarcodes,
    Size? imageSize,
  }) {
    return ScannerMultipleState(
      status: status ?? this.status,
      detectedBarcodes: detectedBarcodes ?? this.detectedBarcodes,
      imageSize: imageSize ?? this.imageSize,
    );
  }

  @override
  List<Object?> get props => [status, detectedBarcodes, imageSize];
}
