// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dimensions_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DimensionsModel _$DimensionsModelFromJson(Map<String, dynamic> json) {
  return _DimensionsModel.fromJson(json);
}

/// @nodoc
mixin _$DimensionsModel {
  double get width => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  double get depth => throw _privateConstructorUsedError;

  /// Serializes this DimensionsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DimensionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DimensionsModelCopyWith<DimensionsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DimensionsModelCopyWith<$Res> {
  factory $DimensionsModelCopyWith(
    DimensionsModel value,
    $Res Function(DimensionsModel) then,
  ) = _$DimensionsModelCopyWithImpl<$Res, DimensionsModel>;
  @useResult
  $Res call({double width, double height, double depth});
}

/// @nodoc
class _$DimensionsModelCopyWithImpl<$Res, $Val extends DimensionsModel>
    implements $DimensionsModelCopyWith<$Res> {
  _$DimensionsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DimensionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? height = null,
    Object? depth = null,
  }) {
    return _then(
      _value.copyWith(
            width: null == width
                ? _value.width
                : width // ignore: cast_nullable_to_non_nullable
                      as double,
            height: null == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as double,
            depth: null == depth
                ? _value.depth
                : depth // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DimensionsModelImplCopyWith<$Res>
    implements $DimensionsModelCopyWith<$Res> {
  factory _$$DimensionsModelImplCopyWith(
    _$DimensionsModelImpl value,
    $Res Function(_$DimensionsModelImpl) then,
  ) = __$$DimensionsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double width, double height, double depth});
}

/// @nodoc
class __$$DimensionsModelImplCopyWithImpl<$Res>
    extends _$DimensionsModelCopyWithImpl<$Res, _$DimensionsModelImpl>
    implements _$$DimensionsModelImplCopyWith<$Res> {
  __$$DimensionsModelImplCopyWithImpl(
    _$DimensionsModelImpl _value,
    $Res Function(_$DimensionsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DimensionsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? height = null,
    Object? depth = null,
  }) {
    return _then(
      _$DimensionsModelImpl(
        width: null == width
            ? _value.width
            : width // ignore: cast_nullable_to_non_nullable
                  as double,
        height: null == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as double,
        depth: null == depth
            ? _value.depth
            : depth // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DimensionsModelImpl implements _DimensionsModel {
  const _$DimensionsModelImpl({
    required this.width,
    required this.height,
    required this.depth,
  });

  factory _$DimensionsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DimensionsModelImplFromJson(json);

  @override
  final double width;
  @override
  final double height;
  @override
  final double depth;

  @override
  String toString() {
    return 'DimensionsModel(width: $width, height: $height, depth: $depth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DimensionsModelImpl &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.depth, depth) || other.depth == depth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, width, height, depth);

  /// Create a copy of DimensionsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DimensionsModelImplCopyWith<_$DimensionsModelImpl> get copyWith =>
      __$$DimensionsModelImplCopyWithImpl<_$DimensionsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DimensionsModelImplToJson(this);
  }
}

abstract class _DimensionsModel implements DimensionsModel {
  const factory _DimensionsModel({
    required final double width,
    required final double height,
    required final double depth,
  }) = _$DimensionsModelImpl;

  factory _DimensionsModel.fromJson(Map<String, dynamic> json) =
      _$DimensionsModelImpl.fromJson;

  @override
  double get width;
  @override
  double get height;
  @override
  double get depth;

  /// Create a copy of DimensionsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DimensionsModelImplCopyWith<_$DimensionsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
