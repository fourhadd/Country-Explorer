// core/network/interceptors/error_interceptor.dart
import 'package:dio/dio.dart';
import '../../error/failures.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const ServerException(
              'Bağlantı vaxtı bitti. İnternet bağlantınızı yoxlayın.',
            ),
            type: err.type,
          ),
        );
        break;

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode ?? 0;
        final message = _extractMessage(err);

        switch (statusCode) {
          case 400:
            handler.reject(
              _toDioException(err, ServerException('Yanlış sorğu: $message')),
            );
            break;
          case 404:
            handler.reject(
              _toDioException(
                err,
                ServerException('Məlumat tapılmadı: $message'),
              ),
            );
            break;
          case 500:
          case 503:
            handler.reject(
              _toDioException(
                err,
                ServerException('Server xətası baş verdi: $message'),
              ),
            );
            break;
          default:
            handler.reject(_toDioException(err, ServerException(message)));
        }
        break;

      case DioExceptionType.connectionError:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const ServerException('İnternet bağlantısı yoxdur.'),
            type: err.type,
          ),
        );
        break;

      default:
        handler.next(err);
    }
  }

  DioException _toDioException(DioException original, Exception error) {
    return DioException(
      requestOptions: original.requestOptions,
      response: original.response,
      error: error,
      type: original.type,
    );
  }

  String _extractMessage(DioException e) {
    try {
      final data = e.response?.data;
      if (data is Map) {
        return data['message'] as String? ??
            data['error'] as String? ??
            'Bilinməyən xəta';
      }
      if (data is String && data.isNotEmpty) return data;
      return 'Status kodu: ${e.response?.statusCode}';
    } catch (_) {
      return 'Xəta mesajı oxunmadı';
    }
  }
}
