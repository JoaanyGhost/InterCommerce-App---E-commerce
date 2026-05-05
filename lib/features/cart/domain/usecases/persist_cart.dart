import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';

class PersistCart {
  final CartRepository repository;

  PersistCart(this.repository);

  /// This use case ensures cart items are persisted.
  /// In this implementation, persistence happens automatically via SQLite,
  /// so this method primarily retrieves the cart to confirm persistence.
  Future<Either<Failure, List<CartItem>>> call() async {
    return await repository.getCartItems();
  }
}
