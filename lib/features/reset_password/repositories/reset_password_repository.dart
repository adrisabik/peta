import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/services/forgot_password/forgot_password_service.dart';
import 'package:peta_mobile/features/reset_password/repositories/reset_password_request.dart';

abstract class ResetPasswordRepository {
  Future<String> postForgotPasswordReset(ResetPasswordRequest request);
}

class ResetPasswordRepositoryImpl implements ResetPasswordRepository {
  ResetPasswordRepositoryImpl(this.forgotPasswordService);

  final ForgotPasswordService forgotPasswordService;

  @override
  Future<String> postForgotPasswordReset(ResetPasswordRequest request) async {
    try {
      final message = await forgotPasswordService.postForgotPasswordReset(request);
      return message;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  factory ResetPasswordRepositoryImpl.create() {
    return ResetPasswordRepositoryImpl(
      ForgotPasswordServiceImpl.create(),
    );
  }
}
