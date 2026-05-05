import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/product.dart';
import '../../../../core/error/failures.dart';

part 'catalog_state.freezed.dart';

@freezed
class CatalogState with _$CatalogState {
  const factory CatalogState.initial() = _Initial;

  const factory CatalogState.loading() = _Loading;

  const factory CatalogState.loadingMore({required List<Product> products}) =
      _LoadingMore;

  const factory CatalogState.loaded({
    required List<Product> products,
    @Default(false) bool hasMore,
    @Default(0) int currentPage,
    @Default(0) int total,
  }) = _Loaded;

  const factory CatalogState.error({
    required Failure failure,
    List<Product>? cachedProducts,
  }) = _Error;

  const factory CatalogState.searching({
    required String query,
    @Default([]) List<Product> results,
    @Default(true) bool isLoading,
  }) = _Searching;
}
