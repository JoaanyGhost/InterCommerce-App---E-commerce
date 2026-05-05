import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/product_model.dart';
import '../models/product_response_model.dart';

abstract class CatalogRemoteDataSource {
  Future<ProductResponseModel> getProducts({required int page, int? limit});
  Future<List<ProductModel>> searchProducts(String query);
}

class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  final DioClient client;

  CatalogRemoteDataSourceImpl(this.client);

  @override
  Future<ProductResponseModel> getProducts({
    required int page,
    int? limit,
  }) async {
    try {
      final pageLimit = limit ?? ApiConstants.pageSize;
      final skip = page * pageLimit;

      final response = await client.get(
        ApiConstants.productsEndpoint,
        queryParameters: {'limit': pageLimit, 'skip': skip},
      );

      if (response.statusCode == 200) {
        // DummyJSON returns {products: [...], total: number, skip: number, limit: number}
        final data = response.data as Map<String, dynamic>;
        return ProductResponseModel.fromJson(data);
      } else {
        throw ServerException('Failed to fetch products');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await client.get(
        ApiConstants.searchEndpoint,
        queryParameters: {'q': query},
      );

      if (response.statusCode == 200) {
        // DummyJSON returns {products: [...], total: number}
        final data = response.data as Map<String, dynamic>;
        final List<dynamic> products = data['products'] ?? [];
        return products.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to search products');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }
}
