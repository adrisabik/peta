part of 'example_simple_cubit.dart';

class ExampleSimpleState extends Equatable {
  const ExampleSimpleState({
    this.status = GlobalState.initial,
    this.errorMessage = '',
    this.message = '',
    this.exampleSimpleData,
  });

  final GlobalState status;
  final String errorMessage;
  final String message;
  final ExampleSimpleResponse? exampleSimpleData;

  ExampleSimpleState copyWith({
    GlobalState? status,
    String? errorMessage,
    String? message,
    ExampleSimpleResponse? exampleSimpleData,
  }) {
    return ExampleSimpleState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      message: message ?? this.message,
      exampleSimpleData: exampleSimpleData ?? this.exampleSimpleData,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, message, exampleSimpleData];
}
