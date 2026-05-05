import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
class Failure with _$Failure {
  const factory Failure.server({
    @Default('Error del servidor') String message,
    String? code,
  }) = ServerFailure;

  const factory Failure.cache({
    @Default('Error de caché') String message,
    String? code,
  }) = CacheFailure;

  const factory Failure.network({
    @Default('No hay conexión a internet') String message,
    String? code,
  }) = NetworkFailure;

  const factory Failure.timeout({
    @Default('La solicitud tardó demasiado tiempo') String message,
    String? code,
  }) = TimeoutFailure;

  const factory Failure.notFound({
    @Default('Recurso no encontrado') String message,
    String? code,
  }) = NotFoundFailure;

  const factory Failure.unauthorized({
    @Default('No autorizado') String message,
    String? code,
  }) = UnauthorizedFailure;

  const factory Failure.badRequest({
    @Default('Solicitud incorrecta') String message,
    String? code,
  }) = BadRequestFailure;

  const factory Failure.parse({
    @Default('Error al procesar datos') String message,
    String? code,
  }) = ParseFailure;

  const factory Failure.unknown({
    @Default('Ocurrió un error inesperado') String message,
    String? code,
  }) = UnknownFailure;
}
