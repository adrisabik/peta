part of 'forgot_password_cubit.dart';

class ForgotPasswordState extends Equatable {
  const ForgotPasswordState({
    this.status = GlobalState.initial,
    this.message = '',
    this.email = '',
  });

  final GlobalState status;
  final String message;
  final String email;

  ForgotPasswordState copyWith({
    GlobalState? status,
    String? message,
    String? email,
  }) {
    return ForgotPasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
      email: email ?? this.email,
    );
  }

  @override
  List<Object?> get props => [status, message, email];
}
