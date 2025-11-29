class RegisterRequest {
  final String email;
  final String password;

  RegisterRequest({required this.email, required this.password});

  Map<String, String> toMap() {
    return {'type': 'email', 'email': email, 'password': password};
  }
}
