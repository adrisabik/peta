import 'dart:convert';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class ExampleSimpleResponse {
  String id;
  String name;
  String slug;
  String? image;
  ExampleSimpleContent content;
  String status;
  DateTime createdAt;
  DateTime updatedAt;

  ExampleSimpleResponse({
    required this.id,
    required this.name,
    required this.slug,
    this.image,
    required this.content,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ExampleSimpleResponse.fromJson(String str) =>
      ExampleSimpleResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ExampleSimpleResponse.fromMap(Map<String, dynamic> json) => ExampleSimpleResponse(
        id: AppResponseParser.parseString(json["id"]),
        name: AppResponseParser.parseString(json["name"]),
        slug: AppResponseParser.parseString(json["slug"]),
        image: AppResponseParser.parseNullableString(json["image"]),
        content: ExampleSimpleContent.fromMap(json["content"]),
        status: AppResponseParser.parseString(json["status"]),
        createdAt: AppResponseParser.parseDateTime(
          json["created_at"],
          defaultValue: DateTime.now(),
        ),
        updatedAt: AppResponseParser.parseDateTime(
          json["updated_at"],
          defaultValue: DateTime.now(),
        ),
      );

  Map<String, dynamic> toMap() => {
        "id": id,
        "name": name,
        "slug": slug,
        "image": image,
        "content": content.toMap(),
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class ExampleSimpleContent {
  String title;
  String content;

  ExampleSimpleContent({
    required this.title,
    required this.content,
  });

  factory ExampleSimpleContent.fromMap(Map<String, dynamic> json) => ExampleSimpleContent(
        title: AppResponseParser.parseString(json["title"]),
        content: AppResponseParser.parseString(json["content"]),
      );

  Map<String, dynamic> toMap() => {
        "title": title,
        "content": content,
      };
}
