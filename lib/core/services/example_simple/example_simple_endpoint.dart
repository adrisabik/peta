import 'package:peta_mobile/core/network/url_builder.dart';

class ExampleSimpleEndpoint {
  ExampleSimpleEndpoint();

  Uri getExampleSimple() {
    return createUrl(path: 'page/privacy-policy');
  }
}
