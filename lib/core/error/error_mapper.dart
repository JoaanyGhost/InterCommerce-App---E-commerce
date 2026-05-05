import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';

class ErrorMapper {
  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is ServerException) {
      return Failure.server(message: exception.message, code: exception.code);
    } else if (exception is CacheException) {
      // Provide more user-friendly messages for cache/database errors
      String friendlyMessage = 'Error al acceder al almacenamiento local.';

      if (exception.message.contains('DatabaseException') ||
          exception.message.contains('SQLITE_ERROR') ||
          exception.message.contains('syntax error')) {
        friendlyMessage =
            'Hay un problema con la base de datos. '
            'Por favor, reinicia la aplicación.';
      }

      return Failure.cache(message: friendlyMessage, code: exception.code);
    } else if (exception is NetworkException) {
      return Failure.network(
        message: 'No hay conexión a internet. Verifica tu conexión.',
        code: exception.code,
      );
    } else if (exception is TimeoutException) {
      return Failure.timeout(
        message: 'La solicitud tardó demasiado. Intenta de nuevo.',
        code: exception.code,
      );
    } else if (exception is NotFoundException) {
      return Failure.notFound(
        message: 'Recurso no encontrado.',
        code: exception.code,
      );
    } else if (exception is UnauthorizedException) {
      return Failure.unauthorized(
        message: 'No tienes autorización para esta acción.',
        code: exception.code,
      );
    } else if (exception is BadRequestException) {
      return Failure.badRequest(
        message: 'Solicitud inválida. Verifica los datos.',
        code: exception.code,
      );
    } else if (exception is ParseException) {
      return Failure.parse(
        message: 'Error al procesar la respuesta.',
        code: exception.code,
      );
    } else if (exception is DioException) {
      return _mapDioException(exception);
    } else {
      return Failure.unknown(
        message: 'Ocurrió un error inesperado. Por favor, intenta de nuevo.',
      );
    }
  }

  static Failure _mapDioException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const Failure.timeout(
          message: 'La conexión tardó demasiado. Intenta de nuevo.',
        );
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        if (statusCode != null) {
          if (statusCode >= 500) {
            return const Failure.server(
              message: 'El servidor está experimentando problemas.',
            );
          } else if (statusCode == 404) {
            return const Failure.notFound(message: 'Recurso no encontrado.');
          } else if (statusCode == 401) {
            return const Failure.unauthorized(
              message: 'No autorizado. Inicia sesión nuevamente.',
            );
          } else if (statusCode == 400) {
            return const Failure.badRequest(message: 'Solicitud inválida.');
          }
        }
        return const Failure.unknown(
          message: 'Error del servidor. Intenta de nuevo.',
        );
      case DioExceptionType.cancel:
        return const Failure.unknown(message: 'Solicitud cancelada.');
      case DioExceptionType.connectionError:
        return const Failure.network(
          message: 'Sin conexión a internet. Verifica tu red.',
        );
      case DioExceptionType.unknown:
        return const Failure.network(
          message: 'Error de conexión. Verifica tu internet.',
        );
      default:
        return const Failure.unknown(
          message: 'Error inesperado. Intenta de nuevo.',
        );
    }
  }
}
