import 'package:sqflite/sqflite.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/tables.dart';
import '../../../../core/error/exceptions.dart';

class FavoriteItem {
  final int productId;
  final String title;
  final double price;
  final String image;

  FavoriteItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
  });
}

abstract class FavoritesLocalDataSource {
  Future<List<FavoriteItem>> getFavorites();
  Future<void> addToFavorites(FavoriteItem item);
  Future<void> removeFromFavorites(int productId);
  Future<bool> isFavorite(int productId);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  final AppDatabase database;

  FavoritesLocalDataSourceImpl(this.database);

  @override
  Future<List<FavoriteItem>> getFavorites() async {
    try {
      final db = await database.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseTables.favorites,
        orderBy: '${FavoriteColumns.addedAt} DESC',
      );

      return maps.map((map) => _fromMap(map)).toList();
    } catch (e) {
      throw CacheException('Failed to get favorites: $e');
    }
  }

  @override
  Future<void> addToFavorites(FavoriteItem item) async {
    try {
      final db = await database.database;
      await db.insert(
        DatabaseTables.favorites,
        _toMap(item),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw CacheException('Failed to add to favorites: $e');
    }
  }

  @override
  Future<void> removeFromFavorites(int productId) async {
    try {
      final db = await database.database;
      await db.delete(
        DatabaseTables.favorites,
        where: '${FavoriteColumns.productId} = ?',
        whereArgs: [productId],
      );
    } catch (e) {
      throw CacheException('Failed to remove from favorites: $e');
    }
  }

  @override
  Future<bool> isFavorite(int productId) async {
    try {
      final db = await database.database;
      final result = await db.query(
        DatabaseTables.favorites,
        where: '${FavoriteColumns.productId} = ?',
        whereArgs: [productId],
      );
      return result.isNotEmpty;
    } catch (e) {
      throw CacheException('Failed to check favorite: $e');
    }
  }

  Map<String, dynamic> _toMap(FavoriteItem item) {
    return {
      FavoriteColumns.productId: item.productId,
      FavoriteColumns.title: item.title,
      FavoriteColumns.price: item.price,
      FavoriteColumns.image: item.image,
      FavoriteColumns.addedAt: DateTime.now().toIso8601String(),
    };
  }

  FavoriteItem _fromMap(Map<String, dynamic> map) {
    return FavoriteItem(
      productId: map[FavoriteColumns.productId] as int,
      title: map[FavoriteColumns.title] as String,
      price: map[FavoriteColumns.price] as double,
      image: map[FavoriteColumns.image] as String,
    );
  }
}
