part of 'login_cubit.dart';

class LoginState extends Equatable {
  final GlobalState status;
  final String errorMessage;
  final String token;
  final LoginResponse? userData;

  const LoginState({
    this.status = GlobalState.initial,
    this.errorMessage = '',
    this.token = '',
    this.userData,
  });

  LoginState copyWith({
    GlobalState? status,
    String? errorMessage,
    String? token,
    LoginResponse? userData,
  }) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,
      userData: userData ?? this.userData,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, token, userData];
}
