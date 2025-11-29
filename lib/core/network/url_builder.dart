import 'package:peta_mobile/core/injections/injection.dart';

Uri createUrl({
  String? path,
  Map<String, dynamic>? queryParameters,
  String? customBaseURL,
}) => Uri(
  scheme: 'https',
  host: customBaseURL ?? Injection.host,
  path: '/api/$path',
  queryParameters: queryParameters,
);
