part of 'example_list_grid_bloc.dart';

class ExampleListGridState extends Equatable {
  final GlobalState status;
  final String errorMessage;
  final List<ExampleGridData> listExampleGrid;
  final bool hasReachedMax;
  final String search;
  final String sortId;
  final String categoryId;
  final String storeId;

  const ExampleListGridState({
    required this.status,
    required this.errorMessage,
    required this.listExampleGrid,
    required this.hasReachedMax,
    required this.search,
    required this.sortId,
    required this.categoryId,
    required this.storeId,
  });

  factory ExampleListGridState.initial() {
    return const ExampleListGridState(
      status: GlobalState.initial,
      errorMessage: '',
      listExampleGrid: [],
      hasReachedMax: false,
      search: '',
      sortId: '',
      categoryId: '',
      storeId: '',
    );
  }

  ExampleListGridState copyWith({
    GlobalState? status,
    String? errorMessage,
    List<ExampleGridData>? listExampleGrid,
    bool? hasReachedMax,
    String? search,
    String? sortId,
    String? categoryId,
    String? storeId,
  }) {
    return ExampleListGridState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      listExampleGrid: listExampleGrid ?? this.listExampleGrid,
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
    listExampleGrid,
    hasReachedMax,
    search,
    sortId,
    categoryId,
    storeId,
  ];
}