import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/favorite_item.dart' as domain;
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_local_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesLocalDataSource localDataSource;

  FavoritesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Unit>> addToFavorites(domain.FavoriteItem item) async {
    try {
      final dataSourceItem = FavoriteItem(
        productId: item.productId,
        title: item.title,
        price: item.price,
        image: item.image,
      );
      await localDataSource.addToFavorites(dataSourceItem);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message, code: e.code));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> removeFromFavorites(int productId) async {
    try {
      await localDataSource.removeFromFavorites(productId);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message, code: e.code));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<domain.FavoriteItem>>> getFavorites() async {
    try {
      final favorites = await localDataSource.getFavorites();
      final domainFavorites = favorites
          .map(
            (item) => domain.FavoriteItem(
              productId: item.productId,
              title: item.title,
              price: item.price,
              image: item.image,
            ),
          )
          .toList();
      return Right(domainFavorites);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message, code: e.code));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(int productId) async {
    try {
      final result = await localDataSource.isFavorite(productId);
      return Right(result);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message, code: e.code));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearFavorites() async {
    try {
      final favorites = await localDataSource.getFavorites();
      for (final favorite in favorites) {
        await localDataSource.removeFromFavorites(favorite.productId);
      }
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message, code: e.code));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }
}
