import 'dart:convert';

class OtpPasswordRequest {
  final String userEmail;
  final int otp;

  OtpPasswordRequest({
    required this.userEmail,
    required this.otp,
  });

  factory OtpPasswordRequest.fromJson(String str) =>
      OtpPasswordRequest.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory OtpPasswordRequest.fromMap(Map<String, dynamic> json) =>
      OtpPasswordRequest(
        userEmail: json["user_email"] ?? '',
        otp: json["otp"] ?? 0,
      );

  Map<String, dynamic> toMap() => {
        "user_email": userEmail,
        "otp": otp,
      };
}
