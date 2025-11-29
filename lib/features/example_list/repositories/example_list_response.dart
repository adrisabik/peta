import 'package:peta_mobile/core/models/meta_response.dart';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class ExampleListResponse {
  List<ExampleData> data;
  Meta meta;

  ExampleListResponse({
    required this.data,
    required this.meta,
  });

  factory ExampleListResponse.fromMap(Map<String, dynamic> json) =>
      ExampleListResponse(
        data: AppResponseParser.parseList(
          json["data"],
          mapper: (item) => ExampleData.fromMap(item),
        ),
        meta: Meta.fromMap(json["meta"]),
      );

  Map<String, dynamic> toMap() => {
        "data": data.map((x) => x.toMap()).toList(),
        "meta": meta.toMap(),
      };
}

class ExampleData {
  String id;
  String name;
  String slug;
  String type;
  String description;
  String brandId;
  Brand? brand;
  String storeId;
  Store store;
  String thumbnail;
  List<ProductVariant> productVariants;
  String status;
  double? minPrice;
  double? maxPrice;
  int? totalSell;
  int? totalReview;
  DateTime createdAt;
  bool isWishlist;

  ExampleData({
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

  factory ExampleData.fromMap(Map<String, dynamic> json) => ExampleData(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
        slug: AppResponseParser.parseString(json["slug"]),
        type: AppResponseParser.parseString(json["type"]),
        description: AppResponseParser.parseString(json["description"]),
        brandId: AppResponseParser.parseString(json["brand_id"]),
        brand: json["brand"] != null ? Brand.fromMap(json["brand"]) : null,
        storeId: AppResponseParser.parseString(json["store_id"]),
        store: Store.fromMap(json["store"]),
        thumbnail: AppResponseParser.parseString(json["thumbnail"]),
        productVariants: AppResponseParser.parseList(
          json["product_variants"],
          mapper: (item) => ProductVariant.fromMap(item),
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

class Brand {
  String id;
  String name;

  Brand({
    required this.id,
    required this.name,
  });

  factory Brand.fromMap(Map<String, dynamic> json) => Brand(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
      };
}

class Store {
  String id;
  String name;

  Store({
    required this.id,
    required this.name,
  });

  factory Store.fromMap(Map<String, dynamic> json) => Store(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
      };
}

class ProductVariant {
  String id;
  String productId;
  double price;
  double? promoPrice;
  double actualPrice;
  int discount;

  ProductVariant({
    required this.id,
    required this.productId,
    required this.price,
    this.promoPrice,
    required this.actualPrice,
    required this.discount,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> json) => ProductVariant(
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