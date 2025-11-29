import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:peta_mobile/core/injections/injection.dart';
import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/models/user_data.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/core/services/authentication/authentication_endpoint.dart';
import 'package:peta_mobile/features/login/repositories/login_request.dart';
import 'package:peta_mobile/features/login/repositories/login_response.dart';

abstract class AuthenticationService {
  Future<BasicResponse<LoginResponse>> login(LoginRequest request);
  Future<String> register({required String email, required String password});
  Future<BasicResponse<UserData>> getUserData();
  Future<void> logout();
}

class AuthenticationServiceImpl implements AuthenticationService {
  final HttpClient httpClient;
  final HeaderProvider headerProvider;
  final AuthenticationEndpoint endpoint;

  AuthenticationServiceImpl(
    this.httpClient,
    this.headerProvider,
    this.endpoint,
  );

  @override
  Future<BasicResponse<LoginResponse>> login(LoginRequest request) async {
    final url = endpoint.login();
    final headers = await headerProvider.emptyHeaders;
    final Response response = await httpClient.post(
      url,
      headers,
      jsonEncode(request.toMap()),
    );
    return BasicResponse<LoginResponse>.fromJson(
      response.data,
      fromJson: (json) => LoginResponse.fromMap(json as Map<String, dynamic>),
    );
  }

  @override
  Future<String> register({
    required String email,
    required String password,
  }) async {
    final url = endpoint.register();
    final headers = await headerProvider.emptyHeaders;
    final response = await httpClient.post(
      url,
      headers,
      jsonEncode({'email': email, 'password': password}),
    );
    final basicResponse = BasicResponse.fromJson(response.data);
    return basicResponse.message;
  }

  @override
  Future<BasicResponse<UserData>> getUserData() async {
    final url = endpoint.userMe();
    final headers = await headerProvider.headers;
    print('---- get user data headers: $headers');
    final response = await httpClient.get(url, headers);
    return BasicResponse<UserData>.fromJson(
      response.data,
      fromJson: (json) => UserData.fromMap(json as Map<String, dynamic>),
    );
  }

  @override
  Future<void> logout() async {
    final url = endpoint.logout();
    final header = await headerProvider.headers;
    await httpClient.post(url, header, '');
  }

  factory AuthenticationServiceImpl.create() {
    return AuthenticationServiceImpl(
      Injection.httpClient,
      Injection.headerProvider,
      AuthenticationEndpoint(),
    );
  }
}
