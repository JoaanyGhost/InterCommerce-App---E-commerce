import 'package:freezed_annotation/freezed_annotation.dart';

part 'dimensions_model.freezed.dart';
part 'dimensions_model.g.dart';

@freezed
class DimensionsModel with _$DimensionsModel {
  const factory DimensionsModel({
    required double width,
    required double height,
    required double depth,
  }) = _DimensionsModel;

  factory DimensionsModel.fromJson(Map<String, dynamic> json) =>
      _$DimensionsModelFromJson(json);
}
