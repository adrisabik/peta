import 'dart:convert';
import 'package:peta_mobile/core/utils/app_response_parser.dart';

class OtpPasswordResponse {
  final String resetToken;
  final String userId;

  OtpPasswordResponse({
    required this.resetToken,
    required this.userId,
  });

  factory OtpPasswordResponse.fromJson(String str) =>
      OtpPasswordResponse.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OtpPasswordResponse.fromMap(Map<String, dynamic> json) =>
      OtpPasswordResponse(
        resetToken: AppResponseParser.parseString(json["reset_token"]),
        userId: AppResponseParser.parseString(json["user_id"]),
      );

  Map<String, dynamic> toMap() => {
        "reset_token": resetToken,
        "user_id": userId,
      };
}