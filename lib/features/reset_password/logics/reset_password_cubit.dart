import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_repository.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_request.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.resetPasswordRepository)
      : super(const ResetPasswordState());

  final ResetPasswordRepository resetPasswordRepository;

  Future<void> postForgotPasswordReset(ResetPasswordRequest request) async {
    try {
      emit(state.copyWith(status: GlobalState.showDialogLoading));
      final message = await resetPasswordRepository.postForgotPasswordReset(request);
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.successSubmit,
        message: message,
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
