part of 'example_list_grid_bloc.dart';

abstract class ExampleListGridEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ExampleListGridFetched extends ExampleListGridEvent {
  final bool isInit;

  ExampleListGridFetched({this.isInit = false});

  @override
  List<Object?> get props => [isInit];
}

class ExampleListGridFilterFetched extends ExampleListGridEvent {
  final String search;
  final String sortId;
  final String categoryId;
  final String storeId;

  ExampleListGridFilterFetched({
    this.search = '',
    this.sortId = '',
    this.categoryId = '',
    this.storeId = '',
  });

  @override
  List<Object?> get props => [search, sortId, categoryId, storeId];
}