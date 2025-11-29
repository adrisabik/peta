// import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
// import 'package:peta_mobile/core/models/meta_response.dart';

// class MetaExceptionHanlder {
//   final int errorCode;
//   final dynamic responseBody;

//   MetaExceptionHanlder(
//     this.errorCode,
//     this.responseBody,
//   );

//   handleByErrorCode() {
//     String message = MetaResponse.fromJson(responseBody).meta.message;

//     switch (errorCode) {
//       case 400:
//         throw AppException(message);
//       // case 401:
//       //   throw TokenExpired();
//       default:
//         throw AppException(message);
//     }
//   }
// }
