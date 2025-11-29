part of 'profile_cubit.dart';

class ProfileState extends Equatable {
  const ProfileState({
    this.status = GlobalState.initial,
    this.message = '',
  });

  final GlobalState status;
  final String message;

  ProfileState copyWith({
    GlobalState? status,
    String? message,
  }) {
    return ProfileState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, message];
}
