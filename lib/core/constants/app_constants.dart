class AppConstants {
  // App Info
  static const String appName = 'InterCommerce';
  static const String appVersion = '1.0.0';

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 12.0;
  static const double buttonBorderRadius = 8.0;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);

  // Debounce
  static const Duration searchDebounceDelay = Duration(milliseconds: 500);

  // Error Messages
  static const String genericErrorMessage = 'Ocurrió un error inesperado';
  static const String noInternetMessage = 'No hay conexión a internet';
  static const String timeoutMessage = 'La solicitud tardó demasiado tiempo';
  static const String notFoundMessage = 'Recurso no encontrado';
  static const String serverErrorMessage = 'Error del servidor';
}
