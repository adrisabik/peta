class LoginRequest {
  final String email;
  final String password;
  final String? deviceName;

  LoginRequest({required this.email, required this.password, this.deviceName});

  Map<String, String> toMap() {
    return {
      'user_email': email, 
      'user_password': password, 
      'device_name': deviceName ?? '',
    };
  }
}
