import 'package:peta_mobile/core/injections/env.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/main.dart';

class Injection {
  static const fontFamily = "PublicSans";
  static final HttpClient httpClient = AppDioHttpClient.create();
  static final HeaderProvider headerProvider = AppHeaderProvider.create();
  static final host = env.baseURL;
  static const kGoogleApiKey = "";
}
