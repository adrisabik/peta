import 'dart:convert';

class ResetPasswordRequest {
  final String userId;
  final String resetToken;
  final String newPassword;
  final String newPasswordConfirmation;

  ResetPasswordRequest({
    required this.userId,
    required this.resetToken,
    required this.newPassword,
    required this.newPasswordConfirmation,
  });

  factory ResetPasswordRequest.fromJson(String str) =>
      ResetPasswordRequest.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ResetPasswordRequest.fromMap(Map<String, dynamic> json) =>
      ResetPasswordRequest(
        userId: json["user_id"] ?? '',
        resetToken: json["reset_token"] ?? '',
        newPassword: json["new_password"] ?? '',
        newPasswordConfirmation: json["new_password_confirmation"] ?? '',
      );

  Map<String, dynamic> toMap() => {
        "user_id": userId,
        "reset_token": resetToken,
        "new_password": newPassword,
        "new_password_confirmation": newPasswordConfirmation,
      };
}
