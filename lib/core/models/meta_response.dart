import 'package:peta_mobile/core/utils/app_response_parser.dart';

class Meta {
  int total;
  int perPage;
  int currentPage;
  int lastPage;
  int from;
  int to;

  Meta({
    required this.total,
    required this.perPage,
    required this.currentPage,
    required this.lastPage,
    required this.from,
    required this.to,
  });

  factory Meta.fromMap(Map<String, dynamic> json) => Meta(
        total: AppResponseParser.parseInt(json["total"]),
        perPage: AppResponseParser.parseInt(json["perPage"]),
        currentPage: AppResponseParser.parseInt(json["currentPage"]),
        lastPage: AppResponseParser.parseInt(json["lastPage"]),
        from: AppResponseParser.parseInt(json["from"]),
        to: AppResponseParser.parseInt(json["to"]),
      );

  Map<String, dynamic> toMap() => {
        "total": total,
        "perPage": perPage,
        "currentPage": currentPage,
        "lastPage": lastPage,
        "from": from,
        "to": to,
      };
}