import 'package:freezed_annotation/freezed_annotation.dart';
import 'product.dart';

part 'paginated_products.freezed.dart';

@freezed
class PaginatedProducts with _$PaginatedProducts {
  const factory PaginatedProducts({
    required List<Product> products,
    required int total,
    required int skip,
    required int limit,
  }) = _PaginatedProducts;
}
