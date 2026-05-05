import 'package:freezed_annotation/freezed_annotation.dart';
import 'review_model.dart';
import 'dimensions_model.dart';
import 'meta_model.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required int id,
    required String title,
    required String description,
    required String category,
    required double price,
    @Default(0.0) double discountPercentage,
    @Default(0.0) double rating,
    @Default(0) int stock,
    @Default([]) List<String> tags,
    @Default('') String sku,
    @Default(0) int weight,
    DimensionsModel? dimensions,
    @Default('') String warrantyInformation,
    @Default('') String shippingInformation,
    @Default('In Stock') String availabilityStatus,
    @Default([]) List<ReviewModel> reviews,
    @Default('') String returnPolicy,
    @Default(1) int minimumOrderQuantity,
    MetaModel? meta,
    @Default([]) List<String> images,
    @Default('') String thumbnail,
    String? brand,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
