import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product.dart';
import '../repositories/catalog_repository.dart';

class SearchProducts {
  final CatalogRepository repository;

  SearchProducts(this.repository);

  Future<Either<Failure, List<Product>>> call(String query) async {
    if (query.isEmpty) {
      return const Right([]);
    }
    return await repository.searchProducts(query);
  }
}
