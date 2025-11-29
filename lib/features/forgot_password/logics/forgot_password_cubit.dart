import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';
import 'package:peta_mobile/features/forgot_password/repositories/forgot_password_repository.dart';

part 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this.forgotPasswordRepository)
      : super(const ForgotPasswordState());

  final ForgotPasswordRepository forgotPasswordRepository;

  Future<void> postForgotPasswordRequest(String userEmail) async {
    try {
      emit(state.copyWith(status: GlobalState.showDialogLoading));
      final message = await forgotPasswordRepository.postForgotPasswordRequest(userEmail);
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.successSubmit,
        message: message,
        email: userEmail,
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
