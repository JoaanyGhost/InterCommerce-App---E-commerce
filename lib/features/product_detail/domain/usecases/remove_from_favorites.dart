import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/favorites_repository.dart';

class RemoveFromFavorites {
  final FavoritesRepository repository;

  RemoveFromFavorites(this.repository);

  Future<Either<Failure, Unit>> call(int productId) async {
    return await repository.removeFromFavorites(productId);
  }
}
