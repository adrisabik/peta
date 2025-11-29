import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:peta_mobile/core/repositories/authentication_repository.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/utils/app_global_state.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this.authenticationRepository) : super(const ProfileState());

  final AuthenticationRepository authenticationRepository;

  Future<void> logout() async {
    try {
      emit(state.copyWith(status: GlobalState.showDialogLoading));
      await authenticationRepository.logout();
      emit(state.copyWith(status: GlobalState.hideDialogLoading));
      emit(state.copyWith(
        status: GlobalState.successSubmit,
        message: 'Logout successful',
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
