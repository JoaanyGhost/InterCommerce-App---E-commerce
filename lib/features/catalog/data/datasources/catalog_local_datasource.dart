import 'package:sqflite/sqflite.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/tables.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

abstract class CatalogLocalDataSource {
  Future<List<ProductModel>> getCachedProducts();
  Future<void> cacheProducts(List<ProductModel> products);
  Future<void> clearCache();
}

class CatalogLocalDataSourceImpl implements CatalogLocalDataSource {
  final AppDatabase database;

  CatalogLocalDataSourceImpl(this.database);

  @override
  Future<List<ProductModel>> getCachedProducts() async {
    try {
      final db = await database.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseTables.products,
        orderBy: '${ProductColumns.cachedAt} DESC',
      );

      return maps.map((map) => _fromMap(map)).toList();
    } catch (e) {
      throw CacheException('Failed to get cached products: $e');
    }
  }

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    try {
      final db = await database.database;
      final batch = db.batch();

      // Clear old cache
      batch.delete(DatabaseTables.products);

      // Insert new products
      for (final product in products) {
        batch.insert(
          DatabaseTables.products,
          _toMap(product),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }

      await batch.commit(noResult: true);
    } catch (e) {
      throw CacheException('Failed to cache products: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final db = await database.database;
      await db.delete(DatabaseTables.products);
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }

  Map<String, dynamic> _toMap(ProductModel product) {
    return {
      ProductColumns.id: product.id,
      ProductColumns.title: product.title,
      ProductColumns.price: product.price,
      ProductColumns.description: product.description,
      ProductColumns.category: product.category,
      ProductColumns.image: product.thumbnail,
      ProductColumns.ratingRate: product.rating,
      ProductColumns.cachedAt: DateTime.now().toIso8601String(),
    };
  }

  ProductModel _fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map[ProductColumns.id] as int,
      title: map[ProductColumns.title] as String,
      price: map[ProductColumns.price] as double,
      description: map[ProductColumns.description] as String,
      category: map[ProductColumns.category] as String,
      thumbnail: map[ProductColumns.image] as String,
      rating: map[ProductColumns.ratingRate] as double? ?? 0.0,
    );
  }
}
