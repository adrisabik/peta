class AppException implements Exception {
  final String message;

  AppException(this.message);
}

class AuthenticationFailed extends AppException {
  AuthenticationFailed({String message = "AUTHENTICATION_FAILED"})
      : super(message);
}

class FailedSaveSecureStorageToken extends AppException {
  FailedSaveSecureStorageToken({String message = "FAILED_SAVE_TOKEN"})
      : super(message);
}

class FailedClearSecureStorage extends AppException {
  FailedClearSecureStorage({String message = "FAILED_CLEAR_SECURE_STORAGE"})
      : super(message);
}

class FailedClearSecureStorageToken extends AppException {
  FailedClearSecureStorageToken({String message = "FAILED_CLEAR_TOKEN"})
      : super(message);
}

class SecureStorageNullToken extends AppException {
  SecureStorageNullToken({String message = "SECURE_STORAGE_NULL_TOKEN"})
      : super(message);
}

class TokenExpired extends AppException {
  TokenExpired({String message = "TOKEN_EXPIRED"}) : super(message);
}

class TokenNotFound extends AppException {
  TokenNotFound({String message = "TOKEN_NOT_FOUND"}) : super(message);
}

class FailedReadSecureStorage extends AppException {
  FailedReadSecureStorage({String message = "FAILED_READ_STORAGE"})
      : super(message);
}

class FailedWriteSecureStorage extends AppException {
  FailedWriteSecureStorage({String message = "FAILED_WRITE_STORAGE"})
      : super(message);
}

class LanguageException extends AppException {
  LanguageException({String message = "FAILED_LANGUAGE"}) : super(message);
}

class FailedGetUserPosition extends AppException {
  FailedGetUserPosition({String message = "FAILED_GET_USER_POSITION_CACHE"})
      : super(message);
}

class PositionNullValue extends AppException {
  PositionNullValue({String message = "FAILED_GET_USER_POSITION_ON_NULL"})
      : super(message);
}

class FailedGetHistoryLocation extends AppException {
  FailedGetHistoryLocation(
      {String message = "FAILED_GET_HISTORY_LOCATION_CACHE"})
      : super(message);
}

class FailedSaveUserProfile extends AppException {
  FailedSaveUserProfile({String message = "FAILED_SAVE_PROFILE"})
      : super(message);
}

class FailedReadUserProfile extends AppException {
  FailedReadUserProfile({String message = "FAILED_READ_PROFILE"})
      : super(message);
}

class FailedAuthorizingProfile extends AppException {
  FailedAuthorizingProfile({String message = "FAILED_AUTHORIZING_PROFILE"})
      : super(message);
}

class DataNotFound extends AppException {
  DataNotFound({String message = "DATA_NOT_FOUND"}) : super(message);
}

class CustomException extends AppException {
  CustomException({String message = "UNKNOWN_ERROR"}) : super(message);
}

extension DefaultException on int {
  AppException get defaultException {
    switch (this) {
      case 400:
        return TokenExpired();
      default:
        return CustomException(message: "UNKNOWN_ERROR");
    }
  }
}
