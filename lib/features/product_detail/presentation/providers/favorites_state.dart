import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/favorite_item.dart';

part 'favorites_state.freezed.dart';

@freezed
class FavoritesState with _$FavoritesState {
  const factory FavoritesState.initial() = _Initial;

  const factory FavoritesState.loading() = _Loading;

  const factory FavoritesState.loaded({
    required List<FavoriteItem> items,
    @Default(0) int itemCount,
  }) = _Loaded;

  const factory FavoritesState.error({required Failure failure}) = _Error;

  const factory FavoritesState.empty() = _Empty;
}
