import 'package:dio/dio.dart';

/// Logging Interceptor for debugging network requests
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🚀 REQUEST[${options.method}] => PATH: ${options.path}');
    print('🚀 Headers: ${options.headers}');
    print('🚀 Query Parameters: ${options.queryParameters}');
    if (options.data != null) {
      print('🚀 Body: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print(
      '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    );
    print('✅ Data: ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print(
      '❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    );
    print('❌ Error: ${err.message}');
    print('❌ Response: ${err.response?.data}');
    super.onError(err, handler);
  }
}

/// Error Interceptor for handling common errors
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw DioTimeoutException(err.requestOptions);
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            throw DioBadRequestException(err.requestOptions);
          case 401:
            throw DioUnauthorizedException(err.requestOptions);
          case 404:
            throw DioNotFoundException(err.requestOptions);
          case 500:
          case 502:
            throw DioServerException(err.requestOptions);
          default:
            throw DioUnknownException(err.requestOptions);
        }
      case DioExceptionType.cancel:
        throw DioRequestCancelledException(err.requestOptions);
      case DioExceptionType.connectionError:
        throw DioNoInternetConnectionException(err.requestOptions);
      case DioExceptionType.unknown:
        throw DioNoInternetConnectionException(err.requestOptions);
      default:
        throw DioUnknownException(err.requestOptions);
    }
  }
}

/// Base Exception Class
class CustomDioException extends DioException {
  CustomDioException(RequestOptions requestOptions, String message)
    : super(requestOptions: requestOptions, message: message);
}

class DioTimeoutException extends CustomDioException {
  DioTimeoutException(RequestOptions requestOptions)
    : super(requestOptions, 'La solicitud tardó demasiado tiempo');
}

class DioBadRequestException extends CustomDioException {
  DioBadRequestException(RequestOptions requestOptions)
    : super(requestOptions, 'Solicitud incorrecta');
}

class DioUnauthorizedException extends CustomDioException {
  DioUnauthorizedException(RequestOptions requestOptions)
    : super(requestOptions, 'No autorizado');
}

class DioNotFoundException extends CustomDioException {
  DioNotFoundException(RequestOptions requestOptions)
    : super(requestOptions, 'Recurso no encontrado');
}

class DioServerException extends CustomDioException {
  DioServerException(RequestOptions requestOptions)
    : super(requestOptions, 'Error del servidor');
}

class DioRequestCancelledException extends CustomDioException {
  DioRequestCancelledException(RequestOptions requestOptions)
    : super(requestOptions, 'Solicitud cancelada');
}

class DioNoInternetConnectionException extends CustomDioException {
  DioNoInternetConnectionException(RequestOptions requestOptions)
    : super(requestOptions, 'No hay conexión a internet');
}

class DioUnknownException extends CustomDioException {
  DioUnknownException(RequestOptions requestOptions)
    : super(requestOptions, 'Ocurrió un error inesperado');
}
