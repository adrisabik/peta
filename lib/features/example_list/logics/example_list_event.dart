part of 'example_list_bloc.dart';

abstract class ExampleListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ExampleListFetched extends ExampleListEvent {
  final bool isInit;

  ExampleListFetched({this.isInit = false});

  @override
  List<Object?> get props => [isInit];
}

class ExampleListFilterFetched extends ExampleListEvent {
  final String search;
  final String sortId;
  final String categoryId;
  final String storeId;

  ExampleListFilterFetched({
    this.search = '',
    this.sortId = '',
    this.categoryId = '',
    this.storeId = '',
  });

  @override
  List<Object?> get props => [search, sortId, categoryId, storeId];
}
