import 'dart:async';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/local_storage/shared_pref_key.dart';
import 'package:peta_mobile/core/local_storage/shared_pref_service.dart';
import 'package:peta_mobile/core/models/user_data.dart';
import 'package:peta_mobile/core/services/authentication/authentication_service.dart';
import 'package:peta_mobile/features/login/repositories/login_request.dart';
import 'package:peta_mobile/features/login/repositories/login_response.dart';
import 'package:peta_mobile/features/login/repositories/register_request.dart';

enum AuthenticationStatus {
  initial,
  unknown,
  authenticated,
  unauthenticated,
  error,
  loading,
  success,
}

extension AuthenticationStatusX on AuthenticationStatus {
  bool get isAuthenticated => this == AuthenticationStatus.authenticated;
  bool get isUnAuthenticated => this == AuthenticationStatus.unauthenticated;
}

abstract class AuthenticationRepository {
  Future<void> initAuthenticationStatus();
  Future<LoginResponse> login(LoginRequest request);
  Future<String> register(RegisterRequest request);
  Future<void> logout({bool isRequestServiceAPI = true});
  Future<UserData> readUserProfile();
  Stream<AuthenticationStatus> get streamedStatus;
  // Future<void> refreshUserData();
}

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  AuthenticationRepositoryImpl(this.storageService, this.authenticationService);

  final _controller = StreamController<AuthenticationStatus>();
  final SharedPreferenceService storageService;
  final AuthenticationService authenticationService;

  @override
  Future<void> initAuthenticationStatus() async {
    final String? accessToken = await storageService.getSharedPreference(
      AppSharedPrefKey.tokenKey,
    );
    if (accessToken != null && accessToken.isNotEmpty) {
      // await refreshUserData();
      _controller.add(AuthenticationStatus.authenticated);
    } else {
      throw TokenNotFound();
    }
  }

  @override
  Future<void> logout({bool isRequestServiceAPI = true}) async {
    if (isRequestServiceAPI) await authenticationService.logout();
    await storageService.clearAllSecureStorage();
    _controller.add(AuthenticationStatus.unauthenticated);
  }

  @override
  Future<UserData> readUserProfile() async {
    final response = await storageService.getSharedPreference(
      AppSharedPrefKey.userProfileKey,
    );
    return UserData.fromJson(response!);
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      print('---- auth repo');
      final loginResponse = await authenticationService.login(request);
      if (loginResponse.data!.accessToken == '') {
        throw AppException('Invalid Token');
      }
      print('---- token ${loginResponse.data?.accessToken}');
      await storageService.setSharedPreference(
        AppSharedPrefKey.tokenKey,
        loginResponse.data!.accessToken,
      );
      print('---- user data ${loginResponse.data?.toJson()}');
      await storageService.setSharedPreference(
        AppSharedPrefKey.loginResponseKey,
        loginResponse.data!.toJson(),
      );
      print('---- user data saved');
      _controller.add(AuthenticationStatus.authenticated);
      return loginResponse.data!;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Future<String> register(RegisterRequest request) async {
    try {
      final message = await authenticationService.register(
        email: request.email,
        password: request.password,
      );
      return message;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  Stream<AuthenticationStatus> get streamedStatus async* {
    yield* _controller.stream;
  }

  // @override
  // Future<void> refreshUserData() async {
  //   print('---- refresh user data');
  //   final response = await authenticationService.getUserData();
  //   print('---- response data ${response.data}');
  //   print('---- user data refresh ${response.data?.toJson()}');
  //   await storageService.setSharedPreference(
  //     AppSharedPrefKey.userProfileKey,
  //     response.data!.toJson(),
  //   );
  //   print('---- user data refresh saved');
  // }

  factory AuthenticationRepositoryImpl.create() {
    return AuthenticationRepositoryImpl(
      SharedPreferenceServiceImpl.create(),
      AuthenticationServiceImpl.create(),
    );
  }
}
