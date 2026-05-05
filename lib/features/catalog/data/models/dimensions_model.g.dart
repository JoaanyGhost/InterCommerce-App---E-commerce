// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dimensions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DimensionsModelImpl _$$DimensionsModelImplFromJson(
  Map<String, dynamic> json,
) => _$DimensionsModelImpl(
  width: (json['width'] as num).toDouble(),
  height: (json['height'] as num).toDouble(),
  depth: (json['depth'] as num).toDouble(),
);

Map<String, dynamic> _$$DimensionsModelImplToJson(
  _$DimensionsModelImpl instance,
) => <String, dynamic>{
  'width': instance.width,
  'height': instance.height,
  'depth': instance.depth,
};
