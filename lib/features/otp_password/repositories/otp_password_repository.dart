import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/models/basic_response.dart';
import 'package:peta_mobile/core/services/forgot_password/forgot_password_service.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_request.dart';
import 'package:peta_mobile/features/otp_password/repositories/otp_password_response.dart';

abstract class OtpPasswordRepository {
  Future<BasicResponse<OtpPasswordResponse>> postForgotPasswordVerify(OtpPasswordRequest request);
}

class OtpPasswordRepositoryImpl implements OtpPasswordRepository {
  OtpPasswordRepositoryImpl(this.forgotPasswordService);

  final ForgotPasswordService forgotPasswordService;

  @override
  Future<BasicResponse<OtpPasswordResponse>> postForgotPasswordVerify(OtpPasswordRequest request) async {
    try {
      final response = await forgotPasswordService.postForgotPasswordVerify(request);
      return response;
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  factory OtpPasswordRepositoryImpl.create() {
    return OtpPasswordRepositoryImpl(
      ForgotPasswordServiceImpl.create(),
    );
  }
}
