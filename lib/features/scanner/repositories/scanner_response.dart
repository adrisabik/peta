class ScannerResponse {
  final String value;
  final DateTime scannedAt;

  ScannerResponse(this.value) : scannedAt = DateTime.now();
}
