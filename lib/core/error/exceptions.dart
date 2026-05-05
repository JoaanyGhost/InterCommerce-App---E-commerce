/// Base Exception
abstract class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, [this.code]);

  @override
  String toString() => message;
}

/// Server Exception
class ServerException extends AppException {
  ServerException([String message = 'Error del servidor', String? code])
    : super(message, code);
}

/// Cache Exception
class CacheException extends AppException {
  CacheException([String message = 'Error de caché', String? code])
    : super(message, code);
}

/// Network Exception
class NetworkException extends AppException {
  NetworkException([String message = 'Error de conexión', String? code])
    : super(message, code);
}

/// Timeout Exception
class TimeoutException extends AppException {
  TimeoutException([
    String message = 'La solicitud tardó demasiado tiempo',
    String? code,
  ]) : super(message, code);
}

/// Not Found Exception
class NotFoundException extends AppException {
  NotFoundException([String message = 'Recurso no encontrado', String? code])
    : super(message, code);
}

/// Unauthorized Exception
class UnauthorizedException extends AppException {
  UnauthorizedException([String message = 'No autorizado', String? code])
    : super(message, code);
}

/// Bad Request Exception
class BadRequestException extends AppException {
  BadRequestException([String message = 'Solicitud incorrecta', String? code])
    : super(message, code);
}

/// Parse Exception
class ParseException extends AppException {
  ParseException([String message = 'Error al procesar datos', String? code])
    : super(message, code);
}
