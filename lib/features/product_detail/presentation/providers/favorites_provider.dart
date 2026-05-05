import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/di.dart';
import '../../../../core/database/app_database.dart';
import '../../data/datasources/favorites_local_datasource.dart'
    hide FavoriteItem;
import '../../data/repositories/favorites_repository_impl.dart';
import '../../domain/entities/favorite_item.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/usecases/add_to_favorites.dart';
import '../../domain/usecases/get_favorites.dart';
import '../../domain/usecases/remove_from_favorites.dart';
import 'favorites_state.dart';

// Repository Provider
final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(
    localDataSource: FavoritesLocalDataSourceImpl(getIt<AppDatabase>()),
  );
});

// Use Cases Providers
final addToFavoritesUseCaseProvider = Provider<AddToFavorites>((ref) {
  return AddToFavorites(ref.watch(favoritesRepositoryProvider));
});

final removeFromFavoritesUseCaseProvider = Provider<RemoveFromFavorites>((ref) {
  return RemoveFromFavorites(ref.watch(favoritesRepositoryProvider));
});

final getFavoritesUseCaseProvider = Provider<GetFavorites>((ref) {
  return GetFavorites(ref.watch(favoritesRepositoryProvider));
});

// State Notifier
class FavoritesNotifier extends StateNotifier<FavoritesState> {
  final AddToFavorites addToFavoritesUseCase;
  final RemoveFromFavorites removeFromFavoritesUseCase;
  final GetFavorites getFavoritesUseCase;

  FavoritesNotifier({
    required this.addToFavoritesUseCase,
    required this.removeFromFavoritesUseCase,
    required this.getFavoritesUseCase,
  }) : super(const FavoritesState.initial());

  Future<void> loadFavorites() async {
    state = const FavoritesState.loading();

    final result = await getFavoritesUseCase();

    result.fold(
      (failure) {
        state = FavoritesState.error(failure: failure);
      },
      (items) {
        if (items.isEmpty) {
          state = const FavoritesState.empty();
        } else {
          state = FavoritesState.loaded(items: items, itemCount: items.length);
        }
      },
    );
  }

  Future<void> addToFavorites({
    required int productId,
    required String title,
    required double price,
    required String image,
  }) async {
    final item = FavoriteItem(
      productId: productId,
      title: title,
      price: price,
      image: image,
    );

    final result = await addToFavoritesUseCase(item);

    result.fold(
      (failure) {
        state = FavoritesState.error(failure: failure);
      },
      (_) {
        loadFavorites(); // Reload favorites after adding
      },
    );
  }

  Future<void> removeFromFavorites(int productId) async {
    final result = await removeFromFavoritesUseCase(productId);

    result.fold(
      (failure) {
        state = FavoritesState.error(failure: failure);
      },
      (_) {
        loadFavorites(); // Reload favorites after removing
      },
    );
  }

  Future<void> toggleFavorite({
    required int productId,
    required String title,
    required double price,
    required String image,
  }) async {
    final isFav = await _isFavorite(productId);

    if (isFav) {
      await removeFromFavorites(productId);
    } else {
      await addToFavorites(
        productId: productId,
        title: title,
        price: price,
        image: image,
      );
    }
  }

  Future<bool> _isFavorite(int productId) async {
    final repository = addToFavoritesUseCase.repository;
    final result = await repository.isFavorite(productId);
    return result.fold((_) => false, (isFav) => isFav);
  }

  bool isFavorite(int productId) {
    return state.maybeWhen(
      loaded: (items, _) => items.any((item) => item.productId == productId),
      orElse: () => false,
    );
  }

  Future<void> clearFavorites() async {
    final repository = addToFavoritesUseCase.repository;
    final result = await repository.clearFavorites();

    result.fold(
      (failure) {
        state = FavoritesState.error(failure: failure);
      },
      (_) {
        state = const FavoritesState.empty();
      },
    );
  }
}

// Favorites Provider
final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, FavoritesState>((ref) {
      final notifier = FavoritesNotifier(
        addToFavoritesUseCase: ref.watch(addToFavoritesUseCaseProvider),
        removeFromFavoritesUseCase: ref.watch(
          removeFromFavoritesUseCaseProvider,
        ),
        getFavoritesUseCase: ref.watch(getFavoritesUseCaseProvider),
      );
      notifier.loadFavorites(); // Load favorites on initialization
      return notifier;
    });

// Favorites Item Count Provider (for badge)
final favoritesItemCountProvider = Provider<int>((ref) {
  final state = ref.watch(favoritesProvider);
  return state.maybeWhen(loaded: (_, itemCount) => itemCount, orElse: () => 0);
});

// Is Favorite Provider (check if a product is favorite)
final isFavoriteProvider = Provider.family<bool, int>((ref, productId) {
  final state = ref.watch(favoritesProvider);
  return state.maybeWhen(
    loaded: (items, _) => items.any((item) => item.productId == productId),
    orElse: () => false,
  );
});
