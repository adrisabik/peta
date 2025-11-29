import 'package:peta_mobile/core/services/example_list/example_list_service.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_response.dart';

abstract class ExampleListRepository {
  Future<List<ExampleData>> getExampleList(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  });
}

class ExampleListRepositoryImpl implements ExampleListRepository {
  final ExampleListService service;

  ExampleListRepositoryImpl(this.service);

  factory ExampleListRepositoryImpl.create() {
    return ExampleListRepositoryImpl(ExampleListServiceImpl.create());
  }

  @override
  Future<List<ExampleData>> getExampleList(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  }) async {
    int pageFinal = (page / perPage).ceil();
    final response = await service.getExampleList(
      pageFinal,
      perPage,
      search: search,
      sortId: sortId,
      categoryId: categoryId,
      storeId: storeId,
    );
    print('Repository getExampleList response: $response');
    return response.data!;
  }
}
