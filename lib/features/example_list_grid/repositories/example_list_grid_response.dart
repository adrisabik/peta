import 'package:peta_mobile/core/models/meta_response.dart';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class ExampleListGridResponse {
  List<ExampleGridData> data;
  Meta meta;

  ExampleListGridResponse({
    required this.data,
    required this.meta,
  });

  factory ExampleListGridResponse.fromMap(Map<String, dynamic> json) =>
      ExampleListGridResponse(
        data: AppResponseParser.parseList(
          json["data"],
          mapper: (item) => ExampleGridData.fromMap(item),
        ),
        meta: Meta.fromMap(json["meta"]),
      );

  Map<String, dynamic> toMap() => {
        "data": data.map((x) => x.toMap()).toList(),
        "meta": meta.toMap(),
      };
}

class ExampleGridData {
  String id;
  String name;
  String slug;
  String type;
  String description;
  String brandId;
  GridBrand? brand;
  String storeId;
  GridStore store;
  String thumbnail;
  List<GridProductVariant> productVariants;
  String status;
  double? minPrice;
  double? maxPrice;
  int? totalSell;
  int? totalReview;
  DateTime createdAt;
  bool isWishlist;

  ExampleGridData({
    required this.id,
    required this.name,
    required this.slug,
    required this.type,
    required this.description,
    required this.brandId,
    this.brand,
    required this.storeId,
    required this.store,
    required this.thumbnail,
    required this.productVariants,
    required this.status,
    this.minPrice,
    this.maxPrice,
    this.totalSell,
    this.totalReview,
    required this.createdAt,
    required this.isWishlist,
  });

  factory ExampleGridData.fromMap(Map<String, dynamic> json) => ExampleGridData(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
        slug: AppResponseParser.parseString(json["slug"]),
        type: AppResponseParser.parseString(json["type"]),
        description: AppResponseParser.parseString(json["description"]),
        brandId: AppResponseParser.parseString(json["brand_id"]),
        brand: json["brand"] != null ? GridBrand.fromMap(json["brand"]) : null,
        storeId: AppResponseParser.parseString(json["store_id"]),
        store: GridStore.fromMap(json["store"]),
        thumbnail: AppResponseParser.parseString(json["thumbnail"]),
        productVariants: AppResponseParser.parseList(
          json["product_variants"],
          mapper: (item) => GridProductVariant.fromMap(item),
        ),
        status: AppResponseParser.parseString(json["status"]),
        minPrice: AppResponseParser.parseNullableDouble(json["min_price"]),
        maxPrice: AppResponseParser.parseNullableDouble(json["max_price"]),
        totalSell: AppResponseParser.parseNullableInt(json["total_sell"]),
        totalReview: AppResponseParser.parseNullableInt(json["total_review"]),
        createdAt: AppResponseParser.parseDateTime(
          json["created_at"],
          defaultValue: DateTime.now(),
        ),
        isWishlist: AppResponseParser.parseBool(json["is_wishlist"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "slug": slug,
        "type": type,
        "description": description,
        "brand_id": brandId,
        "brand": brand?.toMap(),
        "store_id": storeId,
        "store": store.toMap(),
        "thumbnail": thumbnail,
        "product_variants": productVariants.map((x) => x.toMap()).toList(),
        "status": status,
        "min_price": minPrice,
        "max_price": maxPrice,
        "total_sell": totalSell,
        "total_review": totalReview,
        "created_at": createdAt.toIso8601String(),
        "is_wishlist": isWishlist,
      };
}

class GridBrand {
  String id;
  String name;

  GridBrand({
    required this.id,
    required this.name,
  });

  factory GridBrand.fromMap(Map<String, dynamic> json) => GridBrand(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
      };
}

class GridStore {
  String id;
  String name;

  GridStore({
    required this.id,
    required this.name,
  });

  factory GridStore.fromMap(Map<String, dynamic> json) => GridStore(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
      };
}

class GridProductVariant {
  String id;
  String productId;
  double price;
  double? promoPrice;
  double actualPrice;
  int discount;

  GridProductVariant({
    required this.id,
    required this.productId,
    required this.price,
    this.promoPrice,
    required this.actualPrice,
    required this.discount,
  });

  factory GridProductVariant.fromMap(Map<String, dynamic> json) => GridProductVariant(
        id: AppResponseParser.parseString(json["id"]),
        productId: AppResponseParser.parseString(json["product_id"]),
        price: AppResponseParser.parseDouble(json["price"]),
        promoPrice: AppResponseParser.parseNullableDouble(json["promo_price"]),
        actualPrice: AppResponseParser.parseDouble(json["actual_price"]),
        discount: AppResponseParser.parseInt(json["discount"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "product_id": productId,
        "price": price,
        "promo_price": promoPrice,
        "actual_price": actualPrice,
        "discount": discount,
      };
}