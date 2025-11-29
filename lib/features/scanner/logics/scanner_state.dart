part of 'scanner_cubit.dart';

class ScannerState extends Equatable {
  const ScannerState({
    this.status = GlobalState.initial,
    this.errorMessage = '',
    this.message = '',
    this.scannerData,
  });

  final GlobalState status;
  final String errorMessage;
  final String message;
  final ScannerResponse? scannerData;

  ScannerState copyWith({
    GlobalState? status,
    String? errorMessage,
    String? message,
    ScannerResponse? scannerData,
  }) {
    return ScannerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      message: message ?? this.message,
      scannerData: scannerData ?? this.scannerData,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMessage,
        message,
        scannerData,
      ];
}