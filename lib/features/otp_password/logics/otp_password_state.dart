part of 'otp_password_cubit.dart';

class OtpPasswordState extends Equatable {
  const OtpPasswordState({
    this.status = GlobalState.initial,
    this.message = '',
    this.response,
  });

  final GlobalState status;
  final String message;
  final OtpPasswordResponse? response;

  OtpPasswordState copyWith({
    GlobalState? status,
    String? message,
    OtpPasswordResponse? response,
  }) {
    return OtpPasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
      response: response ?? this.response,
    );
  }

  @override
  List<Object?> get props => [status, message, response];
}
