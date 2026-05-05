import '../../domain/entities/product.dart';
import '../models/product_model.dart';

class ProductMapper {
  static Product toEntity(ProductModel model) {
    return Product(
      id: model.id,
      title: model.title,
      price: model.price,
      description: model.description,
      category: model.category,
      image: model.thumbnail,
      rating: model.rating > 0
          ? ProductRating(
              rate: model.rating,
              count: 0, // DummyJSON doesn't provide count
            )
          : null,
    );
  }

  static ProductModel toModel(Product entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      price: entity.price,
      description: entity.description,
      category: entity.category,
      thumbnail: entity.image,
      rating: entity.rating?.rate ?? 0.0,
    );
  }

  static List<Product> toEntityList(List<ProductModel> models) {
    return models.map((model) => toEntity(model)).toList();
  }

  static List<ProductModel> toModelList(List<Product> entities) {
    return entities.map((entity) => toModel(entity)).toList();
  }
}
