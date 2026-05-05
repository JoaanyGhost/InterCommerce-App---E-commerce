import 'package:dartz/dartz.dart';
import '../../../../core/error/error_mapper.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../catalog/data/mappers/product_mapper.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../domain/repositories/product_detail_repository.dart';
import '../datasources/product_detail_remote_datasource.dart';

class ProductDetailRepositoryImpl implements ProductDetailRepository {
  final ProductDetailRemoteDataSource remoteDataSource;

  ProductDetailRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Product>> getProductDetail(int productId) async {
    try {
      final productModel = await remoteDataSource.getProductDetail(productId);
      return Right(ProductMapper.toEntity(productModel));
    } on ServerException catch (e) {
      return Left(ErrorMapper.mapExceptionToFailure(e));
    } catch (e) {
      return Left(Failure.unknown(message: e.toString()));
    }
  }
}
