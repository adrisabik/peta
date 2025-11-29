import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/login/repositories/login_request.dart';
import 'package:peta_mobile/features/login/repositories/login_response.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authenticationRepository) : super(const LoginState());

  final AuthenticationRepository authenticationRepository;

  Future<void> login(String email, String password) async {
    emit(state.copyWith(status: GlobalState.showDialogLoading));
    try {
      final deviceName = await getDeviceName();
      final request = LoginRequest(
        email: email,
        password: password,
        deviceName: deviceName,
      );
      final response = await authenticationRepository.login(request);
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(
        state.copyWith(
          status: GlobalState.successSubmit,
          token: response.accessToken,
          userData: response,
        ),
      );
    } on AppException catch (e) {
      emit(state.copyWith(status: GlobalState.error, errorMessage: e.message));
    } catch (e) {
      emit(
        state.copyWith(status: GlobalState.error, errorMessage: e.toString()),
      );
    }
  }

  Future<String> getDeviceName() async {
    final deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      final info = await deviceInfo.androidInfo;
      return "${info.manufacturer} ${info.model}";
    } else if (Platform.isIOS) {
      final info = await deviceInfo.iosInfo;
      return info.utsname.machine;
    }

    return "Unknown Device";
  }
}
