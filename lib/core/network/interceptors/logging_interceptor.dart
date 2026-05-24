// core/network/interceptors/logging_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('── REQUEST ──────────────────────────');
      print('METHOD : ${options.method}');
      print('URL    : ${options.uri}');
      if (options.queryParameters.isNotEmpty) {
        print('PARAMS : ${options.queryParameters}');
      }
      if (options.data != null) {
        print('BODY   : ${options.data}');
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('── RESPONSE ─────────────────────────');
      print('STATUS : ${response.statusCode}');
      print('URL    : ${response.requestOptions.uri}');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('── ERROR ────────────────────────────');
      print('TYPE   : ${err.type}');
      print('URL    : ${err.requestOptions.uri}');
      print('MSG    : ${err.message}');
    }
    handler.next(err);
  }
}
