import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/di.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/dio_client.dart';
import '../../../catalog/domain/entities/product.dart';
import '../../data/datasources/product_detail_remote_datasource.dart';
import '../../data/repositories/product_detail_repository_impl.dart';
import '../../domain/repositories/product_detail_repository.dart';
import '../../domain/usecases/get_product_detail.dart';

// Repository Provider
final productDetailRepositoryProvider = Provider<ProductDetailRepository>((
  ref,
) {
  return ProductDetailRepositoryImpl(
    remoteDataSource: ProductDetailRemoteDataSourceImpl(getIt<DioClient>()),
  );
});

// Use Case Provider
final getProductDetailUseCaseProvider = Provider<GetProductDetail>((ref) {
  return GetProductDetail(ref.watch(productDetailRepositoryProvider));
});

// Product Detail State
class ProductDetailState {
  final Product? product;
  final bool isLoading;
  final Failure? failure;

  ProductDetailState({this.product, this.isLoading = false, this.failure});

  ProductDetailState copyWith({
    Product? product,
    bool? isLoading,
    Failure? failure,
  }) {
    return ProductDetailState(
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }
}

// State Notifier
class ProductDetailNotifier extends StateNotifier<ProductDetailState> {
  final GetProductDetail getProductDetailUseCase;

  ProductDetailNotifier({required this.getProductDetailUseCase})
    : super(ProductDetailState());

  Future<void> loadProductDetail(int productId) async {
    state = state.copyWith(isLoading: true, failure: null);

    final result = await getProductDetailUseCase(productId);

    result.fold(
      (failure) {
        state = state.copyWith(isLoading: false, failure: failure);
      },
      (product) {
        state = state.copyWith(product: product, isLoading: false);
      },
    );
  }
}

// Product Detail Provider
final productDetailProvider =
    StateNotifierProvider.family<
      ProductDetailNotifier,
      ProductDetailState,
      int
    >((ref, productId) {
      final notifier = ProductDetailNotifier(
        getProductDetailUseCase: ref.watch(getProductDetailUseCaseProvider),
      );
      notifier.loadProductDetail(productId);
      return notifier;
    });
