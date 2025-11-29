import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/models/basic_response.dart';

class ResponseExceptionHandler {
  final int errorCode;
  final dynamic responseBody;

  ResponseExceptionHandler(this.errorCode, this.responseBody);

  handleByErrorCode() {
    final response = BasicResponse.fromJson(
      responseBody,
      fromJson: (json) => json,
    );
    String message = response.message;

    switch (errorCode) {
      case 400:
        throw AppException(message);
      case 422:
        if (response.data != null && response.data is Map) {
          final errors = response.data as Map<String, dynamic>;
          final errorMessages = errors.values.join('\n');
          message = errorMessages;
        }
        throw AppException(message);
      // case 401:
      //   throw TokenExpired();
      default:
        throw AppException(message);
    }
  }
}
