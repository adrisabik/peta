library;

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:peta_mobile/core/exceptions/app_exceptions.dart';
import 'package:peta_mobile/core/exceptions/response_exception_handler.dart';
import 'package:peta_mobile/core/network/network_logger.dart';

abstract class HttpClient<T> {
  Future<T> delete(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });

  Future<T> get(
    Uri url,
    Map<String, String>? headers, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });

  Future<T> post(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });

  Future<T> put(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });

  Future<T> patch(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });

  Future<T> multipartPost(
    Uri url,
    Map<String, String> headers,
    Map<String, File> files,
    Map<String, String>? fields, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  });
}

class AppDioHttpClient implements HttpClient<Response> {
  final Dio _dio;

  AppDioHttpClient(this._dio);

  Options _getOptions(Map<String, String>? headers) {
    return Options(headers: headers, validateStatus: (status) => true);
  }

  void _handleResponse(
    Response response, {
    List<int>? customAllowedStatusCode,
  }) {
    appNetworkLogger(
      endpoint:
          '${response.requestOptions.method} ENDPOINT => ${response.realUri}',
      payload: response.requestOptions.data.toString(),
      response: response.data.toString(),
    );

    // Jika custom allowed code tersedia
    if (customAllowedStatusCode != null) {
      if (customAllowedStatusCode.contains(response.statusCode)) {
        return;
      }
    }

    // Jika tidak OK, lempar error
    if (response.statusCode != 200) {
      ResponseExceptionHandler(
        response.statusCode ?? 500,
        response.data,
      ).handleByErrorCode();
    }
  }

  @override
  Future<Response> delete(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final response = await _dio.deleteUri(
        url,
        data: body,
        options: _getOptions(headers),
      );
      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  @override
  Future<Response> get(
    Uri url,
    Map<String, String>? headers, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final response = await _dio.getUri(url, options: _getOptions(headers));
      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  @override
  Future<Response> post(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final response = await _dio.postUri(
        url,
        data: body,
        options: _getOptions(headers),
      );
      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  @override
  Future<Response> put(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final response = await _dio.putUri(
        url,
        data: body,
        options: _getOptions(headers),
      );
      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  @override
  Future<Response> patch(
    Uri url,
    Map<String, String>? headers,
    Object? body, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final response = await _dio.patchUri(
        url,
        data: body,
        options: _getOptions(headers),
      );
      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  @override
  Future<Response> multipartPost(
    Uri url,
    Map<String, String> headers,
    Map<String, File> files,
    Map<String, String>? fields, {
    StackTrace? stackTrace,
    List<int>? customAllowedStatusCode,
  }) async {
    try {
      final formData = FormData();

      // Tambahkan fields
      if (fields != null) {
        fields.forEach((key, value) {
          formData.fields.add(MapEntry(key, value));
        });
      }

      // Tambahkan files
      for (final entry in files.entries) {
        final file = await MultipartFile.fromFile(
          entry.value.path,
          filename: entry.value.path.split('/').last,
        );
        formData.files.add(MapEntry(entry.key, file));
      }

      final response = await _dio.postUri(
        url,
        data: formData,
        options: _getOptions(headers),
      );

      _handleResponse(
        response,
        customAllowedStatusCode: customAllowedStatusCode,
      );
      return response;
    } on AppException {
      rethrow;
    } catch (e, s) {
      log(e.toString(), stackTrace: s);
      throw AppException(e.toString());
    }
  }

  factory AppDioHttpClient.create() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    // Bisa ditambahkan interceptor jika perlu (logging, auth, dsb)
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          log('REQUEST[${options.method}] => PATH: ${options.uri}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          log('RESPONSE[${response.statusCode}] => PATH: ${response.realUri}');
          handler.next(response);
        },
        onError: (DioException e, handler) {
          log(
            'ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.uri}',
          );
          handler.next(e);
        },
      ),
    );

    return AppDioHttpClient(dio);
  }
}
