import 'package:peta_mobile/core/network/url_builder.dart';

class ExampleListEndpoint {
  ExampleListEndpoint();

  Uri getExampleCategories() {
    return createUrl(
      path: 'product-categories',
      // queryParameters: {'pagination_bool': 'false'},
    );
  }

  Uri getExampleList(
    int page,
    int perPage,
    String search,
    String sortBy,
    String categoryId,
    String storeId,
  ) {
    return createUrl(
      path: 'products',
      queryParameters: {
        'page': page.toString(),
        'perPage': perPage.toString(),
        if (search.isNotEmpty) 'search': search,
        if (sortBy.isNotEmpty) 'sortBy': sortBy,
        if (categoryId.isNotEmpty) 'product_category_id[]': categoryId,
        if (storeId.isNotEmpty) 'store_id[]': storeId,
      },
    );
  }

  Uri getExampleListDetail(String id) {
    return createUrl(
      path: 'products/$id',
    );
  }

  Uri addExampleList() {
    return createUrl(
      path: 'products/add',
    );
  }

  Uri updateExampleList(String id) {
    return createUrl(
      path: 'products/update/$id',
    );
  }

  Uri deleteExampleList(String id) {
    return createUrl(
      path: 'products/delete/$id',
    );
  }
}