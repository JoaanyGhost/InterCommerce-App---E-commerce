import 'package:dartz/dartz.dart';
import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/paginated_products.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../datasources/catalog_local_datasource.dart';
import '../datasources/catalog_remote_datasource.dart';
import '../mappers/product_mapper.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final CatalogRemoteDataSource remoteDataSource;
  final CatalogLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  CatalogRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, PaginatedProducts>> getProducts({
    required int page,
    int? limit,
  }) async {
    try {
      // Check network connectivity
      final isConnected = await networkInfo.isConnected;

      if (isConnected) {
        // Fetch from remote
        final response = await remoteDataSource.getProducts(
          page: page,
          limit: limit,
        );

        // Cache the products
        await localDataSource.cacheProducts(response.products);

        // Convert to entities
        final products = ProductMapper.toEntityList(response.products);

        return Right(
          PaginatedProducts(
            products: products,
            total: response.total,
            skip: response.skip,
            limit: response.limit,
          ),
        );
      } else {
        // Fetch from cache
        final cachedResult = await getCachedProducts();
        return cachedResult.fold(
          (failure) => Left(failure),
          (cachedProducts) => Right(
            PaginatedProducts(
              products: cachedProducts,
              total: cachedProducts.length,
              skip: 0,
              limit: cachedProducts.length,
            ),
          ),
        );
      }
    } on ServerException catch (e) {
      // If server fails, try to get from cache
      try {
        final cachedProducts = await localDataSource.getCachedProducts();
        if (cachedProducts.isNotEmpty) {
          final products = ProductMapper.toEntityList(cachedProducts);
          return Right(
            PaginatedProducts(
              products: products,
              total: products.length,
              skip: 0,
              limit: products.length,
            ),
          );
        }
      } catch (_) {}
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } on CacheException catch (e) {
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> searchProducts(String query) async {
    try {
      // Check network connectivity
      final isConnected = await networkInfo.isConnected;

      if (isConnected) {
        // Search from remote
        final remoteProducts = await remoteDataSource.searchProducts(query);
        return Right(ProductMapper.toEntityList(remoteProducts));
      } else {
        // Search from cache
        final cachedProducts = await localDataSource.getCachedProducts();
        final lowerQuery = query.toLowerCase();
        final filteredProducts = cachedProducts.where((product) {
          return product.title.toLowerCase().contains(lowerQuery) ||
              product.description.toLowerCase().contains(lowerQuery) ||
              product.category.toLowerCase().contains(lowerQuery);
        }).toList();
        return Right(ProductMapper.toEntityList(filteredProducts));
      }
    } on ServerException catch (e) {
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } on CacheException catch (e) {
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getCachedProducts() async {
    try {
      final cachedProducts = await localDataSource.getCachedProducts();
      return Right(ProductMapper.toEntityList(cachedProducts));
    } on CacheException catch (e) {
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }
}
