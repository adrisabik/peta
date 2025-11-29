import 'dart:convert';
import 'package:peta_mobile/core/models/meta_response.dart';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class ExampleListGridCategoryResponse {
  List<ExampleGridCategoryData> products;
  Meta meta;

  ExampleListGridCategoryResponse({
    required this.products,
    required this.meta,
  });

  factory ExampleListGridCategoryResponse.fromJson(String str) =>
      ExampleListGridCategoryResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ExampleListGridCategoryResponse.fromMap(Map<String, dynamic> json) =>
      ExampleListGridCategoryResponse(
        products: AppResponseParser.parseList(
          json["products"],
          mapper: (item) => ExampleGridCategoryData.fromMap(item),
        ),
        meta: Meta.fromMap(json["meta"]),
      );

  Map<String, dynamic> toMap() => {
        "products": products.map((x) => x.toMap()).toList(),
        "meta": meta.toMap(),
      };
}

class ExampleGridCategoryData {
  String id;
  String name;
  String slug;
  String? description;
  String icon;
  String? parentId;
  String? storeId;
  String status;

  ExampleGridCategoryData({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    required this.icon,
    this.parentId,
    this.storeId,
    required this.status,
  });

  factory ExampleGridCategoryData.fromMap(Map<String, dynamic> json) => ExampleGridCategoryData(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
        slug: AppResponseParser.parseString(json["slug"]),
        description: AppResponseParser.parseNullableString(json["description"]),
        icon: AppResponseParser.parseString(json["icon"]),
        parentId: AppResponseParser.parseNullableString(json["parent_id"]),
        storeId: AppResponseParser.parseNullableString(json["store_id"]),
        status: AppResponseParser.parseString(json["status"]),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "slug": slug,
        "description": description,
        "icon": icon,
        "parent_id": parentId,
        "store_id": storeId,
        "status": status,
      };
}