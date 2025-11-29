import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/core/services/example_list/example_list_endpoint.dart';
import 'package:peta_mobile/features/example_add/repositories/example_add_request.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_category_response.dart';
import 'package:peta_mobile/features/example_list/repositories/example_list_response.dart';

abstract class ExampleListService {
  Future<BasicResponse<List<ExampleCategoryData>>> getExampleListCategory();
  Future<BasicResponse<List<ExampleData>>> getExampleList(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  });
  Future<BasicResponse<ExampleData>> getExampleListDetail(String id);
  Future<BasicResponse<String>> addExampleList(ExampleAddRequest data);
  Future<BasicResponse<String>> updateExampleList(String id, ExampleAddRequest data);
  Future<BasicResponse<String>> deleteExampleList(String id);
}

class ExampleListServiceImpl implements ExampleListService {
  final HttpClient httpClient;
  final HeaderProvider headerProvider;
  final ExampleListEndpoint endpoint;

  ExampleListServiceImpl({
    required this.httpClient,
    required this.headerProvider,
    required this.endpoint,
  });

  factory ExampleListServiceImpl.create() {
    return ExampleListServiceImpl(
      httpClient: AppDioHttpClient.create(),
      headerProvider: AppHeaderProvider.create(),
      endpoint: ExampleListEndpoint(),
    );
  }

  @override
  Future<BasicResponse<List<ExampleCategoryData>>> getExampleListCategory() async {
    try {
      final url = endpoint.getExampleCategories();
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<List<ExampleCategoryData>>.fromJson(
        response.data,
        fromJson: (json) => ExampleListCategoryResponse.fromMap(json as Map<String, dynamic>).products,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<List<ExampleData>>> getExampleList(
    int page,
    int perPage, {
    String search = '',
    String sortId = '',
    String categoryId = '',
    String storeId = '',
  }) async {
    try {
      final url = endpoint.getExampleList(
        page,
        perPage,
        search,
        sortId,
        categoryId,
        storeId,
      );
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<List<ExampleData>>.fromJson(
        response.data,
        fromJson: (json) {
          return ExampleListResponse.fromMap(json as Map<String, dynamic>).data;
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<ExampleData>> getExampleListDetail(String id) async {
    try {
      final url = endpoint.getExampleListDetail(id);
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<ExampleData>.fromJson(
        response.data,
        fromJson: (json) {
          return ExampleData.fromMap(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<String>> addExampleList(ExampleAddRequest data) async {
    try {
      final url = endpoint.addExampleList();
      final headers = await headerProvider.headers;
      final response = await httpClient.post(
        url,
        headers,
        data.toMap(),
      );
      return BasicResponse<String>.fromJson(
        response.data,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<String>> updateExampleList(String id, ExampleAddRequest data) async {
    try {
      final url = endpoint.updateExampleList(id);
      final headers = await headerProvider.headers;
      final response = await httpClient.put(
        url,
        headers,
        data.toMap(),
      );
      return BasicResponse<String>.fromJson(
        response.data,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BasicResponse<String>> deleteExampleList(String id) async {
    try {
      final url = endpoint.deleteExampleList(id);
      final headers = await headerProvider.headers;
      final response = await httpClient.delete(
        url,
        headers,
        null,
      );
      return BasicResponse<String>.fromJson(
        response.data,
      );
    } catch (e) {
      rethrow;
    }
  }
}
