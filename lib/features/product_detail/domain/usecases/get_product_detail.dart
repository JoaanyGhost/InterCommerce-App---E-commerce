import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../catalog/domain/entities/product.dart';
import '../repositories/product_detail_repository.dart';

class GetProductDetail {
  final ProductDetailRepository repository;

  GetProductDetail(this.repository);

  Future<Either<Failure, Product>> call(int productId) async {
    return await repository.getProductDetail(productId);
  }
}
