import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/catalog/presentation/pages/catalog_page.dart';
import '../features/product_detail/presentation/pages/product_detail_page.dart';
import '../features/product_detail/presentation/pages/favorites_page.dart';
import '../features/cart/presentation/pages/cart_page.dart';

class AppRoutes {
  // Route Names
  static const String catalog = '/';
  static const String productDetail = '/product/:id';
  static const String cart = '/cart';
  static const String favorites = '/favorites';

  // Route Paths
  static String productDetailPath(int id) => '/product/$id';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.catalog,
  debugLogDiagnostics: true,
  routes: [
    // Catalog Route
    GoRoute(
      path: AppRoutes.catalog,
      name: 'catalog',
      pageBuilder: (context, state) =>
          const NoTransitionPage(child: CatalogPage()),
    ),

    // Product Detail Route
    GoRoute(
      path: AppRoutes.productDetail,
      name: 'productDetail',
      pageBuilder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return MaterialPage(child: ProductDetailPage(productId: id));
      },
    ),

    // Cart Route
    GoRoute(
      path: AppRoutes.cart,
      name: 'cart',
      pageBuilder: (context, state) => const MaterialPage(child: CartPage()),
    ),

    // Favorites Route
    GoRoute(
      path: AppRoutes.favorites,
      name: 'favorites',
      pageBuilder: (context, state) =>
          const MaterialPage(child: FavoritesPage()),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 80, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Página no encontrada',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            state.uri.toString(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.catalog),
            child: const Text('Ir al inicio'),
          ),
        ],
      ),
    ),
  ),
);
