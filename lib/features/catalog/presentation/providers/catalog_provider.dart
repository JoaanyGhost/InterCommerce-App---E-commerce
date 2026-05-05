import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/di.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/network_info.dart';
import '../../data/datasources/catalog_local_datasource.dart';
import '../../data/datasources/catalog_remote_datasource.dart';
import '../../data/repositories/catalog_repository_impl.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/search_products.dart';
import 'catalog_state.dart';

// Repository Provider
final catalogRepositoryProvider = Provider<CatalogRepository>((ref) {
  return CatalogRepositoryImpl(
    remoteDataSource: CatalogRemoteDataSourceImpl(getIt<DioClient>()),
    localDataSource: CatalogLocalDataSourceImpl(getIt<AppDatabase>()),
    networkInfo: getIt<NetworkInfo>(),
  );
});

// Use Cases Providers
final getProductsUseCaseProvider = Provider<GetProducts>((ref) {
  return GetProducts(ref.watch(catalogRepositoryProvider));
});

final searchProductsUseCaseProvider = Provider<SearchProducts>((ref) {
  return SearchProducts(ref.watch(catalogRepositoryProvider));
});

// State Notifier
class CatalogNotifier extends StateNotifier<CatalogState> {
  final GetProducts getProductsUseCase;
  final SearchProducts searchProductsUseCase;
  bool _isLoadingMore = false;

  CatalogNotifier({
    required this.getProductsUseCase,
    required this.searchProductsUseCase,
  }) : super(const CatalogState.initial());

  Future<void> loadProducts({bool refresh = false}) async {
    // Prevent multiple simultaneous loads
    if (_isLoadingMore && !refresh) return;

    // Capture currentPage BEFORE changing state
    final currentPage = state.maybeWhen(
      loaded: (_, __, page, ___) => page,
      loadingMore: (_) => state.maybeWhen(
        loaded: (_, __, page, ___) => page,
        orElse: () => ApiConstants.initialPage,
      ),
      orElse: () => ApiConstants.initialPage,
    );

    if (refresh) {
      _isLoadingMore = false;
      state = const CatalogState.loading();
    } else {
      // Don't load more if already loading or no more items
      final canLoadMore = state.maybeWhen(
        loaded: (products, hasMore, _, total) =>
            hasMore && products.length < total,
        orElse: () => false,
      );

      if (!canLoadMore) return;

      _isLoadingMore = true;
      state.whenOrNull(
        loaded: (products, hasMore, currentPage, total) {
          state = CatalogState.loadingMore(products: products);
        },
      );
    }

    final page = refresh ? ApiConstants.initialPage : currentPage + 1;

    final result = await getProductsUseCase(
      page: page,
      limit: ApiConstants.pageSize,
    );

    result.fold(
      (failure) {
        _isLoadingMore = false;
        state = CatalogState.error(failure: failure);
      },
      (paginatedResponse) {
        final currentProducts = state.maybeWhen(
          loadingMore: (products) => products,
          orElse: () => <Product>[],
        );

        final allProducts = refresh
            ? paginatedResponse.products
            : [...currentProducts, ...paginatedResponse.products];

        _isLoadingMore = false;

        // Calculate if there are more products to load
        final hasMore = allProducts.length < paginatedResponse.total;

        state = CatalogState.loaded(
          products: allProducts,
          hasMore: hasMore,
          currentPage: page,
          total: paginatedResponse.total,
        );
      },
    );
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      await loadProducts(refresh: true);
      return;
    }

    state = CatalogState.searching(query: query, isLoading: true);

    final result = await searchProductsUseCase(query);

    result.fold(
      (failure) {
        state = CatalogState.error(failure: failure);
      },
      (products) {
        state = CatalogState.searching(
          query: query,
          results: products,
          isLoading: false,
        );
      },
    );
  }

  void clearSearch() {
    loadProducts(refresh: true);
  }
}

// Catalog Provider
final catalogProvider = StateNotifierProvider<CatalogNotifier, CatalogState>((
  ref,
) {
  return CatalogNotifier(
    getProductsUseCase: ref.watch(getProductsUseCaseProvider),
    searchProductsUseCase: ref.watch(searchProductsUseCaseProvider),
  );
});
