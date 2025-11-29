part of 'example_list_bloc.dart';

class ExampleListState extends Equatable {
  final GlobalState status;
  final String errorMessage;
  final List<ExampleData> listExample;
  final bool hasReachedMax;
  final String search;
  final String sortId;
  final String categoryId;
  final String storeId;

  const ExampleListState({
    required this.status,
    required this.errorMessage,
    required this.listExample,
    required this.hasReachedMax,
    required this.search,
    required this.sortId,
    required this.categoryId,
    required this.storeId,
  });

  factory ExampleListState.initial() {
    return const ExampleListState(
      status: GlobalState.initial,
      errorMessage: '',
      listExample: [],
      hasReachedMax: false,
      search: '',
      sortId: '',
      categoryId: '',
      storeId: '',
    );
  }

  ExampleListState copyWith({
    GlobalState? status,
    String? errorMessage,
    List<ExampleData>? listExample,
    bool? hasReachedMax,
    String? search,
    String? sortId,
    String? categoryId,
    String? storeId,
  }) {
    return ExampleListState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      listExample: listExample ?? this.listExample,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      search: search ?? this.search,
      sortId: sortId ?? this.sortId,
      categoryId: categoryId ?? this.categoryId,
      storeId: storeId ?? this.storeId,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    listExample,
    hasReachedMax,
    search,
    sortId,
    categoryId,
    storeId,
  ];
}
