part of 'example_list_category_cubit.dart';

class ExampleListCategoryState extends Equatable {
  const ExampleListCategoryState({
    this.status = GlobalState.initial,
    this.errorMessage = '',
    this.message = '',
    this.listExampleCategory = const [],
  });

  final GlobalState status;
  final String errorMessage;
  final String message;
  final List<ExampleCategoryData> listExampleCategory;

  ExampleListCategoryState copyWith({
    GlobalState? status,
    String? errorMessage,
    String? message,
    List<ExampleCategoryData>? listExampleCategory,
  }) {
    return ExampleListCategoryState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      message: message ?? this.message,
      listExampleCategory: listExampleCategory ?? this.listExampleCategory,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, message, listExampleCategory];
}
