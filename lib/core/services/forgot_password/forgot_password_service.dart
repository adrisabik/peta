import 'dart:convert';
import 'package:peta_mobile/core/injections/injection.dart';
import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/core/services/forgot_password/forgot_password_endpoint.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_request.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_response.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_request.dart';

abstract class ForgotPasswordService {
  Future<String> postForgotPasswordRequest(String userEmail);
  Future<BasicResponse<OtpPasswordResponse>> postForgotPasswordVerify(OtpPasswordRequest request);
  Future<String> postForgotPasswordReset(ResetPasswordRequest request);
}

class ForgotPasswordServiceImpl implements ForgotPasswordService {
  final HttpClient httpClient;
  final HeaderProvider headerProvider;
  final ForgotPasswordEndpoint endpoint;

  ForgotPasswordServiceImpl(
    this.httpClient,
    this.headerProvider,
    this.endpoint,
  );

  @override
  Future<String> postForgotPasswordRequest(String userEmail) async {
    final url = endpoint.postForgotPasswordRequest();
    final headers = await headerProvider.emptyHeaders;
    final response = await httpClient.post(
      url,
      headers,
      jsonEncode({'user_email': userEmail}),
    );
    final basicResponse = BasicResponse.fromJson(response.data);
    return basicResponse.message;
  }

  @override
  Future<BasicResponse<OtpPasswordResponse>> postForgotPasswordVerify(OtpPasswordRequest request) async {
    final url = endpoint.postForgotPasswordVerify();
    final headers = await headerProvider.emptyHeaders;
    final response = await httpClient.post(
      url,
      headers,
      jsonEncode(request.toMap()),
    );
    return BasicResponse<OtpPasswordResponse>.fromJson(
      response.data,
      fromJson: (json) => OtpPasswordResponse.fromMap(json as Map<String, dynamic>),
    );
  }

  @override
  Future<String> postForgotPasswordReset(ResetPasswordRequest request) async {
    final url = endpoint.postForgotPasswordReset();
    final headers = await headerProvider.emptyHeaders;
    final response = await httpClient.post(
      url,
      headers,
      jsonEncode(request.toMap()),
    );
    final basicResponse = BasicResponse.fromJson(response.data);
    return basicResponse.message;
  }

  factory ForgotPasswordServiceImpl.create() {
    return ForgotPasswordServiceImpl(
      Injection.httpClient,
      Injection.headerProvider,
      ForgotPasswordEndpoint(),
    );
  }
}
