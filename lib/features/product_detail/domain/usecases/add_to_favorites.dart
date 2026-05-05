import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite_item.dart';
import '../repositories/favorites_repository.dart';

class AddToFavorites {
  final FavoritesRepository repository;

  AddToFavorites(this.repository);

  Future<Either<Failure, Unit>> call(FavoriteItem item) async {
    return await repository.addToFavorites(item);
  }
}
