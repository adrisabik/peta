import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/network/header_provider.dart';
import 'package:peta_mobile/core/network/http_client.dart';
import 'package:peta_mobile/core/services/example_simple/example_simple_endpoint.dart';
import 'package:peta_mobile/features/example_simple/respositories/example_simple_response.dart';

abstract class ExampleSimpleService {
  Future<BasicResponse<ExampleSimpleResponse>> getExampleSimple();
}

class ExampleSimpleServiceImpl implements ExampleSimpleService {
  final HttpClient httpClient;
  final HeaderProvider headerProvider;
  final ExampleSimpleEndpoint endpoint;

  ExampleSimpleServiceImpl({
    required this.httpClient,
    required this.headerProvider,
    required this.endpoint,
  });

  factory ExampleSimpleServiceImpl.create() {
    return ExampleSimpleServiceImpl(
      httpClient: AppDioHttpClient.create(),
      headerProvider: AppHeaderProvider.create(),
      endpoint: ExampleSimpleEndpoint(),
    );
  }

  @override
  Future<BasicResponse<ExampleSimpleResponse>> getExampleSimple() async {
    try {
      final url = endpoint.getExampleSimple();
      final headers = await headerProvider.headers;
      final response = await httpClient.get(url, headers);
      return BasicResponse<ExampleSimpleResponse>.fromJson(
        response.data,
        fromJson: (json) => ExampleSimpleResponse.fromMap(json as Map<String, dynamic>),
      );
    } catch (e) {
      rethrow;
    }
  }
}
