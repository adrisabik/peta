class ScannerMultipleResponse {
  final String value;
  final String format;
  final int timestamp;

  ScannerMultipleResponse({
    required this.value,
    required this.format,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      "value": value,
      "format": format,
      "timestamp": timestamp,
    };
  }
}
