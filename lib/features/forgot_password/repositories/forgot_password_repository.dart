import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/services/forgot_password/forgot_password_service.dart';

abstract class ForgotPasswordRepository {
  Future<String> postForgotPasswordRequest(String userEmail);
}

class ForgotPasswordRepositoryImpl implements ForgotPasswordRepository {
  ForgotPasswordRepositoryImpl(this.forgotPasswordService);

  final ForgotPasswordService forgotPasswordService;

  @override
  Future<String> postForgotPasswordRequest(String userEmail) async {
    try {
      final message = await forgotPasswordService.postForgotPasswordRequest(userEmail);
      return message;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  factory ForgotPasswordRepositoryImpl.create() {
    return ForgotPasswordRepositoryImpl(
      ForgotPasswordServiceImpl.create(),
    );
  }
}
