import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_item.freezed.dart';

@freezed
class FavoriteItem with _$FavoriteItem {
  const factory FavoriteItem({
    required int productId,
    required String title,
    required double price,
    required String image,
  }) = _FavoriteItem;
}
