class AppResponseParser {
  /// ------------------- STRING -------------------
  static String parseString(dynamic value, {String defaultValue = ''}) {
    if (value == null) return defaultValue;
    if (value is String) return value;
    return value.toString();
  }

  static String? parseNullableString(dynamic value) {
    if (value == null) return null;
    if (value is String) return value.isEmpty ? null : value;
    return value.toString();
  }

  /// ------------------- INT -------------------
  static int parseInt(dynamic value, {int defaultValue = 0}) {
    if (value == null || value == '') return defaultValue;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final cleanValue = value.replaceAll(RegExp(r'[^\d-]'), '');
      if (cleanValue.isEmpty) return defaultValue;
      return int.tryParse(cleanValue) ?? defaultValue;
    }
    return int.tryParse(value.toString()) ?? defaultValue;
  }

  static int? parseNullableInt(dynamic value) {
    if (value == null || value == '') return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final cleanValue = value.replaceAll(RegExp(r'[^\d-]'), '');
      if (cleanValue.isEmpty) return null;
      return int.tryParse(cleanValue);
    }
    return int.tryParse(value.toString());
  }

  /// ------------------- DOUBLE -------------------
  static double parseDouble(dynamic value, {double defaultValue = 0.0}) {
    if (value == null || value == '') return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      final cleanValue = value.replaceAll(RegExp(r'[^\d.-]'), '');
      if (cleanValue.isEmpty) return defaultValue;
      return double.tryParse(cleanValue) ?? defaultValue;
    }
    return double.tryParse(value.toString()) ?? defaultValue;
  }

  static double? parseNullableDouble(dynamic value) {
    if (value == null || value == '') return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      final cleanValue = value.replaceAll(RegExp(r'[^\d.-]'), '');
      if (cleanValue.isEmpty) return null;
      return double.tryParse(cleanValue);
    }
    return double.tryParse(value.toString());
  }

  /// ------------------- BOOL -------------------
  static bool parseBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) {
      final lower = value.toLowerCase().trim();
      if (['true', '1', 'yes', 'y'].contains(lower)) return true;
      if (['false', '0', 'no', 'n'].contains(lower)) return false;
    }
    return defaultValue;
  }

  static bool? parseNullableBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is int) return value == 1;
    if (value is String) {
      final lower = value.toLowerCase().trim();
      if (['true', '1', 'yes', 'y'].contains(lower)) return true;
      if (['false', '0', 'no', 'n'].contains(lower)) return false;
    }
    return null;
  }

  /// ------------------- DATETIME -------------------
  static DateTime? parseNullableDateTime(dynamic value) {
    if (value == null || value == '') return null;
    if (value is DateTime) return value;
    if (value is int) {
      if (value.toString().length == 10) {
        return DateTime.fromMillisecondsSinceEpoch(value * 1000);
      }
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    if (value is String) {
      final parsed = DateTime.tryParse(value);
      if (parsed != null) return parsed;
    }
    return null;
  }

  static DateTime parseDateTime(
    dynamic value, {
    required DateTime defaultValue,
  }) {
    return parseNullableDateTime(value) ?? defaultValue;
  }

  /// ------------------- LIST & MAP -------------------
  static List<T> parseList<T>(
    dynamic value, {
    required T Function(dynamic) mapper,
  }) {
    if (value == null) return [];
    if (value is List) return value.map((e) => mapper(e)).toList();
    return [];
  }

  static Map<String, dynamic> parseMap(dynamic value) {
    if (value == null) return {};
    if (value is Map<String, dynamic>) return value;
    return {};
  }
}
