class DatabaseTables {
  static const String products = 'products';
  static const String cart = 'cart';
  static const String favorites = 'favorites';
}

class ProductColumns {
  static const String id = 'id';
  static const String title = 'title';
  static const String price = 'price';
  static const String description = 'description';
  static const String category = 'category';
  static const String image = 'image';
  static const String ratingRate = 'rating_rate';
  static const String cachedAt = 'cached_at';
}

class CartColumns {
  static const String id = 'id';
  static const String productId = 'product_id';
  static const String title = 'title';
  static const String price = 'price';
  static const String image = 'image';
  static const String quantity = 'quantity';
}

class FavoriteColumns {
  static const String id = 'id';
  static const String productId = 'product_id';
  static const String title = 'title';
  static const String price = 'price';
  static const String image = 'image';
  static const String addedAt = 'added_at';
}
