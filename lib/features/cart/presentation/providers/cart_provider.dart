import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/di.dart';
import '../../../../core/database/app_database.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../data/datasources/cart_local_datasource.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/usecases/add_to_cart.dart';
import '../../domain/usecases/get_cart_total.dart';
import '../../domain/usecases/persist_cart.dart';
import '../../domain/usecases/remove_from_cart.dart';
import 'cart_state.dart';

// Repository Provider
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepositoryImpl(
    localDataSource: CartLocalDataSourceImpl(getIt<AppDatabase>()),
  );
});

// Use Cases Providers
final addToCartUseCaseProvider = Provider<AddToCart>((ref) {
  return AddToCart(ref.watch(cartRepositoryProvider));
});

final removeFromCartUseCaseProvider = Provider<RemoveFromCart>((ref) {
  return RemoveFromCart(ref.watch(cartRepositoryProvider));
});

final getCartTotalUseCaseProvider = Provider<GetCartTotal>((ref) {
  return GetCartTotal(ref.watch(cartRepositoryProvider));
});

final persistCartUseCaseProvider = Provider<PersistCart>((ref) {
  return PersistCart(ref.watch(cartRepositoryProvider));
});

// State Notifier
class CartNotifier extends StateNotifier<CartState> {
  final AddToCart addToCartUseCase;
  final RemoveFromCart removeFromCartUseCase;
  final GetCartTotal getCartTotalUseCase;
  final PersistCart persistCartUseCase;

  CartNotifier({
    required this.addToCartUseCase,
    required this.removeFromCartUseCase,
    required this.getCartTotalUseCase,
    required this.persistCartUseCase,
  }) : super(const CartState.initial());

  Future<void> loadCart() async {
    state = const CartState.loading();

    final result = await persistCartUseCase();

    result.fold(
      (failure) {
        state = CartState.error(failure: failure);
      },
      (items) {
        if (items.isEmpty) {
          state = const CartState.empty();
        } else {
          final total = items.fold<double>(
            0,
            (sum, item) => sum + item.totalPrice,
          );
          final itemCount = items.fold<int>(
            0,
            (sum, item) => sum + item.quantity,
          );
          state = CartState.loaded(
            items: items,
            total: total,
            itemCount: itemCount,
          );
        }
      },
    );
  }

  Future<void> addToCart(Product product, {int quantity = 1}) async {
    final item = CartItem(
      productId: product.id,
      title: product.title,
      price: product.price,
      image: product.image,
      quantity: quantity,
    );

    final result = await addToCartUseCase(item);

    result.fold(
      (failure) {
        state = CartState.error(failure: failure);
      },
      (_) {
        loadCart(); // Reload cart after adding
      },
    );
  }

  Future<void> removeFromCart(int productId) async {
    final result = await removeFromCartUseCase(productId);

    result.fold(
      (failure) {
        state = CartState.error(failure: failure);
      },
      (_) {
        loadCart(); // Reload cart after removing
      },
    );
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    // Update via repository
    final repository = addToCartUseCase.repository;
    final result = await repository.updateQuantity(productId, quantity);

    result.fold(
      (failure) {
        state = CartState.error(failure: failure);
      },
      (_) {
        loadCart(); // Reload cart after updating
      },
    );
  }

  Future<void> clearCart() async {
    final repository = addToCartUseCase.repository;
    final result = await repository.clearCart();

    result.fold(
      (failure) {
        state = CartState.error(failure: failure);
      },
      (_) {
        state = const CartState.empty();
      },
    );
  }
}

// Cart Provider
final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  final notifier = CartNotifier(
    addToCartUseCase: ref.watch(addToCartUseCaseProvider),
    removeFromCartUseCase: ref.watch(removeFromCartUseCaseProvider),
    getCartTotalUseCase: ref.watch(getCartTotalUseCaseProvider),
    persistCartUseCase: ref.watch(persistCartUseCaseProvider),
  );
  notifier.loadCart(); // Load cart on initialization
  return notifier;
});

// Cart Item Count Provider (for badge)
final cartItemCountProvider = Provider<int>((ref) {
  final state = ref.watch(cartProvider);
  return state.maybeWhen(
    loaded: (_, __, itemCount) => itemCount,
    orElse: () => 0,
  );
});
