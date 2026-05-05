import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/cart_item.dart';
import '../../../../core/error/failures.dart';

part 'cart_state.freezed.dart';

@freezed
class CartState with _$CartState {
  const factory CartState.initial() = _Initial;

  const factory CartState.loading() = _Loading;

  const factory CartState.loaded({
    required List<CartItem> items,
    required double total,
    @Default(0) int itemCount,
  }) = _Loaded;

  const factory CartState.error({required Failure failure}) = _Error;

  const factory CartState.empty() = _Empty;
}
