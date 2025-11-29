import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/core/services/example_list_grid/example_list_grid_endpoint.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_category_response.dart';
import 'package:peta_mobile/features/example_list_grid/repositories/example_list_grid_response.dart';

abstract class ExampleListGridService {
  Future<BasicResponse<List<ExampleGridCategoryData>>> getExampleListGridCategory();
  Future<BasicResponse<List<ExampleGridData>>> getExampleListGrid(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  });
}

class ExampleListGridServiceImpl implements ExampleListGridService {
  final HttpClient httpClient;
  final HeaderProvider headerProvider;
  final ExampleListGridEndpoint endpoint;

  ExampleListGridServiceImpl({
    required this.httpClient,
    required this.headerProvider,
    required this.endpoint,
  });

  factory ExampleListGridServiceImpl.create() {
    return ExampleListGridServiceImpl(
      httpClient: AppDioHttpClient.create(),
      headerProvider: AppHeaderProvider.create(),
      endpoint: ExampleListGridEndpoint(),
    );
  }

  @override
  Future<BasicResponse<List<ExampleGridCategoryData>>> getExampleListGridCategory() async {
    try {
      final url = endpoint.getExampleCategories();
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<List<ExampleGridCategoryData>>.fromJson(
        response.data,
        fromJson: (json) => ExampleListGridCategoryResponse.fromMap(json as Map<String, dynamic>).products,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<List<ExampleGridData>>> getExampleListGrid(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  }) async {
    try {
      final url = endpoint.getExampleListGrid(
        page,
        perPage,
        search,
        sortId,
        categoryId,
        storeId,
      );
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<List<ExampleGridData>>.fromJson(
        response.data,
        fromJson: (json) {
          return ExampleListGridResponse.fromMap(json as Map<String, dynamic>).data;
        },
      );
    } catch (e) {
      rethrow;
    }
  }
}