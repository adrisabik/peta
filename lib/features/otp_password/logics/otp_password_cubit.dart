import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_repository.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_request.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_response.dart';

part 'otp_password_state.dart';

class OtpPasswordCubit extends Cubit<OtpPasswordState> {
  OtpPasswordCubit(this.otpPasswordRepository)
      : super(const OtpPasswordState());

  final OtpPasswordRepository otpPasswordRepository;

  Future<void> postForgotPasswordVerify(OtpPasswordRequest request) async {
    try {
      emit(state.copyWith(status: GlobalState.showDialogLoading));
      final response = await otpPasswordRepository.postForgotPasswordVerify(request);
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.successSubmit,
        message: response.message,
        response: response.data,
      ));
    } on AppException catch (e) {
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.error,
        message: e.message,
      ));
    } catch (e) {
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.error,
        message: e.toString(),
      ));
    }
  }
}
