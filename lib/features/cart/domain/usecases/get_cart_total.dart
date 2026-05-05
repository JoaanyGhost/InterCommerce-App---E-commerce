import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/cart_repository.dart';

class GetCartTotal {
  final CartRepository repository;

  GetCartTotal(this.repository);

  Future<Either<Failure, double>> call() async {
    return await repository.getCartTotal();
  }
}
