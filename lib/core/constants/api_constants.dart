class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://dummyjson.com';

  // Endpoints
  static const String productsEndpoint = '/products';
  static const String productDetailEndpoint = '/products';
  static const String searchEndpoint = '/products/search';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Pagination
  static const int pageSize = 10;
  static const int initialPage = 0;
}
