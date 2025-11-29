import 'package:intl/intl.dart';

String appConvertCurrency(double value) {
  String converted = NumberFormat('#,###', 'id_ID').format(value);
  return "Rp $converted";
}

String appConvertCurrencyWithoutRp(double value) {
  String converted = NumberFormat('#,###', 'id_ID').format(value);
  return converted;
}

String appConvertCurrencyString(String value) {
  double parsedValue = double.parse(value);
  String converted = NumberFormat('#,###', 'id_ID').format(parsedValue);
  return converted;
}

String appStringCapitalize(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1).toLowerCase();
}

String appHandleStringEmpty(dynamic value) {
  if (value is int) {
    value == 0 ? value = '-' : value = value.toString();
  }
  if (value == null || value.isEmpty) {
    return '-';
  } else {
    return value;
  }
}
