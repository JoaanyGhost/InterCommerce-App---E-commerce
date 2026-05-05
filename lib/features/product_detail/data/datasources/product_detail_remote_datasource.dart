import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../../../catalog/data/models/product_model.dart';

abstract class ProductDetailRemoteDataSource {
  Future<ProductModel> getProductDetail(int productId);
}

class ProductDetailRemoteDataSourceImpl
    implements ProductDetailRemoteDataSource {
  final DioClient client;

  ProductDetailRemoteDataSourceImpl(this.client);

  @override
  Future<ProductModel> getProductDetail(int productId) async {
    try {
      final response = await client.get(
        '${ApiConstants.productDetailEndpoint}/$productId',
      );

      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch product detail');
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(e.toString());
    }
  }
}
