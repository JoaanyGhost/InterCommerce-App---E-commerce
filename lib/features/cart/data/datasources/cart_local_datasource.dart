import 'package:sqflite/sqflite.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/tables.dart';
import '../../../../core/error/exceptions.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> addToCart(CartItemModel item);
  Future<void> removeFromCart(int productId);
  Future<void> updateQuantity(int productId, int quantity);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final AppDatabase database;

  CartLocalDataSourceImpl(this.database);

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final db = await database.database;
      final List<Map<String, dynamic>> maps = await db.query(
        DatabaseTables.cart,
        orderBy: '${CartColumns.id} DESC',
      );

      return maps.map((map) => _fromMap(map)).toList();
    } catch (e) {
      throw CacheException('Failed to get cart items: $e');
    }
  }

  @override
  Future<void> addToCart(CartItemModel item) async {
    try {
      final db = await database.database;

      // Check if item already exists
      final existing = await db.query(
        DatabaseTables.cart,
        where: '${CartColumns.productId} = ?',
        whereArgs: [item.productId],
      );

      if (existing.isNotEmpty) {
        // Update quantity
        final currentQuantity = existing.first[CartColumns.quantity] as int;
        await db.update(
          DatabaseTables.cart,
          {CartColumns.quantity: currentQuantity + item.quantity},
          where: '${CartColumns.productId} = ?',
          whereArgs: [item.productId],
        );
      } else {
        // Insert new item
        await db.insert(
          DatabaseTables.cart,
          _toMap(item),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    } catch (e) {
      throw CacheException('Failed to add to cart: $e');
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    try {
      final db = await database.database;
      await db.delete(
        DatabaseTables.cart,
        where: '${CartColumns.productId} = ?',
        whereArgs: [productId],
      );
    } catch (e) {
      throw CacheException('Failed to remove from cart: $e');
    }
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
    try {
      final db = await database.database;
      if (quantity <= 0) {
        await removeFromCart(productId);
      } else {
        await db.update(
          DatabaseTables.cart,
          {CartColumns.quantity: quantity},
          where: '${CartColumns.productId} = ?',
          whereArgs: [productId],
        );
      }
    } catch (e) {
      throw CacheException('Failed to update quantity: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      final db = await database.database;
      await db.delete(DatabaseTables.cart);
    } catch (e) {
      throw CacheException('Failed to clear cart: $e');
    }
  }

  Map<String, dynamic> _toMap(CartItemModel item) {
    return {
      CartColumns.productId: item.productId,
      CartColumns.title: item.title,
      CartColumns.price: item.price,
      CartColumns.image: item.image,
      CartColumns.quantity: item.quantity,
    };
  }

  CartItemModel _fromMap(Map<String, dynamic> map) {
    return CartItemModel(
      id: map[CartColumns.id] as int?,
      productId: map[CartColumns.productId] as int,
      title: map[CartColumns.title] as String,
      price: map[CartColumns.price] as double,
      image: map[CartColumns.image] as String,
      quantity: map[CartColumns.quantity] as int,
    );
  }
}
