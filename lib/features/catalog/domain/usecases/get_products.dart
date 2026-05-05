import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/paginated_products.dart';
import '../repositories/catalog_repository.dart';

class GetProducts {
  final CatalogRepository repository;

  GetProducts(this.repository);

  Future<Either<Failure, PaginatedProducts>> call({
    required int page,
    int? limit,
  }) async {
    return await repository.getProducts(page: page, limit: limit);
  }
}
