part of 'reset_password_cubit.dart';

class ResetPasswordState extends Equatable {
  const ResetPasswordState({
    this.status = GlobalState.initial,
    this.message = '',
  });

  final GlobalState status;
  final String message;

  ResetPasswordState copyWith({
    GlobalState? status,
    String? message,
  }) {
    return ResetPasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, message];
}
