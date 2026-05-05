import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/favorite_item.dart';

abstract class FavoritesRepository {
  Future<Either<Failure, Unit>> addToFavorites(FavoriteItem item);
  Future<Either<Failure, Unit>> removeFromFavorites(int productId);
  Future<Either<Failure, List<FavoriteItem>>> getFavorites();
  Future<Either<Failure, bool>> isFavorite(int productId);
  Future<Either<Failure, Unit>> clearFavorites();
}
