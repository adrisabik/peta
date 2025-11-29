import 'package:peta_mobile/core/network/url_builder.dart';

class AuthenticationEndpoint {
  AuthenticationEndpoint();

  Uri login() {
    return createUrl(
      path: 'login',
    );
  }

  Uri register() {
    return createUrl(
      path: 'register',
    );
  }

  Uri userMe() {
    return createUrl(
      path: 'profile/detail',
    );
  }

  Uri logout() {
    return createUrl(
      path: 'logout',
    );
  }
}
