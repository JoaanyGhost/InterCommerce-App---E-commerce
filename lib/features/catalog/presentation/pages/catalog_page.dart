import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router.dart';
import '../../../../app/theme/colors.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/shimmer/list_shimmer.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../../../product_detail/presentation/providers/favorites_provider.dart';
import '../providers/catalog_provider.dart';
import '../widgets/product_grid.dart';
import '../widgets/search_bar.dart';

class CatalogPage extends ConsumerStatefulWidget {
  const CatalogPage({super.key});

  @override
  ConsumerState<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends ConsumerState<CatalogPage> {
  @override
  void initState() {
    super.initState();
    // Load products on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(catalogProvider.notifier).loadProducts(refresh: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogProvider);
    final cartItemCount = ref.watch(cartItemCountProvider);
    final favoritesCount = ref.watch(favoritesItemCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo'),
        actions: [
          // Favorites Button
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite),
                onPressed: () {
                  context.push(AppRoutes.favorites);
                },
              ),
              if (favoritesCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      favoritesCount > 99 ? '99+' : favoritesCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          // Cart Button
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  context.push(AppRoutes.cart);
                },
              ),
              if (cartItemCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      cartItemCount > 99 ? '99+' : cartItemCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CatalogSearchBar(
              onSearch: (query) {
                ref.read(catalogProvider.notifier).searchProducts(query);
              },
              onClear: () {
                ref.read(catalogProvider.notifier).clearSearch();
              },
            ),
          ),

          // Content
          Expanded(
            child: state.when(
              initial: () => const Center(child: Text('Cargando productos...')),
              loading: () => const ListShimmer(),
              loadingMore: (products) => ProductGrid(
                products: products,
                hasMore: true,
                onLoadMore: () {
                  ref.read(catalogProvider.notifier).loadProducts();
                },
              ),
              loaded: (products, hasMore, _, total) {
                if (products.isEmpty) {
                  return const EmptyState(
                    message: 'No hay productos disponibles',
                    description: 'Intenta más tarde',
                    icon: Icons.inventory_2_outlined,
                  );
                }
                return ProductGrid(
                  products: products,
                  hasMore: hasMore,
                  onLoadMore: () {
                    if (hasMore) {
                      ref.read(catalogProvider.notifier).loadProducts();
                    }
                  },
                );
              },
              error: (failure, cachedProducts) {
                // Show cached products if available
                if (cachedProducts != null && cachedProducts.isNotEmpty) {
                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        color: AppColors.primaryLight.withOpacity(0.3),
                        child: Row(
                          children: [
                            const Icon(Icons.cloud_off, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Sin conexión. Mostrando caché',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ProductGrid(
                          products: cachedProducts,
                          hasMore: false,
                          onLoadMore: () {},
                        ),
                      ),
                    ],
                  );
                }
                return AppErrorView(
                  message: failure.message,
                  onRetry: () {
                    ref
                        .read(catalogProvider.notifier)
                        .loadProducts(refresh: true);
                  },
                );
              },
              searching: (query, results, isLoading) {
                if (isLoading) {
                  return const ListShimmer();
                }

                if (results.isEmpty) {
                  return const EmptyState(
                    message: 'No se encontraron resultados',
                    description: 'Intenta con otra búsqueda',
                    icon: Icons.search_off,
                  );
                }
                return ProductGrid(
                  products: results,
                  hasMore: false,
                  onLoadMore: () {},
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
