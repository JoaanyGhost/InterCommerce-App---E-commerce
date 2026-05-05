import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../catalog/domain/entities/product.dart';

abstract class ProductDetailRepository {
  Future<Either<Failure, Product>> getProductDetail(int productId);
}
