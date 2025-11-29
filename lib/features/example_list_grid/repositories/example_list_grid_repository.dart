import 'package:peta_mobile/core/services/example_list_grid/example_list_grid_service.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_response.dart';

abstract class ExampleListGridRepository {
  Future<List<ExampleGridData>> getExampleListGrid(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  });
}

class ExampleListGridRepositoryImpl implements ExampleListGridRepository {
  final ExampleListGridService service;

  ExampleListGridRepositoryImpl(this.service);

  factory ExampleListGridRepositoryImpl.create() {
    return ExampleListGridRepositoryImpl(ExampleListGridServiceImpl.create());
  }

  @override
  Future<List<ExampleGridData>> getExampleListGrid(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  }) async {
    int pageFinal = (page / perPage).ceil();
    final response = await service.getExampleListGrid(
      pageFinal,
      perPage,
      search: search,
      sortId: sortId,
      categoryId: categoryId,
      storeId: storeId,
    );
    print('Repository getExampleListGrid response: $response');
    return response.data!;
  }
}