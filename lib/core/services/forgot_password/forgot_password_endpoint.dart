import 'package:peta_mobile/core/network/url_builder.dart';

class ForgotPasswordEndpoint {
  ForgotPasswordEndpoint();

  Uri postForgotPasswordRequest() {
    return createUrl(
      path: 'forgot-password/request',
    );
  }

  Uri postForgotPasswordVerify() {
    return createUrl(
      path: 'forgot-password/verify',
    );
  }

  Uri postForgotPasswordReset() {
    return createUrl(
      path: 'forgot-password/reset',
    );
  }
}
