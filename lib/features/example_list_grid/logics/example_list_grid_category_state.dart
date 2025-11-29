part of 'example_list_grid_category_cubit.dart';

class ExampleListGridCategoryState extends Equatable {
  const ExampleListGridCategoryState({
    this.status = GlobalState.initial,
    this.errorMessage = '',
    this.message = '',
    this.listExampleGridCategory = const [],
  });

  final GlobalState status;
  final String errorMessage;
  final String message;
  final List<ExampleGridCategoryData> listExampleGridCategory;

  ExampleListGridCategoryState copyWith({
    GlobalState? status,
    String? errorMessage,
    String? message,
    List<ExampleGridCategoryData>? listExampleGridCategory,
  }) {
    return ExampleListGridCategoryState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      message: message ?? this.message,
      listExampleGridCategory: listExampleGridCategory ?? this.listExampleGridCategory,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, message, listExampleGridCategory];
}