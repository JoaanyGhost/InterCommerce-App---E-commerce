import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product.dart';
import '../entities/paginated_products.dart';

abstract class CatalogRepository {
  Future<Either<Failure, PaginatedProducts>> getProducts({
    required int page,
    int? limit,
  });

  Future<Either<Failure, List<Product>>> searchProducts(String query);

  Future<Either<Failure, List<Product>>> getCachedProducts();
}
